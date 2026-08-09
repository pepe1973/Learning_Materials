# Hogyan valósítjuk meg a `GET metódust`, ha az adatokat egy `json állományból` kapjuk?

Ha az adatokat **egy JSON állományban** tároljuk, akkor a **GET** metódus feladata, hogy:

1. beolvassa a JSON fájlt;
2. JavaScript objektummá alakítsa;
3. szükség esetén feldolgozza az adatokat;
4. JSON formátumban visszaküldje a kliensnek.

Ez gyakori megoldás kisebb alkalmazásokban, gyakorlóprojektekben vagy olyan esetekben, amikor még nem használunk adatbázist.

---

# Projektstruktúra

```text
express-app/
│
├── data/
│   └── books.json
│
├── routes/
│   └── books.js
│
├── app.js
└── server.js
```

---

# A JSON állomány

`data/books.json`

```json
[
    {
        "id": 1,
        "title": "Node.js",
        "author": "Péter"
    },
    {
        "id": 2,
        "title": "Express.js",
        "author": "János"
    },
    {
        "id": 3,
        "title": "JavaScript",
        "author": "Anna"
    }
]
```

---

# 1. Az összes adat lekérése

```javascript
import express from 'express';
import { readFile } from 'node:fs/promises';

const router = express.Router();

router.get('/', async (req, res) => {
    try {
        const json = await readFile('./data/books.json', 'utf-8');

        const books = JSON.parse(json);

        res.json(books);
    } catch (err) {
        res.status(500).json({
            error: err.message,
        });
    }
});

export default router;
```

---

# Mi történik?

```text
GET /books
      │
      ▼
books.json
      │
      ▼
readFile()
      │
      ▼
JSON.parse()
      │
      ▼
JavaScript objektum
      │
      ▼
res.json()
      │
      ▼
HTTP válasz
```

---

# A válasz

```json
[
    {
        "id": 1,
        "title": "Node.js",
        "author": "Péter"
    },
    {
        "id": 2,
        "title": "Express.js",
        "author": "János"
    }
]
```

---

# 2. Egyetlen könyv lekérése

Route:

```javascript
router.get('/:id', async (req, res) => {
    try {
        const json = await readFile('./data/books.json', 'utf8');

        const books = JSON.parse(json);

        const id = Number(req.params.id);

        const book = books.find((book) => book.id === id);

        if (!book) {
            return res.status(404).json({
                error: 'A könyv nem található.',
            });
        }

        res.json(book);
    } catch (err) {
        res.status(500).json({
            error: err.message,
        });
    }
});
```

---

# Mi történik?

```text
GET /books/2
        │
        ▼
books.json
        │
        ▼
JSON.parse()
        │
        ▼
find()
        │
        ▼
res.json()
```

---

# A válasz

```json
{
    "id": 2,
    "title": "Express.js",
    "author": "János"
}
```

---

# 3. Szűrés Query paraméterrel

Kérés:

```text
GET /books?author=Péter
```

Route:

```javascript
router.get('/', async (req, res) => {
    try {
        const json = await readFile('./data/books.json', 'utf8');

        const books = JSON.parse(json);

        if (req.query.author) {
            const result = books.filter(
                (book) => book.author === req.query.author,
            );

            return res.json(result);
        }

        res.json(books);
    } catch (err) {
        res.status(500).json({
            error: err.message,
        });
    }
});
```

---

# Mi történik?

```text
GET /books?author=Péter
        │
        ▼
books.json
        │
        ▼
filter()
        │
        ▼
Csak Péter könyvei
        │
        ▼
JSON válasz
```

---

# 4. Controller használata (ajánlott)

## `controllers/booksController.js`

```javascript
import { readFile } from 'node:fs/promises';

export async function getBooks(req, res) {
    try {
        const json = await readFile('./data/books.json', 'utf8');

        const books = JSON.parse(json);

        res.json(books);
    } catch (err) {
        res.status(500).json({
            error: err.message,
        });
    }
}
```

---

## `routes/books.js`

```javascript
import express from 'express';
import { getBooks } from '../controllers/booksController.js';

const router = express.Router();

router.get('/', getBooks);

export default router;
```

Ez a megoldás jobban illeszkedik az MVC felépítéshez.

---

# Miért használjuk a `readFile()` metódust?

A fájl olvasása **I/O művelet**, amely időigényes lehet, ezért a `node:fs/promises` modul `readFile()` függvényét `await`-tel használjuk.

```javascript
const json = await readFile('./data/books.json', 'utf8');
```

Ez nem blokkolja a Node.js eseménykezelő ciklusát (event loop), így a szerver közben más kéréseket is kiszolgálhat.

---

# Miért kell a `JSON.parse()`?

A `readFile()` szöveget ad vissza:

```text
"[{\"id\":1,\"title\":\"Node.js\"}]"
```

A `JSON.parse()` ezt JavaScript objektummá alakítja:

```javascript
[
    {
        id: 1,
        title: 'Node.js',
    },
];
```

Ezután már használhatjuk a JavaScript tömbműveleteit, például:

- `find()`
- `filter()`
- `map()`
- `forEach()`

---

# Miért a `res.json()`?

A `res.json()`:

- automatikusan JSON szöveggé alakítja az objektumot (`JSON.stringify()`);
- beállítja a `Content-Type: application/json` fejlécet;
- elküldi a választ a kliensnek.

Például:

```javascript
res.json(books);
```

---

# Az adatok útja

```text
HTTP GET kérés
       │
       ▼
Express Route
       │
       ▼
Controller
       │
       ▼
readFile()
       │
       ▼
books.json
       │
       ▼
JSON.parse()
       │
       ▼
JavaScript objektum
       │
       ▼
res.json()
       │
       ▼
HTTP válasz
```

---

# Összefoglalás

Ha az adatokat egy **JSON állományban** tároljuk, akkor a GET metódus általában a `node:fs/promises` modul `readFile()` függvényével beolvassa a fájlt, a `JSON.parse()` segítségével JavaScript objektummá alakítja az adatokat, majd a `res.json()` metódussal visszaküldi őket a kliensnek. Egyetlen elem lekérésekor a beolvasott tömbön `find()`, több elem szűrésére pedig `filter()` használható. Kisebb és tanulási projektekhez ez a megoldás jól használható, de nagyobb alkalmazásokban a JSON fájl helyét általában adatbázis veszi át, miközben a route és a controller felépítése nagyrészt változatlan marad.
