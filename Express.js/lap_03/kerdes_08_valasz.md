# Hogyan valósítjuk meg a `PUT metódust`, ha az adatokat egy `json állományba` mentjük?

A **PUT** metódus feladata, hogy **egy meglévő erőforrást teljes egészében módosítson**. Ha az adatokat egy **JSON állományban** tároljuk, akkor a PUT kérés feldolgozása a következő lépésekből áll:

1. a módosítandó elem azonosítójának kiolvasása az URL-ből;
2. a JSON fájl beolvasása;
3. a JSON szöveg JavaScript objektummá alakítása;
4. a módosítandó elem megkeresése;
5. az elem adatainak frissítése;
6. a módosított adatok visszaírása a JSON fájlba;
7. megfelelő HTTP válasz küldése.

---

# A folyamat

```text
HTTP PUT kérés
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
Adatok módosítása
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
import { updateBook } from '../controllers/booksController.js';

const router = express.Router();

router.put('/:id', updateBook);

export default router;
```

---

# A controller

```javascript
import { readFile, writeFile } from 'node:fs/promises';

export async function updateBook(req, res) {
    try {
        const json = await readFile('./data/books.json', 'utf8');

        const books = JSON.parse(json);

        const id = Number(req.params.id);

        const index = books.findIndex((book) => book.id === id);

        if (index === -1) {
            return res.status(404).json({
                error: 'A könyv nem található.',
            });
        }

        books[index] = {
            id,

            title: req.body.title,

            author: req.body.author,
        };

        await writeFile(
            './data/books.json',

            JSON.stringify(books, null, 4),
        );

        res.json(books[index]);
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
PUT /books/2
        │
        ▼
readFile()
        │
        ▼
JSON.parse()
        │
        ▼
findIndex()
        │
        ▼
Elem módosítása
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
PUT /books/2
Content-Type: application/json
```

```json
{
    "title": "Express.js 5",
    "author": "Kiss Béla"
}
```

---

# A válasz

```json
{
    "id": 2,
    "title": "Express.js 5",
    "author": "Kiss Béla"
}
```

---

# Miért használjuk a `findIndex()` metódust?

A `findIndex()` megkeresi a módosítandó elem helyét a tömbben.

```javascript
const index = books.findIndex((book) => book.id === id);
```

Ha nem találja:

```javascript
index === -1;
```

ekkor **404 Not Found** választ küldünk.

---

# Miért cseréljük le az egész objektumot?

A **PUT** jelentése:

> **A teljes erőforrást lecseréljük az új adatokra.**

Ezért készítünk egy új objektumot:

```javascript
books[index] = {
    id,

    title: req.body.title,

    author: req.body.author,
};
```

Ha valamelyik mező hiányzik a kérésből, az a PUT szemantikája szerint elveszik. Ha csak néhány mezőt szeretnénk módosítani, arra inkább a **PATCH** metódust használjuk.

---

# Adatellenőrzés

Érdemes ellenőrizni, hogy minden kötelező mező megérkezett-e.

```javascript
if (!req.body.title || !req.body.author) {
    return res.status(400).json({
        error: 'Minden mező kitöltése kötelező.',
    });
}
```

---

# A `writeFile()` szerepe

A módosított tömböt visszaírjuk a fájlba:

```javascript
await writeFile('./data/books.json', JSON.stringify(books, null, 4));
```

A `JSON.stringify(..., null, 4)` gondoskodik arról, hogy a fájl olvasható, szépen formázott maradjon.

---

# Az adatok útja

```text
Kliens

    │

PUT /books/2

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

findIndex()

    │

    ▼

Objektum cseréje

    │

    ▼

writeFile()

    │

    ▼

HTTP 200 OK
```

---

# Fontos megjegyzések

A JSON fájlos adattárolás tanulási célokra megfelelő, de nagyobb alkalmazásokban több korlátja is van:

- minden módosításkor a teljes fájlt be kell olvasni;
- a teljes fájlt újra kell írni;
- egyszerre több írási művelet ütközhet;
- nagy adatmennyiség esetén nem hatékony.

Ezért éles környezetben a PUT műveletet általában adatbázison (például MySQL, PostgreSQL vagy MongoDB) hajtják végre.

---

# Összefoglalás

A JSON állományra épülő PUT művelet során az Express alkalmazás a `readFile()` segítségével beolvassa az adatokat, a `JSON.parse()` metódussal JavaScript objektummá alakítja őket, majd a `findIndex()` segítségével megkeresi a módosítandó elemet. Ezután a teljes objektumot lecseréli az új értékekre, a `writeFile()` és a `JSON.stringify()` használatával visszaírja a módosított tömböt a fájlba, végül pedig a frissített objektumot küldi vissza a kliensnek. A PUT metódus szemantikája szerint a teljes erőforrást cseréli le, ezért részleges módosításokhoz inkább a PATCH metódus használata ajánlott.
