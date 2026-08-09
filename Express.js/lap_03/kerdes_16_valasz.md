# Miért fontos a `req.body` objektum?

A **`req.body`** objektum az **Express.js** egyik legfontosabb része, mert **ebben találhatók a kliens által a HTTP kérés törzsében (body) elküldött adatok**.

Egyszerűen megfogalmazva:

> A **`req.body`** teszi lehetővé, hogy a szerver fogadja és feldolgozza a kliens által küldött adatokat, például egy új könyvet, felhasználót vagy megrendelést.

A `req.body` nélkül a szerver nem tudná feldolgozni a POST, PUT vagy PATCH kérésekben érkező adatokat.

---

# Mikor használjuk?

A `req.body` leggyakrabban az alábbi HTTP metódusokkal együtt jelenik meg:

| HTTP metódus | `req.body` használata               |
| ------------ | ----------------------------------- |
| GET          | Ritkán vagy egyáltalán nem          |
| POST         | ✔️ Új adat létrehozása              |
| PUT          | ✔️ Teljes módosítás                 |
| PATCH        | ✔️ Részleges módosítás              |
| DELETE       | Ritkán (általában nincs rá szükség) |

---

# Hogyan működik?

```text
Kliens

     │

HTTP POST

     │

{
    "title": "Node.js",
    "author": "Péter"
}

     │

     ▼

Express

     │

express.json()

     │

     ▼

req.body

     │

{
    title: "Node.js",
    author: "Péter"
}
```

---

# Az `express.json()` middleware szerepe

Ahhoz, hogy a `req.body` működjön JSON adatokkal, regisztrálni kell az `express.json()` middleware-t.

```javascript
import express from 'express';

const app = express();

app.use(express.json());
```

Enélkül:

```javascript
console.log(req.body);
```

eredménye:

```text
undefined
```

---

# POST példa

Kliens:

```http
POST /books
Content-Type: application/json
```

```json
{
    "title": "Express.js",
    "author": "Péter"
}
```

Express:

```javascript
app.post('/books', (req, res) => {
    console.log(req.body);

    res.send('OK');
});
```

Konzol:

```javascript
{
    title: "Express.js",
    author: "Péter"
}
```

---

# Adatok elérése

A mezők név alapján érhetők el.

```javascript
const title = req.body.title;

const author = req.body.author;
```

---

# POST művelet JSON fájlba

```javascript
const newBook = {
    id: 3,

    title: req.body.title,

    author: req.body.author,
};

books.push(newBook);
```

---

# PUT példa

A teljes objektum módosítása.

```javascript
books[index] = {
    id,

    title: req.body.title,

    author: req.body.author,
};
```

A kliens:

```json
{
    "title": "Új cím",
    "author": "Új szerző"
}
```

---

# PATCH példa

Csak a megadott mezők módosítása.

```javascript
if (req.body.title !== undefined) {
    book.title = req.body.title;
}

if (req.body.author !== undefined) {
    book.author = req.body.author;
}
```

Kérés:

```json
{
    "title": "Node.js 22"
}
```

Csak a `title` mező változik.

---

# Adatellenőrzés

A `req.body` segítségével ellenőrizhetjük a beérkező adatokat.

```javascript
if (!req.body.title) {
    return res.status(400).json({
        error: 'A cím kötelező.',
    });
}
```

Több mező ellenőrzése:

```javascript
if (!req.body.title || !req.body.author) {
    return res.status(400).json({
        error: 'Hiányzó adatok.',
    });
}
```

---

# Gyakorlati példa

```javascript
app.post('/books', (req, res) => {
    const book = {
        id: Date.now(),

        title: req.body.title,

        author: req.body.author,
    };

    res.status(201).json(book);
});
```

Kérés:

```json
{
    "title": "React",
    "author": "Anna"
}
```

Válasz:

```json
{
    "id": 1754479200000,
    "title": "React",
    "author": "Anna"
}
```

---

# A `req.body` és a többi `req` adattag kapcsolata

| Tulajdonság   | Mire szolgál?           | Példa                    |
| ------------- | ----------------------- | ------------------------ |
| `req.params`  | Útvonalparaméterek      | `/books/5`               |
| `req.query`   | Lekérdezési paraméterek | `?page=2`                |
| `req.body`    | A kérés törzse          | `{ "title": "Node.js" }` |
| `req.headers` | HTTP fejlécek           | `Content-Type`           |

---

# A `req.body` működése

```text
Kliens

     │

POST /books

     │

JSON

     │

     ▼

express.json()

     │

     ▼

req.body

     │

title

author

price

...

     │

     ▼

Controller
```

---

# Fontos tudnivalók

- A `req.body` csak akkor működik, ha megfelelő middleware dolgozza fel a kérés törzsét.
- JSON adatokhoz az `express.json()` middleware szükséges.
- HTML űrlapok (`application/x-www-form-urlencoded`) esetén az `express.urlencoded()` middleware használható.

Példa:

```javascript
app.use(express.urlencoded({ extended: true }));
```

Ha az alkalmazás mindkét adattípust fogadja, célszerű mindkét middleware-t regisztrálni:

```javascript
app.use(express.json());

app.use(express.urlencoded({ extended: true }));
```

---

# Összefoglalás

A **`req.body`** objektum az Express.js-ben a kliens által a HTTP kérés törzsében elküldött adatokat tartalmazza. Elsősorban a **POST**, **PUT** és **PATCH** metódusok során használjuk új adatok létrehozására vagy meglévő adatok módosítására. A `req.body` mezői egyszerűen elérhetők JavaScript objektumként, így könnyen elvégezhető az adatok ellenőrzése, feldolgozása és mentése. A működéséhez JSON adatok esetén szükséges az `express.json()` middleware, HTML űrlapok esetén pedig az `express.urlencoded()` middleware használata. Ez teszi a `req.body` objektumot az Express.js egyik legfontosabb eszközévé az adatbeküldések kezelésében.
