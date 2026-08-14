# Mi az a `children` prop?

A **`children` prop** egy speciális React prop, amelybe a komponens **nyitó és záró tagja közé helyezett tartalom** kerül.

Egyszerűen:

> **A `children` segítségével egy komponens belsejébe kívülről adhatunk át tartalmat.**

---

## 1. Alapvető példa

Készítsünk egy `Card` komponenst:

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

A `Card` komponensben a `children` értéke:

```jsx
<h2>JavaScript</h2>
<p>Programozási nyelv.</p>
```

Vagyis:

```text
<Card>
    │
    ├── <h2>JavaScript</h2>
    └── <p>Programozási nyelv.</p>
         │
         ▼
      children
```

---

# 2. Miért hasznos?

A `children` segítségével **általános, újrafelhasználható komponenseket** készíthetünk.

Például:

```jsx
function Card({ children }) {
    return <div className="card">{children}</div>;
}
```

Ugyanazt a komponenst többféle tartalommal használhatjuk:

```jsx
<Card>
    <h2>JavaScript</h2>
    <p>Programozási nyelv.</p>
</Card>
```

és:

```jsx
<Card>
    <h2>React</h2>
    <p>Frontend könyvtár.</p>
</Card>
```

és:

```jsx
<Card>
    <h2>Node.js</h2>
    <p>JavaScript futtatókörnyezet.</p>
</Card>
```

A `Card` szerkezete mindig ugyanaz, de a belső tartalom változhat.

---

# 3. `children` nélkül

Megoldhatnánk külön propsokkal is:

```jsx
function Card({ title, text }) {
    return (
        <div className="card">
            <h2>{title}</h2>
            <p>{text}</p>
        </div>
    );
}
```

Használata:

```jsx
<Card
    title="JavaScript"
    text="Programozási nyelv."
/>
```

Ez viszont kevésbé rugalmas, mert előre meg kell határoznunk, hogy milyen tartalom kerülhet a komponensbe.

---

# 4. A `children` lehet egyszerű szöveg is

Nem feltétlenül kell JSX elemet átadni:

```jsx
function Message({ children }) {
    return <p>{children}</p>;
}
```

Használat:

```jsx
<Message>Sikeresen elmentettük az adatokat.</Message>
```

A `children` ebben az esetben egy szöveg.

---

# 5. A `children` lehet egyetlen elem

```jsx
<Card>
    <h2>React</h2>
</Card>
```

Itt:

```text
children → <h2>React</h2>
```

---

# 6. A `children` lehet több elem

```jsx
<Card>
    <h2>React</h2>
    <p>Frontend könyvtár.</p>
    <button>Részletek</button>
</Card>
```

Itt a `children` több JSX elemet tartalmaz.

---

# 7. A `children` lehet komponens is

Ez különösen fontos.

```jsx
function Card({ children }) {
    return <div className="card">{children}</div>;
}
```

Használhatjuk:

```jsx
<Card>
    <BookDetails />
</Card>
```

Ekkor a `BookDetails` komponens kerül a `Card` belsejébe.

A struktúra:

```text
Card
 │
 └── children
       │
       └── BookDetails
```

---

# 8. Több szinten is használható

Például:

```jsx
function Layout({ children }) {
    return (
        <>
            <Header />

            <main>{children}</main>

            <Footer />
        </>
    );
}
```

Használata:

```jsx
<Layout>
    <HomePage />
</Layout>
```

Itt a `HomePage` kerül a `Layout` `children` propjába.

Ez nagyon gyakori például **layoutok** készítésénél.

---

# 9. A `children` valójában egy prop

Fontos megérteni, hogy a `children` nem valami teljesen különleges mechanizmus.

Ez is egy prop.

Amikor ezt írjuk:

```jsx
<Card>
    <h2>React</h2>
</Card>
```

a React a tartalmat a `children` propba helyezi.

Ezért működik:

```jsx
function Card(props) {
    return <div>{props.children}</div>;
}
```

És ezért használhatjuk rövidebben:

```jsx
function Card({ children }) {
    return <div>{children}</div>;
}
```

---

# 10. `children` és normál prop összehasonlítása

Normál prop:

```jsx
<Button text="Mentés" />
```

Komponens:

```jsx
function Button({ text }) {
    return <button>{text}</button>;
}
```

`children` prop:

```jsx
<Button>Mentés</Button>
```

Komponens:

```jsx
function Button({ children }) {
    return <button>{children}</button>;
}
```

Mindkettő működik, de a `children` különösen hasznos, ha **összetett vagy változó tartalmat** szeretnénk átadni.

---

## Egy tipikus példa: `Layout`

A `children` egyik leggyakoribb felhasználása:

```jsx
function Layout({ children }) {
    return (
        <div>
            <Header />

            <main>{children}</main>

            <Footer />
        </div>
    );
}
```

Majd:

```jsx
function App() {
    return (
        <Layout>
            <h1>Könyvek</h1>
            <BookList />
        </Layout>
    );
}
```

A végeredmény logikailag:

```text
Layout
│
├── Header
│
├── main
│   ├── h1
│   └── BookList
│
└── Footer
```

### Lényeg

> **A `children` prop a komponens nyitó és záró tagja közé írt tartalmat tartalmazza. Segítségével rugalmas és újrafelhasználható komponenseket, például `Card`, `Modal`, `Layout` vagy `Container` komponenseket készíthetünk.**
