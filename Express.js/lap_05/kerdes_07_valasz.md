# # Hogyan tudunk adatokat törölni a `DELETE metódus` segítségével egy `MongoDb adatbázisból`?

A **DELETE** metódus feladata egy vagy több dokumentum törlése a MongoDB adatbázisból. Express.js alkalmazásokban ezt leggyakrabban a **Mongoose** segítségével valósítjuk meg.

A leggyakoribb törlési metódusok:

- `findByIdAndDelete()` – törlés azonosító alapján.
- `findOneAndDelete()` – egy dokumentum törlése feltétel alapján.
- `deleteOne()` – egy dokumentum törlése.
- `deleteMany()` – több dokumentum törlése.

---

# A DELETE folyamat

```text
Felhasználó

      │

Törlés gomb

      │

POST /books/123?_method=DELETE

      │

      ▼

method-override

      │

      ▼

DELETE /books/123

      │

      ▼

Express Route

      │

      ▼

Book.findByIdAndDelete()

      │

      ▼

MongoDB

      │

      ▼

Redirect

      │

      ▼

GET /books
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
│      books.ejs
│
├── server.js
│
└── public/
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

# 2. A törlés gomb

A HTML `<form>` elem nem támogatja közvetlenül a DELETE metódust, ezért a `method-override` csomagot használjuk.

```html
<form
    action="/books/<%= book._id %>?_method=DELETE"
    method="POST"
>
    <button>Törlés</button>
</form>
```

---

# 3. A method-override beállítása

Telepítés:

```bash
npm install method-override
```

Beállítás:

```javascript
import methodOverride from 'method-override';

app.use(methodOverride('_method'));
```

Most a böngésző ezt küldi:

```text
POST /books/684f1f9b?_method=DELETE
```

Az Express ezt így kezeli:

```text
DELETE /books/684f1f9b
```

---

# 4. A DELETE útvonal

```javascript
import express from 'express';
import mongoose from 'mongoose';
import Book from '../models/Book.js';

const router = express.Router();

router.delete('/:id', async (req, res) => {
    try {
        if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
            return res.status(400).render('error', {
                message: 'Érvénytelen azonosító.',
            });
        }

        const deletedBook = await Book.findByIdAndDelete(req.params.id);

        if (!deletedBook) {
            return res.status(404).render('error', {
                message: 'A könyv nem található.',
            });
        }

        res.redirect('/books');
    } catch (error) {
        console.error(error);

        res.status(500).render('error', {
            message: error.message,

            error,
        });
    }
});

export default router;
```

---

# Mi történik?

Az adatbázisban:

```json
{
    "_id": "684f1f9b",
    "title": "Node.js",
    "author": "John",
    "year": 2025
}
```

A felhasználó rákattint a **Törlés** gombra.

A Mongoose végrehajtja:

```javascript
await Book.findByIdAndDelete(req.params.id);
```

Az eredmény:

```text
A dokumentum törlődik az adatbázisból.
```

---

# Más törlési lehetőségek

## Egy dokumentum törlése feltétel alapján

```javascript
await Book.findOneAndDelete({
    title: 'Node.js',
});
```

---

## Egy dokumentum törlése

```javascript
await Book.deleteOne({
    title: 'Node.js',
});
```

---

## Több dokumentum törlése

```javascript
await Book.deleteMany({
    year: {
        $lt: 2000,
    },
});
```

Ez minden 2000 előtt megjelent könyvet töröl.

---

# Hibakeresés

## Az azonosító ellenőrzése

```javascript
console.log(req.params.id);
```

---

## A törölt dokumentum

```javascript
const deletedBook = await Book.findByIdAndDelete(req.params.id);

console.log(deletedBook);
```

Ha sikeres:

```javascript
{
    _id: "...",
    title: "Node.js",
    author: "John",
    year: 2025
}
```

Ha nem található:

```javascript
null;
```

---

## Kapcsolat ellenőrzése

```javascript
import mongoose from 'mongoose';

console.log(mongoose.connection.readyState);
```

| Érték | Jelentés                      |
| ----: | ----------------------------- |
|     0 | Nincs kapcsolat               |
|     1 | Kapcsolódva                   |
|     2 | Kapcsolódás folyamatban       |
|     3 | Kapcsolat bontása folyamatban |

---

# Gyakori hibák

## 1. Hibás ObjectId

```text
CastError: Cast to ObjectId failed
```

Megoldás:

```javascript
if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
    return res.status(400).render('error', {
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
if (!deletedBook) {
    return res.status(404).render('error', {
        message: 'A könyv nem található.',
    });
}
```

---

## 3. Hiányzik a `method-override`

Ha nincs:

```javascript
app.use(methodOverride('_method'));
```

akkor a DELETE útvonal nem fog meghívódni.

---

## 4. A JavaScript konzol ellenőrzése

```javascript
console.log('DELETE kérés érkezett.');

console.log(req.params.id);
```

---

# Törlés megerősítése

A felhasználó véletlen törlésének elkerülésére érdemes megerősítést kérni.

```html
<form
    action="/books/<%= book._id %>?_method=DELETE"
    method="POST"
    onsubmit="return confirm('Biztosan törölni szeretnéd ezt a könyvet?')"
>
    <button>Törlés</button>
</form>
```

Ha a felhasználó a **Mégse** gombra kattint, a böngésző nem küldi el a kérést.

---

# A teljes működés

```text
Törlés gomb

      │

      ▼

POST ?_method=DELETE

      │

      ▼

method-override

      │

      ▼

DELETE

      │

      ▼

findByIdAndDelete()

      │

      ▼

MongoDB

      │

      ▼

Redirect

      │

      ▼

GET /books
```

---

# Összefoglalás

A **DELETE** metódust MongoDB-ben dokumentumok törlésére használjuk. Express.js alkalmazásokban a leggyakrabban a `findByIdAndDelete()` metódussal törlünk egy dokumentumot az azonosítója alapján, de rendelkezésre állnak a `findOneAndDelete()`, `deleteOne()` és `deleteMany()` metódusok is. Böngészős űrlapok esetén a HTML korlátai miatt a DELETE kérés általában a **`method-override`** middleware segítségével valósul meg. A biztonságos működés érdekében célszerű ellenőrizni az `ObjectId` érvényességét, kezelni a hiányzó dokumentumokat (`404`), naplózni a hibákat, és a törlés előtt megerősítést kérni a felhasználótól. Ez egy robusztus és felhasználóbarát megoldást eredményez.
