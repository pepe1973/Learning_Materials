# Mit lehet tudni a `route paraméterekről`?

A **route paraméter** olyan dinamikus érték az URL útvonalában, amelyet a szerver az adott erőforrás azonosítására vagy a kérés feldolgozására használ.

Egyszerűen:

> **A route paraméter az URL egy változó része, amelynek értékét a szerver a Request objektumból, a `req.params` tulajdonságból tudja kiolvasni.**

---

# 1. Egyszerű példa

Tegyük fel, hogy egy könyvet azonosítóval szeretnénk lekérni.

```javascript
app.get('/api/books/:id', (req, res) => {
    console.log(req.params.id);

    res.send('Könyv lekérése');
});
```

A `:id` a route paraméter.

Ha a kliens ezt kéri:

```http
GET /api/books/15
```

akkor:

```javascript
req.params.id;
```

értéke:

```text
"15"
```

Tehát:

```text
/api/books/:id
          ↑
      paraméter
```

---

# 2. Miért van szükség route paraméterekre?

A route paraméterekkel dinamikus URL-eket hozhatunk létre.

Egy könyvtárban például sok könyv lehet:

```text
/api/books/1
/api/books/2
/api/books/3
/api/books/4
```

Nem kell minden könyvhöz külön route-ot definiálnunk.

Elég:

```javascript
app.get('/api/books/:id', (req, res) => {
    // ...
});
```

Ez az összes ilyen URL-re illeszkedhet:

```text
/api/books/1
/api/books/2
/api/books/3
/api/books/100
/api/books/999
```

---

# 3. A `req.params` objektum

Az Express a route paramétereket a:

```javascript
req.params;
```

objektumban tárolja.

Például:

```javascript
app.get('/api/books/:id', (req, res) => {
    console.log(req.params);
});
```

Ha a kérés:

```text
GET /api/books/25
```

akkor:

```javascript
req.params;
```

értéke:

```javascript
{
    id: '25';
}
```

A konkrét érték:

```javascript
req.params.id;
```

---

# 4. Több route paraméter

Egy route-ban több paraméter is lehet.

Például:

```javascript
app.get('/api/authors/:authorId/books/:bookId', (req, res) => {
    console.log(req.params);
});
```

A kérés:

```text
GET /api/authors/5/books/20
```

esetén:

```javascript
req.params;
```

értéke:

```javascript
{
    authorId: "5",
    bookId: "20"
}
```

A paraméterek külön-külön:

```javascript
req.params.authorId;
req.params.bookId;
```

---

# 5. Route paraméterek és adattípusok

Fontos, hogy a route paraméterek értéke **stringként** érkezik.

Például:

```javascript
app.get('/api/books/:id', (req, res) => {
    const id = req.params.id;

    console.log(typeof id);
});
```

A kiírt eredmény:

```text
string
```

Tehát még akkor is stringet kapunk, ha az URL-ben egy szám szerepel:

```text
/api/books/15
```

A `15`:

```javascript
'15';
```

és nem:

```javascript
15;
```

Ha számként van rá szükségünk, átalakíthatjuk:

```javascript
const id = Number(req.params.id);
```

vagy:

```javascript
const id = parseInt(req.params.id, 10);
```

---

# 6. Route paraméter használata adatbázis-lekérdezésnél

Ez az egyik leggyakoribb felhasználási mód.

Például:

```javascript
app.get('/api/books/:id', async (req, res) => {
    const id = Number(req.params.id);

    const book = await Book.findById(id);

    res.json(book);
});
```

A kliens:

```text
GET /api/books/15
```

A szerver:

```text
req.params.id
       ↓
      "15"
       ↓
   Number(...)
       ↓
       15
       ↓
adatbázis-lekérdezés
```

---

# 7. Route paraméter nem ugyanaz, mint query paraméter

Ezt nagyon fontos megkülönböztetni.

### Route paraméter

```text
/api/books/15
```

Definíció:

```javascript
app.get("/api/books/:id", ...)
```

Kiolvasás:

```javascript
req.params.id;
```

---

### Query paraméter

```text
/api/books?id=15
```

Kiolvasás:

```javascript
req.query.id;
```

Tehát:

```text
/api/books/15
          ↑
      route paraméter
```

és:

```text
/api/books?id=15
           ↑
      query paraméter
```

---

# 8. Mikor használjunk route paramétert?

Általában akkor, amikor **egy konkrét erőforrást** szeretnénk azonosítani.

Például:

```text
/api/books/15
/api/users/25
/api/orders/100
/api/products/7
```

Itt az `id` egy konkrét erőforrást azonosít.

REST API-kban ez nagyon gyakori:

```http
GET /api/books/15
```

jelentése:

> A 15-ös azonosítójú könyv lekérése.

---

# 9. Route paraméterek CRUD műveleteknél

A route paraméterek különösen hasznosak CRUD műveleteknél.

### Read – egy könyv lekérése

```http
GET /api/books/15
```

### Update – egy könyv módosítása

```http
PATCH /api/books/15
```

### Delete – egy könyv törlése

```http
DELETE /api/books/15
```

Mindhárom esetben:

```javascript
req.params.id;
```

adja meg, hogy **melyik könyvről** van szó.

---

# 10. Route paraméter használata POST esetén

POST esetén is használható route paraméter.

Például egy szerzőhöz szeretnénk új könyvet létrehozni:

```javascript
app.post('/api/authors/:authorId/books', (req, res) => {
    const authorId = req.params.authorId;

    const book = req.body;

    // új könyv létrehozása az adott szerzőhöz
});
```

A kérés:

```http
POST /api/authors/5/books
```

A szerző azonosítója:

```javascript
req.params.authorId;
```

értéke:

```text
"5"
```

---

# 11. Beszédes paraméternevek

Nem kötelező mindig `id` nevet használni.

Például:

```javascript
app.get("/api/books/:bookId", ...)
```

vagy:

```javascript
app.get("/api/users/:userId", ...)
```

vagy:

```javascript
app.get("/api/categories/:categoryId", ...)
```

Ez sokszor olvashatóbb.

Például:

```javascript
app.get('/api/authors/:authorId/books/:bookId', (req, res) => {
    const authorId = req.params.authorId;
    const bookId = req.params.bookId;
});
```

Itt egyértelmű, hogy melyik azonosító mire vonatkozik.

---

# 12. Route paraméter és route sorrendje

Expressben a route-ok sorrendje is számíthat.

Például:

```javascript
app.get('/api/books/:id', (req, res) => {
    // ...
});

app.get('/api/books/new', (req, res) => {
    // ...
});
```

A `/:id` route bizonyos esetekben a:

```text
/api/books/new
```

kérésre is illeszkedhet, és a `new` értéket `id`-ként értelmezheti.

Ezért célszerű a speciális útvonalakat a dinamikus paraméteres útvonalak előtt elhelyezni:

```javascript
app.get('/api/books/new', (req, res) => {
    // új könyv oldala
});

app.get('/api/books/:id', (req, res) => {
    // konkrét könyv
});
```

---

# 13. Route paraméter validálása

A felhasználó által küldött paramétert nem célszerű automatikusan megbízhatónak tekinteni.

Például ha az `id` szám kell legyen:

```javascript
app.get('/api/books/:id', (req, res) => {
    const id = Number(req.params.id);

    if (Number.isNaN(id)) {
        return res.status(400).json({
            message: 'Érvénytelen könyvazonosító',
        });
    }

    // további feldolgozás
});
```

Így például:

```text
/api/books/15
```

elfogadható lehet, míg:

```text
/api/books/abc
```

hibát eredményezhet.

---

# 14. Route paraméterek opcionálisan

Az Express route szintaxisában léteznek speciálisabb paraméterezési lehetőségek is, de kezdőként a legfontosabb és leggyakrabban használt forma:

```text
:paraméter
```

például:

```javascript
'/api/books/:id';
```

A modern Express verziókban az opcionális és összetettebb path minták szintaxisa verziófüggő lehet, ezért ezeknél érdemes mindig az adott Express-verzió dokumentációját követni.

---

# 15. Route paraméterek a Request objektumban

Az előző témában megismert **Request objektum** egyik fontos tulajdonsága tehát:

```javascript
req.params;
```

A teljes kép:

```text
Request objektum
│
├── req.method
│
├── req.url
│
├── req.headers
│
├── req.body
│
├── req.query
│
└── req.params
        │
        ├── id
        ├── userId
        └── bookId
```

---

# 16. Teljes példa

Nézzünk egy egyszerű könyves API-t:

```javascript
import express from 'express';

const app = express();

app.use(express.json());

app.get('/api/books/:id', (req, res) => {
    const id = Number(req.params.id);

    if (Number.isNaN(id)) {
        return res.status(400).json({
            message: 'Az id szám kell legyen',
        });
    }

    res.json({
        message: 'Könyv lekérdezése',
        bookId: id,
    });
});

app.listen(3000);
```

Ha ezt kérjük:

```text
GET http://localhost:3000/api/books/25
```

akkor:

```javascript
req.params.id;
```

először:

```text
"25"
```

majd:

```javascript
Number(req.params.id);
```

után:

```text
25
```

lesz.

A válasz:

```json
{
    "message": "Könyv lekérdezése",
    "bookId": 25
}
```

---

# Route paraméterek – összefoglalás

A route paraméter:

> **Az URL útvonalának dinamikus része, amelyet az Express a `req.params` objektumban tesz elérhetővé.**

Alapvető szintaxis:

```javascript
app.get('/api/books/:id', (req, res) => {
    console.log(req.params.id);
});
```

Kérés:

```text
GET /api/books/15
```

Eredmény:

```javascript
req.params.id;
// "15"
```

Több paraméter:

```javascript
app.get('/api/authors/:authorId/books/:bookId', (req, res) => {
    const authorId = req.params.authorId;
    const bookId = req.params.bookId;
});
```

A legfontosabb különbség:

```text
Route paraméter              Query paraméter
─────────────────            ─────────────────
/api/books/15                /api/books?id=15
        ↑                             ↑
    req.params.id                req.query.id
```

**A route paramétert elsősorban konkrét erőforrások azonosítására használjuk**, például:

```text
/api/books/15
/api/users/8
/api/orders/125
```

ahol `15`, `8` és `125` egy-egy konkrét erőforrást azonosít.
