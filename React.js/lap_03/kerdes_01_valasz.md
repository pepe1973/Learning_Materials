# Mi a `JSX`?

A **JSX (JavaScript XML)** a Reactben használt **szintaxis-kiterjesztés**, amely lehetővé teszi, hogy JavaScript kódban **HTML-hez hasonló elemeket írjunk**.

Például:

```jsx
function App() {
    return (
        <div>
            <h1>Hello React!</h1>
            <p>Ez egy React alkalmazás.</p>
        </div>
    );
}
```

A JSX tehát lehetővé teszi, hogy a **JavaScript logikát és a felhasználói felület leírását egymáshoz közel** helyezzük.

---

## JSX nélkül

A React felülete JavaScript segítségével JSX nélkül is létrehozható:

```javascript
const element = React.createElement('h1', null, 'Hello React!');
```

Ez működőképes, de összetettebb felületeknél nehezebben olvasható.

JSX-szel:

```jsx
const element = <h1>Hello React!</h1>;
```

Ez sokkal áttekinthetőbb.

---

# A JSX nem HTML

Ez nagyon fontos.

A JSX **nem HTML**, hanem egy JavaScripthez tartozó szintaxis.

Például:

```jsx
<button className="btn">Mentés</button>
```

Itt a `class` helyett:

```jsx
className;
```

szerepel.

Ennek oka, hogy a JSX JavaScript-környezetben működik.

---

# JavaScript beágyazása JSX-be

A JSX egyik legfontosabb tulajdonsága, hogy JavaScript-kifejezéseket helyezhetünk bele:

```jsx
function App() {
    const name = 'Péter';

    return <h1>Hello, {name}!</h1>;
}
```

Eredmény:

```text
Hello, Péter!
```

A `{}` közötti részben JavaScript-kifejezést használhatunk.

Például:

```jsx
<p>{2 + 3}</p>
```

eredménye:

```text
5
```

---

# Feltételes megjelenítés

A JSX-ben JavaScript segítségével feltételesen is megjeleníthetünk elemeket:

```jsx
function App() {
    const isLoggedIn = true;

    return <div>{isLoggedIn && <p>Be vagy jelentkezve.</p>}</div>;
}
```

Ha `isLoggedIn` értéke `true`, megjelenik a szöveg.

---

# Tömbök megjelenítése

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

A `map()` minden elemhez létrehoz egy `<li>` elemet.

---

# JSX attribútumok

A HTML-hez hasonlóan attribútumokat is használhatunk:

```jsx
<img
    src="/images/book.jpg"
    alt="Könyv"
/>
```

JavaScript értéket is megadhatunk:

```jsx
<img
    src={imageUrl}
    alt={title}
/>
```

Itt:

```jsx
src = { imageUrl };
```

az `imageUrl` változó értékét használja.

---

# JSX → JavaScript

A JSX-et a fejlesztői eszközök (például Vite + React plugin) feldolgozzák.

Például:

```jsx
<h1>Hello React!</h1>
```

nagyjából ilyen React-kóddá alakítható:

```javascript
jsx('h1', {
    children: 'Hello React!',
});
```

A pontos átalakítás a használt JSX-transzformációtól függ, de a lényeg:

```text
JSX
 ↓
JSX transzformáció
 ↓
JavaScript
 ↓
Böngésző
```

Ezért a böngésző önmagában **nem azért érti a JSX-et, mert a JSX a JavaScript része lenne**. A JSX-et először a fejlesztési/build folyamat során JavaScriptre alakítjuk.

---

# JSX és komponensek

A JSX különösen jól illeszkedik a React komponensalapú működéséhez.

Például:

```jsx
function Header() {
    return <header>Webáruház</header>;
}

function App() {
    return (
        <>
            <Header />
            <main>
                <h1>Termékek</h1>
            </main>
        </>
    );
}
```

Itt:

```jsx
<Header />
```

nem HTML elem, hanem egy **React komponens**.

---

# JSX legfontosabb szabályai

### 1. Egy gyökérelem kell

Ez hibás:

```jsx
return (
    <h1>Cím</h1>
    <p>Szöveg</p>
);
```

Használhatunk például egy `div`-et:

```jsx
return (
    <div>
        <h1>Cím</h1>
        <p>Szöveg</p>
    </div>
);
```

vagy Fragmentet:

```jsx
return (
    <>
        <h1>Cím</h1>
        <p>Szöveg</p>
    </>
);
```

### 2. A legtöbb HTML-elemnek megfelelően le kell záródnia

```jsx
<img src="book.jpg" />
```

nem:

```jsx
<img src="book.jpg">
```

### 3. JavaScript-kifejezés `{}` között használható

```jsx
<h1>{title}</h1>
```

### 4. JavaScript-komponenseket nagybetűvel írunk

```jsx
<BookCard />
```

míg a HTML-elemeket kisbetűvel:

```jsx
<div />
```

---

## JSX lényege

A JSX segítségével a Reactben **deklaratívan írhatjuk le a felhasználói felületet JavaScript környezetben**.

A kapcsolat:

```text
JavaScript
    │
    ├── programlogika
    │
    └── JSX
          │
          ▼
      React UI
          │
          ▼
      Virtual DOM
          │
          ▼
       Valódi DOM
```

### Röviden

> **A JSX a JavaScript szintaxisának Reactben használt kiterjesztése, amely HTML-hez hasonló szintaxissal teszi lehetővé a felhasználói felület deklaratív leírását.**

A JSX **nem külön programozási nyelv és nem HTML**; a fejlesztési/build folyamat során JavaScriptre transzformálódik.
