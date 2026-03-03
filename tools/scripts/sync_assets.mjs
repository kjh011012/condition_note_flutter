import fs from 'node:fs/promises';
import path from 'node:path';
import { pathToFileURL } from 'node:url';

const reactRoot = '/Users/jeonghunkim/work/condition_note2';
const flutterRoot = '/Users/jeonghunkim/work/condition_note_flutter';
const lucideIconsDir = path.join(reactRoot, 'node_modules/lucide-react/dist/esm/icons');

const out = {
  fonts: [],
  icons: { generated: [], unresolved: [] },
  images: [],
  imageFailures: [],
  fallback: null,
};

async function ensureDir(dir) {
  await fs.mkdir(dir, { recursive: true });
}

async function readAllFiles(dir, exts) {
  const files = [];
  const stack = [dir];
  while (stack.length > 0) {
    const current = stack.pop();
    const entries = await fs.readdir(current, { withFileTypes: true });
    for (const entry of entries) {
      const abs = path.join(current, entry.name);
      if (entry.isDirectory()) {
        stack.push(abs);
      } else if (exts.some((ext) => entry.name.endsWith(ext))) {
        files.push(abs);
      }
    }
  }
  return files;
}

function toKebab(iconName) {
  return iconName
    .replace(/([a-z0-9])([A-Z])/g, '$1-$2')
    .replace(/([A-Z])([A-Z][a-z])/g, '$1-$2')
    .replace(/([A-Za-z])([0-9]+)/g, '$1-$2')
    .toLowerCase();
}

function xmlEscape(value) {
  return String(value)
    .replace(/&/g, '&amp;')
    .replace(/"/g, '&quot;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');
}

function buildSvg(iconNode) {
  const body = iconNode
    .map(([tag, attrs]) => {
      const attrList = Object.entries(attrs)
        .filter(([key]) => key !== 'key')
        .map(([key, val]) => `${key}="${xmlEscape(val)}"`)
        .join(' ');
      return `  <${tag} ${attrList} />`;
    })
    .join('\n');

  return [
    '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">',
    body,
    '</svg>',
    '',
  ].join('\n');
}

async function downloadFile(url, outPath) {
  const response = await fetch(url);
  if (!response.ok) {
    throw new Error(`Download failed: ${url} (${response.status})`);
  }
  const bytes = new Uint8Array(await response.arrayBuffer());
  await fs.writeFile(outPath, bytes);
}

async function syncFonts() {
  const fontsDir = path.join(flutterRoot, 'assets/fonts');
  await ensureDir(fontsDir);

  const fontSources = [
    {
      file: 'Pretendard-Regular.otf',
      source: 'https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/examples/flutter_pretendard/fonts/Pretendard-Regular.otf',
    },
    {
      file: 'Pretendard-Medium.otf',
      source: 'https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/examples/flutter_pretendard/fonts/Pretendard-Medium.otf',
    },
    {
      file: 'Pretendard-SemiBold.otf',
      source: 'https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/examples/flutter_pretendard/fonts/Pretendard-SemiBold.otf',
    },
    {
      file: 'Pretendard-Bold.otf',
      source: 'https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/examples/flutter_pretendard/fonts/Pretendard-Bold.otf',
    },
  ];

  for (const font of fontSources) {
    const outPath = path.join(fontsDir, font.file);
    await downloadFile(font.source, outPath);
    out.fonts.push({ file: `assets/fonts/${font.file}`, source: font.source });
  }
}

async function extractUsedLucideIcons() {
  const tsxFiles = await readAllFiles(path.join(reactRoot, 'src'), ['.ts', '.tsx']);
  const used = new Set();

  for (const filePath of tsxFiles) {
    const text = await fs.readFile(filePath, 'utf8');
    for (const match of text.matchAll(/import\s*\{([^}]*)\}\s*from\s*['"]lucide-react['"];?/g)) {
      const names = match[1]
        .split(',')
        .map((s) => s.trim())
        .filter(Boolean)
        .map((s) => s.replace(/^type\s+/, '').split(/\s+as\s+/)[0].trim())
        .filter((s) => /^[A-Z][A-Za-z0-9]*$/.test(s))
        .filter((s) => s !== 'LucideIcon');
      names.forEach((n) => used.add(n));
    }
  }

  return [...used].sort();
}

async function resolveIconNode(modulePath, visited = new Set()) {
  if (visited.has(modulePath)) {
    return null;
  }
  visited.add(modulePath);

  try {
    const mod = await import(pathToFileURL(modulePath).href + `?v=${Date.now()}`);
    if (mod.__iconNode) {
      return mod.__iconNode;
    }
  } catch {
    return null;
  }

  const source = await fs.readFile(modulePath, 'utf8');
  const alias = source.match(/export\s+\{\s*default\s*\}\s+from\s+'\.\/(.+?)\.js';/);
  if (!alias) {
    return null;
  }

  const nextPath = path.join(lucideIconsDir, `${alias[1]}.js`);
  return resolveIconNode(nextPath, visited);
}

async function syncLucideIcons() {
  const outDir = path.join(flutterRoot, 'assets/icons/lucide');
  await ensureDir(outDir);

  const usedIcons = await extractUsedLucideIcons();

  for (const iconName of usedIcons) {
    const candidateNames = [iconName];
    if (iconName.endsWith('Icon') && iconName.length > 4) {
      candidateNames.push(iconName.slice(0, -4));
    }

    let resolved = null;
    let resolvedName = null;

    for (const candidate of candidateNames) {
      const kebab = toKebab(candidate);
      const modulePath = path.join(lucideIconsDir, `${kebab}.js`);
      try {
        await fs.access(modulePath);
      } catch {
        continue;
      }

      const iconNode = await resolveIconNode(modulePath);
      if (iconNode) {
        resolved = { kebab, iconNode };
        resolvedName = candidate;
        break;
      }
    }

    if (!resolved) {
      out.icons.unresolved.push({ iconName, reason: 'Unresolved icon module/iconNode' });
      continue;
    }

    const svg = buildSvg(resolved.iconNode);
    const svgPath = path.join(outDir, `${resolved.kebab}.svg`);
    await fs.writeFile(svgPath, svg, 'utf8');
    out.icons.generated.push({
      iconName,
      resolvedFrom: resolvedName,
      file: `assets/icons/lucide/${resolved.kebab}.svg`,
    });
  }

  const manifestPath = path.join(outDir, 'manifest.json');
  await fs.writeFile(manifestPath, JSON.stringify(out.icons, null, 2));
}

async function syncImages() {
  const outDir = path.join(flutterRoot, 'assets/images/remote');
  await ensureDir(outDir);

  const tsxFiles = await readAllFiles(path.join(reactRoot, 'src/app'), ['.ts', '.tsx']);
  const urls = new Set();

  for (const filePath of tsxFiles) {
    const text = await fs.readFile(filePath, 'utf8');
    for (const match of text.matchAll(/https:\/\/images\.unsplash\.com\/[^'"\s)]+/g)) {
      urls.add(match[0]);
    }
  }

  const ordered = [...urls].sort();
  let index = 1;
  for (const url of ordered) {
    const idMatch = url.match(/\/photo-([^?]+)/);
    const idPart = idMatch ? idMatch[1].replace(/[^a-zA-Z0-9-]/g, '') : `image-${index}`;
    const fileName = `${String(index).padStart(2, '0')}-${idPart}.jpg`;
    const outPath = path.join(outDir, fileName);

    try {
      await downloadFile(url, outPath);
      out.images.push({ file: `assets/images/remote/${fileName}`, source: url });
    } catch (error) {
      out.imageFailures.push({ source: url, reason: String(error.message || error) });
    }

    index += 1;
  }
}

async function syncFallbackSvg() {
  const imageWithFallbackPath = path.join(reactRoot, 'src/app/components/figma/ImageWithFallback.tsx');
  const text = await fs.readFile(imageWithFallbackPath, 'utf8');
  const base64Match = text.match(/data:image\/svg\+xml;base64,([A-Za-z0-9+/=]+)/);
  if (!base64Match) {
    throw new Error('Failed to locate fallback base64 SVG payload');
  }

  const svgBytes = Buffer.from(base64Match[1], 'base64');
  const outPath = path.join(flutterRoot, 'assets/images/fallback/image-error.svg');
  await fs.writeFile(outPath, svgBytes);
  out.fallback = 'assets/images/fallback/image-error.svg';
}

async function main() {
  await ensureDir(path.join(flutterRoot, 'assets'));
  await syncFonts();
  await syncLucideIcons();
  await syncImages();
  await syncFallbackSvg();

  const manifestPath = path.join(flutterRoot, 'assets/asset_manifest.json');
  await fs.writeFile(manifestPath, JSON.stringify(out, null, 2), 'utf8');

  console.log(`Fonts: ${out.fonts.length}`);
  console.log(`Icons: ${out.icons.generated.length} generated, ${out.icons.unresolved.length} unresolved`);
  console.log(`Images: ${out.images.length} downloaded, ${out.imageFailures.length} failed`);
  console.log(`Fallback: ${out.fallback}`);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
