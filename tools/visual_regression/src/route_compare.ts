import fs from 'node:fs';
import fsp from 'node:fs/promises';
import path from 'node:path';

import pixelmatch from 'pixelmatch';
import { chromium } from 'playwright';
import { PNG } from 'pngjs';

const viewport = { width: 430, height: 932 } as const;

const routes: string[] = [
  '/select-role',
  '/explore',
  '/explore/bookings',
  '/village',
  '/village/schedule',
  '/guardian',
  '/guardian/trends',
  '/guardian/report',
  '/coord',
  '/coord/sessions',
  '/coord/check-report',
  '/admin',
  '/admin/programs',
  '/admin/menu',
  '/admin/check-review',
];

const reactBase = process.env.REACT_BASE_URL ?? 'http://127.0.0.1:5173';
const flutterBase = process.env.FLUTTER_BASE_URL ?? 'http://127.0.0.1:7357';
const waitMs = Number(process.env.ROUTE_WAIT_MS ?? '1000');

const root = path.resolve(__dirname, '..');
const reactDir = path.join(root, 'baseline', 'routes', 'react');
const flutterDir = path.join(root, 'current', 'routes', 'flutter');
const diffDir = path.join(root, 'diff', 'routes');

interface RouteResult {
  route: string;
  diffPixels: number;
  width: number;
  height: number;
  ratio: number;
  reactPath: string;
  flutterPath: string;
  diffPath: string;
}

function routeFileName(route: string): string {
  if (route == '/') return 'root.png';
  return `${route.replaceAll('/', '__').replaceAll(':', '_')}.png`;
}

function reactUrl(route: string): string {
  return new URL(route, reactBase).toString();
}

function flutterUrl(route: string): string {
  if (flutterBase.startsWith('data:')) return flutterBase;
  return `${flutterBase}/#${route}`;
}

function readPng(filePath: string): PNG {
  return PNG.sync.read(fs.readFileSync(filePath));
}

async function ensureDirs() {
  await fsp.mkdir(reactDir, { recursive: true });
  await fsp.mkdir(flutterDir, { recursive: true });
  await fsp.mkdir(diffDir, { recursive: true });
}

async function captureSet() {
  const browser = await chromium.launch({
    args: ['--use-angle=swiftshader', '--enable-unsafe-swiftshader'],
  });
  try {
    const context = await browser.newContext({ viewport });
    const page = await context.newPage();

    for (const route of routes) {
      const fileName = routeFileName(route);

      await page.goto(reactUrl(route), { waitUntil: 'domcontentloaded' });
      await page.waitForTimeout(waitMs);
      await page.screenshot({
        path: path.join(reactDir, fileName),
        fullPage: false,
        animations: 'disabled',
      });
      console.log(`[route/react] ${route}`);

      await page.goto(flutterUrl(route), { waitUntil: 'domcontentloaded' });
      await page.waitForTimeout(waitMs);
      await page.screenshot({
        path: path.join(flutterDir, fileName),
        fullPage: false,
        animations: 'disabled',
      });
      console.log(`[route/flutter] ${route}`);
    }
  } finally {
    await browser.close();
  }
}

async function compareSet() {
  const results: RouteResult[] = [];
  for (const route of routes) {
    const fileName = routeFileName(route);
    const reactPath = path.join(reactDir, fileName);
    const flutterPath = path.join(flutterDir, fileName);
    const diffPath = path.join(diffDir, fileName);

    if (!fs.existsSync(reactPath) || !fs.existsSync(flutterPath)) {
      throw new Error(`Missing capture for route=${route}`);
    }

    const reactPng = readPng(reactPath);
    const flutterPng = readPng(flutterPath);
    if (reactPng.width !== flutterPng.width || reactPng.height !== flutterPng.height) {
      throw new Error(`Dimension mismatch route=${route}`);
    }

    const diffPng = new PNG({ width: reactPng.width, height: reactPng.height });
    const diffPixels = pixelmatch(
      reactPng.data,
      flutterPng.data,
      diffPng.data,
      reactPng.width,
      reactPng.height,
      {
        threshold: 0.1,
        includeAA: true,
      },
    );

    fs.writeFileSync(diffPath, PNG.sync.write(diffPng));

    const total = reactPng.width * reactPng.height;
    results.push({
      route,
      diffPixels,
      width: reactPng.width,
      height: reactPng.height,
      ratio: total > 0 ? diffPixels / total : 0,
      reactPath,
      flutterPath,
      diffPath,
    });
  }

  const sorted = [...results].sort((a, b) => b.ratio - a.ratio);
  for (const row of sorted) {
    console.log(
      `DIFF ${row.route} pixels=${row.diffPixels} ratio=${(row.ratio * 100).toFixed(2)}%`,
    );
  }

  const reportPath = path.join(diffDir, 'report_routes.json');
  await fsp.writeFile(
    reportPath,
    JSON.stringify(
      {
        viewport,
        waitMs,
        routes,
        results: sorted,
      },
      null,
      2,
    ),
    'utf8',
  );
  console.log(`report: ${reportPath}`);
}

async function main() {
  await ensureDirs();
  await captureSet();
  await compareSet();
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});

