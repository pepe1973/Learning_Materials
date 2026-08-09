# Hogyan tudunk adatokat lekérni a `GET metódus` segítségével egy `MongoDb adatbázisból`?

Ha **Express.js + EJS** alkalmazást készítünk, akkor a **GET** metódus nem JSON választ küld vissza, hanem a MongoDB-ből lekérdezett adatokat egy **EJS sablonnak** adja át a `res.render()` metódus segítségével.

Ez a hagyományos szerveroldali renderelés (Server Side Rendering – SSR) egyik leggyakoribb módja.

---

# A folyamat

```text
Böngésző

      │

GET /books

      │

      ▼

Express Route

      │

      ▼

Book.find()

      │

      ▼

MongoDB

      │

      ▼

books tömb

      │

      ▼

res.render("books", { books })

      │

      ▼

books.ejs

      │

      ▼

HTML

      │

      ▼

Böngésző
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
│
└── public/
```

---

# 1. Modell

`models/Book.js`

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

# 2. Route

`routes/books.js`

```javascript
import express from 'express';
import Book from '../models/Book.js';

const router = express.Router();

router.get('/', async (req, res) => {
    try {
        const books = await Book.find();

        res.render('books', {
            books,
        });
    } catch (error) {
        console.error(error);

        res.status(500).render('error', {
            message: 'Nem sikerült lekérdezni az adatokat.',

            error,
        });
    }
});

export default router;
```

---

# Mi történik?

```javascript
const books = await Book.find();
```

például ezt adja vissza:

```javascript
[
    {
        title: 'Node.js',

        author: 'John',

        year: 2025,
    },

    {
        title: 'Express',

        author: 'Peter',

        year: 2024,
    },
];
```

Ezután:

```javascript
res.render('books', {
    books,
});
```

ugyanaz, mint

```javascript
res.render('books', {
    books: books,
});
```

---

# 3. Az EJS állomány

`views/books.ejs`

```html
<!DOCTYPE html>

<html>
    <head>
        <title>Könyvek</title>
    </head>

    <body>
        <h1>Könyvek listája</h1>

        <ul>
            <% books.forEach(book => { %>

            <li>
                <strong><%= book.title %></strong>

                <br />

                Szerző: <%= book.author %>

                <br />

                Év: <%= book.year %>
            </li>

            <br />

            <% }) %>
        </ul>
    </body>
</html>
```

---

# A böngészőben megjelenő HTML

```html
<h1>Könyvek listája</h1>

<ul>
    <li>
        <strong>Node.js</strong>

        <br />

        Szerző: John

        <br />

        Év: 2025
    </li>

    <li>
        <strong>Express</strong>

        <br />

        Szerző: Peter

        <br />

        Év: 2024
    </li>
</ul>
```

---

# Hibakezelés

```javascript
router.get('/', async (req, res) => {
    try {
        const books = await Book.find();

        res.render('books', {
            books,
        });
    } catch (error) {
        console.error(error);

        res.status(500).render('error', {
            message: 'Adatbázis hiba.',

            error,
        });
    }
});
```

---

# Hibakeresés

## Lekérdezett adatok

```javascript
const books = await Book.find();

console.log(books);
```

Konzol:

```text
[
  {
    title: 'Node.js',
    author: 'John',
    year: 2025
  }
]
```

---

## Kérés ellenőrzése

```javascript
console.log(req.method);

console.log(req.url);
```

Kimenet:

```text
GET

/books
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

# Üres adatbázis kezelése

```javascript
router.get('/', async (req, res) => {
    try {
        const books = await Book.find();

        res.render('books', {
            books,
        });
    } catch (error) {
        res.status(500).render('error', {
            message: error.message,

            error,
        });
    }
});
```

`books.ejs`

```html
<h1>Könyvek</h1>

<% if(books.length === 0) { %>

<p>Nincs megjeleníthető könyv.</p>

<% } else { %>

<ul>
    <% books.forEach(book => { %>

    <li><%= book.title %></li>

    <% }) %>
</ul>

<% } %>
```

---

# Egy könyv megjelenítése

## Route

```javascript
router.get('/:id', async (req, res) => {
    try {
        const book = await Book.findById(req.params.id);

        if (!book) {
            return res.status(404).render('error', {
                message: 'A könyv nem található.',
            });
        }

        res.render('book', {
            book,
        });
    } catch (error) {
        console.error(error);

        res.status(500).render('error', {
            message: error.message,

            error,
        });
    }
});
```

---

## book.ejs

```html
<h1><%= book.title %></h1>

<p>Szerző: <%= book.author %></p>

<p>Megjelenés: <%= book.year %></p>
```

---

# Egyszerű hibaoldal

`views/error.ejs`

```html
<!DOCTYPE html>

<html>
    <head>
        <title>Hiba</title>
    </head>

    <body>
        <h1>Hiba történt</h1>

        <p><%= message %></p>
    </body>
</html>
```

---

# A teljes folyamat

```text
Felhasználó

      │

GET /books

      │

      ▼

Express Router

      │

      ▼

try

      │

      ▼

Book.find()

      │

      ▼

MongoDB

      │

      ▼

books[]

      │

      ▼

res.render()

      │

      ▼

books.ejs

      │

      ▼

HTML

      │

      ▼

Böngésző
```

---

# Összefoglalás

Ha az adatokat **EJS sablonban szeretnénk megjeleníteni**, akkor a GET útvonal a Mongoose segítségével lekérdezi a dokumentumokat (például `Book.find()`), majd a `res.render("books", { books })` metódussal átadja őket a `books.ejs` nézetnek. Az EJS a kapott adatokból HTML oldalt generál, amelyet az Express visszaküld a böngészőnek. A megbízható működés érdekében célszerű a lekérdezést `try...catch` blokkban végrehajtani, a hibákat naplózni (`console.error()`), valamint hiba esetén egy külön `error.ejs` nézetet megjeleníteni. Ez a szerveroldali renderelés egyik leggyakoribb és legáttekinthetőbb megoldása Express.js és MongoDB alkalmazásokban.
