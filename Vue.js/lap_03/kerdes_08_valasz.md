# Mit értünk `komponens` alatt?

A **komponens** a Reactben egy **önálló, újrafelhasználható felületi építőelem**, amely meghatározza, hogy egy adott felületrész **hogyan nézzen ki és hogyan működjön**.

Egyszerűen:

> **A komponens egy JavaScript-függvény, amely JSX-et ad vissza.**

Például:

```jsx
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

Itt a `Welcome` egy React komponens.

---

## 1. A komponens felépítése

Egy egyszerű komponens:

```jsx
function Button() {
    return <button>Mentés</button>;
}
```

A folyamat:

```text
Button komponens
       │
       ▼
JavaScript függvény
       │
       ▼
JSX
       │
       ▼
<button>Mentés</button>
       │
       ▼
Felhasználói felület
```

---

## 2. Komponensek egymásba építése

A React alkalmazás általában sok kisebb komponensből épül fel.

Például egy könyvesbolt:

```text
App
│
├── Header
│   └── Logo
│
├── Navigation
│
├── BookList
│   ├── BookCard
│   ├── BookCard
│   └── BookCard
│
└── Footer
```

Az `App` lehet a legfelső szintű komponens:

```jsx
function App() {
    return (
        <>
            <Header />
            <BookList />
            <Footer />
        </>
    );
}
```

---

## 3. A komponens újrafelhasználható

Például létrehozunk egy `BookCard` komponenst:

```jsx
function BookCard() {
    return (
        <article>
            <h2>JavaScript</h2>
            <p>5990 Ft</p>
        </article>
    );
}
```

Ezt többször is felhasználhatjuk:

```jsx
function BookList() {
    return (
        <div>
            <BookCard />
            <BookCard />
            <BookCard />
        </div>
    );
}
```

Így nem kell háromszor megírnunk ugyanazt a JSX-kódot.

---

# 4. A komponens adatokat is kaphat

A komponensnek adatokat **props** segítségével adhatunk át.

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

Használata:

```jsx
<BookCard
    title="JavaScript"
    price={5990}
/>

<BookCard
    title="React"
    price={6990}
/>
```

Így ugyanazt a komponenst különböző adatokkal használhatjuk.

---

# 5. A komponens saját állapottal is rendelkezhet

A komponens nemcsak megjeleníthet valamit, hanem **állapotot is kezelhet**.

Például egy számláló:

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    return (
        <div>
            <p>Érték: {count}</p>

            <button onClick={() => setCount(count + 1)}>+</button>
        </div>
    );
}
```

A `Counter` komponens tehát:

- megjelenít egy értéket,
- tárolja az értéket,
- reagál a felhasználó kattintására,
- frissíti az értéket.

---

# 6. A komponens lehet önálló funkcionális egység

Egy jól megtervezett komponens általában egy jól meghatározható feladatra koncentrál.

Például:

```text
Header
    → fejléc

Navigation
    → navigáció

BookList
    → könyvek listája

BookCard
    → egy könyv megjelenítése

LoginForm
    → bejelentkezési űrlap

Footer
    → lábléc
```

Ez a **komponensalapú fejlesztés** egyik alapelve.

---

# 7. Komponens és HTML elem nem ugyanaz

Fontos különbség:

```jsx
<div>
```

egy HTML elem.

Ezzel szemben:

```jsx
<BookCard />
```

egy React komponens.

A saját komponenseket általában **nagy kezdőbetűvel** írjuk:

```jsx
<Header />
<BookList />
<BookCard />
```

A HTML elemeket kisbetűvel:

```jsx
<div />
<p />
<button />
```

---

# 8. A komponens lehet egyszerű vagy összetett

Egyszerű:

```jsx
function Logo() {
    return <h1>Könyvesbolt</h1>;
}
```

Összetettebb:

```jsx
function BookPage() {
    return (
        <>
            <Header />
            <Navigation />
            <BookDetails />
            <Reviews />
            <Footer />
        </>
    );
}
```

Az összetett komponens további komponenseket használ.

---

## Összefoglalás

A React komponens:

- **önálló felületi egység**,
- **újrafelhasználható**,
- általában **JavaScript-függvény**,
- **JSX-et ad vissza**,
- kaphat **propsokat**,
- kezelhet **saját állapotot**,
- reagálhat **eseményekre**,
- további komponenseket is tartalmazhat.

A React alkalmazás ezért felfogható egy **komponensfaként**:

```text
                 App
                  │
        ┌─────────┼─────────┐
        ▼         ▼         ▼
     Header    Main       Footer
                 │
          ┌──────┴──────┐
          ▼             ▼
      BookList       Sidebar
          │
     ┌────┼────┐
     ▼    ▼    ▼
   Book  Book  Book
```

> **A komponens tehát a React alkalmazás egyik alapvető építőeleme: egy önálló, újrafelhasználható felületi és működési egység.**
