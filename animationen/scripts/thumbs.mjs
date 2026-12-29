/** Vorschaubilder neu erzeugen: npm run build && node scripts/thumbs.mjs [id …] → public/thumbs/<id>.webp */
import { createRequire } from 'node:module';
import { execFileSync } from 'node:child_process';
import { mkdirSync, mkdtempSync, rmSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { tmpdir } from 'node:os';
import { serve } from './serve.mjs';

const require = createRequire(import.meta.url);
let pw; try { pw = require('playwright'); } catch { pw = require('/opt/node22/lib/node_modules/playwright'); }
const root = resolve(import.meta.dirname, '..');
const out = join(root, 'public', 'thumbs');
mkdirSync(out, { recursive: true });
const tmp = mkdtempSync(join(tmpdir(), 'thumbs-')); // eigener Ordner: mehrere Läufe dürfen parallel laufen

const server = await serve(join(root, 'dist'));
const browser = await pw.chromium.launch({ args: ['--use-gl=swiftshader', '--enable-unsafe-swiftshader', '--ignore-gpu-blocklist'] });
const page = await browser.newPage({ viewport: { width: 1280, height: 900 }, reducedMotion: 'reduce', deviceScaleFactor: 1 });
let ids = process.argv.slice(2);
if (!ids.length) {
  for (const s of ['mechanik', 'analysis']) {
    await page.goto(`${server.url}#/${s}`); await page.reload(); await page.waitForSelector('main.g');
    ids.push(...await page.$$eval('.g-plates a', (a) => a.map((x) => x.getAttribute('href').split('/').pop())));
  }
}
for (const id of ids) {
  await page.goto(`${server.url}#/${id.startsWith('a-') ? 'analysis' : 'mechanik'}/${id}`); await page.reload();
  try {
    await page.waitForSelector('.g-figure .lesson > *', { timeout: 8000 });
    // Bedienelemente der 3D-Ansicht gehören nicht ins Vorschaubild
    await page.addStyleTag({ content: '.scene-hint, .view-reset, .fs-btn { visibility: hidden !important; }' });
    await page.waitForTimeout(900);
    // Schritt-Animation: ein spätes Bild zeigt am meisten.
    const nums = page.locator('.g-figure .stepper').first().locator('.step-num');
    const n = await nums.count();
    if (n) { await nums.nth(n - 1).click(); await page.waitForTimeout(200); }
    // die grösste Zeichnung (SVG oder 3D) der Seite
    const best = await page.evaluate(() => {
      const els = [...document.querySelectorAll('.g-figure svg, .g-figure canvas')].filter((e) => !e.closest('.katex, button'));
      let k = -1, area = 0;
      els.forEach((e, i) => { const r = e.getBoundingClientRect(); if (r.width * r.height > area) { area = r.width * r.height; k = i; } });
      if (k < 0) return false;
      const e = els[k];
      // Beschriftungen liegen als HTML über der Zeichnung: den gemeinsamen Rahmen nehmen
      (e.closest('.anim-fig') ?? e).setAttribute('data-thumb', '1');
      return true;
    });
    if (!best) { console.log(`ohne Zeichnung: ${id}`); continue; }
    const png = join(tmp, `${id}.png`);
    // seitlich etwas Luft: Beschriftungen dürfen über den Rand der Zeichnung ragen
    const box = await page.locator('[data-thumb]').first().evaluate((e) => { e.scrollIntoView({ block: 'center' }); const r = e.getBoundingClientRect(); const pad = e.matches('canvas') || e.querySelector('canvas') ? 0 : 12; return { x: r.x - pad, y: r.y, width: r.width + 2 * pad, height: r.height }; });
    await page.screenshot({ path: png, clip: box });
    execFileSync('python3', ['-I', join(import.meta.dirname, 'thumb.py'), png, join(out, `${id}.webp`)]);
  } catch (e) { console.log(`FEHLER ${id}: ${e.message.split('\n')[0]}`); }
}
rmSync(tmp, { recursive: true, force: true });
await browser.close(); server.close();
