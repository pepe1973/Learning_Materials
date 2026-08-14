# Mit értünk a `komponens újrafelhasználása` alatt?

A **komponens újrafelhasználása** azt jelenti, hogy egy már elkészített React komponenst **több helyen is felhasználunk anélkül, hogy újra meg kellene írnunk a kódját**.

Ez a komponensalapú fejlesztés egyik legfontosabb előnye.

---

## 1. Egyszerű példa

Készítünk egy `Button` komponenst:

```jsx
function Button({ text }) {
    return <button>{text}</button>;
}
```

Ezután ugyanazt a komponenst több helyen használhatjuk:

```jsx
function App() {
    return (
        <div>
            <Button text="Mentés" />
            <Button text="Törlés" />
            <Button text="Mégse" />
        </div>
    );
}
```

A `Button` kódját csak **egyszer** kellett megírnunk.

```text
Button komponens
       │
       ├──► Mentés
       ├──► Törlés
       └──► Mégse
```

---

# 2. A props teszi igazán újrafelhasználhatóvá

Egy komponens akkor igazán jól újrafelhasználható, ha **propsokon keresztül különböző adatokat tudunk neki átadni**.

Például:

```jsx
function BookCard({ title, author, price }) {
    return (
        <article>
            <h2>{title}</h2>
            <p>{author}</p>
            <p>{price} Ft</p>
        </article>
    );
}
```

Ugyanazt a komponenst használhatjuk különböző könyvekkel:

```jsx
<BookCard
    title="JavaScript"
    author="John Doe"
    price={5990}
/>

<BookCard
    title="React"
    author="Jane Doe"
    price={6990}
/>

<BookCard
    title="Node.js"
    author="John Smith"
    price={6490}
/>
```

A komponens szerkezete ugyanaz, csak az adatok különböznek.

---

# 3. Miért hasznos az újrafelhasználás?

### Kódismétlés csökkentése

Nem kell ugyanazt a HTML/JSX szerkezetet többször megírni.

### Könnyebb karbantartás

Ha módosítjuk a komponenst:

```jsx
function BookCard({ title, price }) {
    return (
        <article className="book-card">
            <h2>{title}</h2>
            <p>{price} Ft</p>
        </article>
    );
}
```

akkor a módosítás **minden használati helyen érvényesül**.

### Egységes megjelenés

Ha minden könyvet `BookCard` jelenít meg, akkor azok szerkezete és működése egységes marad.

---

# 4. Komponensek hierarchiája

Az újrafelhasználás miatt egy alkalmazás sok kisebb komponensből épülhet fel:

```text
App
│
├── Header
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

A `BookCard` ugyanaz a komponens, de három különböző példányban jelenik meg.

---

# 5. Komponens újrafelhasználása különböző oldalakon

Egy `Header` komponenst például több oldalon is használhatunk:

```jsx
function HomePage() {
    return (
        <>
            <Header />
            <h1>Kezdőlap</h1>
        </>
    );
}
```

és:

```jsx
function BooksPage() {
    return (
        <>
            <Header />
            <h1>Könyvek</h1>
        </>
    );
}
```

Itt a `Header` ugyanaz a komponens:

```text
Header
  │
  ├──► HomePage
  │
  └──► BooksPage
```

---

# 6. Általános célú komponens

Jó példa erre egy `Card` komponens:

```jsx
function Card({ children }) {
    return <div className="card">{children}</div>;
}
```

Felhasználhatjuk könyvhöz:

```jsx
<Card>
    <h2>JavaScript</h2>
    <p>5990 Ft</p>
</Card>
```

de akár felhasználóhoz is:

```jsx
<Card>
    <h2>Péter</h2>
    <p>Adminisztrátor</p>
</Card>
```

Tehát a komponens nem feltétlenül egy konkrét tartalomhoz kötődik.

---

# 7. Újrafelhasználás és absztrakció

A komponens létrehozásával egy gyakran használt felületi vagy működési részt **önálló egységbe szervezünk**.

Például:

```text
Ismétlődő kód
     │
     ▼
Komponens létrehozása
     │
     ▼
Props segítségével paraméterezés
     │
     ▼
Többszöri felhasználás
```

---

## Röviden

> **A komponens újrafelhasználása azt jelenti, hogy egy egyszer megírt React komponenst több helyen, akár különböző adatokkal is felhasználunk.**

Például:

```jsx
<BookCard title="JavaScript" price={5990} />
<BookCard title="React" price={6990} />
<BookCard title="Node.js" price={6490} />
```

Mindhárom esetben **ugyanazt a `BookCard` komponenst** használjuk, csak más propsokkal.

Ezáltal a React alkalmazás **modulárisabb, karbantarthatóbb és kevesebb ismétlődő kódot tartalmaz**.
