# Milyen részei vannak a `projekt` kezdő struktúrájának?

Ha egy **React + Vite** projektet hozunk létre, akkor egy kezdő projekt struktúrája nagyjából így néz ki:

```text
react-app/
│
├── node_modules/
├── public/
│
├── src/
│   ├── assets/
│   ├── App.css
│   ├── App.jsx
│   ├── index.css
│   └── main.jsx
│
├── .gitignore
├── eslint.config.js
├── index.html
├── package.json
├── package-lock.json
└── vite.config.js
```

Nézzük meg a fontosabb részeket.

---

## 1. `node_modules/`

```text
node_modules/
```

Ide kerülnek a projekt **telepített npm-csomagjai**.

Például:

```text
node_modules/
├── react/
├── react-dom/
├── vite/
└── ...
```

Ezt a mappát általában **nem töltjük fel GitHubra**, mert a `package.json` alapján újra létrehozható.

---

## 2. `public/`

```text
public/
```

Ide kerülhetnek olyan statikus fájlok, amelyeket a Vite változtatás nélkül szolgál ki.

Például:

```text
public/
├── logo.png
├── favicon.ico
└── images/
```

---

# 3. `src/`

Ez a React alkalmazás **legfontosabb könyvtára**.

Ide kerül a fejlesztés során létrehozott JavaScript/JSX és CSS kód nagy része.

```text
src/
│
├── assets/
├── App.css
├── App.jsx
├── index.css
└── main.jsx
```

Egy nagyobb projektben ezt később tovább szervezzük.

---

## 4. `src/main.jsx`

Ez a React alkalmazás **belépési pontja**.

Például:

```jsx
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import App from './App.jsx';

createRoot(document.getElementById('root')).render(
    <StrictMode>
        <App />
    </StrictMode>,
);
```

A feladata, hogy:

1. betöltse a Reactet,
2. betöltse az `App` komponenst,
3. megkeresse a `root` DOM-elemet,
4. elindítsa a React alkalmazást.

---

## 5. `src/App.jsx`

Az alkalmazás **legfelső szintű komponense**.

Kezdetben például:

```jsx
function App() {
    return <h1>Hello React!</h1>;
}

export default App;
```

Később az `App` általában további komponenseket fog össze:

```text
App
│
├── Header
├── Navigation
├── Main
│   ├── ProductList
│   └── ProductCard
└── Footer
```

---

## 6. `src/App.css`

Az `App` komponenshez tartozó CSS szabályok kerülhetnek ide.

Például:

```css
h1 {
    color: blue;
}
```

Nagyobb alkalmazásban ezt természetesen más módon is szervezhetjük.

---

## 7. `src/index.css`

Globális CSS szabályokat tartalmazhat.

Például:

```css
body {
    margin: 0;
    font-family: Arial, sans-serif;
}
```

Az `index.css`-t általában a `main.jsx` tölti be:

```jsx
import './index.css';
```

---

## 8. `src/assets/`

Ide kerülhetnek a forráskódhoz kapcsolódó statikus erőforrások:

```text
src/assets/
├── logo.svg
├── react.svg
└── images/
```

Ezeket a Vite a build folyamat során kezeli.

---

# 9. `index.html`

Ez az alkalmazás **kiinduló HTML-dokumentuma**.

Egyszerűsítve:

```html
<!doctype html>
<html>
    <head>
        <title>React App</title>
    </head>
    <body>
        <div id="root"></div>

        <script
            type="module"
            src="/src/main.jsx"
        ></script>
    </body>
</html>
```

A legfontosabb rész:

```html
<div id="root"></div>
```

Ide kerül a React által létrehozott felhasználói felület.

---

# 10. `package.json`

A projekt egyik legfontosabb konfigurációs fájlja.

Többek között tartalmazza:

- projekt nevét,
- verzióját,
- függőségeket,
- fejlesztési függőségeket,
- npm scripteket.

Például:

```json
{
    "scripts": {
        "dev": "vite",
        "build": "vite",
        "preview": "vite"
    }
}
```

A `dependencies` között megtalálható a React és a React DOM is.

---

# 11. `package-lock.json`

Az npm által létrehozott **lock fájl**.

Rögzíti a telepített függőségek konkrét verzióit és azok függőségi láncát.

Ennek köszönhetően egy másik gépen is sokkal pontosabban reprodukálható ugyanaz a projektkörnyezet.

---

# 12. `vite.config.js`

A **Vite konfigurációs fájlja**.

Ide kerülhetnek a Vite működését befolyásoló beállítások.

Például:

```js
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
    plugins: [react()],
});
```

---

# 13. `.gitignore`

Megadja, hogy mely fájlokat és mappákat ne kövesse a Git.

Például:

```text
node_modules/
dist/
.env
```

---

# 14. `eslint.config.js`

Az **ESLint** konfigurációja.

Az ESLint segítségével JavaScript/JSX kódban kereshetünk:

- hibákat,
- problémás kódmintákat,
- stílusproblémákat.

---

# A struktúra összefoglalva

| Elem                | Feladata                                |
| ------------------- | --------------------------------------- |
| `node_modules/`     | Telepített npm-csomagok                 |
| `public/`           | Statikus, közvetlenül kiszolgált fájlok |
| `src/`              | Az alkalmazás forráskódja               |
| `src/main.jsx`      | React belépési pont                     |
| `src/App.jsx`       | Fő React komponens                      |
| `src/App.css`       | `App` stílusai                          |
| `src/index.css`     | Globális CSS                            |
| `src/assets/`       | Forrásként használt statikus fájlok     |
| `index.html`        | Kiinduló HTML                           |
| `package.json`      | Projekt és függőségek                   |
| `package-lock.json` | Függőségek pontos verziói               |
| `vite.config.js`    | Vite konfiguráció                       |
| `eslint.config.js`  | ESLint konfiguráció                     |
| `.gitignore`        | Gitből kizárt fájlok                    |

## A legfontosabb kapcsolat

A kezdő struktúrában ezt a láncot érdemes megjegyezni:

```text
index.html
    │
    │ <div id="root">
    ▼
main.jsx
    │
    │ render(<App />)
    ▼
App.jsx
    │
    ▼
További komponensek
    │
    ▼
Felhasználói felület
```

Ezután, ahogy az alkalmazás növekszik, a `src` könyvtárat általában tovább bontjuk például **`components/`, `pages/`, `hooks/`, `services/`, `contexts/` és `assets/`** könyvtárakra.
