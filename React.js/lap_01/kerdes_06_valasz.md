# Mit értünk a `React` és a `DOM` kapcsolata alatt?

A **DOM (Document Object Model)** a böngésző által létrehozott objektumfa, amely a betöltött HTML-dokumentumot reprezentálja.

A **React** feladata többek között az, hogy a komponensek és azok állapota alapján meghatározza, **hogyan nézzen ki a felhasználói felület**, majd a szükséges változtatásokat érvényesítse a böngésző DOM-jában.

Egyszerűsítve:

```text
React komponensek
       │
       ▼
   React UI
       │
       ▼
   React renderelés
       │
       ▼
      DOM
       │
       ▼
   Böngésző
```

---

## 1. Mi történik React nélkül?

Hagyományos JavaScript esetén közvetlenül módosíthatjuk a DOM-ot:

```javascript
const title = document.querySelector('#title');

title.textContent = 'Új cím';
title.style.color = 'red';
```

Itt **mi mondjuk meg a böngészőnek**, hogy melyik DOM-elemet és hogyan módosítsa.

Ez egy **imperatív** megközelítés:

> „Keresd meg ezt az elemet, majd módosítsd így.”

---

# 2. Mi történik React esetén?

Reactben inkább azt deklaráljuk, hogy **milyen legyen a felület az aktuális állapot alapján**.

```jsx
function App() {
    return <h1>Hello React!</h1>;
}
```

Ha az állapot megváltozik:

```jsx
const [count, setCount] = useState(0);
```

és:

```jsx
setCount(count + 1);
```

akkor a React újrarendereli a szükséges UI-t.

```text
State változás
      ↓
React új renderelés
      ↓
React meghatározza a szükséges változásokat
      ↓
DOM módosítása
      ↓
Böngésző újrarajzolja a felületet
```

---

# 3. Mi az a Virtual DOM?

A React működésének magyarázatakor gyakran találkozunk a **Virtual DOM** fogalmával.

Egyszerűsítve a React a felhasználói felület egy belső reprezentációjával dolgozik.

Például:

```text
React UI reprezentáció

    App
     │
    h1
     │
   "Hello"
```

Ha megváltozik az állapot:

```text
Régi UI              Új UI

  h1                   h1
   │                    │
 "Hello"             "Hello Péter"
```

A React összeveti a két állapotot, és meghatározza, hogy **milyen tényleges DOM-változtatás szükséges**.

Ezt a folyamatot gyakran **reconciliationnek** nevezzük.

---

# 4. A React nem minden esetben „újraépíti a teljes DOM-ot”

Ez egy fontos félreértés.

Ha például egy számláló értéke:

```text
0 → 1
```

akkor nem szükséges az egész oldal DOM-ját újra létrehozni.

A React a szükséges változtatást alkalmazza:

```text
<h1>0</h1>
       ↓
<h1>1</h1>
```

Vagyis a React célja, hogy a szükséges DOM-műveleteket hatékonyan kezelje.

---

# 5. React és a valódi DOM

Fontos megkülönböztetni:

**React komponens:**

```jsx
function App() {
    return <h1>Hello!</h1>;
}
```

**DOM:**

```html
<h1>Hello!</h1>
```

A JSX/React kód **nem maga a DOM**.

A React a komponensek leírásából létrehozza és kezeli azt a felületet, amely végül a böngésző DOM-jában jelenik meg.

---

# 6. Hol kapcsolódik be a `createRoot()`?

Egy tipikus React alkalmazásban:

```jsx
import { createRoot } from 'react-dom/client';
import App from './App.jsx';

createRoot(document.getElementById('root')).render(<App />);
```

Nézzük meg:

```javascript
document.getElementById('root');
```

Ez **közvetlen DOM-művelet**: megkeresi az `index.html`-ben található:

```html
<div id="root"></div>
```

elemet.

Ezután:

```javascript
createRoot(...)
```

létrehozza a React gyökerét.

Majd:

```javascript
.render(<App />)
```

elindítja az `App` komponens megjelenítését.

---

# 7. A kapcsolat teljes folyamata

```text
index.html
    │
    ▼
<div id="root"></div>
    │
    │ document.getElementById()
    ▼
React Root
    │
    ▼
<App />
    │
    ▼
Komponensfa
    │
    ▼
React renderelés
    │
    ▼
Reconciliation
    │
    ▼
DOM frissítése
    │
    ▼
Böngésző megjelenítése
```

---

# 8. Miért előnyös ez?

React nélkül egy nagy alkalmazásban nekünk kellene sok helyen manuálisan kezelni a DOM-ot:

```javascript
document.querySelector(...)
element.innerHTML = ...
element.classList.add(...)
element.remove(...)
```

Reactben inkább az **állapotot és a kívánt UI-t** írjuk le:

```jsx
function App() {
    const [visible, setVisible] = useState(true);

    return <>{visible && <h1>Hello!</h1>}</>;
}
```

Ha:

```javascript
setVisible(false);
```

akkor a React gondoskodik arról, hogy a megfelelő DOM-változás megtörténjen.

---

## Röviden

> **A React a komponensek és az állapot alapján deklaratívan írja le a felhasználói felületet, majd a szükséges változtatásokat a böngésző DOM-ján érvényesíti.**

A kapcsolat legfontosabb fogalmai:

```text
React
  ↓
komponens
  ↓
JSX
  ↓
renderelés
  ↓
reconciliation
  ↓
DOM
  ↓
böngésző
```

Ezért a React megtanulásakor a **DOM, a renderelés és a React reconciliation működésének megértése** nagyon fontos alapot ad a későbbi `state`, `props`, `useEffect` és komponens-életciklusok megértéséhez.
