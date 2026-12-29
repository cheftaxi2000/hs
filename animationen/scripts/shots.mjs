/**
 * Prüfbilder: node scripts/shots.mjs --dist <ordner> --out <ordner> [--dark] [--mobile] <id …|all>
 * Pro Animation ein Bogen `<id>.png` mit der ganzen Seite und dem Endbild jedes Schritts.
 * Meldet Konsolenfehler, TeX-Fehler und horizontales Überlaufen.
 */
import { createRequire } from 'node:module';
import { execFileSync } from 'node:child_process';
import { mkdirSync, rmSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { serve } from './serve.mjs';

const require = createRequire(import.meta.url);
let pw; try { pw = require('playwright'); } catch { pw = require('/opt/node22/lib/node_modules/playwright'); }

const args = process.argv.slice(2);
const opt = (name, fallback) => { const i = args.indexOf(name); return i < 0 ? fallback : args.splice(i, 2)[1]; };
const flag = (name) => { const i = args.indexOf(name); if (i < 0) return false; args.splice(i, 1); return true; };
const dist = resolve(opt('--dist', 'dist')), out = resolve(opt('--out', '/tmp/shots'));
const dark = flag('--dark'), mobile = flag('--mobile');
mkdirSync(join(out, 'parts'), { recursive: true });

const server = await serve(dist);
const browser = await pw.chromium.launch({ args: ['--use-gl=swiftshader', '--enable-unsafe-swiftshader', '--ignore-gpu-blocklist'] });
const page = await browser.newPage({ viewport: mobile ? { width: 390, height: 844 } : { width: 1280, height: 900 }, reducedMotion: 'reduce', colorScheme: dark ? 'dark' : 'light' });
let errors = [];
page.on('pageerror', (e) => errors.push(e.message));
page.on('console', (m) => { if (m.type() === 'error') errors.push(m.text()); });

let ids = args;
await page.goto(server.url);
if (ids.length === 0 || ids[0] === 'all') {
  ids = [];
  for (const s of ['mechanik', 'analysis']) {
    await page.goto(`${server.url}#/${s}`); await page.reload(); await page.waitForSelector('main.g');
    ids.push(...await page.$$eval('.g-plates a', (a) => a.map((x) => x.getAttribute('href').split('/').pop())));
  }
}
let bad = 0;
for (const id of ids) {
  errors = [];
  const subject = id.startsWith('a-') ? 'analysis' : 'mechanik';
  await page.goto(`${server.url}#/${subject}/${id}`); await page.reload();
  const parts = [];
  try {
    await page.waitForSelector('.g-figure .lesson > *', { timeout: 8000 });
    await page.waitForTimeout(900);
    const shot = async (loc, name) => { const f = join(out, 'parts', `${id}-${name}.png`); await loc.screenshot({ path: f }); parts.push(f); };
    await page.screenshot({ path: join(out, 'parts', `${id}-page.png`), fullPage: true }); parts.push(join(out, 'parts', `${id}-page.png`));
    const steppers = page.locator('.g-figure .stepper');
    for (let s = 0; s < await steppers.count(); s++) {
      const nums = steppers.nth(s).locator('.step-num');
      for (let k = 0; k < await nums.count(); k++) {
        await nums.nth(k).click(); await page.waitForTimeout(120);
        await shot(steppers.nth(s).locator('.stepper-fig'), `s${s}-${k + 1}`);
      }
    }
  } catch (e) { errors.push(e.message.split('\n')[0]); }
  const tex = await page.locator('.tex-error, .katex-error, .g-error').count();
  const over = await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth);
  if (errors.length || tex || over > 1) { bad++; console.log(`FEHLER ${id}: ${errors.slice(0, 3).join(' | ')}${tex ? ` tex-errors=${tex}` : ''}${over > 1 ? ` overflow=${over}px` : ''}`); }
  if (parts.length) execFileSync('python3', ['-I', resolve(import.meta.dirname, 'sheet.py'), join(out, `${id}.png`), ...parts]);
}
console.log(`${ids.length} Animationen, ${bad} mit Fehlern. Bögen in ${out}`);
rmSync(join(out, 'parts'), { recursive: true, force: true });
await browser.close(); server.close();
