/* Das Menü oben links: zwischen den PDF-Skripten und den Animationen wechseln.
   Wird von der Startseite und von der Animations-Galerie benutzt; `data-root` am <html> zeigt zur Startseite. */
const root = document.documentElement.dataset.root || '';
const inGallery = location.pathname.includes('/animationen/');

const button = document.createElement('button');
button.type = 'button';
button.className = 'burger';
button.setAttribute('aria-label', 'Menü öffnen');
button.setAttribute('aria-haspopup', 'dialog');
button.setAttribute('aria-expanded', 'false');
button.innerHTML = '<span></span><span></span><span></span>';

const menu = document.createElement('dialog');
menu.className = 'menu';
menu.setAttribute('aria-label', 'Menü');
menu.innerHTML = `
  <div class="menu-in">
    <button type="button" class="menu-close" aria-label="Menü schliessen">Schliessen</button>
    <nav>
      <a class="menu-main" data-key="pdf" href="${root || './'}">Skripte als PDF</a>
      <a class="menu-main" data-key="anim" href="${root}animationen/">Animationen</a>
      <a class="menu-sub" data-key="mechanik" href="${root}animationen/#/mechanik">Mechanik 1</a>
      <a class="menu-sub" data-key="analysis" href="${root}animationen/#/analysis">Analysis 1</a>
    </nav>
  </div>`;

function mark() {
  const subject = /^#\/(mechanik|analysis)/.exec(location.hash)?.[1];
  const current = inGallery ? subject || 'anim' : 'pdf';
  menu.querySelectorAll('a').forEach((a) => {
    if (a.dataset.key === current) a.setAttribute('aria-current', 'page'); else a.removeAttribute('aria-current');
  });
}

button.addEventListener('click', () => { mark(); menu.showModal(); button.setAttribute('aria-expanded', 'true'); });
menu.addEventListener('close', () => button.setAttribute('aria-expanded', 'false'));
/* Klick auf den abgedunkelten Rest, auf «Schliessen» oder auf einen Link schliesst. */
menu.addEventListener('click', (e) => { if (e.target === menu || e.target.closest('a, .menu-close')) menu.close(); });

document.querySelector('.bar-in')?.prepend(button);
document.body.append(menu);
