import path from 'node:path';

export type CaptureTarget = 'react' | 'flutter';
export type InteractionStateName = 'normal' | 'hover' | 'active' | 'disabled';

export interface StateConfig {
  name: InteractionStateName;
  enabled: boolean;
  note?: string;
}

export interface ShotConfig {
  id: string;
  react: {
    path: string;
    titleText: string;
    titleParentLevel: number;
    waitMs?: number;
  };
  flutter: {
    pathTemplate: string;
    clipOrigin: { x: number; y: number };
    waitMs?: number;
  };
  states: StateConfig[];
}

export interface TargetRuntimeConfig {
  mode: 'manual' | 'auto';
  baseUrl: string;
  startCommand?: string;
}

export const viewport = { width: 1440, height: 900 } as const;

export const shots: ShotConfig[] = [
  {
    id: 'CARD_SHOT_1',
    react: {
      path: '/',
      titleText: '아침 스트레칭 가이드',
      titleParentLevel: 1,
      waitMs: 350,
    },
    flutter: {
      pathTemplate: '/?shot=card_representative&state={state}',
      clipOrigin: { x: 0, y: 0 },
      waitMs: 300,
    },
    states: [
      { name: 'normal', enabled: true },
      { name: 'hover', enabled: true },
      { name: 'active', enabled: true },
      {
        name: 'disabled',
        enabled: false,
        note: 'React RecommendationCard has no disabled visual state in source implementation.',
      },
    ],
  },
];

export function targetConfig(target: CaptureTarget): TargetRuntimeConfig {
  const upper = target.toUpperCase();
  const modeEnv = process.env[`${upper}_MODE`]?.toLowerCase();
  const mode = modeEnv === 'auto' ? 'auto' : 'manual';

  const fallback = target === 'react' ? 'http://127.0.0.1:5173' : 'http://127.0.0.1:7357';
  const baseUrl = process.env[`${upper}_BASE_URL`] ?? fallback;
  const startCommand = process.env[`${upper}_START_CMD`];

  return { mode, baseUrl, startCommand };
}

export function projectRoot() {
  return path.resolve(__dirname, '..');
}

export function outputDir(target: CaptureTarget) {
  return target === 'react'
    ? path.join(projectRoot(), 'baseline', 'react')
    : path.join(projectRoot(), 'current', 'flutter');
}

export function diffDir() {
  return path.join(projectRoot(), 'diff');
}
