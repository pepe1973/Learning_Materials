# Hogyan kell létrehozni egy `React projektet`?

Egy új React projekt létrehozására ma egyszerű megoldás a **Vite** használata. A folyamat lényegében: **Node.js → Vite projekt → React → függőségek telepítése → fejlesztői szerver**.

## 1. Ellenőrizzük a Node.js telepítését

Terminálban:

```bash
node -v
```

és:

```bash
npm -v
```

Mindkettőnek verziószámot kell kiírnia.

---

## 2. Projekt létrehozása

Például hozzunk létre egy `react-app` nevű projektet:

```bash
npm create vite@latest react-app -- --template react
```

Ez létrehoz egy:

```text
react-app/
```

nevű mappát.

A `--template react` azt jelenti, hogy **React + JavaScript** projektet szeretnénk.

TypeScript esetén:

```bash
npm create vite@latest react-app -- --template react-ts
```

---

## 3. Lépjünk be a projekt könyvtárába

```bash
cd react-app
```

---

## 4. Függőségek telepítése

```bash
npm install
```

Ennek hatására létrejön a:

```text
node_modules/
```

mappa.

Az npm a `package.json` alapján telepíti a projekt függőségeit.

---

## 5. Fejlesztői szerver indítása

```bash
npm run dev
```

A terminálban valami hasonlót kapunk:

```text
Local: http://localhost:5173/
```

A címet megnyitva a böngészőben láthatjuk az alkalmazást.

---

# 6. A létrejött projekt felépítése

Egy friss React + Vite projekt például:

```text
react-app/
│
├── node_modules/
│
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

A legfontosabbak:

| Fájl/mappa       | Feladata                             |
| ---------------- | ------------------------------------ |
| `src/`           | Az alkalmazás forráskódja            |
| `App.jsx`        | Az alkalmazás fő komponense          |
| `main.jsx`       | A React alkalmazás belépési pontja   |
| `index.html`     | A kiinduló HTML dokumentum           |
| `public/`        | Közvetlenül elérhető statikus fájlok |
| `package.json`   | Projekt és függőségek leírása        |
| `node_modules/`  | Telepített csomagok                  |
| `vite.config.js` | Vite konfigurációja                  |

---

# 7. Mi történik a háttérben?

A folyamat:

```text
npm create vite@latest
          │
          ▼
   Projekt létrehozása
          │
          ▼
     React sablon
          │
          ▼
      npm install
          │
          ▼
   React + React DOM
          │
          ▼
      npm run dev
          │
          ▼
    Vite fejlesztői szerver
          │
          ▼
        Böngésző
```

---

# 8. A React belépési pontja

A `main.jsx` tipikusan így néz ki:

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

Az `index.html` tartalmazza a React számára a kiindulási pontot:

```html
<div id="root"></div>
```

A kapcsolat tehát:

```text
index.html
    │
    └── <div id="root">
              │
              ▼
          main.jsx
              │
              ▼
            App
              │
              ▼
        React komponensek
```

---

# 9. Az első saját komponens

Az `App.jsx` tartalmát például lecserélhetjük erre:

```jsx
function App() {
    return (
        <div>
            <h1>Az első React alkalmazásom</h1>
            <p>Hello React!</p>
        </div>
    );
}

export default App;
```

A böngészőben ezután:

```text
Az első React alkalmazásom

Hello React!
```

jelenik meg.

---

## A teljes folyamat röviden

Ha már telepítve van a Node.js, akkor gyakorlatilag ezt a **négy parancsot** kell megjegyezni:

```bash
npm create vite@latest react-app -- --template react
cd react-app
npm install
npm run dev
```

**Fontos:** a Vite és a React két külön dolog. A **React** a felhasználói felület komponensalapú felépítését biztosítja, míg a **Vite** a projekt fejlesztését, futtatását és buildelését segítő eszköz.
