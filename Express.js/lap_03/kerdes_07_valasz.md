# Hogyan valósítjuk meg a `POST metódust`, ha az adatokat egy `json állományba` mentjük?

Ha az adatokat **egy JSON állományban** tároljuk, akkor a **POST** metódus feladata, hogy:

1. fogadja a kliens által küldött adatokat;
2. beolvassa a JSON állomány jelenlegi tartalmát;
3. hozzáadja az új elemet;
4. visszaírja a módosított tömböt a JSON fájlba;
5. megfelelő HTTP választ küldjön.

Ez a megoldás kiváló **tanulási célokra és kisebb projektekhez**, de nagyobb alkalmazásokban célszerű adatbázist használni.

---

# A folyamat

```text
HTTP POST kérés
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
JSON.parse()
        │
        ▼
Új elem hozzáadása
        │
        ▼
JSON.stringify()
        │
        ▼
writeFile()
        │
        ▼
HTTP válasz
```

---

# Projektstruktúra

```text
express-app/
│
├── data/
│   └── books.json
│
├── controllers/
│   └── booksController.js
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
    }
]
```

---

# 1. A JSON adatok fogadása

Először engedélyezni kell a JSON törzs (body) feldolgozását.

`app.js`

```javascript
import express from 'express';

const app = express();

app.use(express.json());
```

Az `express.json()` middleware nélkül a `req.body` üres lenne.

---

# 2. POST metódus megvalósítása

```javascript
import { readFile, writeFile } from 'node:fs/promises';

export async function createBook(req, res) {
    try {
        const json = await readFile('./data/books.json', 'utf8');

        const books = JSON.parse(json);

        const newBook = {
            id: books.length + 1,

            title: req.body.title,

            author: req.body.author,
        };

        books.push(newBook);

        await writeFile(
            './data/books.json',

            JSON.stringify(books, null, 4),
        );

        res.status(201).json(newBook);
    } catch (err) {
        res.status(500).json({
            error: err.message,
        });
    }
}
```

---

# Mi történik?

```text
POST /books
      │
      ▼
req.body
      │
      ▼
books.json
      │
      ▼
JSON.parse()
      │
      ▼
push()
      │
      ▼
JSON.stringify()
      │
      ▼
writeFile()
      │
      ▼
201 Created
```

---

# A route

```javascript
import express from 'express';
import { createBook } from '../controllers/booksController.js';

const router = express.Router();

router.post('/', createBook);

export default router;
```

---

# A kliens által küldött kérés

```http
POST /books
Content-Type: application/json
```

```json
{
    "title": "React",
    "author": "Kovács Béla"
}
```

---

# A válasz

```json
{
    "id": 3,
    "title": "React",
    "author": "Kovács Béla"
}
```

HTTP státuszkód:

```text
201 Created
```

---

# Miért használjuk a `writeFile()` metódust?

A `writeFile()` felülírja a fájl teljes tartalmát.

```javascript
await writeFile('./data/books.json', JSON.stringify(books, null, 4));
```

A `JSON.stringify()` második és harmadik paramétere:

```javascript
JSON.stringify(books, null, 4);
```

a JSON fájlt szépen formázza (4 szóközös behúzással).

---

# Adatellenőrzés

Érdemes ellenőrizni, hogy minden szükséges adat megérkezett-e.

```javascript
if (!req.body.title || !req.body.author) {
    return res.status(400).json({
        error: 'Hiányzó adatok.',
    });
}
```

---

# Azonosító generálása

A fenti példa:

```javascript
id: books.length + 1;
```

csak egyszerű tanulóprojektekhez megfelelő.

Ha egy rekordot törlünk:

```json
[{ "id": 1 }, { "id": 3 }]
```

akkor a következő `books.length + 1` értéke **3** lesz, ami ütközik egy meglévő azonosítóval.

Biztonságosabb megoldás:

```javascript
const maxId = books.reduce((max, book) => Math.max(max, book.id), 0);

const newBook = {
    id: maxId + 1,

    title: req.body.title,

    author: req.body.author,
};
```

Így az azonosító mindig egyedi marad.

---

# Fontos korlátok

A JSON fájlos tárolásnak vannak hátrányai:

- minden POST kérésnél be kell olvasni az egész fájlt;
- módosítás után az egész fájlt újra kell írni;
- több egyidejű kérés adatvesztést okozhat;
- nagy adatmennyiségnél lassú.

Ezért ezt a megoldást főként tanulási célokra vagy kis alkalmazásokhoz használják. Nagyobb rendszerekben relációs vagy NoSQL adatbázist alkalmaznak.

---

# A teljes adatút

```text
Kliens

    │

POST /books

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

Új könyv hozzáadása

    │

    ▼

JSON.stringify()

    │

    ▼

writeFile()

    │

    ▼

HTTP 201 Created
```

---

# Összefoglalás

Ha az adatokat egy **JSON állományban** tároljuk, akkor a POST metódus az `express.json()` middleware segítségével fogadja a kliens által küldött adatokat a `req.body` objektumban. Ezután a `readFile()` metódussal beolvassa a JSON fájlt, a `JSON.parse()` segítségével JavaScript objektummá alakítja, hozzáadja az új elemet, majd a `writeFile()` és a `JSON.stringify()` használatával visszaírja a teljes módosított tömböt a fájlba. Sikeres létrehozás esetén célszerű **`201 Created`** státuszkóddal visszaküldeni az újonnan létrehozott objektumot. Ez a megoldás egyszerű és jól szemlélteti a POST működését, de nagyobb alkalmazásokban a JSON fájl helyett adatbázis használata ajánlott.
