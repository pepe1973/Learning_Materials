# Hogyan valósítjuk meg a `DELETE metódust`, ha az adatokat egy `json állományból` töröljük?

A **DELETE** metódus feladata, hogy **egy meglévő erőforrást töröljön**. Ha az adatokat egy **JSON állományban** tároljuk, akkor a DELETE kérés feldolgozása a következő lépésekből áll:

1. a törlendő elem azonosítójának kiolvasása az URL-ből;
2. a JSON fájl beolvasása;
3. a JSON szöveg JavaScript objektummá alakítása;
4. a törlendő elem megkeresése;
5. az elem eltávolítása a tömbből;
6. a módosított tömb visszaírása a JSON fájlba;
7. megfelelő HTTP válasz küldése.

---

# A folyamat

```text
HTTP DELETE kérés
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
Elem törlése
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
    },
    {
        "id": 3,
        "title": "JavaScript",
        "author": "Anna"
    }
]
```

---

# A route

```javascript
import express from 'express';
import { deleteBook } from '../controllers/booksController.js';

const router = express.Router();

router.delete('/:id', deleteBook);

export default router;
```

---

# A controller

```javascript
import { readFile, writeFile } from 'node:fs/promises';

export async function deleteBook(req, res) {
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

        const deletedBook = books.splice(index, 1)[0];

        await writeFile('./data/books.json', JSON.stringify(books, null, 4));

        res.json(deletedBook);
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
DELETE /books/2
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
splice()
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
DELETE /books/2
```

---

# A fájl törlés előtt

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

# A fájl törlés után

```json
[
    {
        "id": 1,
        "title": "Node.js",
        "author": "Péter"
    },
    {
        "id": 3,
        "title": "JavaScript",
        "author": "Anna"
    }
]
```

---

# Miért használjuk a `findIndex()` metódust?

A `findIndex()` megkeresi a törlendő elem helyét a tömbben.

```javascript
const index = books.findIndex((book) => book.id === id);
```

Ha nem találja az elemet:

```javascript
if (index === -1) {
    return res.status(404).json({
        error: 'A könyv nem található.',
    });
}
```

akkor **404 Not Found** választ küldünk.

---

# Miért használjuk a `splice()` metódust?

A `splice()` közvetlenül módosítja a tömböt.

```javascript
const deletedBook = books.splice(index, 1)[0];
```

Paraméterei:

- `index` → honnan kezdődjön a törlés;
- `1` → hány elemet töröljön.

A `splice()` egy tömböt ad vissza, ezért az első (és itt egyetlen) elemet a `[0]` segítségével érjük el.

---

# Alternatív megoldás `filter()` használatával

A `filter()` nem módosítja az eredeti tömböt, hanem egy újat hoz létre.

```javascript
const updatedBooks = books.filter((book) => book.id !== id);

await writeFile('./data/books.json', JSON.stringify(updatedBooks, null, 4));
```

Ez a megoldás funkcionálisabb szemléletet követ, de ha a törölt objektumot is vissza szeretnénk küldeni, akkor külön meg kell keresni azt.

---

# Milyen választ küldjünk?

### 1. A törölt objektum visszaküldése

```javascript
res.json(deletedBook);
```

Ez hasznos lehet, ha a kliensnek szüksége van a törölt adatokra.

---

### 2. Csak sikeres státuszkód

REST API-kban gyakori megoldás:

```javascript
res.sendStatus(204);
```

A **204 No Content** azt jelenti, hogy a törlés sikeres volt, de nincs visszaküldött tartalom.

---

# Az adatok útja

```text
Kliens

    │

DELETE /books/2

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

splice()

    │

    ▼

writeFile()

    │

    ▼

HTTP válasz
```

---

# Fontos megjegyzések

A JSON fájlos adattárolás tanulási célokra egyszerű és jól szemlélteti a DELETE működését, de ugyanazok a korlátai vannak, mint a POST, PUT és PATCH esetében:

- a teljes fájlt minden kérésnél be kell olvasni;
- a teljes fájlt újra kell írni;
- több egyidejű írás ütközést okozhat;
- nagy adatmennyiségnél nem hatékony.

Éles környezetben a DELETE műveletet jellemzően adatbázis-kezelő rendszer hajtja végre.

---

# Összefoglalás

A JSON állományra épülő DELETE művelet során az Express alkalmazás a `readFile()` segítségével beolvassa az adatokat, a `JSON.parse()` metódussal JavaScript objektummá alakítja őket, majd a `findIndex()` segítségével megkeresi a törlendő elemet. Az elemet a `splice()` (vagy alternatívaként a `filter()`) segítségével eltávolítja a tömbből, végül a módosított adatokat a `writeFile()` és a `JSON.stringify()` használatával visszaírja a JSON fájlba. Sikeres törlés után visszaküldhető a törölt objektum (`200 OK`), vagy – REST API-kban gyakran alkalmazott megoldásként – elegendő egy **`204 No Content`** státuszkód is, amely jelzi, hogy a művelet sikeresen befejeződött.
