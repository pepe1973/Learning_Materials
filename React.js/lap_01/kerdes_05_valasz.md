# Hogyan épül fel egy `React alkalmazás`?

Egy React alkalmazás alapvetően **komponensekből felépített frontend alkalmazás**. A komponensek hierarchiát alkotnak, az alkalmazás pedig általában egy **belépési pontból** indul, amely létrehozza a React alkalmazás gyökerét.

Egy egyszerű React alkalmazás felépítése:

```text
React alkalmazás
│
├── public/
│
├── src/
│   ├── main.jsx
│   ├── App.jsx
│   ├── components/
│   ├── pages/
│   ├── assets/
│   └── styles/
│
├── package.json
├── package-lock.json
└── index.html
```

Nézzük meg ezeket.

---

## 1. `index.html`

A böngésző elsőként általában az `index.html` dokumentumot kapja meg.

Egy leegyszerűsített változata:

```html
<!DOCTYPE html>
<html lang="hu">
    <head>
        <meta charset="UTF-8" />
        <title>React alkalmazás</title>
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

A legfontosabb elem:

```html
<div id="root"></div>
```

Ez lesz az a DOM-elem, amelybe a React alkalmazás „beilleszkedik”.

---

# 2. `main.jsx`

Ez az alkalmazás egyik legfontosabb fájlja: **innen indul el a React alkalmazás**.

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

A folyamat:

```text
index.html
    │
    ▼
<div id="root">
    │
    ▼
main.jsx
    │
    ▼
React
    │
    ▼
<App />
```

---

# 3. `App.jsx`

Az `App` általában az alkalmazás **legfelső szintű komponense**.

Például:

```jsx
function App() {
    return (
        <>
            <h1>Könyvesbolt</h1>
            <p>Üdvözöljük a könyvesboltban!</p>
        </>
    );
}

export default App;
```

Az `App` azonban általában nem tartalmazza az egész alkalmazás összes kódját.

A nagyobb alkalmazást további komponensekre bontjuk.

---

# 4. Komponensek

Például:

```text
src/
│
├── App.jsx
│
└── components/
    ├── Header.jsx
    ├── Navigation.jsx
    ├── BookCard.jsx
    ├── BookList.jsx
    └── Footer.jsx
```

Az `App.jsx` ezekből építheti fel az oldalt:

```jsx
import Header from './components/Header';
import BookList from './components/BookList';
import Footer from './components/Footer';

function App() {
    return (
        <>
            <Header />
            <BookList />
            <Footer />
        </>
    );
}

export default App;
```

Így kialakul a **komponensfa**:

```text
App
│
├── Header
│
├── BookList
│   ├── BookCard
│   ├── BookCard
│   └── BookCard
│
└── Footer
```

---

# 5. Props

A komponensek adatokat kaphatnak egymástól.

Például:

```jsx
<BookCard
    title="JavaScript"
    price={5990}
/>
```

A komponens:

```jsx
function BookCard({ title, price }) {
    return (
        <article>
            <h2>{title}</h2>
            <p>{price} Ft</p>
        </article>
    );
}
```

A `title` és `price` itt **props**.

```text
Szülő komponens
       │
       │ props
       ▼
Gyermek komponens
```

---

# 6. State

A komponenseknek saját **állapotuk (state)** is lehet.

Például:

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

A state megváltozása új renderelést eredményez.

```text
State
  │
  │ változik
  ▼
React újrarenderelés
  │
  ▼
UI frissítése
```

---

# 7. Oldalak

Egy nagyobb React alkalmazásban az egyes képernyőket gyakran külön komponensekben helyezzük el:

```text
src/
│
├── pages/
│   ├── HomePage.jsx
│   ├── BooksPage.jsx
│   ├── BookDetailsPage.jsx
│   ├── LoginPage.jsx
│   └── CartPage.jsx
```

---

# 8. Routing

Ha SPA-t készítünk, szükségünk lehet kliensoldali routingra.

Például:

```text
/                 → HomePage
/books            → BooksPage
/books/123        → BookDetailsPage
/login            → LoginPage
/cart             → CartPage
```

A routingért React alkalmazásokban gyakran külön routing könyvtár felel.

---

# 9. API-kommunikáció

A React frontend gyakran egy backend API-val kommunikál.

Például:

```text
React
  │
  │ fetch()
  ▼
REST API
  │
  ▼
Express / Django / ASP.NET
  │
  ▼
Adatbázis
```

Például:

```jsx
const response = await fetch('/api/books');
const books = await response.json();
```

A kapott adatokat a React komponensei jeleníthetik meg.

---

# 10. `assets`

A statikus erőforrásokat külön mappában tarthatjuk:

```text
src/
└── assets/
    ├── logo.png
    ├── book.jpg
    └── icons/
```

Ide kerülhetnek például:

- képek,
- ikonok,
- fontok,
- egyéb statikus fájlok.

---

# 11. CSS és stílusok

A React alkalmazásban többféleképpen kezelhetjük a CSS-t.

Például:

```text
src/
├── styles/
│   ├── global.css
│   └── buttons.css
│
└── components/
    └── BookCard/
        ├── BookCard.jsx
        └── BookCard.css
```

Vagy használhatunk például CSS Modulokat, CSS-in-JS megoldásokat vagy utility-first CSS-t.

---

# 12. `package.json`

A projekt konfigurációjának egyik legfontosabb fájlja.

Tartalmazhatja például:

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

A React projekt létrehozására és futtatására ma gyakran valamilyen build eszközt, például **Vite-ot** használunk.

---

# 13. `node_modules`

A projekt telepített függőségei kerülnek ide.

Például:

```text
node_modules/
```

Ezt általában **nem tesszük Git repositoryba**, mert a `package.json` és a lock fájl alapján újra létrehozható.

---

# Egy tipikus React projekt

Egy nagyobb, de még könnyen érthető struktúra például:

```text
my-react-app/
│
├── public/
│
├── src/
│   │
│   ├── assets/
│   │
│   ├── components/
│   │   ├── Header.jsx
│   │   ├── Navigation.jsx
│   │   ├── BookCard.jsx
│   │   └── Footer.jsx
│   │
│   ├── pages/
│   │   ├── HomePage.jsx
│   │   ├── BooksPage.jsx
│   │   └── BookDetailsPage.jsx
│   │
│   ├── hooks/
│   │   └── useBooks.js
│   │
│   ├── services/
│   │   └── bookService.js
│   │
│   ├── styles/
│   │   └── global.css
│   │
│   ├── App.jsx
│   └── main.jsx
│
├── index.html
├── package.json
├── package-lock.json
└── node_modules/
```

Fontos, hogy **ez nem kötelező React-struktúra**. A React nem írja elő, hogy pontosan milyen mappákat használjunk. A struktúra a projekt méretétől és az alkalmazott eszközöktől függ.

---

# Hogyan áll össze az egész?

Egy React alkalmazás működését leegyszerűsítve így képzelhetjük el:

```text
                 index.html
                     │
                     ▼
                 main.jsx
                     │
                     ▼
                   App
                     │
          ┌──────────┼──────────┐
          ▼          ▼          ▼
       Header      Main       Footer
                     │
              ┌──────┴──────┐
              ▼             ▼
          BookList       Sidebar
              │
       ┌──────┼──────┐
       ▼      ▼      ▼
    BookCard BookCard BookCard
```

A komponensek között **props** segítségével adatot adhatunk át, a komponensek saját **state-et** kezelhetnek, az alkalmazás pedig **API-kon keresztül kommunikálhat a backenddel**.

## A legfontosabb lánc

```text
HTML
 ↓
index.html
 ↓
main.jsx
 ↓
React
 ↓
App
 ↓
Komponensek
 ↓
Props + State
 ↓
Render
 ↓
DOM
 ↓
Böngészőben megjelenő felület
```

Vagyis egy React alkalmazás lényegében **egy komponensfába szervezett frontend alkalmazás**, amelynek gyökere az `App`, a belépési pontja pedig tipikusan a `main.jsx`.
