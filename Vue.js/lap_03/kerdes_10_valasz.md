# Hogyan tudunk `komponenseket egymásba ágyazni`?

Reactben a komponenseket úgy tudjuk **egymásba ágyazni**, hogy egy komponens JSX kódjában egy másik komponenst használunk.

Ez a React **komponensalapú felépítésének** egyik legfontosabb eleme.

---

## 1. Egyszerű komponens beágyazása

Készítsünk egy `Header` komponenst:

```jsx
function Header() {
    return (
        <header>
            <h1>Könyvesbolt</h1>
        </header>
    );
}
```

Majd használjuk az `App` komponensben:

```jsx
function App() {
    return (
        <div>
            <Header />

            <main>
                <h2>Könyvek</h2>
            </main>
        </div>
    );
}
```

A:

```jsx
<Header />
```

az `App` komponens JSX-ébe beágyazott komponens.

---

# 2. Több komponens egymásba ágyazása

Egy alkalmazás több komponensből épülhet fel:

```jsx
function Header() {
    return <header>Fejléc</header>;
}

function Navigation() {
    return <nav>Navigáció</nav>;
}

function Footer() {
    return <footer>Lábléc</footer>;
}

function App() {
    return (
        <>
            <Header />
            <Navigation />

            <main>
                <h1>Könyvek</h1>
            </main>

            <Footer />
        </>
    );
}
```

A komponensstruktúra:

```text
App
│
├── Header
├── Navigation
└── Footer
```

---

# 3. Többszintű beágyazás

A komponensek nemcsak az `App` komponensbe ágyazhatók.

Például:

```text
App
│
├── Header
│   └── Logo
│
├── Main
│   └── BookList
│       ├── BookCard
│       ├── BookCard
│       └── BookCard
│
└── Footer
```

A kód:

```jsx
function Logo() {
    return <h1>Könyvesbolt</h1>;
}

function Header() {
    return (
        <header>
            <Logo />
        </header>
    );
}

function BookCard() {
    return (
        <article>
            <h2>JavaScript</h2>
        </article>
    );
}

function BookList() {
    return (
        <section>
            <BookCard />
            <BookCard />
            <BookCard />
        </section>
    );
}

function App() {
    return (
        <>
            <Header />

            <main>
                <BookList />
            </main>
        </>
    );
}
```

Itt tehát:

```text
App
 │
 ├── Header
 │     └── Logo
 │
 └── BookList
       ├── BookCard
       ├── BookCard
       └── BookCard
```

---

# 4. Adatok átadása a beágyazott komponensnek

A szülőkomponens **props** segítségével adatokat adhat át a gyermekkomponensnek.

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

A `BookList` komponens:

```jsx
function BookList() {
    return (
        <section>
            <BookCard
                title="JavaScript"
                price={5990}
            />

            <BookCard
                title="React"
                price={6990}
            />
        </section>
    );
}
```

Az adatfolyam:

```text
BookList
   │
   │ props
   ▼
BookCard
```

---

# 5. Tömbből több komponens létrehozása

Gyakran nem kézzel írjuk ki a komponenseket, hanem egy tömbből generáljuk őket:

```jsx
function BookList() {
    const books = [
        { id: 1, title: 'JavaScript', price: 5990 },
        { id: 2, title: 'React', price: 6990 },
        { id: 3, title: 'Node.js', price: 6490 },
    ];

    return (
        <section>
            {books.map((book) => (
                <BookCard
                    key={book.id}
                    title={book.title}
                    price={book.price}
                />
            ))}
        </section>
    );
}
```

Itt minden könyvhöz létrejön egy `BookCard`.

---

# 6. Gyermekkomponens tartalmának átadása

A komponensnek nemcsak attribútumként adhatunk át adatot, hanem **gyermektartalmat** is.

Például:

```jsx
function Card({ children }) {
    return <div className="card">{children}</div>;
}
```

Használata:

```jsx
<Card>
    <h2>JavaScript</h2>
    <p>Programozási nyelv.</p>
</Card>
```

A `children` tartalmazza:

```jsx
<h2>JavaScript</h2>
<p>Programozási nyelv.</p>
```

Ez különösen hasznos általános célú komponenseknél.

---

# 7. Importálás külön fájlokból

A valós projektekben a komponenseket általában külön fájlokban tároljuk.

Például:

```text
src/
├── App.jsx
└── components/
    ├── Header.jsx
    └── Footer.jsx
```

### `Header.jsx`

```jsx
function Header() {
    return <header>Könyvesbolt</header>;
}

export default Header;
```

### `App.jsx`

```jsx
import Header from './components/Header';

function App() {
    return (
        <div>
            <Header />
            <main>
                <h1>Könyvek</h1>
            </main>
        </div>
    );
}

export default App;
```

A komponensek így **modulárisan** építhetők egymásra.

---

# 8. Szülő- és gyermekkomponens

A beágyazás miatt használjuk a **szülőkomponens** és **gyermekkomponens** fogalmakat.

Például:

```jsx
function App() {
    return <Header />;
}
```

Ebben az esetben:

```text
App
 │
 │ tartalmazza
 ▼
Header
```

Az `App` a **szülőkomponens**, a `Header` pedig a **gyermekkomponens**.

---

# 9. Fontos: az adatfolyam alapértelmezés szerint egyirányú

Ha a szülő átad egy adatot:

```jsx
<BookCard title="React" />
```

akkor az adat:

```text
Szülő
  │
  │ props
  ▼
Gyermek
```

irányban halad.

Ez összhangban van a React **egyirányú adatfolyam** elvével.

Ha a gyermeknek módosítania kell a szülő állapotát, akkor általában egy függvényt adunk át neki propként:

```jsx
function App() {
    function handleClick() {
        console.log('Kattintás');
    }

    return <Button onClick={handleClick} />;
}
```

A gyermek:

```jsx
function Button({ onClick }) {
    return <button onClick={onClick}>Kattints!</button>;
}
```

---

# Összefoglalva

A komponensek egymásba ágyazása egyszerűen:

```jsx
function Header() {
    return <header>Fejléc</header>;
}

function App() {
    return (
        <div>
            <Header />
        </div>
    );
}
```

Nagyobb alkalmazásnál:

```text
                 App
                  │
        ┌─────────┼─────────┐
        ▼         ▼         ▼
     Header      Main      Footer
        │         │
        ▼         ▼
      Logo    BookList
                  │
             ┌────┼────┐
             ▼    ▼    ▼
           Book  Book  Book
```

> **A komponensek egymásba ágyazása azt jelenti, hogy egy komponens JSX-ébe más komponenseket helyezünk. Így kisebb, újrafelhasználható komponensekből építhetünk fel összetett React alkalmazásokat.**
