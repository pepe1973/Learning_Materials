# Mit értünk `JSX elemek visszaadása` alatt?

Reactben egy komponensnek meg kell határoznia, **milyen felhasználói felületet szeretne megjeleníteni**. Ezt általában a JavaScript `return` utasításával tesszük meg.

Például:

```jsx
function App() {
    return <h1>Hello React!</h1>;
}
```

Itt a:

```jsx
return <h1>Hello React!</h1>;
```

azt jelenti, hogy az `App` komponens **visszaad egy JSX elemet**.

---

## 1. Mi történik a `return` során?

Egy React komponens egyszerűen felfogható úgy, mint egy JavaScript-függvény:

```text
Komponens
   │
   ▼
JavaScript függvény
   │
   ▼
JSX visszaadása
   │
   ▼
React
   │
   ▼
Felhasználói felület
```

Például:

```jsx
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

A `Welcome` komponens meghívásakor a React megkapja a visszaadott JSX-et, és annak megfelelően építi fel a felhasználói felületet.

---

# 2. Több JSX elem visszaadása

Nem adhatunk vissza egymás mellett több, egymástól független gyökérelemet:

```jsx
// Hibás
function App() {
    return (
        <h1>Cím</h1>
        <p>Szöveg</p>
    );
}
```

A JSX-elemeket egy közös gyökérelembe kell helyezni.

Például:

```jsx
function App() {
    return (
        <div>
            <h1>Cím</h1>
            <p>Szöveg</p>
        </div>
    );
}
```

---

# 3. Fragment használata

Nem feltétlenül kell plusz `<div>` elemet létrehoznunk.

Használhatunk **Fragmentet**:

```jsx
function App() {
    return (
        <>
            <h1>Cím</h1>
            <p>Szöveg</p>
        </>
    );
}
```

A:

```jsx
<>...</>
```

egy rövid szintaxis a React Fragment számára.

---

# 4. JavaScript érték visszaadása JSX-ben

A JSX-ben JavaScript-kifejezéseket is használhatunk:

```jsx
function App() {
    const name = 'Péter';

    return <h1>Hello, {name}!</h1>;
}
```

A React számára a visszaadott JSX tulajdonképpen leírja:

> „Ezt a felületet szeretném látni ebben az állapotban.”

Ezért mondjuk, hogy a React **deklaratív**.

---

# 5. Komponens visszaadása

Egy komponens egy másik komponenst is felhasználhat:

```jsx
function Header() {
    return <header>Webáruház</header>;
}

function App() {
    return (
        <div>
            <Header />
            <h1>Könyvek</h1>
        </div>
    );
}
```

Itt az `App` JSX-e tartalmazza a:

```jsx
<Header />
```

komponenst.

---

# 6. Feltételes JSX visszaadása

A visszaadott JSX dinamikus is lehet:

```jsx
function App() {
    const isLoggedIn = true;

    return (
        <div>{isLoggedIn ? <h1>Üdvözöllek!</h1> : <h1>Jelentkezz be!</h1>}</div>
    );
}
```

A `isLoggedIn` értékétől függően más JSX jelenik meg.

---

# 7. Tömbből létrehozott JSX

Például:

```jsx
function BookList() {
    const books = ['JavaScript', 'React', 'Node.js'];

    return (
        <ul>
            {books.map((book) => (
                <li key={book}>{book}</li>
            ))}
        </ul>
    );
}
```

Itt a `map()` egy JSX elemekből álló listát állít elő.

---

# 8. Mit jelent valójában a „visszaadás”?

Fontos, hogy a JSX `return`-je **nem azt jelenti, hogy a komponens közvetlenül HTML-t küld vissza a böngészőnek**.

Egyszerűsített folyamat:

```text
function App()
      │
      ▼
return JSX
      │
      ▼
React feldolgozza
      │
      ▼
UI-reprezentáció
      │
      ▼
DOM frissítése
      │
      ▼
Böngésző
```

Tehát:

```jsx
return <h1>Hello!</h1>;
```

nem egy HTML-fájl visszaadását jelenti, hanem **a komponens által kívánt felhasználói felület deklarálását**.

---

## Röviden

> **JSX elemek visszaadása azt jelenti, hogy egy React komponens a `return` segítségével leírja, milyen felhasználói felületet kell a Reactnek megjelenítenie.**

A legegyszerűbb példa:

```jsx
function App() {
    return <h1>Hello React!</h1>;
}
```

A `return` tehát a **React komponens és a felhasználói felület közötti egyik legfontosabb kapcsolat**.
