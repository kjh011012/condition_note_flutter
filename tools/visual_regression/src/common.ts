import { spawn, ChildProcess } from 'node:child_process';
import fs from 'node:fs/promises';

export async function ensureDir(dir: string) {
  await fs.mkdir(dir, { recursive: true });
}

export async function sleep(ms: number) {
  await new Promise((resolve) => setTimeout(resolve, ms));
}

export function startProcess(command: string): ChildProcess {
  return spawn(command, {
    shell: true,
    stdio: 'inherit',
    env: process.env,
  });
}

export async function waitForHttp(url: string, timeoutMs = 25000) {
  const start = Date.now();
  while (Date.now() - start < timeoutMs) {
    try {
      const res = await fetch(url, { redirect: 'follow' });
      if (res.ok || (res.status >= 300 && res.status < 500)) {
        return;
      }
    } catch {
      // retry
    }
    await sleep(300);
  }
  throw new Error(`Timed out waiting for URL: ${url}`);
}

export function resolveShotUrl(baseUrl: string, shotPath: string): string {
  if (baseUrl.startsWith('data:')) {
    return baseUrl;
  }
  return new URL(shotPath, baseUrl).toString();
}
