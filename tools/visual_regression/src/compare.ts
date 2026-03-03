import fs from 'node:fs';
import fsp from 'node:fs/promises';
import path from 'node:path';

import pixelmatch from 'pixelmatch';
import { PNG } from 'pngjs';

import { diffDir, outputDir, shots } from './config';
import { ensureDir } from './common';

interface ShotResult {
  id: string;
  state: string;
  diffPixels: number;
  width: number;
  height: number;
  passed: boolean;
  reactPath: string;
  flutterPath: string;
  diffPath: string;
}

interface SkippedState {
  id: string;
  state: string;
  reason: string;
}

function readPng(filePath: string): PNG {
  const data = fs.readFileSync(filePath);
  return PNG.sync.read(data);
}

async function main() {
  const reactDir = outputDir('react');
  const flutterDir = outputDir('flutter');
  const outDiffDir = diffDir();
  await ensureDir(outDiffDir);

  const results: ShotResult[] = [];
  const skipped: SkippedState[] = [];

  for (const shot of shots) {
    for (const state of shot.states) {
      if (!state.enabled) {
        skipped.push({ id: shot.id, state: state.name, reason: state.note ?? 'state disabled in config' });
        continue;
      }

      const fileName = `${shot.id}__${state.name}.png`;
      const reactPath = path.join(reactDir, fileName);
      const flutterPath = path.join(flutterDir, fileName);
      const diffPath = path.join(outDiffDir, fileName);

      if (!fs.existsSync(reactPath) || !fs.existsSync(flutterPath)) {
        throw new Error(`Missing capture for '${shot.id}/${state.name}'. react=${reactPath} flutter=${flutterPath}`);
      }

      const reactPng = readPng(reactPath);
      const flutterPng = readPng(flutterPath);

      if (reactPng.width != flutterPng.width || reactPng.height != flutterPng.height) {
        throw new Error(
          `Dimension mismatch for ${shot.id}/${state.name}: react=${reactPng.width}x${reactPng.height}, flutter=${flutterPng.width}x${flutterPng.height}`,
        );
      }

      const diffPng = new PNG({ width: reactPng.width, height: reactPng.height });
      const diffPixels = pixelmatch(
        reactPng.data,
        flutterPng.data,
        diffPng.data,
        reactPng.width,
        reactPng.height,
        {
          threshold: 0,
          includeAA: true,
        },
      );

      fs.writeFileSync(diffPath, PNG.sync.write(diffPng));

      results.push({
        id: shot.id,
        state: state.name,
        diffPixels,
        width: reactPng.width,
        height: reactPng.height,
        passed: diffPixels === 0,
        reactPath,
        flutterPath,
        diffPath,
      });
    }
  }

  const report = {
    threshold: 0,
    allPassed: results.every((r) => r.passed),
    results,
    skipped,
  };

  const reportPath = path.join(outDiffDir, 'report.json');
  await fsp.writeFile(reportPath, JSON.stringify(report, null, 2), 'utf8');

  for (const result of results) {
    const name = `${result.id}/${result.state}`;
    console.log(`${result.passed ? 'PASS' : 'FAIL'} ${name} diff=${result.diffPixels}`);
  }
  for (const skip of skipped) {
    console.log(`SKIP ${skip.id}/${skip.state} reason=${skip.reason}`);
  }
  console.log(`report: ${reportPath}`);

  if (!report.allPassed) {
    process.exit(1);
  }
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
