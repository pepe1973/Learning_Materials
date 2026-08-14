# Hogyan tudjuk kezelni a `dinamikus listákat` `React.js` esetén? (A végén feladatokkal!)

# Dinamikus listák kezelése Reactben

A **dinamikus lista** olyan lista, amelynek elemei a program futása közben **változhatnak**. Például a felhasználó hozzáadhat, törölhet, módosíthat vagy szűrhet elemeket.

Reactben a dinamikus listák kezelésének legfontosabb eszközei:

```text
state
  +
map()
  +
key
  +
eseménykezelők
```

---

## 1. Egyszerű lista megjelenítése

Tegyük fel, hogy van egy könyveket tartalmazó tömbünk:

```jsx
const books = [
    { id: 1, title: 'React' },
    { id: 2, title: 'Django' },
    { id: 3, title: 'Node.js' },
];
```

A lista megjelenítése:

```jsx
function BookList() {
    return (
        <ul>
            {books.map((book) => (
                <li key={book.id}>{book.title}</li>
            ))}
        </ul>
    );
}
```

A `map()` minden könyvből létrehoz egy `<li>` elemet.

---

# 2. Miért fontos a `key`?

Dinamikus listánál minden listaelemnek szüksége van egy **egyedi `key` értékre**:

```jsx
<li key={book.id}>{book.title}</li>
```

A `key` segítségével a React azonosítani tudja az egyes listaelemeket.

Például ha:

```text
React
Django
Node.js
```

listából töröljük a `Django` elemet, a Reactnek tudnia kell, hogy pontosan melyik elem változott.

Ezért jobb:

```jsx
key={book.id}
```

mint például:

```jsx
key = { index };
```

Különösen akkor, ha a lista elemei hozzáadhatók, törölhetők vagy átrendezhetők.

---

# 3. Dinamikus lista state-tel

Ha a lista változhat, általában state-ben tároljuk:

```jsx
import { useState } from 'react';

function App() {
    const [books, setBooks] = useState([
        { id: 1, title: 'React' },
        { id: 2, title: 'Django' },
    ]);

    return (
        <ul>
            {books.map((book) => (
                <li key={book.id}>{book.title}</li>
            ))}
        </ul>
    );
}
```

A `books` a lista aktuális állapota.

A `setBooks()` segítségével változtatjuk meg.

---

# 4. Új elem hozzáadása

Például:

```jsx
function addBook() {
    const newBook = {
        id: 3,
        title: 'Node.js',
    };

    setBooks((previousBooks) => [...previousBooks, newBook]);
}
```

A spread operátor:

```jsx
...previousBooks
```

kimásolja a régi elemeket, majd hozzáadjuk az új könyvet.

```text
régi lista
   │
   ├── React
   └── Django

        +
     Node.js

        ↓

új lista
   │
   ├── React
   ├── Django
   └── Node.js
```

---

# 5. Teljes példa hozzáadással

```jsx
import { useState } from 'react';

function App() {
    const [books, setBooks] = useState([
        { id: 1, title: 'React' },
        { id: 2, title: 'Django' },
    ]);

    function addBook() {
        const newBook = {
            id: Date.now(),
            title: 'Node.js',
        };

        setBooks((previousBooks) => [...previousBooks, newBook]);
    }

    return (
        <div>
            <button onClick={addBook}>Könyv hozzáadása</button>

            <ul>
                {books.map((book) => (
                    <li key={book.id}>{book.title}</li>
                ))}
            </ul>
        </div>
    );
}
```

A gomb megnyomásakor:

```text
React
Django
```

→

```text
React
Django
Node.js
```

A state megváltozik, ezért a React újrarendereli a komponenst.

---

# 6. Elem törlése

A törléshez általában a `filter()` metódust használjuk.

```jsx
function deleteBook(id) {
    setBooks((previousBooks) => previousBooks.filter((book) => book.id !== id));
}
```

Ha például:

```text
id = 2
```

értékű könyvet törlünk, akkor a `2` azonosítójú elem kimarad az új tömbből.

---

# 7. Törlés gombbal

```jsx
<ul>
    {books.map((book) => (
        <li key={book.id}>
            {book.title}

            <button onClick={() => deleteBook(book.id)}>Törlés</button>
        </li>
    ))}
</ul>
```

Minden listaelem saját törlés gombot kap.

---

# 8. Elem módosítása

A módosításhoz általában a `map()` metódust használjuk.

```jsx
function updateBook(id) {
    setBooks((previousBooks) =>
        previousBooks.map((book) =>
            book.id === id
                ? {
                      ...book,
                      title: 'Új cím',
                  }
                : book,
        ),
    );
}
```

A logika:

```text
map()
  │
  ├── megfelelő id?
  │      │
  │      └── igen → módosítjuk
  │
  └── nem → változatlanul hagyjuk
```

---

# 9. Dinamikus lista input mezővel

Gyakori megoldás, hogy egy input segítségével lehet új elemet létrehozni.

```jsx
import { useState } from 'react';

function App() {
    const [books, setBooks] = useState([]);
    const [title, setTitle] = useState('');

    function addBook() {
        if (title.trim() === '') {
            return;
        }

        const newBook = {
            id: Date.now(),
            title: title,
        };

        setBooks((previousBooks) => [...previousBooks, newBook]);

        setTitle('');
    }

    return (
        <div>
            <input
                value={title}
                onChange={(event) => setTitle(event.target.value)}
            />

            <button onClick={addBook}>Hozzáadás</button>

            <ul>
                {books.map((book) => (
                    <li key={book.id}>{book.title}</li>
                ))}
            </ul>
        </div>
    );
}
```

Ez már valódi dinamikus lista:

```text
Input
  ↓
State
  ↓
Új elem
  ↓
Tömb
  ↓
map()
  ↓
Lista
```

---

# 10. Dinamikus lista komponensekkel

A listaelemet külön komponensbe is szervezhetjük.

```jsx
function BookItem({ book, onDelete }) {
    return (
        <li>
            {book.title}

            <button onClick={() => onDelete(book.id)}>Törlés</button>
        </li>
    );
}
```

A lista:

```jsx
function BookList({ books, onDelete }) {
    return (
        <ul>
            {books.map((book) => (
                <BookItem
                    key={book.id}
                    book={book}
                    onDelete={onDelete}
                />
            ))}
        </ul>
    );
}
```

Ez nagyobb alkalmazásoknál sokkal áttekinthetőbb.

---

# 11. Szűrés

Dinamikus listáknál gyakran szükség van szűrésre.

Például csak az elérhető könyveket akarjuk megjeleníteni:

```jsx
{
    books
        .filter((book) => book.available)
        .map((book) => <li key={book.id}>{book.title}</li>);
}
```

A folyamat:

```text
books
  ↓
filter()
  ↓
szűrt lista
  ↓
map()
  ↓
JSX
```

---

# 12. Keresés

Készíthetünk keresőmezőt:

```jsx
const [search, setSearch] = useState('');
```

Input:

```jsx
<input
    value={search}
    onChange={(event) => setSearch(event.target.value)}
/>
```

A lista szűrése:

```jsx
{
    books
        .filter((book) =>
            book.title.toLowerCase().includes(search.toLowerCase()),
        )
        .map((book) => <li key={book.id}>{book.title}</li>);
}
```

Így a lista a keresési feltételnek megfelelően folyamatosan változik.

---

# 13. Üres lista kezelése

Érdemes külön kezelni azt az esetet, amikor nincs elem.

```jsx
{
    books.length === 0 ? (
        <p>Nincs könyv a listában.</p>
    ) : (
        <ul>
            {books.map((book) => (
                <li key={book.id}>{book.title}</li>
            ))}
        </ul>
    );
}
```

Itt a **ternáris operátor** végzi a feltételes renderelést.

---

# 14. `&&` használata dinamikus listánál

A `&&` akkor hasznos, ha csak akkor akarunk megjeleníteni valamit, amikor van elem:

```jsx
{
    books.length > 0 && <p>Könyvek száma: {books.length}</p>;
}
```

Ha nincs könyv:

```text
books.length > 0
        ↓
      false
        ↓
nem jelenik meg
```

---

# 15. Lista rendezése

A dinamikus listákat rendezhetjük is.

Például cím szerint:

```jsx
const sortedBooks = [...books].sort((a, b) => a.title.localeCompare(b.title));
```

Ezután:

```jsx
{
    sortedBooks.map((book) => <li key={book.id}>{book.title}</li>);
}
```

### Fontos

Ne közvetlenül ezt használjuk:

```jsx
books.sort(...)
```

ha `books` state, mert a `sort()` **módosítja az eredeti tömböt**.

Ezért készítünk másolatot:

```jsx
[...books].sort(...)
```

---

# 16. Több elem kiválasztása

Dinamikus listáknál gyakori, hogy több elemet is ki lehet választani.

Például:

```jsx
const [selectedIds, setSelectedIds] = useState([]);
```

Egy elem kiválasztása:

```jsx
function toggleBook(id) {
    setSelectedIds((previousIds) =>
        previousIds.includes(id)
            ? previousIds.filter((itemId) => itemId !== id)
            : [...previousIds, id],
    );
}
```

Ez egy nagyon fontos minta:

```text
kiválasztva?
   │
 ┌─┴─┐
igen nem
 │    │
 ▼    ▼
törlés hozzáadás
```

---

# 17. Checkboxok dinamikus listában

Például:

```jsx
{
    books.map((book) => (
        <label key={book.id}>
            <input
                type="checkbox"
                checked={selectedIds.includes(book.id)}
                onChange={() => toggleBook(book.id)}
            />

            {book.title}
        </label>
    ));
}
```

Így minden listaelemhez tartozik egy checkbox.

---

# 18. Dinamikus lista és state frissítése

A teljes folyamatot így érdemes elképzelni:

```text
        FELHASZNÁLÓ
             │
             ▼
        esemény
   (kattintás, input)
             │
             ▼
       event handler
             │
             ▼
        setState()
             │
             ▼
       új tömb/state
             │
             ▼
       React render
             │
             ▼
       map()
             │
             ▼
    frissített lista
```

Például egy törlésnél:

```text
Törlés gomb
    ↓
deleteBook(id)
    ↓
setBooks(...)
    ↓
új books tömb
    ↓
React újrarenderel
    ↓
map()
    ↓
lista az elem nélkül
```

---

# 19. A legfontosabb műveletek

| Művelet                | Tipikus megoldás                   |
| ---------------------- | ---------------------------------- |
| Lista megjelenítése    | `map()`                            |
| Elem hozzáadása        | `[...items, newItem]`              |
| Elem törlése           | `filter()`                         |
| Elem módosítása        | `map()`                            |
| Elem keresése          | `find()`                           |
| Szűrés                 | `filter()`                         |
| Több elem kiválasztása | `includes()` + `filter()` / spread |
| Lista rendezése        | `[...items].sort()`                |
| Üres lista kezelése    | `? :` vagy `&&`                    |
| Lista elemszáma        | `length`                           |

---

# 20. A dinamikus listák legfontosabb szabálya

A Reactben a dinamikus listák kezelésénél három alapelvet érdemes megjegyezni:

### 1. A lista legyen state, ha változik

```jsx
const [items, setItems] = useState([]);
```

### 2. A listát `map()` segítségével jelenítsük meg

```jsx
items.map((item) => (
    <Item
        key={item.id}
        item={item}
    />
));
```

### 3. A state tömbjét ne módosítsuk közvetlenül

❌:

```jsx
items.push(newItem);
```

✅:

```jsx
setItems((previous) => [...previous, newItem]);
```

---

# Összefoglalás

A dinamikus lista Reactben tulajdonképpen egy **state-ben tárolt tömb**, amelynek változásait a React újrarendereléssel követi.

A legfontosabb minta:

```jsx
const [items, setItems] = useState([]);
```

Megjelenítés:

```jsx
{
    items.map((item) => (
        <Item
            key={item.id}
            item={item}
        />
    ));
}
```

Hozzáadás:

```jsx
setItems((previous) => [...previous, newItem]);
```

Törlés:

```jsx
setItems((previous) => previous.filter((item) => item.id !== id));
```

Módosítás:

```jsx
setItems((previous) =>
    previous.map((item) =>
        item.id === id ? { ...item, name: 'Új név' } : item,
    ),
);
```

**A dinamikus lista tehát a Reactben szorosan összekapcsolja a state-kezelést, a tömbműveleteket, az eseménykezelést, a `map()`-et és a `key` használatát.**

---

# Gyakorló feladatok – megoldás nélkül

Az alábbi feladatok egymásra épülnek, és fokozatosan vezetnek el az egyszerű dinamikus listától egy összetettebb React alkalmazásig.

### 1. Egyszerű dinamikus lista

Hozz létre egy `names` state tömböt három névvel.

Jelenítsd meg a neveket `<ul>` és `<li>` elemek segítségével.

Használd a `map()` metódust.

---

### 2. Új név hozzáadása

Az előző feladatot egészítsd ki egy input mezővel és egy `Hozzáadás` gombbal.

A felhasználó által beírt név kerüljön bele a listába.

---

### 3. Név törlése

Minden név mellett legyen egy `Törlés` gomb.

A gomb megnyomásakor csak az adott név kerüljön ki a listából.

---

### 4. Könyvlista

Hozz létre egy dinamikus `books` tömböt.

Minden elem rendelkezzen:

```jsx
{
    (id, title, author);
}
```

A listában jelenítsd meg a könyv címét és szerzőjét.

---

### 5. Könyv hozzáadása űrlappal

Készíts űrlapot:

- könyv címe,
- szerző,
- `Hozzáadás` gomb.

A beküldés után az új könyv kerüljön a listába.

---

### 6. Könyv törlése

Minden könyv mellett legyen egy `Törlés` gomb.

Az adott könyvet az `id` alapján töröld a listából.

Használd a `filter()` metódust.

---

### 7. Könyv módosítása

Minden könyv mellett legyen egy `Módosítás` gomb.

A gomb megnyomásakor módosítsd az adott könyv címét.

Használd a `map()` metódust.

---

### 8. Todo lista

Készíts dinamikus todo listát.

Minden todo rendelkezzen:

```jsx
{
    (id, text, completed);
}
```

Legyen lehetőség új todo hozzáadására.

---

### 9. Todo törlése

Egészítsd ki az előző alkalmazást `Törlés` gombbal.

A gomb csak a kiválasztott todo elemet törölje.

---

### 10. Todo elkészültté tétele

Minden todo mellett legyen egy checkbox.

A checkbox állapota módosítsa a todo:

```jsx
completed;
```

tulajdonságát.

A kész todo jelenjen meg például áthúzott szöveggel.

---

### 11. Keresés a dinamikus listában

Készíts keresőmezőt a könyvlistához.

A felhasználó által beírt szöveg alapján csak a megfelelő könyvek jelenjenek meg.

Használd a `filter()` és `includes()` metódusokat.

---

### 12. Kategória szerinti szűrés

A könyvek rendelkezzenek:

```jsx
category;
```

tulajdonsággal.

Készíts egy `select` elemet, amellyel kategória alapján szűrhető a lista.

---

### 13. Rendezés

Készíts két gombot:

```text
Cím szerint növekvő
Cím szerint csökkenő
```

A könyvlistát ezek alapján rendezd.

Ügyelj arra, hogy a state tömbjét közvetlenül ne módosítsd.

---

### 14. Üres lista kezelése

Ha a könyvlista üres:

```text
Nincs könyv a listában.
```

jelenjen meg.

Ha vannak könyvek, jelenjen meg a könyvlista.

Használj ternáris operátort.

---

### 15. Könyvek száma

Jelenítsd meg:

```text
Könyvek száma: 5
```

formában a lista aktuális elemszámát.

Ha nincs könyv, a megfelelő szöveg akkor is legyen kezelve.

---

### 16. Több elem kijelölése

Készíts egy terméklistát checkboxokkal.

A felhasználó több terméket is kijelölhessen.

A kijelölt termékek `id` értékeit külön state tömbben tárold.

---

### 17. Kijelölt elemek törlése

Az előző feladatot egészítsd ki egy:

```text
Kijelölt elemek törlése
```

gombbal.

A gomb az összes kijelölt elemet távolítsa el a listából.

---

### 18. Kosár

Készíts terméklistát `Kosárba` gombokkal.

A gomb megnyomásakor az adott termék kerüljön a kosárba.

Jelenítsd meg külön a kosár tartalmát.

---

### 19. Dinamikus lista komponensekkel

Oszd fel az alkalmazást legalább három komponensre:

```text
App
 ├── AddItem
 ├── ItemList
 └── Item
```

A listaelemek kezelését a szülőkomponensben végezd, a szükséges függvényeket pedig props-ként add át a gyermekkomponenseknek.

---

### 20. Komplex dinamikus könyvkezelő alkalmazás

Készíts egy teljes dinamikus könyvkezelő alkalmazást.

Legyen benne:

- könyvek hozzáadása,
- könyvek törlése,
- könyvek módosítása,
- könyvek keresése,
- kategória szerinti szűrés,
- cím szerinti rendezés,
- könyv elérhetőségének módosítása,
- több könyv kijelölése,
- kijelölt könyvek törlése,
- üres lista kezelése,
- könyvek számának megjelenítése.

A megoldás során használd:

```text
useState
map()
filter()
find()
includes()
sort()
spread operátor
key
eseménykezelők
props
feltételes renderelés
```

A cél az, hogy egyetlen alkalmazásban együtt gyakorold a **state-kezelést, a tömbök módosítását, a dinamikus renderelést és a komponensek közötti adatátadást**.
