import { Component, Suspense, useEffect, useState, type ReactNode } from 'react';
import { createPortal } from 'react-dom';
import { MD } from './components/Tex';
import { ITEMS, SUBJECTS, itemsOf, type Item, type Subject } from './registry';
import { Rich, plain } from './Rich';

const useRoute = () => {
  const read = () => window.location.hash.replace(/^#\/?/, '').split('/').filter(Boolean);
  const [r, set] = useState(read);
  useEffect(() => {
    const on = () => { set(read()); window.scrollTo(0, 0); };
    window.addEventListener('hashchange', on);
    return () => window.removeEventListener('hashchange', on);
  }, []);
  return r;
};

const isSubject = (s?: string): s is Subject => !!s && Object.prototype.hasOwnProperty.call(SUBJECTS, s);
const href = (i: Item) => `#/${i.subject}/${i.id}`;
const thumb = (i: Item) => `thumbs/${i.id}.webp`;
const KIND = { schritt: 'Schritt für Schritt', interaktiv: 'Zum Ausprobieren' } as const;
const count = (n: number) => `${n} ${n === 1 ? 'Animation' : 'Animationen'}`;

/** Ein Fehler in einer Figur darf nicht die ganze Seite leeren. */
class Guard extends Component<{ children: ReactNode }, { error: boolean }> {
  state = { error: false };
  static getDerivedStateFromError() { return { error: true }; }
  render() { return this.state.error ? <p className="g-error">Diese Figur konnte nicht geladen werden. Bitte die Seite neu laden.</p> : this.props.children; }
}

function Bar({ crumbs, pager }: { crumbs?: ReactNode; pager?: ReactNode }) {
  return <>
    {createPortal(crumbs ?? null, document.getElementById('crumbs')!)}
    {createPortal(pager ?? null, document.getElementById('pager')!)}
  </>;
}

/** Vorschaubild; fehlt es, bleibt eine leere Fläche. */
function Thumb({ item }: { item: Item }) {
  return <span className="g-thumb"><img src={thumb(item)} alt="" loading="lazy" width={640} height={400} onError={(e) => { e.currentTarget.style.visibility = 'hidden'; }} /></span>;
}

function Home() {
  return (
    <main className="g">
      <Bar crumbs={<><span className="sl">/</span><span className="here">Animationen</span></>} />
      <header className="g-head">
        <h1>Animationen</h1>
        <p className="g-lead">Figuren zum Zuschauen und Ausprobieren, geordnet wie die Kapitel in den Skripten.</p>
      </header>
      <ul className="g-subjects">
        {(Object.keys(SUBJECTS) as Subject[]).map((s) => {
          const list = itemsOf(s);
          const face = list.find((i) => i.id === (s === 'mechanik' ? 'm-planeten' : 'a-taylor')) ?? list[0];
          return (
            <li key={s}>
              <a href={`#/${s}`}>
                {face && <Thumb item={face} />}
                <span className="g-subject-t">{SUBJECTS[s].name}</span>
                <span className="g-meta">{count(list.length)}</span>
              </a>
            </li>
          );
        })}
      </ul>
    </main>
  );
}

function SubjectIndex({ s }: { s: Subject }) {
  const info = SUBJECTS[s], list = itemsOf(s);
  const chapters = info.chapters.map((title, k) => ({ nr: k + 1, title, items: list.filter((i) => i.chapter === k + 1) })).filter((c) => c.items.length);
  const jump = (nr: number) => document.getElementById(`k${nr}`)?.scrollIntoView({ block: 'start', behavior: 'smooth' });
  return (
    <main className="g">
      <Bar crumbs={<><span className="sl">/</span><a href="#/">Animationen</a><span className="sl">/</span><span className="here">{info.name}</span></>} />
      <header className="g-head g-head-rule">
        <h1>{info.name}</h1>
        <p className="g-meta">{count(list.length)} · <a href={info.pdf} download>Skript als PDF</a></p>
      </header>
      {info.note && <p className="g-meta g-note">{info.note}</p>}
      <nav className="g-jump" aria-label={`${info.unit} wählen`}>
        {chapters.map((c) => <button key={c.nr} type="button" onClick={() => jump(c.nr)}><span className="n">{c.nr}</span>{c.title}</button>)}
      </nav>
      {chapters.map((c) => (
        <section key={c.nr} id={`k${c.nr}`} className="g-chapter">
          <h2><span className="g-meta">{info.unit} {c.nr}</span>{c.title}</h2>
          <ul className="g-plates">
            {c.items.map((i) => (
              <li key={i.id}>
                <a href={href(i)}>
                  <Thumb item={i} />
                  <span className="g-plate-t"><Rich text={i.title} /></span>
                  <span className="g-meta">{KIND[i.kind]}</span>
                </a>
              </li>
            ))}
          </ul>
        </section>
      ))}
    </main>
  );
}

function ItemPage({ item }: { item: Item }) {
  const info = SUBJECTS[item.subject], list = itemsOf(item.subject), k = list.indexOf(item);
  const prev = list[k - 1], next = list[k + 1];
  useEffect(() => {
    const on = (e: KeyboardEvent) => {
      if (e.altKey || e.ctrlKey || e.metaKey || e.shiftKey || (e.target as HTMLElement).closest('input, button, select, textarea, [tabindex]')) return;
      const to = e.key === 'ArrowRight' ? next : e.key === 'ArrowLeft' ? prev : undefined;
      if (to) window.location.hash = href(to);
    };
    window.addEventListener('keydown', on);
    return () => window.removeEventListener('keydown', on);
  }, [prev, next]);
  return (
    <main className="g g-item">
      <Bar
        crumbs={<><span className="sl">/</span><a href={`#/${item.subject}`}>{info.name}</a><span className="sl sl-t">/</span><span className="here here-t"><Rich text={item.title} /></span></>}
        pager={<>{prev && <a href={href(prev)} aria-label={`Zurück: ${plain(prev.title)}`}>‹ zurück</a>}<span className="g-pos">{k + 1} / {list.length}</span>{next && <a href={href(next)} aria-label={`Weiter: ${plain(next.title)}`}>weiter ›</a>}</>}
      />
      <header className="g-head">
        <p className="g-meta">{info.unit} {item.chapter} · {info.chapters[item.chapter - 1]}</p>
        <h1><Rich text={item.title} /></h1>
        <p className="g-lead"><Rich text={item.lead} /></p>
      </header>
      <div className="g-figure lesson-wrap">
        <div className="lesson">
          <Guard key={item.id}>
            <Suspense fallback={<p className="g-meta">Figur wird geladen …</p>}><item.Figure /></Suspense>
          </Guard>
        </div>
      </div>
      {(item.look?.length || item.formula) && (
        <div className="g-notes">
          {item.look?.length ? <div><h2>Darauf achten</h2><ul>{item.look.map((t) => <li key={t}><Rich text={t} /></li>)}</ul></div> : null}
          {item.formula ? <div><h2>Die Formel dazu</h2><MD>{item.formula}</MD></div> : null}
        </div>
      )}
      <nav className="g-next" aria-label="Weitere Animationen">
        {prev ? <a href={href(prev)}><span className="g-meta">Zurück</span><span className="g-plate-t"><Rich text={prev.title} /></span></a> : <span />}
        {next ? <a className="r" href={href(next)}><span className="g-meta">Weiter</span><span className="g-plate-t"><Rich text={next.title} /></span></a> : <span />}
      </nav>
    </main>
  );
}

export function App() {
  const [s, id] = useRoute();
  const subject = isSubject(s) ? s : null;
  const item = subject && id ? ITEMS.find((i) => i.id === id && i.subject === subject) : undefined;
  useEffect(() => {
    if (subject === 'analysis') document.documentElement.dataset.subject = 'ana'; else delete document.documentElement.dataset.subject;
    document.title = `${item ? plain(item.title) : subject ? SUBJECTS[subject].name : 'Animationen'} · Lernstoff DMAVT`;
  }, [subject, item]);
  if (item) return <ItemPage key={item.id} item={item} />;
  return subject ? <SubjectIndex key={subject} s={subject} /> : <Home />;
}
