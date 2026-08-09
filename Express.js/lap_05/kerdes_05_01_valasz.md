# Hogyan tudunk adatokat módosítani a `PUT metódus` segítségével egy `MongoDb adatbázisban`?

A **PUT** metódus feladata egy meglévő dokumentum **teljes frissítése**. REST API-kban a PUT azt jelenti, hogy a kliens elküldi az objektum **új állapotát**, a szerver pedig ezzel frissíti az adatbázisban tárolt dokumentumot.

MongoDB és Express.js esetén ezt leggyakrabban a Mongoose `findByIdAndUpdate()` metódusával valósítjuk meg.

> **Megjegyzés:** A klasszikus HTTP szemlélet szerint a **PUT** a teljes erőforrást cseréli le, míg a **PATCH** csak a megadott mezőket módosítja. A Mongoose `findByIdAndUpdate()` azonban csak a megadott mezőket frissíti (a háttérben a MongoDB `$set` műveletét használja), ezért ha valóban teljes cserét szeretnél, akkor külön kell gondoskodni róla, hogy minden mezőt elküldj a kliensről.

---

# A folyamat

```text
Felhasználó

      │

Szerkesztő űrlap

      │

PUT /books/:id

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

Redirect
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
│      books.ejs
│      error.ejs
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

# 2. Az adatok szerkesztése

`editBook.ejs`

```html
<!DOCTYPE html>

<html>
    <head>
        <title>Könyv szerkesztése</title>
    </head>

    <body>
        <h1>Könyv módosítása</h1>

        <form
            action="/books/<%= book._id %>?_method=PUT"
            method="POST"
        >
            <input
                name="title"
                value="<%= book.title %>"
            />

            <br /><br />

            <input
                name="author"
                value="<%= book.author %>"
            />

            <br /><br />

            <input
                name="year"
                type="number"
                value="<%= book.year %>"
            />

            <br /><br />

            <button>Mentés</button>
        </form>
    </body>
</html>
```

> **Miért `method="POST"`?**
> A HTML `<form>` elem csak **GET** és **POST** metódusokat támogat. Ha valódi PUT kérést szeretnénk böngészőből küldeni, általában a `method-override` csomagot használjuk, amely a `?_method=PUT` paraméter alapján PUT kérésként kezeli a POST kérést.

---

# 3. Method Override

Telepítés:

```bash
npm install method-override
```

Beállítás:

```javascript
import methodOverride from 'method-override';

app.use(methodOverride('_method'));
```

Most már működik:

```text
POST /books/123?_method=PUT
```

és az Express ezt így kezeli:

```text
PUT /books/123
```

---

# 4. Az adatok módosítása

```javascript
router.put('/:id', async (req, res) => {
    try {
        const updatedBook = await Book.findByIdAndUpdate(
            req.params.id,

            {
                title: req.body.title,

                author: req.body.author,

                year: req.body.year,
            },

            {
                new: true,

                runValidators: true,
            },
        );

        if (!updatedBook) {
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
```

---

# Mit jelentenek az opciók?

```javascript
{

    new: true,

    runValidators: true

}
```

| Opció                 | Jelentése                                      |
| --------------------- | ---------------------------------------------- |
| `new: true`           | A módosított dokumentumot adja vissza.         |
| `runValidators: true` | Frissítéskor is lefuttatja a séma validációit. |

Ha a `new` nincs megadva:

```javascript
const book = await Book.findByIdAndUpdate(...);
```

akkor a régi dokumentumot kapjuk vissza.

---

# Mi történik?

A felhasználó módosítja:

```text
title = Express.js

author = Péter

year = 2026
```

A `req.body`:

```javascript
{

    title: "Express.js",

    author: "Péter",

    year: "2026"

}
```

Majd:

```javascript
await Book.findByIdAndUpdate(...);
```

Az adatbázisban:

**Régi**

```json
{
    "title": "Node.js",
    "author": "John",
    "year": 2024
}
```

↓

**Új**

```json
{
    "title": "Express.js",
    "author": "Péter",
    "year": 2026
}
```

---

# Hibakeresés

## Ellenőrizzük az azonosítót

```javascript
console.log(req.params.id);
```

---

## Ellenőrizzük a beküldött adatokat

```javascript
console.log(req.body);
```

---

## Ellenőrizzük a módosított dokumentumot

```javascript
const updatedBook = await Book.findByIdAndUpdate(...);

console.log(updatedBook);
```

---

## Hibás ObjectId

```javascript
import mongoose from 'mongoose';

if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
    return res.status(400).render('error', {
        message: 'Érvénytelen azonosító.',
    });
}
```

---

# Gyakori hibák

## 1. Nem található a dokumentum

```javascript
null;
```

Megoldás:

```javascript
if (!updatedBook) {
    return res.status(404).render('error', {
        message: 'Nincs ilyen könyv.',
    });
}
```

---

## 2. Hiányzik a `method-override`

Ha nincs:

```javascript
app.use(methodOverride('_method'));
```

akkor a PUT útvonal soha nem fog meghívódni.

---

## 3. Validációs hiba

Ha a séma szerint:

```javascript
title: {

    type: String,

    required: true

}
```

de a felhasználó üres címet küld, akkor a `runValidators: true` miatt a Mongoose hibát dob.

---

# A teljes működés

```text
GET /books/:id/edit

        │

        ▼

editBook.ejs

        │

Felhasználó módosít

        │

        ▼

POST ?_method=PUT

        │

        ▼

PUT /books/:id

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

---

# Fontos különbség a PUT és a PATCH között

| PUT                           | PATCH                           |
| ----------------------------- | ------------------------------- |
| Teljes erőforrás frissítése   | Csak néhány mező frissítése     |
| Általában minden mezőt elküld | Csak a módosított mezőket küldi |
| Példa: teljes könyv objektum  | Példa: csak a `year` mező       |

---

# Összefoglalás

A **PUT** metódust meglévő dokumentumok módosítására használjuk. Express.js és MongoDB alkalmazásokban ezt leggyakrabban a `findByIdAndUpdate()` metódussal valósítjuk meg. Böngészős űrlapok esetén a HTML korlátai miatt a PUT kérés általában a **`method-override`** middleware segítségével valósul meg. A megbízható működés érdekében célszerű ellenőrizni az azonosító érvényességét, bekapcsolni a validációt (`runValidators: true`), kezelni a `404 Not Found` esetet, valamint a módosítás után a felhasználót átirányítani egy GET útvonalra (például a könyvlistára). Ez jól illeszkedik a REST API-k és az Express.js alkalmazások bevált fejlesztési gyakorlatához.
