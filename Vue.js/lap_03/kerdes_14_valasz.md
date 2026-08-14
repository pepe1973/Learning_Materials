# Hogyan tudunk `tömböket` és `objektumokat` átadni? Mi az a `props destructuring`?

A Reactben a propsok értéke nemcsak egyszerű szöveg vagy szám lehet. **Tömböket, objektumokat, sőt függvényeket is átadhatunk** a gyermekkomponensnek.

Ez különösen hasznos, amikor például egy lista adatait szeretnénk megjeleníteni.

---

## 1. Tömb átadása

Tegyük fel, hogy a szülőkomponensben van egy könyveket tartalmazó tömb:

```jsx
function App() {
    const books = ['JavaScript', 'React', 'Node.js'];

    return <BookList books={books} />;
}
```

A:

```jsx
books = { books };
```

azt jelenti, hogy a `books` tömböt propként átadjuk a `BookList` komponensnek.

A gyermek:

```jsx
function BookList(props) {
    return (
        <ul>
            {props.books.map((book) => (
                <li key={book}>{book}</li>
            ))}
        </ul>
    );
}
```

Az adatfolyam:

```text
App
 │
 │ books tömb
 ▼
BookList
 │
 │ map()
 ▼
<li> elemek
```

---

# 2. Tömb közvetlen átadása

A tömböt közvetlenül is megadhatjuk:

```jsx
<BookList books={['JavaScript', 'React', 'Node.js']} />
```

Itt a `{}` azért szükséges, mert JavaScript-kifejezést adunk meg.

---

# 3. Objektum átadása

Tegyük fel, hogy egy könyvet nem tömb, hanem objektum ír le:

```jsx
const book = {
    title: 'JavaScript',
    author: 'John Doe',
    price: 5990,
};
```

Átadhatjuk:

```jsx
<BookCard book={book} />
```

A gyermekkomponens:

```jsx
function BookCard(props) {
    return (
        <article>
            <h2>{props.book.title}</h2>
            <p>{props.book.author}</p>
            <p>{props.book.price} Ft</p>
        </article>
    );
}
```

---

# 4. Objektum közvetlen átadása

Az objektumot közvetlenül is létrehozhatjuk a JSX-ben:

```jsx
<BookCard
    book={{
        title: 'JavaScript',
        author: 'John Doe',
        price: 5990,
    }}
/>
```

Itt jól látható a két szintű kapcsos zárójel:

```jsx
book={{
    title: "JavaScript",
    author: "John Doe",
    price: 5990
}}
```

Az első `{}` azt jelzi, hogy JavaScript-kifejezést használunk.

A második `{}` maga a JavaScript objektum.

---

# 5. Mi az a props destructuring?

A **destructuring** (destrukturálás) egy JavaScript nyelvi funkció.

Segítségével egy objektumból egyszerűen kiemelhetjük a szükséges tulajdonságokat.

Props esetén például:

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

Ez:

```jsx
function BookCard({ title, author, price }) {
```

tulajdonképpen rövidített formája ennek:

```jsx
function BookCard(props) {
    const title = props.title;
    const author = props.author;
    const price = props.price;

    return (
        <article>
            <h2>{title}</h2>
            <p>{author}</p>
            <p>{price} Ft</p>
        </article>
    );
}
```

Tehát a destructuring segítségével nem kell állandóan ezt írni:

```jsx
props.title;
props.author;
props.price;
```

hanem egyszerűen:

```jsx
title;
author;
price;
```

---

# 6. Tömb + objektum + destructuring együtt

Ez egy nagyon gyakori React-minta.

A szülőben:

```jsx
function App() {
    const books = [
        {
            id: 1,
            title: 'JavaScript',
            author: 'John Doe',
            price: 5990,
        },
        {
            id: 2,
            title: 'React',
            author: 'Jane Doe',
            price: 6990,
        },
    ];

    return <BookList books={books} />;
}
```

A `BookList`:

```jsx
function BookList({ books }) {
    return (
        <div>
            {books.map((book) => (
                <BookCard
                    key={book.id}
                    book={book}
                />
            ))}
        </div>
    );
}
```

A `BookCard` pedig:

```jsx
function BookCard({ book }) {
    return (
        <article>
            <h2>{book.title}</h2>
            <p>{book.author}</p>
            <p>{book.price} Ft</p>
        </article>
    );
}
```

Az adat útja:

```text
App
 │
 │ books tömb
 ▼
BookList
 │
 │ egy book objektum
 ▼
BookCard
```

---

# 7. Az objektum további destrukturálása

A `BookCard` esetén tovább is mehetünk:

```jsx
function BookCard({ book }) {
    const { title, author, price } = book;

    return (
        <article>
            <h2>{title}</h2>
            <p>{author}</p>
            <p>{price} Ft</p>
        </article>
    );
}
```

De ezt akár egy lépésben is megtehetjük:

```jsx
function BookCard({ book: { title, author, price } }) {
    return (
        <article>
            <h2>{title}</h2>
            <p>{author}</p>
            <p>{price} Ft</p>
        </article>
    );
}
```

Ez már haladóbb szintű destrukturálás.

---

# 8. Props átadása több különálló értékként

Az objektumot nem feltétlenül kell egyetlen `book` propként átadnunk.

Ehelyett:

```jsx
<BookCard
    title={book.title}
    author={book.author}
    price={book.price}
/>
```

A komponens:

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

Mindkét megoldás használható.

### Egy objektumként

```jsx
<BookCard book={book} />
```

### Külön propokként

```jsx
<BookCard
    title={book.title}
    author={book.author}
    price={book.price}
/>
```

Az első megoldás nagyobb objektumoknál kényelmesebb lehet.

---

# 9. Tömb destrukturálása

Fontos megkülönböztetni: az objektumokat és a tömböket **másképpen** destrukturáljuk.

Objektum:

```jsx
const book = {
    title: 'React',
    price: 6990,
};

const { title, price } = book;
```

Tömb:

```jsx
const books = ['JavaScript', 'React', 'Node.js'];

const [first, second, third] = books;
```

Eredmény:

```text
first  → JavaScript
second → React
third  → Node.js
```

Ez ugyanaz a JavaScript destructuring funkció, amelyet például a React `useState` esetén is látunk:

```jsx
const [count, setCount] = useState(0);
```

---

# Összefoglalás

### Tömb átadása

```jsx
<BookList books={books} />
```

### Objektum átadása

```jsx
<BookCard book={book} />
```

### Props destructuring

```jsx
function BookCard({ title, price }) {
    ...
}
```

ahelyett, hogy:

```jsx
function BookCard(props) {
    ...
    // props.title
    // props.price
}
```

### A lényeg

```text
              Props
                │
       ┌────────┴────────┐
       ▼                 ▼
     Tömb              Objektum
       │                 │
       ▼                 ▼
   books={books}    book={book}
                         │
                         ▼
                    { title, price }
                    destructuring
```

> **A props destructuring segítségével a komponensnek átadott props objektumból közvetlenül kiemelhetjük a szükséges tulajdonságokat. Tömbök és objektumok átadásával összetett adatokat is továbbíthatunk a szülő- és gyermekkomponensek között.**
