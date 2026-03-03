import fs from 'node:fs';
import path from 'node:path';

import { chromium, Locator, Page } from 'playwright';
import { PNG } from 'pngjs';

import { CaptureTarget, InteractionStateName, outputDir, shots, targetConfig, viewport } from './config';
import { ensureDir, resolveShotUrl, startProcess, waitForHttp } from './common';

function targetStateFile(shotId: string, state: InteractionStateName): string {
  return `${shotId}__${state}.png`;
}

async function resolveCardRootLocator(page: Page, titleText: string, parentLevel: number): Promise<Locator> {
  let locator: Locator = page.getByText(titleText, { exact: true }).first();
  for (let i = 0; i < parentLevel; i += 1) {
    locator = locator.locator('xpath=..');
  }
  await locator.waitFor({ state: 'visible' });
  return locator;
}

function readPngSize(filePath: string): { width: number; height: number } {
  const png = PNG.sync.read(fs.readFileSync(filePath));
  return { width: png.width, height: png.height };
}

async function waitForFlutterShotPaint(page: Page, timeoutMs: number) {
  const start = Date.now();
  while (Date.now() - start < timeoutMs) {
    const raw = await page.screenshot({
      clip: { x: 0, y: 0, width: 1, height: 1 },
    });
    const png = PNG.sync.read(raw);
    const r = png.data[0];
    const g = png.data[1];
    const b = png.data[2];

    if (!(r === 255 && g === 255 && b === 255)) {
      return;
    }

    await page.waitForTimeout(250);
  }

  throw new Error('Flutter shot page did not paint non-white pixel at top-left in time.');
}

async function captureReactState(page: Page, outDir: string, shotId: string, state: InteractionStateName, title: string, parentLevel: number) {
  const card = await resolveCardRootLocator(page, title, parentLevel);

  if (state === 'hover') {
    await card.hover();
  }

  if (state === 'active') {
    const box = await card.boundingBox();
    if (!box) throw new Error(`Unable to resolve bounding box for ${shotId}/${state}`);
    await page.mouse.move(box.x + box.width / 2, box.y + box.height / 2);
    await page.mouse.down();
  }

  const savePath = path.join(outDir, targetStateFile(shotId, state));
  await card.screenshot({ path: savePath, animations: 'disabled' });
  console.log(`[react] captured ${shotId}/${state} -> ${savePath}`);

  if (state === 'active') {
    await page.mouse.up();
  }
}

async function captureFlutterState(
  page: Page,
  outDir: string,
  shotId: string,
  state: InteractionStateName,
  clipX: number,
  clipY: number,
) {
  const reactPath = path.join(outputDir('react'), targetStateFile(shotId, state));
  if (!fs.existsSync(reactPath)) {
    throw new Error(`React baseline missing for ${shotId}/${state}: ${reactPath}`);
  }

  const { width, height } = readPngSize(reactPath);
  const savePath = path.join(outDir, targetStateFile(shotId, state));

  await page.screenshot({
    path: savePath,
    clip: {
      x: clipX,
      y: clipY,
      width,
      height,
    },
  });

  console.log(`[flutter] captured ${shotId}/${state} -> ${savePath}`);
}

export async function runCapture(target: CaptureTarget) {
  const runtime = targetConfig(target);
  const outDir = outputDir(target);
  await ensureDir(outDir);

  let child;
  if (runtime.mode === 'auto') {
    if (!runtime.startCommand) {
      throw new Error(`${target.toUpperCase()}_START_CMD is required in auto mode.`);
    }
    child = startProcess(runtime.startCommand);

    if (target === 'react') {
      if (!runtime.baseUrl.startsWith('data:')) {
        await waitForHttp(runtime.baseUrl, 60000);
      }
    } else {
      await new Promise((resolve) => setTimeout(resolve, 8000));
    }
  }

  const browser = await chromium.launch({ args: ["--use-angle=swiftshader", "--enable-unsafe-swiftshader"] });
  try {
    const context = await browser.newContext({ viewport });
    const page = await context.newPage();

    for (const shot of shots) {
      for (const state of shot.states) {
        if (!state.enabled) {
          console.log(`[${target}] skip ${shot.id}/${state.name}: ${state.note ?? 'disabled state config'}`);
          continue;
        }

        if (target === 'react') {
          const url = resolveShotUrl(runtime.baseUrl, shot.react.path);
          await page.goto(url, { waitUntil: 'networkidle' });
          if (shot.react.waitMs && shot.react.waitMs > 0) {
            await page.waitForTimeout(shot.react.waitMs);
          }
          await captureReactState(page, outDir, shot.id, state.name, shot.react.titleText, shot.react.titleParentLevel);
        } else {
          const statePath = shot.flutter.pathTemplate.replace('{state}', state.name);
          const url = resolveShotUrl(runtime.baseUrl, statePath);
          await page.goto(url, { waitUntil: 'domcontentloaded' });
          await waitForFlutterShotPaint(page, 90000);
          if (shot.flutter.waitMs && shot.flutter.waitMs > 0) {
            await page.waitForTimeout(shot.flutter.waitMs);
          }
          await captureFlutterState(
            page,
            outDir,
            shot.id,
            state.name,
            shot.flutter.clipOrigin.x,
            shot.flutter.clipOrigin.y,
          );
        }
      }
    }
  } finally {
    await browser.close();
    if (child && !child.killed) {
      child.kill('SIGTERM');
    }
  }
}
