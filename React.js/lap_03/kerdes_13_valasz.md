# Mik azok a `props`-ok?

A **props** a Reactben a **properties** (tulajdonságok) rövidítése.

A propsok segítségével egy **szülőkomponens adatokat és értékeket adhat át egy gyermekkomponensnek**.

Egyszerűen:

> **A props a komponens bemeneti adata.**

---

## 1. Egyszerű példa

Van egy `BookCard` komponensünk:

```jsx
function BookCard({ title }) {
    return <h2>{title}</h2>;
}
```

A szülőkomponensben:

```jsx
function App() {
    return <BookCard title="JavaScript" />;
}
```

Itt:

```jsx
<BookCard title="JavaScript" />
```

a `title` egy **prop**.

Az adatfolyam:

```text
App
 │
 │ title="JavaScript"
 │
 ▼
BookCard
 │
 ▼
<h2>JavaScript</h2>
```

---

# 2. Több prop átadása

Egyszerre több adatot is átadhatunk:

```jsx
function BookCard({ title, author, price }) {
    return (
        <article>
            <h2>{title}</h2>
            <p>Szerző: {author}</p>
            <p>Ár: {price} Ft</p>
        </article>
    );
}
```

Használata:

```jsx
<BookCard
    title="JavaScript"
    author="John Doe"
    price={5990}
/>
```

Ebben az esetben három propunk van:

```text
title
author
price
```

---

# 3. A props valójában egy objektum

A React a propsokat egy objektumként adja át a komponensnek.

Ez:

```jsx
<BookCard
    title="JavaScript"
    price={5990}
/>
```

egyszerűsítve úgy képzelhető el, mintha:

```javascript
{
    title: "JavaScript",
    price: 5990
}
```

objektum érkezne a komponenshez.

Ezért írhatjuk:

```jsx
function BookCard(props) {
    return <h2>{props.title}</h2>;
}
```

---

# 4. Destrukturálás

A gyakorlatban gyakran használunk **destrukturálást**:

```jsx
function BookCard({ title, price }) {
    return (
        <div>
            <h2>{title}</h2>
            <p>{price} Ft</p>
        </div>
    );
}
```

Ez rövidebb, mint:

```jsx
function BookCard(props) {
    return (
        <div>
            <h2>{props.title}</h2>
            <p>{props.price} Ft</p>
        </div>
    );
}
```

---

# 5. Nem csak szöveget adhatunk át

A prop értéke lehet például:

### Szám

```jsx
<BookCard price={5990} />
```

### Boolean

```jsx
<BookCard available={true} />
```

### Tömb

```jsx
<BookList books={['JavaScript', 'React', 'Node.js']} />
```

### Objektum

```jsx
<BookCard
    book={{
        title: 'JavaScript',
        price: 5990,
    }}
/>
```

### Függvény

```jsx
<Button onClick={handleClick} />
```

Tehát a props értéke gyakorlatilag bármilyen megfelelő JavaScript-érték lehet.

---

# 6. A `children` is prop

Ha így használunk egy komponenst:

```jsx
<Card>
    <h2>JavaScript</h2>
    <p>Programozási nyelv.</p>
</Card>
```

akkor a `Card` komponens ezt a tartalmat a `children` propban kapja meg:

```jsx
function Card({ children }) {
    return <div className="card">{children}</div>;
}
```

A `children` tehát egy speciális, beépített jelentésű prop.

---

# 7. Props és state nem ugyanaz

Ez nagyon fontos különbség.

### Props

A szülő adja a gyermeknek:

```text
Szülő
  │
  │ props
  ▼
Gyermek
```

### State

A komponens saját, változtatható állapota:

```jsx
const [count, setCount] = useState(0);
```

Egyszerűen:

| Props                               | State                      |
| ----------------------------------- | -------------------------- |
| Kívülről érkezik                    | A komponens kezeli         |
| Szülő → gyermek                     | A komponens saját állapota |
| A gyermek nem módosítja közvetlenül | Setterrel módosítható      |
| Bemeneti adat                       | Belső állapot              |

---

# 8. A props értékét nem módosítjuk közvetlenül

Ez **nem helyes**:

```jsx
function Book({ title }) {
    title = 'React'; // ❌
}
```

A gyermekkomponens a propot csak felhasználja.

Ha valamilyen értéket módosítani szeretnénk, általában **state-et** használunk:

```jsx
const [title, setTitle] = useState('JavaScript');
```

---

# 9. Props segítségével újrafelhasználható komponenseket készíthetünk

Például egyetlen `BookCard` komponenssel több könyvet is megjeleníthetünk:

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

Majd:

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

Ugyanazt a komponenst használjuk, csak **más propsokat adunk neki**.

---

# 10. A propsok szerepe az adatfolyamban

A React egyik alapelve az **egyirányú adatfolyam**:

```text
             props
Szülő ──────────────────► Gyermek
```

Például:

```jsx
function App() {
    const name = 'Péter';

    return <Welcome name={name} />;
}
```

A gyermek:

```jsx
function Welcome({ name }) {
    return <h1>Hello, {name}!</h1>;
}
```

Az adat útja:

```text
App
 │
 │ name
 ▼
Welcome
 │
 ▼
Hello, Péter!
```

### Lényeg

> **A propsok olyan adatok, amelyeket a szülőkomponens ad át a gyermekkomponensnek. A propsok teszik lehetővé, hogy a komponensek újrafelhasználhatók és dinamikusak legyenek.**

A React komponensek megértésénél érdemes ezt a három fogalmat együtt látni:

```text
Props → kívülről kapott adat
State → belső, változtatható állapot
JSX → a megjelenítendő felület leírása
```
