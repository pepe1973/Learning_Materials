# Hogyan tudunk adatokat módosítani a `PUT metódus` segítségével egy `MongoDb adatbázisban`?

Ha a **validálás egy statikus JavaScript állományban** történik, akkor a PUT művelet folyamata nagyon hasonló a POST metódushoz. A különbség csupán az, hogy nem új dokumentumot hozunk létre, hanem egy meglévőt módosítunk.

Fontos azonban kiemelni:

> **A kliensoldali validálás (statikus JavaScript) csak a felhasználói élményt javítja. A szerveroldali validálás továbbra is kötelező.**

---

# A folyamat

```text
Felhasználó

      │

Szerkesztő űrlap

      │

      ▼

validator.js

      │

      ├── Hiba
      │      │
      │      ▼
      │  event.preventDefault()
      │
      └── Rendben
             │
             ▼

POST /books/123?_method=PUT

             │

             ▼

method-override

             │

             ▼

PUT /books/123

             │

             ▼

Express

             │

             ▼

Szerveroldali validálás

             │

             ▼

MongoDB
```

---

# Projektstruktúra

```text
projekt/
│
├── public/
│      └── js/
│             validator.js
│
├── views/
│      editBook.ejs
│
├── routes/
│      books.js
│
├── models/
│      Book.js
│
└── server.js
```

---

# 1. Az EJS oldal

```html
<!DOCTYPE html>

<html>
    <head>
        <title>Könyv szerkesztése</title>
    </head>

    <body>
        <h1>Könyv módosítása</h1>

        <form
            id="bookForm"
            action="/books/<%= book._id %>?_method=PUT"
            method="POST"
        >
            <input
                id="title"
                name="title"
                value="<%= book.title %>"
            />

            <br /><br />

            <input
                id="author"
                name="author"
                value="<%= book.author %>"
            />

            <br /><br />

            <input
                id="year"
                name="year"
                type="number"
                value="<%= book.year %>"
            />

            <br /><br />

            <button>Mentés</button>
        </form>

        <script src="/js/validator.js"></script>
    </body>
</html>
```

---

# 2. A statikus JavaScript

`public/js/validator.js`

```javascript
const form = document.querySelector('#bookForm');

form.addEventListener('submit', function (event) {
    const title = document.querySelector('#title').value.trim();

    const author = document.querySelector('#author').value.trim();

    const year = Number(document.querySelector('#year').value);

    if (title === '') {
        alert('A cím megadása kötelező!');

        event.preventDefault();

        return;
    }

    if (author === '') {
        alert('A szerző megadása kötelező!');

        event.preventDefault();

        return;
    }

    if (year < 1900 || year > 2100) {
        alert('Érvénytelen évszám!');

        event.preventDefault();

        return;
    }
});
```

---

# Mi történik?

A felhasználó ezt írja:

```text
Cím =

Szerző = Kovács

Év = 2025
```

A JavaScript ezt érzékeli:

```javascript
title === '';
```

Majd:

```javascript
alert('A cím megadása kötelező!');
```

Ezután:

```javascript
event.preventDefault();
```

Az űrlap **nem kerül elküldésre**, így a szerver nem kap PUT kérést.

---

# Ha minden adat megfelelő

A böngésző elküldi:

```text
POST /books/684f1f9b?_method=PUT
```

A `method-override` middleware ezt átalakítja:

```text
PUT /books/684f1f9b
```

---

# 3. Az Express útvonal

```javascript
router.put('/:id', async (req, res) => {
    try {
        if (!req.body.title) {
            return res.status(400).render('error', {
                message: 'A cím kötelező.',
            });
        }

        if (!req.body.author) {
            return res.status(400).render('error', {
                message: 'A szerző kötelező.',
            });
        }

        await Book.findByIdAndUpdate(
            req.params.id,

            req.body,

            {
                new: true,

                runValidators: true,
            },
        );

        res.redirect('/books');
    } catch (error) {
        console.error(error);

        res.status(500).render('error', {
            message: error.message,
        });
    }
});
```

---

# Miért kell újra validálni?

A statikus JavaScript könnyen megkerülhető.

Például valaki küldhet egy közvetlen HTTP kérést:

```http
PUT /books/684f1f9b
```

```json
{
    "title": "",
    "author": "",
    "year": -100
}
```

Ebben az esetben a `validator.js` egyáltalán nem fut le, mert a kérés nem a böngészőből érkezik.

Ezért a szervernek minden adatot ismét ellenőriznie kell.

---

# Hibakeresés

## Ellenőrizzük, hogy betöltődött-e a JavaScript

```javascript
console.log('Validator betöltve.');
```

---

## Ellenőrizzük a beküldött adatokat

```javascript
console.log(req.body);
```

Példa:

```javascript
{
    title: "Express.js",

    author: "Péter",

    year: "2026"
}
```

---

## Ellenőrizzük az azonosítót

```javascript
console.log(req.params.id);
```

---

## Ellenőrizzük a módosított dokumentumot

```javascript
const updatedBook = await Book.findByIdAndUpdate(...);

console.log(updatedBook);
```

---

# Felhasználóbarátabb hibakezelés

Az `alert()` helyett célszerű a hibákat az űrlap mellett megjeleníteni.

```html
<p id="errorMessage"></p>
```

```javascript
const error = document.querySelector('#errorMessage');

error.textContent = 'A cím megadása kötelező!';

event.preventDefault();
```

Ez nem szakítja meg a felhasználó munkáját, és egyszerre akár több hibaüzenet is megjeleníthető.

---

# A teljes folyamat

```text
Felhasználó

      │

Szerkesztő űrlap

      │

      ▼

validator.js

      │

      ├── Hiba
      │      │
      │      ▼
      │  event.preventDefault()
      │
      └── Rendben
             │
             ▼

POST ?_method=PUT

             │

             ▼

method-override

             │

             ▼

PUT

             │

             ▼

Express

             │

             ▼

Szerveroldali validálás

             │

             ▼

findByIdAndUpdate()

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

# Összefoglalás

Ha a PUT művelethez tartozó validálás egy **statikus JavaScript fájlban** történik, akkor az űrlap elküldése előtt a böngésző ellenőrzi a mezők tartalmát, és hiba esetén az `event.preventDefault()` segítségével megakadályozza a kérés elküldését. Ha minden adat megfelelő, a böngésző elküldi a kérést (HTML űrlap esetén jellemzően `POST` + `?_method=PUT` formában), amelyet a `method-override` middleware PUT kérésként kezel. A szerver ezután **ismét elvégzi a validálást**, majd a `findByIdAndUpdate()` metódussal módosítja a dokumentumot a MongoDB-ben. A kliensoldali és a szerveroldali validálás együttes használata biztosítja a jó felhasználói élményt és az alkalmazás biztonságát.
