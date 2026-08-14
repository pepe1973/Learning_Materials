# Hogyan tudjuk kezelni a `tömböket` `React.js` esetén? (A végén feladatokkal!)

A React alkalmazásokban nagyon gyakran dolgozunk **tömbökkel (array)**. Például:

- felhasználók listája,
- könyvek listája,
- termékek,
- feladatok,
- üzenetek,
- kosár elemei stb.

A legfontosabb különbség a hagyományos JavaScripthez képest az, hogy ha a tömb **state**, akkor **nem szabad közvetlenül módosítani**. Ehelyett új tömböt kell létrehozni, és azt kell átadni a state setterének.

---

# 1. Tömb létrehozása

Egy egyszerű tömb:

```jsx
const books = ['Django', 'React', 'Node.js'];
```

Reactben ezt egyszerűen megjeleníthetjük:

```jsx
function App() {
    const books = ['Django', 'React', 'Node.js'];

    return (
        <ul>
            {books.map((book) => (
                <li>{book}</li>
            ))}
        </ul>
    );
}
```

Itt a legfontosabb módszer a **`map()`**.

---

# 2. Tömb megjelenítése `map()` segítségével

A Reactben tömbből általában a JavaScript `map()` metódusával készítünk JSX-elemeket.

```jsx
const books = ['Django', 'React', 'Node.js'];
```

A `map()`:

```jsx
{
    books.map((book) => <li>{book}</li>);
}
```

eredménye lényegében:

```jsx
<li>Django</li>
<li>React</li>
<li>Node.js</li>
```

Tehát:

```text
Tömb
 │
 ▼
map()
 │
 ├── "Django"   → <li>Django</li>
 ├── "React"    → <li>React</li>
 └── "Node.js"  → <li>Node.js</li>
```

---

# 3. A `key` attribútum

Ha tömbből több React-elemet renderelünk, minden elemnek célszerű **egyedi `key` értéket** adni.

```jsx
const books = [
    { id: 1, title: 'Django' },
    { id: 2, title: 'React' },
    { id: 3, title: 'Node.js' },
];
```

Megjelenítés:

```jsx
<ul>
    {books.map((book) => (
        <li key={book.id}>{book.title}</li>
    ))}
</ul>
```

A `key` segítségével a React hatékonyabban tudja követni, hogy a listában melyik elem melyik.

### Fontos

Lehetőleg ne ezt használjuk:

```jsx
key = { index };
```

ha a lista elemei hozzáadhatók, törölhetők vagy átrendezhetők.

Jobb:

```jsx
key={book.id}
```

---

# 4. Tömb state-ként

Ha a tömb változhat, akkor state-ként tároljuk:

```jsx
const [books, setBooks] = useState([]);
```

Kezdetben:

```text
books = []
```

---

# 5. Elem hozzáadása a tömbhöz

Tegyük fel, hogy van:

```jsx
const [books, setBooks] = useState([]);
```

Új könyvet így adhatunk hozzá:

```jsx
setBooks((previousBooks) => [...previousBooks, newBook]);
```

A `...` a **spread operátor**.

Például:

```jsx
const books = ['Django', 'React'];

const newBooks = [...books, 'Node.js'];
```

Az eredmény:

```text
[
    "Django",
    "React",
    "Node.js"
]
```

---

# 6. Miért nem használjuk a `push()` metódust?

Ezt ne csináljuk state esetén:

```jsx
books.push(newBook);
```

majd:

```jsx
setBooks(books);
```

A probléma az, hogy a `push()` **közvetlenül módosítja az eredeti tömböt**.

Reactben inkább:

```jsx
setBooks((previousBooks) => [...previousBooks, newBook]);
```

Ez új tömböt hoz létre.

```text
régi tömb
   │
   ├── Django
   └── React

        ↓ spread

új tömb
   │
   ├── Django
   ├── React
   └── Node.js
```

---

# 7. Elem törlése

Tegyük fel, hogy az `id` alapján szeretnénk törölni:

```jsx
setBooks((previousBooks) => previousBooks.filter((book) => book.id !== id));
```

A `filter()` új tömböt hoz létre.

Például:

```jsx
[
    { id: 1, title: 'Django' },
    { id: 2, title: 'React' },
    { id: 3, title: 'Node.js' },
];
```

Ha a `2` azonosítójú elemet töröljük:

```jsx
previousBooks.filter((book) => book.id !== 2);
```

eredménye:

```jsx
[
    { id: 1, title: 'Django' },
    { id: 3, title: 'Node.js' },
];
```

---

# 8. Elem módosítása

A `map()` segítségével egy elem módosítható:

```jsx
setBooks((previousBooks) =>
    previousBooks.map((book) =>
        book.id === id ? { ...book, title: 'Új cím' } : book,
    ),
);
```

A logika:

```text
Minden könyv
     │
     ▼
map()
     │
     ├── id === keresett id
     │       ↓
     │    módosítjuk
     │
     └── egyéb
             ↓
         változatlanul hagyjuk
```

---

# 9. Objektumokat tartalmazó tömb

A gyakorlatban gyakran nem egyszerű értékekből áll a tömb, hanem objektumokból:

```jsx
const books = [
    {
        id: 1,
        title: 'Django',
        author: 'John',
    },
    {
        id: 2,
        title: 'React',
        author: 'James',
    },
];
```

Megjelenítés:

```jsx
<ul>
    {books.map((book) => (
        <li key={book.id}>
            {book.title} - {book.author}
        </li>
    ))}
</ul>
```

---

# 10. Tömb szűrése

A `filter()` nemcsak törléshez használható.

Például csak az elérhető könyveket szeretnénk megjeleníteni:

```jsx
const availableBooks = books.filter((book) => book.available);
```

Majd:

```jsx
{
    availableBooks.map((book) => <p key={book.id}>{book.title}</p>);
}
```

---

# 11. `filter()` közvetlenül JSX-ben

Akár közvetlenül is:

```jsx
{
    books
        .filter((book) => book.available)
        .map((book) => <li key={book.id}>{book.title}</li>);
}
```

Ez azt jelenti:

```text
books
  ↓
filter()
  ↓
csak az elérhető könyvek
  ↓
map()
  ↓
JSX elemek
```

---

# 12. Tömb keresése `find()` segítségével

Ha egyetlen elemet szeretnénk megtalálni:

```jsx
const book = books.find((book) => book.id === 2);
```

Ha megtalálta:

```jsx
{
    id: 2,
    title: "React"
}
```

értéket kapunk.

Például:

```jsx
const selectedBook = books.find((book) => book.id === selectedId);

return <h2>{selectedBook?.title}</h2>;
```

A `?.` az **optional chaining** operátor.

---

# 13. Ellenőrzés `some()` segítségével

A `some()` azt vizsgálja, hogy van-e legalább egy olyan elem, amely megfelel a feltételnek.

```jsx
const hasAvailableBook = books.some((book) => book.available);
```

Az eredmény:

```text
true
```

vagy:

```text
false
```

Reactben:

```jsx
{
    books.some((book) => book.available) && <p>Van elérhető könyv.</p>;
}
```

---

# 14. Minden elem ellenőrzése `every()` segítségével

Az `every()` azt vizsgálja, hogy **minden elem** megfelel-e a feltételnek.

```jsx
const allAvailable = books.every((book) => book.available);
```

Például:

```jsx
{
    allAvailable && <p>Minden könyv elérhető.</p>;
}
```

---

# 15. Tömb hossza

A tömb elemszámát a `length` tulajdonsággal kapjuk meg:

```jsx
books.length;
```

Például:

```jsx
<p>Könyvek száma: {books.length}</p>
```

Üres tömb:

```text
books.length === 0
```

Ezt feltételes megjelenítéshez is használhatjuk:

```jsx
{
    books.length === 0 && <p>Nincs könyv.</p>;
}
```

---

# 16. Üres tömb kezelése

Gyakori React-feladat:

```jsx
{
    books.length > 0 ? (
        <BookList books={books} />
    ) : (
        <p>Nincs egyetlen könyv sem.</p>
    );
}
```

Itt a ternáris operátor segítségével két különböző megjelenítést választunk.

---

# 17. Tömb átadása komponensnek

A tömböt props-ként is átadhatjuk:

```jsx
<BookList books={books} />
```

A gyermekkomponensben:

```jsx
function BookList({ books }) {
    return (
        <ul>
            {books.map((book) => (
                <li key={book.id}>{book.title}</li>
            ))}
        </ul>
    );
}
```

Ez jól mutatja a React egyik alapelvét:

```text
Szülő komponens
      │
      │ props
      │ books
      ▼
Gyermek komponens
      │
      ▼
     map()
      │
      ▼
   lista
```

---

# 18. Tömb és komponens

A listát külön komponensbe is szervezhetjük:

```jsx
function Book({ book }) {
    return <li>{book.title}</li>;
}

function BookList({ books }) {
    return (
        <ul>
            {books.map((book) => (
                <Book
                    key={book.id}
                    book={book}
                />
            ))}
        </ul>
    );
}
```

Ez nagyobb alkalmazásoknál sokkal áttekinthetőbb.

---

# 19. Tömb state és űrlap

Tömböket űrlapokkal is gyakran kezelünk.

Például egy egyszerű todo lista:

```jsx
const [todos, setTodos] = useState([]);
const [text, setText] = useState('');
```

Új feladat:

```jsx
function addTodo() {
    const todo = {
        id: Date.now(),
        text: text,
    };

    setTodos((previousTodos) => [...previousTodos, todo]);

    setText('');
}
```

Megjelenítés:

```jsx
<ul>
    {todos.map((todo) => (
        <li key={todo.id}>{todo.text}</li>
    ))}
</ul>
```

---

# 20. A legfontosabb tömbműveletek Reactben

| Metódus      | Mire használjuk?                       |
| ------------ | -------------------------------------- |
| `map()`      | Lista megjelenítése, elemek módosítása |
| `filter()`   | Szűrés, elem törlése                   |
| `find()`     | Egy elem megkeresése                   |
| `some()`     | Van-e megfelelő elem?                  |
| `every()`    | Minden elem megfelel?                  |
| `includes()` | Tartalmazza-e az értéket?              |
| `length`     | Elemek száma                           |
| `sort()`     | Rendezés                               |
| `reduce()`   | Összesítés, csoportosítás              |

State tömb esetén különösen fontos:

```text
Hozzáadás → spread (...)
Törlés    → filter()
Módosítás → map()
Megjelenítés → map()
```

---

# 21. A legfontosabb szabály: ne módosítsuk közvetlenül a state tömböt

❌ **Helytelen:**

```jsx
books.push(newBook);
setBooks(books);
```

❌ **Helytelen:**

```jsx
books.splice(index, 1);
setBooks(books);
```

❌ **Helytelen:**

```jsx
books[index].title = 'Új cím';
setBooks(books);
```

Helyettük:

✅ **Hozzáadás:**

```jsx
setBooks((previous) => [...previous, newBook]);
```

✅ **Törlés:**

```jsx
setBooks((previous) => previous.filter((book) => book.id !== id));
```

✅ **Módosítás:**

```jsx
setBooks((previous) =>
    previous.map((book) =>
        book.id === id ? { ...book, title: 'Új cím' } : book,
    ),
);
```

A lényeg az, hogy **új tömböt hozzunk létre**, ne a meglévő state tömböt módosítsuk.

---

# Összefoglalás

Reactben a tömbök kezelése leggyakrabban a következő műveletekre épül:

```text
                 TÖMB
                  │
       ┌──────────┼──────────┐
       │          │          │
       ▼          ▼          ▼
    map()      filter()    spread
       │          │          │
       ▼          ▼          ▼
  megjelenítés   törlés    hozzáadás
       │
       ▼
   JSX lista
```

Ha pedig egy elemet módosítani szeretnénk:

```jsx
map();
```

segítségével készítünk új tömböt.

**A Reactben tehát a tömbök kezelésének egyik legfontosabb szabálya: a state-ként tárolt tömböt ne módosítsuk közvetlenül, hanem új tömb létrehozásával frissítsük.**

---

# Gyakorló feladatok – megoldás nélkül

Az alábbi feladatok a tömbök Reactben történő **megjelenítését, hozzáadását, módosítását, törlését, szűrését és keresését** gyakoroltatják.

### 1. Egyszerű lista

Hozz létre egy `books` tömböt három könyvcímmel, majd jelenítsd meg őket `<ul>` és `<li>` elemek segítségével.

Használd a `map()` metódust.

---

### 2. Könyvek objektumokkal

Hozz létre egy tömböt, amely könyvobjektumokat tartalmaz:

```jsx
{
    id: 1,
    title: "React",
    author: "..."
}
```

Jelenítsd meg minden könyv címét és szerzőjét.

---

### 3. `key` használata

Az előző feladat könyvlistáját egészítsd ki úgy, hogy minden `<li>` elem megfelelő, egyedi `key` értéket kapjon.

---

### 4. Tömb state-ként

Hozz létre:

```jsx
const [books, setBooks] = useState([]);
```

Egy gomb megnyomásával adj hozzá egy új könyvet a tömbhöz.

A hozzáadáshoz ne használj `push()` metódust.

---

### 5. Több könyv hozzáadása

Készíts három gombot:

```text
Django hozzáadása
React hozzáadása
Node.js hozzáadása
```

Mindegyik gomb a megfelelő könyvet adja hozzá a tömbhöz.

---

### 6. Könyv törlése

Jeleníts meg egy könyvlistát.

Minden könyv mellett legyen egy `Törlés` gomb.

A gomb megnyomásakor az adott könyv kerüljön ki a tömbből.

Használd a `filter()` metódust.

---

### 7. Todo lista

Készíts egy egyszerű todo alkalmazást:

- input mező,
- hozzáadás gomb,
- todo lista.

A feladatokat tömbben tárold state-ként.

---

### 8. Todo törlése

Az előző feladatot egészítsd ki úgy, hogy minden todo mellett legyen egy `Törlés` gomb.

A törlés az adott todo `id` értéke alapján történjen.

---

### 9. Todo módosítása

Egészítsd ki a todo alkalmazást egy `Kész` gombbal.

A gomb megnyomásakor az adott todo:

```jsx
completed: false;
```

értéke változzon:

```jsx
completed: true;
```

állapotra.

Használd a `map()` metódust.

---

### 10. Kész és folyamatban lévő feladatok

A todo objektum rendelkezzen `completed` tulajdonsággal.

Jelenítsd meg a listában:

```text
Kész
```

vagy:

```text
Folyamatban
```

értéket.

---

### 11. Könyvek szűrése

Legyen egy könyvtömb, amelyben az objektumoknak van:

```jsx
available: true;
```

vagy:

```jsx
available: false;
```

tulajdonsága.

Csak az elérhető könyveket jelenítsd meg.

Használd a `filter()` és `map()` metódusokat.

---

### 12. Keresés a tömbben

Készíts egy input mezőt, amelybe a felhasználó könyvcímet írhat.

A lista csak azokat a könyveket jelenítse meg, amelyek címe tartalmazza a keresett szöveget.

Használd a `filter()` és `includes()` metódusokat.

---

### 13. Egy könyv megkeresése

Legyen egy `selectedBookId` state.

Egy gomb vagy listaelem kiválasztásakor keresd meg a megfelelő könyvet a `find()` metódussal, majd jelenítsd meg részletesen.

---

### 14. Terméklista

Készíts egy `products` tömböt:

```jsx
{
    id: 1,
    name: "Laptop",
    price: 250000
}
```

Jelenítsd meg a termékeket névvel és árral.

---

### 15. Kosár

Készíts egy terméklistát.

Minden termék mellett legyen:

```text
Kosárba
```

gomb.

A gomb megnyomásakor a termék kerüljön egy `cart` state tömbbe.

---

### 16. Kosárból törlés

Az előző feladatot egészítsd ki.

A kosárban minden termék mellett legyen:

```text
Eltávolítás
```

gomb.

A terméket `filter()` segítségével távolítsd el.

---

### 17. Kosár értéke

A kosárban lévő termékek rendelkezzenek `price` és `quantity` tulajdonsággal.

Számítsd ki a teljes kosárértéket.

Használd a `reduce()` metódust.

---

### 18. `some()` használata

Vizsgáld meg egy könyvtömb segítségével, hogy van-e legalább egy olyan könyv, amelynek:

```jsx
available === true;
```

Ha van, jelenítsd meg:

```text
Van elérhető könyv.
```

---

### 19. `every()` használata

Vizsgáld meg, hogy egy könyvtömb **minden könyve** elérhető-e.

Ha igen:

```text
Minden könyv elérhető.
```

Ha nem:

```text
Nem minden könyv elérhető.
```

jelenjen meg.

---

### 20. Komplex könyvkezelő alkalmazás

Készíts egy kis React könyvkezelő alkalmazást.

Legyen benne:

- könyvek tömbje state-ként,
- új könyv hozzáadása,
- könyv törlése,
- könyv módosítása,
- könyvek megjelenítése,
- könyvek keresése,
- elérhető könyvek szűrése,
- könyvek számának megjelenítése,
- üres lista esetén `Nincs könyv.` üzenet.

A megoldás során használd:

```text
map()
filter()
find()
some()
every()
reduce()
spread operátor
```

és figyelj arra, hogy **a state-ként tárolt tömböt közvetlenül ne módosítsd**.
