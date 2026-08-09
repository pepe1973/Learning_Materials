# Hogyan tudunk adatokat módosítani a `PATCH metódus` segítségével egy `MongoDb adatbázisban`?

A **PATCH** metódus feladata egy meglévő dokumentum **részleges módosítása**. A PUT metódussal ellentétben a PATCH esetén **csak azokat a mezőket küldjük el, amelyeket valóban módosítani szeretnénk**.

Például ha csak a könyv megjelenési évét szeretnénk módosítani, akkor elegendő csak a `year` mezőt elküldeni.

---

# PUT és PATCH összehasonlítása

| PUT                           | PATCH                               |
| ----------------------------- | ----------------------------------- |
| Teljes erőforrás frissítése   | Csak a módosítandó mezők frissítése |
| Általában minden mezőt elküld | Csak a változott mezőket küldi      |
| Nagyobb adatforgalom          | Kisebb adatforgalom                 |
| Teljes objektumot vár         | Részleges objektumot vár            |

---

# A folyamat

```text
Felhasználó

      │

PATCH /books/:id

      │

      ▼

Express Route

      │

      ▼

req.body

      │

      ▼

Book.findByIdAndUpdate()

      │

      ▼

MongoDB

      │

      ▼

Válasz
```

---

# Projektstruktúra

```text
projekt/
│
├── models/
│      Book.js
│
├── routes/
│      books.js
│
├── views/
│      editBook.ejs
│
└── server.js
```

---

# 1. A modell

```javascript
import mongoose from 'mongoose';

const bookSchema = new mongoose.Schema({
    title: {
        type: String,

        required: true,
    },

    author: {
        type: String,

        required: true,
    },

    year: Number,
});

export default mongoose.model('Book', bookSchema);
```

---

# 2. PATCH útvonal

```javascript
import express from 'express';
import mongoose from 'mongoose';
import Book from '../models/Book.js';

const router = express.Router();

router.patch('/:id', async (req, res) => {
    try {
        if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
            return res.status(400).json({
                message: 'Érvénytelen azonosító.',
            });
        }

        const updatedBook = await Book.findByIdAndUpdate(
            req.params.id,

            req.body,

            {
                new: true,

                runValidators: true,
            },
        );

        if (!updatedBook) {
            return res.status(404).json({
                message: 'A könyv nem található.',
            });
        }

        res.status(200).json(updatedBook);
    } catch (error) {
        console.error(error);

        res.status(500).json({
            message: error.message,
        });
    }
});

export default router;
```

---

# Mi történik?

Az adatbázisban eredetileg:

```json
{
    "_id": "684f1f9b",
    "title": "Node.js",
    "author": "John",
    "year": 2024
}
```

A kliens elküldi:

```json
{
    "year": 2026
}
```

A `req.body` tartalma:

```javascript
{
    year: 2026;
}
```

A `findByIdAndUpdate()` csak ezt a mezőt módosítja.

Az eredmény:

```json
{
    "_id": "684f1f9b",
    "title": "Node.js",
    "author": "John",
    "year": 2026
}
```

A `title` és az `author` változatlan marad.

---

# Csak egy mező módosítása

```javascript
await Book.findByIdAndUpdate(
    req.params.id,

    {
        year: req.body.year,
    },

    {
        new: true,
    },
);
```

---

# Több mező módosítása

```javascript
await Book.findByIdAndUpdate(
    req.params.id,

    {
        title: req.body.title,

        year: req.body.year,
    },

    {
        new: true,
    },
);
```

---

# Hibakeresés

## Az azonosító ellenőrzése

```javascript
console.log(req.params.id);
```

---

## A módosítandó adatok

```javascript
console.log(req.body);
```

Példa:

```javascript
{
    year: 2026;
}
```

---

## A módosított dokumentum

```javascript
const updatedBook = await Book.findByIdAndUpdate(...);

console.log(updatedBook);
```

---

# Gyakori hibák

## 1. Hibás ObjectId

```
CastError: Cast to ObjectId failed
```

Megoldás:

```javascript
if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
    return res.status(400).json({
        message: 'Érvénytelen azonosító.',
    });
}
```

---

## 2. A dokumentum nem létezik

```javascript
null;
```

Megoldás:

```javascript
if (!updatedBook) {
    return res.status(404).json({
        message: 'A könyv nem található.',
    });
}
```

---

## 3. Validációs hiba

Ha például a séma szerint a `title` kötelező, és a kliens ezt küldi:

```json
{
    "title": ""
}
```

akkor a `runValidators: true` miatt a Mongoose hibát dob.

---

## 4. Üres kérés

Ha a kliens ezt küldi:

```json
{}
```

akkor valójában nincs mit módosítani.

Ezt érdemes külön kezelni:

```javascript
if (Object.keys(req.body).length === 0) {
    return res.status(400).json({
        message: 'Nincs módosítandó adat.',
    });
}
```

---

# PATCH kérés példája

```http
PATCH /books/684f1f9b
Content-Type: application/json
```

```json
{
    "year": 2026
}
```

---

# A teljes folyamat

```text
PATCH /books/:id

        │

        ▼

req.body

        │

        ▼

findByIdAndUpdate()

        │

        ▼

MongoDB

        │

        ▼

Módosított dokumentum

        │

        ▼

JSON válasz
```

---

# PATCH HTML űrlappal

A HTML `<form>` elem **nem támogatja közvetlenül a PATCH metódust**, ezért ugyanúgy, mint a PUT esetében, a `method-override` csomagot használhatjuk.

Példa:

```html
<form
    action="/books/<%= book._id %>?_method=PATCH"
    method="POST"
>
    <input
        name="year"
        type="number"
        value="<%= book.year %>"
    />

    <button>Mentés</button>
</form>
```

Az Express beállítása:

```javascript
import methodOverride from 'method-override';

app.use(methodOverride('_method'));
```

---

# Összefoglalás

A **PATCH** metódust meglévő dokumentumok **részleges módosítására** használjuk. A kliens csak a változtatni kívánt mezőket küldi el, az Express pedig ezeket a `req.body` objektumból olvassa ki. A Mongoose `findByIdAndUpdate()` metódusa a megadott mezőket frissíti, miközben a többi mező változatlan marad. A megbízható működés érdekében célszerű ellenőrizni az `ObjectId` érvényességét, kezelni az üres kéréseket és a hiányzó dokumentumokat, valamint a `runValidators: true` opcióval a séma szerinti validációt is lefuttatni. Ha böngészős űrlapot használunk, a PATCH kérés megvalósításához a `method-override` middleware nyújt egyszerű és szabványos megoldást.
