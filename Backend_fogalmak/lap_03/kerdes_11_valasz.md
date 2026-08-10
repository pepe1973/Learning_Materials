# Miért fontos a `req.body`?

A **`req.body`** az Express.js-ben a kliens által a HTTP-kérés **törzsében (request body)** elküldött adatokat tartalmazza.

Ez azért különösen fontos, mert a kliens ezen keresztül tud **adatokat küldeni a backendnek**.

Egyszerűen:

> **A `req.body` segítségével a szerver hozzáfér a kliens által elküldött adatokhoz.**

Például amikor egy felhasználó egy új könyvet szeretne létrehozni, az adatokat a frontend elküldi a backendnek, a backend pedig a `req.body` segítségével olvassa ki őket.

---

# 1. Hol helyezkedik el a `req.body`?

Egy HTTP-kérés több részből állhat:

```text
HTTP Request
│
├── Method
│     └── POST
│
├── URL
│     └── /api/books/15
│
├── Headers
│     └── Content-Type: application/json
│
├── Route parameters
│     └── req.params
│
├── Query parameters
│     └── req.query
│
└── Body
      └── req.body
```

A `req.body` tehát a kérés **törzsében található adatokat** reprezentálja.

---

# 2. Példa: új könyv létrehozása

A frontend elküldheti:

```http
POST /api/books
Content-Type: application/json
```

A body:

```json
{
    "title": "Tüskevár",
    "author": "Fekete István",
    "price": 4500
}
```

Az Express backend:

```javascript
app.post('/api/books', (req, res) => {
    console.log(req.body);
});
```

A `req.body` tartalma:

```javascript
{
    title: "Tüskevár",
    author: "Fekete István",
    price: 4500
}
```

Így a backend hozzáfér a kliens által küldött adatokhoz.

---

# 3. Az `express.json()` nagyon fontos

Expressben JSON adatok fogadásához általában be kell állítani:

```javascript
app.use(express.json());
```

Például:

```javascript
import express from 'express';

const app = express();

app.use(express.json());

app.post('/api/books', (req, res) => {
    console.log(req.body);

    res.json({
        message: 'Adatok megérkeztek',
    });
});

app.listen(3000);
```

Az:

```javascript
app.use(express.json());
```

egy middleware, amely feldolgozza a `Content-Type: application/json` típusú kéréseket.

---

# 4. Mi történik nélküle?

Ha a kliens JSON-t küld:

```json
{
    "title": "Tüskevár"
}
```

de nem használjuk:

```javascript
app.use(express.json());
```

akkor az Express nem fogja automatikusan JSON objektummá feldolgozni a body-t.

Ezért például:

```javascript
console.log(req.body);
```

nem a várt objektumot fogja eredményezni.

Ez az egyik leggyakoribb probléma kezdő Express alkalmazásoknál.

---

# 5. A `req.body` legfontosabb felhasználása: POST

A `POST` kéréseket gyakran új adatok létrehozására használjuk.

Például:

```javascript
app.post('/api/books', (req, res) => {
    const title = req.body.title;
    const author = req.body.author;
    const price = req.body.price;

    console.log(title);
    console.log(author);
    console.log(price);
});
```

A kliens:

```json
{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza",
    "price": 5000
}
```

A backend:

```javascript
req.body.title;
req.body.author;
req.body.price;
```

segítségével tudja elérni az adatokat.

---

# 6. `req.body` és CRUD

A `req.body` különösen fontos a CRUD műveleteknél.

| Művelet | HTTP     | `req.body` szerepe         |
| ------- | -------- | -------------------------- |
| Create  | `POST`   | új adat                    |
| Read    | `GET`    | általában nincs body       |
| Update  | `PUT`    | teljes módosítandó adat    |
| Update  | `PATCH`  | módosítandó mezők          |
| Delete  | `DELETE` | általában nincs szükség rá |

Például új könyv:

```http
POST /api/books
```

```json
{
    "title": "Tüskevár",
    "author": "Fekete István"
}
```

Módosítás:

```http
PATCH /api/books/15
```

```json
{
    "price": 5500
}
```

---

# 7. `req.body` PATCH esetén

A `PATCH` általában csak a módosítandó adatokat tartalmazza.

Például:

```javascript
app.patch('/api/books/:id', (req, res) => {
    const id = req.params.id;
    const changes = req.body;

    console.log(id);
    console.log(changes);
});
```

A kérés:

```http
PATCH /api/books/15
```

Body:

```json
{
    "price": 5500
}
```

Ekkor:

```javascript
req.params.id;
```

értéke:

```text
"15"
```

és:

```javascript
req.body;
```

értéke:

```javascript
{
    price: 5500;
}
```

Tehát:

```text
req.params
     ↓
MELYIK könyv?

req.body
     ↓
MIT módosítsunk?
```

---

# 8. `req.body` és `req.params` együtt

Ez egy nagyon fontos kapcsolat.

```javascript
app.patch('/api/books/:id', (req, res) => {
    const id = req.params.id;
    const data = req.body;
});
```

Ha a kérés:

```http
PATCH /api/books/25
```

és a body:

```json
{
    "title": "Új könyvcím",
    "price": 6000
}
```

akkor:

```text
req.params.id
      ↓
     "25"
      ↓
Melyik rekord?

req.body
      ↓
{
    title: "Új könyvcím",
    price: 6000
}
      ↓
Milyen adatokat módosítsunk?
```

Ez az adatbázis-műveleteknél rendkívül gyakori.

---

# 9. `req.body` és `req.query` együtt

A három adatforrás akár egyszerre is használható.

Például:

```http
POST /api/authors/5/books?notify=true
```

Body:

```json
{
    "title": "Tüskevár",
    "price": 4500
}
```

Expressben:

```javascript
app.post('/api/authors/:authorId/books', (req, res) => {
    const authorId = req.params.authorId;
    const notify = req.query.notify;

    const title = req.body.title;
    const price = req.body.price;
});
```

Így:

```text
req.params.authorId
        ↓
        5
        ↓
Melyik szerző?

req.query.notify
        ↓
       true
        ↓
Kell értesítés?

req.body
        ↓
title + price
        ↓
Milyen könyvet hozzunk létre?
```

---

# 10. A `req.body` és az űrlapok

A body nem csak JSON lehet.

HTML `<form>` esetén például:

```html
<form
    method="POST"
    action="/books"
>
    <input name="title" />
    <input name="author" />

    <button type="submit">Mentés</button>
</form>
```

Ilyenkor az Expressben használhatjuk:

```javascript
app.use(express.urlencoded({ extended: false }));
```

Ez feldolgozza az URL-encoded form adatokat.

A route-ban:

```javascript
app.post('/books', (req, res) => {
    console.log(req.body.title);
    console.log(req.body.author);
});
```

---

# 11. JSON és `Content-Type`

Ha JSON adatot küldünk, fontos a:

```http
Content-Type: application/json
```

fejléc.

Például frontendről:

```javascript
fetch('/api/books', {
    method: 'POST',

    headers: {
        'Content-Type': 'application/json',
    },

    body: JSON.stringify({
        title: 'Tüskevár',
        author: 'Fekete István',
    }),
});
```

A backend:

```javascript
app.use(express.json());

app.post('/api/books', (req, res) => {
    console.log(req.body);
});
```

A frontend:

```text
JavaScript objektum
        ↓
JSON.stringify()
        ↓
JSON szöveg
        ↓
HTTP Request
        ↓
Express
        ↓
express.json()
        ↓
req.body
        ↓
JavaScript objektum
```

---

# 12. Miért nem a URL-ben küldjük az adatokat?

Elvileg sok információ átadható query paraméterekkel:

```text
/api/books?title=Tüskevár&author=FeketeIstván
```

de nagyobb mennyiségű adat esetén ez nem megfelelő.

A body használatával:

```http
POST /api/books
```

és:

```json
{
    "title": "Tüskevár",
    "author": "Fekete István",
    "price": 4500,
    "description": "..."
}
```

sokkal természetesebb módon továbbíthatjuk az adatokat.

Ez különösen fontos:

- új rekord létrehozásakor,
- rekord módosításakor,
- összetett adatok küldésekor,
- JSON API-k esetén.

---

# 13. A `req.body` validálása

Nagyon fontos:

> **A `req.body` tartalmát nem szabad automatikusan megbízhatónak tekinteni.**

A kliens bármit küldhet.

Például a frontend helyett valaki ezt küldheti:

```json
{
    "title": 123,
    "price": "alma"
}
```

Ezért a backendnek ellenőriznie kell az adatokat.

Egyszerű példa:

```javascript
app.post('/api/books', (req, res) => {
    const { title, author, price } = req.body;

    if (!title || !author || !price) {
        return res.status(400).json({
            message: 'Hiányzó adatok',
        });
    }

    if (typeof price !== 'number') {
        return res.status(400).json({
            message: 'A price szám kell legyen',
        });
    }

    // adatok mentése
});
```

Nagyobb alkalmazásokban erre gyakran külön validációs könyvtárat vagy middleware-t használunk.

---

# 14. A `req.body` és az adatbázis

A backend egyik tipikus feladata:

```text
Kliens
  │
  │ POST
  ▼
req.body
  │
  ▼
Validáció
  │
  ▼
Service
  │
  ▼
Adatbázis
```

Például:

```javascript
app.post('/api/books', async (req, res) => {
    const { title, author, price } = req.body;

    // validáció

    const book = await Book.create({
        title,
        author,
        price,
    });

    res.status(201).json(book);
});
```

Ebben a példában a `req.body` tartalma kerül felhasználásra az új adatbázis-rekord létrehozásához.

---

# 15. A `req.body` nem csak JSON lehet

A body többféle formátumot tartalmazhat.

Gyakori példák:

```text
application/json
application/x-www-form-urlencoded
multipart/form-data
```

Az Expressben más-más middleware lehet szükséges a feldolgozásukhoz.

### JSON

```javascript
app.use(express.json());
```

### HTML form

```javascript
app.use(express.urlencoded({ extended: false }));
```

Fájl feltöltésénél, például `multipart/form-data` esetén, jellemzően külön middleware-t használunk, például Multert.

---

# 16. Fontos különbség: `req.body`, `req.params`, `req.query`

Ezt érdemes nagyon jól megjegyezni:

```text
                 HTTP Request
                      │
       ┌──────────────┼──────────────┐
       │              │              │
       ▼              ▼              ▼
   req.params      req.query      req.body
       │              │              │
       ▼              ▼              ▼
   URL dinamikus    URL query      Request
      része          adatai         törzse
```

Például:

```http
PATCH /api/books/15?notify=true
Content-Type: application/json
```

Body:

```json
{
    "title": "Új cím",
    "price": 5000
}
```

A backendben:

```javascript
req.params.id;
```

→ `"15"`

```javascript
req.query.notify;
```

→ `"true"`

```javascript
req.body.title;
```

→ `"Új cím"`

```javascript
req.body.price;
```

→ `5000`

---

# 17. Egy teljes példa

```javascript
import express from 'express';

const app = express();

app.use(express.json());

app.patch('/api/books/:id', (req, res) => {
    const id = Number(req.params.id);
    const notify = req.query.notify;

    const { title, price } = req.body;

    if (!Number.isInteger(id)) {
        return res.status(400).json({
            message: 'Érvénytelen azonosító',
        });
    }

    if (!title && price === undefined) {
        return res.status(400).json({
            message: 'Nincs módosítandó adat',
        });
    }

    // Adatbázis módosítása...

    res.json({
        message: 'Könyv módosítva',
        id,
        title,
        price,
        notify,
    });
});
```

A kérés például:

```http
PATCH /api/books/15?notify=true
Content-Type: application/json
```

Body:

```json
{
    "title": "Tüskevár",
    "price": 5500
}
```

A backend három különböző helyről kap információt:

```text
req.params.id
       ↓
      15
       ↓
Melyik könyv?

req.query.notify
       ↓
     true
       ↓
Milyen további opció?

req.body
       ↓
title + price
       ↓
Mit módosítsunk?
```

---

# Összefoglalás

A **`req.body`** azért fontos, mert ezen keresztül tud a kliens **strukturált adatokat küldeni a backendnek**.

Leggyakrabban:

```text
POST  → új adat küldése
PUT   → teljes adat módosítása
PATCH → részleges módosítás
```

esetén használjuk.

JSON esetén:

```javascript
app.use(express.json());
```

majd:

```javascript
app.post('/api/books', (req, res) => {
    const { title, author, price } = req.body;
});
```

A három legfontosabb adatforrás:

```text
req.params → MELYIK erőforrás?
req.query  → HOGYAN kérjük le?
req.body   → MILYEN adatokat küldünk?
```

Például:

```text
PATCH /api/books/15?notify=true

Body:
{
    "title": "Tüskevár",
    "price": 5500
}
```

→ `req.params.id` = `15`
→ `req.query.notify` = `"true"`
→ `req.body` = `{ title: "Tüskevár", price: 5500 }`

**A `req.body` tehát az API-k egyik legfontosabb adatátviteli eszköze, különösen adatok létrehozásakor és módosításakor.**
