# Hogyan valósítjuk meg a `PATCH metódust`, ha az adatokat egy `json állományba` mentjük?

A **PATCH** metódus feladata, hogy **egy meglévő erőforrásnak csak a megadott mezőit módosítsa**. Ez a legfontosabb különbség a PUT metódushoz képest:

- **PUT** → a teljes objektumot lecseréli.
- **PATCH** → csak a megadott mezőket módosítja, a többit változatlanul hagyja.

Ha az adatokat egy **JSON állományban** tároljuk, akkor a PATCH kérés feldolgozása a következő lépésekből áll:

1. a módosítandó elem azonosítójának kiolvasása az URL-ből;
2. a JSON fájl beolvasása;
3. a JSON szöveg JavaScript objektummá alakítása;
4. a módosítandó elem megkeresése;
5. csak a kapott mezők frissítése;
6. a módosított adatok visszaírása a JSON fájlba;
7. a frissített objektum visszaküldése.

---

# A folyamat

```text
HTTP PATCH kérés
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
Elem megkeresése
        │
        ▼
Csak a megadott mezők módosítása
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

# A route

```javascript
import express from 'express';
import { patchBook } from '../controllers/booksController.js';

const router = express.Router();

router.patch('/:id', patchBook);

export default router;
```

---

# A controller

```javascript
import { readFile, writeFile } from 'node:fs/promises';

export async function patchBook(req, res) {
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

        if (req.body.title !== undefined) {
            book.title = req.body.title;
        }

        if (req.body.author !== undefined) {
            book.author = req.body.author;
        }

        await writeFile('./data/books.json', JSON.stringify(books, null, 4));

        res.json(book);
    } catch (err) {
        res.status(500).json({
            error: err.message,
        });
    }
}
```

---

# Mit történik?

```text
PATCH /books/2
         │
         ▼
readFile()
         │
         ▼
JSON.parse()
         │
         ▼
find()
         │
         ▼
Csak a title mező módosítása
         │
         ▼
writeFile()
         │
         ▼
HTTP 200 OK
```

---

# A kliens kérése

```http
PATCH /books/2
Content-Type: application/json
```

```json
{
    "title": "Express.js 5"
}
```

---

# A fájl módosítás előtt

```json
{
    "id": 2,
    "title": "Express.js",
    "author": "János"
}
```

---

# A fájl módosítás után

```json
{
    "id": 2,
    "title": "Express.js 5",
    "author": "János"
}
```

Figyeld meg, hogy az `author` mező **nem változott**, mert a kliens nem küldött rá új értéket.

---

# Egyszerűbb megoldás `Object.assign()` használatával

Ha biztosak vagyunk abban, hogy a kliens csak módosítható mezőket küld, akkor használhatjuk az `Object.assign()` metódust.

```javascript
Object.assign(book, req.body);
```

Ez automatikusan bemásolja a `req.body` mezőit a meglévő objektumba.

Teljes példa:

```javascript
const book = books.find((book) => book.id === id);

if (!book) {
    return res.status(404).json({
        error: 'A könyv nem található.',
    });
}

Object.assign(book, req.body);

await writeFile('./data/books.json', JSON.stringify(books, null, 4));

res.json(book);
```

**Megjegyzés:** Éles alkalmazásokban ajánlott csak az engedélyezett mezőket frissíteni, hogy például az `id` mezőt ne lehessen véletlenül módosítani.

---

# PUT és PATCH összehasonlítása

| Jellemző                  | PUT | PATCH |
| ------------------------- | --- | ----- |
| Teljes objektum cseréje   | ✔️  | ❌    |
| Részleges módosítás       | ❌  | ✔️    |
| Hiányzó mezők megmaradnak | ❌  | ✔️    |
| Gyakori REST API-kban     | ✔️  | ✔️    |

---

# Az adatok útja

```text
Kliens

    │

PATCH /books/2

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

find()

    │

    ▼

Részleges módosítás

    │

    ▼

writeFile()

    │

    ▼

HTTP 200 OK
```

---

# Fontos megjegyzések

A JSON fájlos adattárolás oktatási célokra egyszerű és jól szemlélteti a PATCH működését, de ugyanazok a korlátai vannak, mint a POST és PUT esetében:

- a teljes fájlt minden kérésnél be kell olvasni;
- a teljes fájlt újra kell írni;
- több egyidejű írás ütközést okozhat;
- nagy adatmennyiségnél nem hatékony.

---

# Összefoglalás

A JSON állományra épülő PATCH művelet során az Express alkalmazás beolvassa a JSON fájlt, megkeresi a módosítandó objektumot, majd **csak a kliens által megadott mezőket frissíti**, a többi adatot változatlanul hagyja. A módosított tömböt ezután a `writeFile()` segítségével visszaírja a fájlba, és a frissített objektumot küldi vissza a kliensnek. A PATCH metódus ezért ideális részleges módosításokhoz, míg a PUT akkor ajánlott, amikor a teljes erőforrást szeretnénk lecserélni.
