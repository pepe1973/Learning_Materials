# Hogyan tudunk adatokat módosítani a `PATCH metódus` segítségével egy `MongoDb adatbázisban`?

Ha a **validálás egy statikus JavaScript állományban történik**, akkor a PATCH művelet működése nagyon hasonlít a PUT-hoz, azonban van egy lényeges különbség:

- **PUT** esetén általában minden mezőt ellenőrzünk, mert a teljes objektumot frissítjük.
- **PATCH** esetén csak azokat a mezőket kell ellenőrizni, amelyeket a felhasználó valóban módosítani szeretne.

Ez azt jelenti, hogy a kliensoldali validálásnak figyelembe kell vennie, hogy egyes mezők hiányozhatnak a kérésből, és ez nem feltétlenül hiba.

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

POST /books/123?_method=PATCH

             │

             ▼

method-override

             │

             ▼

PATCH /books/123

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

Tegyük fel, hogy csak a könyv megjelenési évét szeretnénk módosítani.

```html
<form
    id="bookForm"
    action="/books/<%= book._id %>?_method=PATCH"
    method="POST"
>
    <label>Megjelenési év</label>

    <input
        id="year"
        name="year"
        type="number"
        value="<%= book.year %>"
    />

    <br /><br />

    <button>Módosítás</button>
</form>

<script src="/js/validator.js"></script>
```

---

# 2. A kliensoldali validálás

`public/js/validator.js`

```javascript
const form = document.querySelector('#bookForm');

form.addEventListener('submit', function (event) {
    const year = document.querySelector('#year').value.trim();

    // A mező nem kötelező, de ha kitöltötték,
    // akkor legyen érvényes szám.

    if (year !== '') {
        const yearNumber = Number(year);

        if (yearNumber < 1900 || yearNumber > 2100) {
            alert('Az évszám 1900 és 2100 között lehet.');

            event.preventDefault();

            return;
        }
    }
});
```

Ebben a példában:

- ha a mező üres, a kérés elküldhető;
- ha ki van töltve, akkor ellenőrizzük az értékét.

Ez jól illeszkedik a PATCH szemléletéhez.

---

# 3. A szerveroldali útvonal

```javascript
router.patch('/:id', async (req, res) => {
    try {
        if (req.body.year !== undefined) {
            const year = Number(req.body.year);

            if (year < 1900 || year > 2100) {
                return res.status(400).render('error', {
                    message: 'Érvénytelen évszám.',
                });
            }
        }

        const updatedBook = await Book.findByIdAndUpdate(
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

# Miért kell a szerveren is validálni?

A kliensoldali JavaScript nem nyújt biztonságot, mert könnyen megkerülhető.

Például valaki küldhet egy közvetlen HTTP kérést:

```http
PATCH /books/684f1f9b
```

```json
{
    "year": -50
}
```

Ebben az esetben a `validator.js` nem fut le, ezért a szervernek kell eldöntenie, hogy az adat elfogadható-e.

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
    year: '2026';
}
```

---

## Ellenőrizzük az útvonalparamétert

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

# Felhasználóbarátabb hibaüzenetek

A felugró `alert()` helyett célszerű az űrlap alatt megjeleníteni a hibát.

```html
<p id="errorMessage"></p>
```

```javascript
const error = document.querySelector('#errorMessage');

error.textContent = 'Az évszám 1900 és 2100 között lehet.';

event.preventDefault();
```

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

    │ event.preventDefault()

    │

    └── Rendben

           │

           ▼

POST ?_method=PATCH

           │

           ▼

method-override

           │

           ▼

PATCH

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
```

# Fontos különbség a PUT-hoz képest

A kliensoldali validálás logikája PATCH esetén általában **feltételes**. Csak azokat a mezőket ellenőrizzük, amelyeket a felhasználó módosít. Például ha a PATCH kérés csak a `year` mezőt küldi el, akkor nem szükséges a `title` vagy az `author` mezőket is kötelezőként ellenőrizni.

# Összefoglalás

Ha a PATCH művelethez tartozó validálás egy **statikus JavaScript fájlban** történik, akkor az űrlap elküldése előtt csak a módosítani kívánt mezők kerülnek ellenőrzésre. Hibás adat esetén az `event.preventDefault()` megakadályozza a kérés elküldését. Ha minden rendben van, a kérés a szerverhez kerül, ahol **ismét el kell végezni a validálást**, mert a kliensoldali ellenőrzés megkerülhető. Ez a kétlépcsős megközelítés biztosítja egyszerre a jó felhasználói élményt és az alkalmazás biztonságát.
