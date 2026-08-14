# Mit értünk az `alkalmazás build-elése` alatt?

Az **alkalmazás buildelése** azt a folyamatot jelenti, amikor a fejlesztés során létrehozott **forráskódból egy futtatásra, illetve éles környezetben történő kiszolgálásra alkalmas változatot készítünk**.

React + Vite esetén a buildelést például ez a parancs indítja:

```bash
npm run build
```

---

## Mi történik buildeléskor?

A fejlesztői forráskód:

```text
src/
│
├── main.jsx
├── App.jsx
├── components/
├── styles/
└── assets/
```

átmegy a Vite build folyamatán:

```text
        Forráskód
            │
            ▼
     ┌─────────────┐
     │    Vite     │
     │    build    │
     └─────────────┘
            │
            ▼
       optimalizált
       alkalmazás
            │
            ▼
          dist/
```

A Vite többek között:

- feldolgozza a JavaScript/JSX fájlokat,
- feldolgozza a CSS-t,
- kezeli a modulokat,
- optimalizálja a fájlokat,
- csökkenti (minify) a kód méretét,
- kezeli a statikus erőforrásokat,
- elkészíti a böngésző számára kiszolgálható fájlokat.

---

# A `dist` mappa

A build eredménye általában a:

```text
dist/
```

mappába kerül.

Például:

```text
dist/
├── index.html
├── assets/
│   ├── index-abc123.js
│   ├── index-def456.css
│   └── logo-xyz789.svg
└── ...
```

Ezek már nem elsősorban a fejlesztő számára készülnek, hanem a **böngészőben történő futtatásra és kiszolgálásra**.

---

# Miért van szükség buildelésre?

Fejlesztés közben kényelmesen használjuk például:

```jsx
import App from './App.jsx';
```

és:

```jsx
function App() {
    return <h1>Hello React!</h1>;
}
```

A böngésző számára azonban a projektet célszerű **optimalizált formában** kiszolgálni.

A build folyamat például:

```text
JSX
 ↓
feldolgozás
 ↓
JavaScript
 ↓
optimalizálás
 ↓
minifikálás
 ↓
production fájlok
```

---

# Fejlesztési és production környezet

Érdemes megkülönböztetni a kettőt.

### Fejlesztés

```bash
npm run dev
```

```text
src/
 ↓
Vite fejlesztői szerver
 ↓
Böngésző
```

Itt fontos a gyors fejlesztés és a HMR.

### Production build

```bash
npm run build
```

```text
src/
 ↓
Vite build
 ↓
dist/
 ↓
Webszerver / hosting
 ↓
Felhasználó
```

Itt az optimalizált és hatékony kiszolgálás a cél.

---

# A `build` és a `run` nem ugyanaz

Fontos különbség:

```bash
npm run dev
```

**nem készít production buildet**, hanem fejlesztői szervert indít.

Ezzel szemben:

```bash
npm run build
```

**elkészíti a production buildet**.

A létrehozott buildet például a következő paranccsal előzetesen meg is nézhetjük:

```bash
npm run preview
```

---

# Egyszerű példa

Kiindulás:

```text
react-app/
│
└── src/
    ├── App.jsx
    └── main.jsx
```

Build:

```bash
npm run build
```

Eredmény:

```text
react-app/
│
├── src/
│   ├── App.jsx
│   └── main.jsx
│
└── dist/
    ├── index.html
    └── assets/
        ├── index-....js
        └── index-....css
```

A `src` tehát a **fejlesztői forrás**, a `dist` pedig a **buildelt alkalmazás**.

---

## Röviden

> **A buildelés a forráskód feldolgozásának, összeállításának és optimalizálásának folyamata, amelynek eredményeként a böngésző és az éles környezet számára kiszolgálható alkalmazás készül.**

React + Vite esetén:

```text
src/
  ↓
npm run build
  ↓
Vite
  ↓
optimalizálás
  ↓
dist/
  ↓
Production webszerver
  ↓
Böngésző
```

A következő fontos fogalom ehhez a **production build**, vagyis hogy pontosan miben különbözik a `npm run dev` által létrehozott fejlesztési környezet a `npm run build` eredményétől.
