import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import 'katex/dist/katex.min.css';
import './styles.css';
import './roles.css';
import './theme.css';
import './gallery.css';
import '../../assets/css/menu.css';
import '../../assets/js/menu.js';
import { App } from './App';
import { DetailProvider, LangProvider } from './i18n';

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <LangProvider>
      <DetailProvider>
        <App />
      </DetailProvider>
    </LangProvider>
  </StrictMode>,
);
