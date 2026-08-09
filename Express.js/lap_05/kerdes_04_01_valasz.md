# Hogyan tudunk adatokat menteni a `POST metódus` segítségével egy `MongoDb adatbázisba`?

A **POST** metódus feladata új adatok létrehozása és elmentése az adatbázisba. Express.js és MongoDB esetén ez általában azt jelenti, hogy a felhasználó egy HTML űrlapon adatokat küld, az Express kiolvassa az adatokat a `req.body` objektumból, majd a **Mongoose modell** segítségével új dokumentumot hoz létre és ment a MongoDB adatbázisba.

---

# A folyamat

```text
Felhasználó

      │

HTML űrlap

      │

POST /books

      │

      ▼

Express Route

      │

      ▼

req.body

      │

      ▼

new Book()

      │

      ▼

book.save()

      │

      ▼

MongoDB

      │

      ▼

Redirect vagy új oldal
```

---

# Projektstruktúra

```text
projekt/
│
├── app.js
├── server.js
│
├── models/
│      Book.js
│
├── routes/
│      books.js
│
├── views/
│      books.ejs
│      addBook.ejs
│      error.ejs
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

# 2. A middleware

Az űrlap adatai csak akkor kerülnek a `req.body` objektumba, ha engedélyezzük azok feldolgozását.

```javascript
app.use(
    express.urlencoded({
        extended: true,
    }),
);
```

Ha JSON adatokat is fogadunk:

```javascript
app.use(express.json());
```

---

# 3. Az adatbeviteli űrlap

`views/addBook.ejs`

```html
<!DOCTYPE html>

<html>
    <head>
        <title>Új könyv</title>
    </head>

    <body>
        <h1>Új könyv felvétele</h1>

        <form
            action="/books"
            method="POST"
        >
            <label>Cím</label>

            <input
                type="text"
                name="title"
            />

            <br /><br />

            <label>Szerző</label>

            <input
                type="text"
                name="author"
            />

            <br /><br />

            <label>Év</label>

            <input
                type="number"
                name="year"
            />

            <br /><br />

            <button>Mentés</button>
        </form>
    </body>
</html>
```

---

# 4. Az űrlap megjelenítése

```javascript
router.get('/new', (req, res) => {
    res.render('addBook');
});
```

---

# 5. A POST metódus

```javascript
import express from 'express';
import Book from '../models/Book.js';

const router = express.Router();

router.post('/', async (req, res) => {
    try {
        const book = new Book({
            title: req.body.title,

            author: req.body.author,

            year: req.body.year,
        });

        await book.save();

        res.redirect('/books');
    } catch (error) {
        console.error(error);

        res.status(500).render('error', {
            message: 'Nem sikerült elmenteni a könyvet.',

            error,
        });
    }
});

export default router;
```

---

# Mi történik?

A felhasználó kitölti:

```text
title  = Node.js

author = John

year   = 2026
```

A `req.body` tartalma:

```javascript
{
    title: "Node.js",
    author: "John",
    year: "2026"
}
```

Létrejön az objektum:

```javascript
const book = new Book({
    title: req.body.title,

    author: req.body.author,

    year: req.body.year,
});
```

Majd:

```javascript
await book.save();
```

A MongoDB-be kerül:

```json
{
    "_id": "...",
    "title": "Node.js",
    "author": "John",
    "year": 2026
}
```

---

# Egyszerűbb változat

Nem kötelező külön objektumot létrehozni.

```javascript
await Book.create({
    title: req.body.title,

    author: req.body.author,

    year: req.body.year,
});
```

A `Book.create()` belsőleg létrehozza a dokumentumot és el is menti azt.

---

# Validáció

A modell:

```javascript
title: {

    type: String,

    required: true

}
```

Ha a felhasználó nem ír címet:

```text
title = ""
```

A `save()` hibát dob.

Ezért célszerű előtte ellenőrizni:

```javascript
if (!req.body.title) {
    return res.status(400).render('error', {
        message: 'A cím megadása kötelező.',
    });
}
```

---

# Hibakeresés

## A beküldött adatok

```javascript
console.log(req.body);
```

Kimenet:

```javascript
{
    title: "Node.js",

    author: "John",

    year: "2026"
}
```

---

## A létrejött objektum

```javascript
const book = new Book({
    title: req.body.title,

    author: req.body.author,

    year: req.body.year,
});

console.log(book);
```

---

## A mentés után

```javascript
await book.save();

console.log('Mentés sikeres.');
```

---

# Gyakori hibák

## 1. A `req.body` üres

```javascript
{
}
```

Ennek oka általában, hogy hiányzik:

```javascript
app.use(
    express.urlencoded({
        extended: true,
    }),
);
```

---

## 2. A `name` attribútum hiányzik

Helytelen:

```html
<input type="text" />
```

Helyes:

```html
<input
    type="text"
    name="title"
/>
```

---

## 3. Validációs hiba

```
ValidationError
```

Például hiányzik egy kötelező mező (`required: true`).

---

## 4. Nincs adatbázis kapcsolat

```
MongooseServerSelectionError
```

Ilyenkor ellenőrizni kell:

- fut-e a MongoDB szerver;
- helyes-e a `MONGO_URI`;
- sikeresen lefutott-e a `mongoose.connect()`.

---

# A teljes működés

```text
HTML Form

      │

POST /books

      │

      ▼

Express

      │

      ▼

req.body

      │

      ▼

new Book()

      │

      ▼

save()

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

# A POST metódus és a GET metódus kapcsolata

A POST művelet sikeres végrehajtása után gyakori megoldás az átirányítás:

```javascript
res.redirect('/books');
```

Ennek hatására a böngésző egy új **GET** kérést küld a `/books` útvonalra, amely lekérdezi az immár frissített adatokat, és megjeleníti a könyvlistát. Ez a **POST–Redirect–GET (PRG)** minta, amely megakadályozza, hogy az oldal frissítésekor ugyanaz az űrlap többször is beküldésre kerüljön.

---

# Összefoglalás

A **POST** metódus segítségével új dokumentumokat menthetünk a MongoDB adatbázisba. Az űrlapból érkező adatokat az Express a `req.body` objektumba helyezi, amelyhez az `express.urlencoded()` (és szükség esetén az `express.json()`) middleware használata szükséges. A Mongoose modellből létrehozott új példány (`new Book()`) a `save()` metódussal, vagy egyszerűbben a `Book.create()` segítségével menthető az adatbázisba. A megbízható működés érdekében célszerű validálni a bemenetet, `try...catch` blokkal kezelni a hibákat, és sikeres mentés után a felhasználót átirányítani egy GET útvonalra a **POST–Redirect–GET** minta szerint.
