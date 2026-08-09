# Hogyan tudunk adatokat menteni a `POST metódus` segítségével egy `MongoDb adatbázisba`?

Ez egy nagyon gyakori megoldás. Ilyenkor fontos megérteni, hogy **a kliensoldali (statikus JavaScript) validálás nem helyettesíti a szerveroldali validálást**, csak kiegészíti azt.

A legjobb gyakorlat:

- **Kliensoldali validálás (public/script.js):** a felhasználói élmény javítására (gyors visszajelzés).
- **Szerveroldali validálás (Express + Mongoose):** a biztonság és az adatok helyességének garantálására.

---

# A folyamat

```text
Felhasználó

      │

Kitölti az űrlapot

      │

      ▼

public/js/validator.js

      │

Ellenőrzi az adatokat

      │

      ▼

Ha minden rendben

      │

      ▼

POST /books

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

Látható, hogy **két validálás történik**.

---

# Projektstruktúra

```text
projekt/

│

├── public/

│     └── js/

│            validator.js

│

├── views/

│      addBook.ejs

│

├── routes/

│      books.js

│

└── models/

       Book.js
```

---

# Az EJS oldal

```html
<!DOCTYPE html>

<html>
    <head>
        <title>Új könyv</title>
    </head>

    <body>
        <h1>Új könyv</h1>

        <form
            id="bookForm"
            action="/books"
            method="POST"
        >
            <input
                id="title"
                name="title"
                type="text"
                placeholder="Cím"
            />

            <br /><br />

            <input
                id="author"
                name="author"
                type="text"
                placeholder="Szerző"
            />

            <br /><br />

            <input
                id="year"
                name="year"
                type="number"
                placeholder="Év"
            />

            <br /><br />

            <button>Mentés</button>
        </form>

        <script src="/js/validator.js"></script>
    </body>
</html>
```

---

# validator.js

```javascript
const form = document.querySelector('#bookForm');

form.addEventListener('submit', function (event) {
    const title = document.querySelector('#title').value.trim();

    const author = document.querySelector('#author').value.trim();

    const year = Number(document.querySelector('#year').value);

    if (title === '') {
        alert('A cím kötelező!');

        event.preventDefault();

        return;
    }

    if (author === '') {
        alert('A szerző kötelező!');

        event.preventDefault();

        return;
    }

    if (year < 1900 || year > 2100) {
        alert('Hibás évszám!');

        event.preventDefault();
    }
});
```

Ha bármelyik feltétel hibás:

```javascript
event.preventDefault();
```

megakadályozza az űrlap elküldését.

---

# Mi történik?

A felhasználó ezt írja:

```text
title =

author = John

year = 2026
```

A JavaScript ezt észleli:

```javascript
title === '';
```

Majd:

```javascript
alert('A cím kötelező!');
```

Ezután:

```javascript
event.preventDefault();
```

Az űrlap **nem kerül elküldésre**.

---

# Ha minden helyes

```text
title = Node.js

author = John

year = 2026
```

A submit esemény lefut.

Mivel nincs hiba,

az űrlap elküldődik:

```text
POST /books
```

---

# A szerveroldali kód

A kliensoldali ellenőrzés ellenére **mindig ellenőrizzük újra az adatokat**.

```javascript
router.post('/', async (req, res) => {
    try {
        if (!req.body.title) {
            return res.status(400).render('error', {
                message: 'Hiányzik a cím.',
            });
        }

        const book = new Book(req.body);

        await book.save();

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

# Miért kell kétszer validálni?

Mert a kliensoldali JavaScript **kikapcsolható vagy megkerülhető**.

Például valaki küldhet közvetlen HTTP kérést:

```http
POST /books
```

JSON törzzsel:

```json
{
    "title": "",
    "author": "",
    "year": -500
}
```

Ez teljesen megkerüli a böngészőben futó `validator.js` fájlt.

Ezért **a szervernek mindig újra ellenőriznie kell az adatokat**, még akkor is, ha a kliensoldalon már megtörtént a validálás.

---

# Hibakeresés

## Ellenőrizzük, hogy lefut-e a JavaScript

```javascript
console.log('Validator betöltve.');
```

Ha ez nem jelenik meg a böngésző konzoljában, akkor valószínűleg hibás a fájl elérési útja.

---

## Ellenőrizzük az adatokat

```javascript
console.log(title);

console.log(author);

console.log(year);
```

---

## Ellenőrizzük a submit eseményt

```javascript
form.addEventListener('submit', function () {
    console.log('Submit');
});
```

---

## A szerveren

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

# Modern megoldás

A `alert()` helyett gyakran az űrlap alatt jelenítjük meg a hibákat.

```html
<p id="error"></p>
```

```javascript
const error = document.querySelector('#error');

error.textContent = 'A cím kötelező.';

event.preventDefault();
```

Ez felhasználóbarátabb, mert nem szakítja meg a felhasználó munkáját felugró ablakkal.

---

# A teljes folyamat

```text
Űrlap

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

POST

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

# Összefoglalás

Ha a validálás egy **statikus JavaScript fájlban** történik (például `public/js/validator.js`), akkor az a **kliensoldali validálás** szerepét tölti be: még az űrlap elküldése előtt ellenőrzi az adatokat, és hiba esetén az `event.preventDefault()` hívással megakadályozza a POST kérés elküldését. Ez gyors visszajelzést ad a felhasználónak, de **nem tekinthető biztonsági megoldásnak**, mert a kliensoldali JavaScript megkerülhető. Ezért a szerveroldalon, az Express útvonalkezelőben és szükség esetén a Mongoose sémában is el kell végezni ugyanazokat vagy még szigorúbb ellenőrzéseket. A kétféle validálás együtt biztosítja a jó felhasználói élményt és az alkalmazás biztonságát.
