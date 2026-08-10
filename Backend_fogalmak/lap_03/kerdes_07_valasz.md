# Mit lehet tudni a `Request objektumról`?

A **Request objektum** a backendfejlesztésben a kliens által küldött **HTTP-kérés adatait** tartalmazza.

Egyszerűen:

> **A Request objektum segítségével a szerver hozzáférhet ahhoz, amit a kliens a HTTP-kérésben elküldött.**

Express.js esetén a Request objektumot általában **`req`** változónévvel használjuk:

```javascript
app.get('/api/books', (req, res) => {
    // req → Request objektum
});
```

A `req` objektumból többek között elérhetjük:

- a HTTP-metódust,
- az URL-t,
- a route paramétereket,
- a query paramétereket,
- a HTTP-fejléceket,
- a request body tartalmát,
- a kliens IP-címét.

---

# 1. A Request objektum helye

Egy HTTP-kommunikáció során:

```text
KLIENS
   │
   │ HTTP Request
   ▼
SZERVER
   │
   │ Request objektum
   ▼
Route / Controller
```

Például a böngésző elküldi:

```http
GET /api/books/15 HTTP/1.1
Host: example.com
Accept: application/json
```

Az Express ezt a kérést egy `req` objektumban teszi elérhetővé:

```javascript
app.get('/api/books/:id', (req, res) => {
    console.log(req);
});
```

---

# 2. A Request objektum legfontosabb tulajdonságai

Az Express `Request` objektumának nagyon sok tulajdonsága és metódusa van. A legfontosabbak:

| Tulajdonság       | Feladat                               |
| ----------------- | ------------------------------------- |
| `req.method`      | HTTP-metódus                          |
| `req.url`         | kérés URL-je                          |
| `req.originalUrl` | eredeti URL                           |
| `req.path`        | URL útvonalrésze                      |
| `req.params`      | route paraméterek                     |
| `req.query`       | query paraméterek                     |
| `req.body`        | request body                          |
| `req.headers`     | HTTP-fejlécek                         |
| `req.ip`          | kliens IP-címe                        |
| `req.cookies`     | cookie-k, megfelelő middleware esetén |
| `req.protocol`    | `http` vagy `https`                   |

---

# 3. `req.method`

A `req.method` tartalmazza a HTTP-kérés metódusát.

Például:

```javascript
app.get('/api/books', (req, res) => {
    console.log(req.method);
});
```

Ha:

```http
GET /api/books
```

érkezik, akkor:

```text
GET
```

lesz az értéke.

Más példák:

```text
GET
POST
PUT
PATCH
DELETE
```

---

# 4. `req.url`

A `req.url` a kérés URL-jét tartalmazza.

Például:

```http
GET /api/books?page=2
```

esetén:

```javascript
console.log(req.url);
```

eredménye lehet:

```text
/api/books?page=2
```

---

# 5. `req.path`

A `req.path` az útvonalat tartalmazza.

Például:

```http
GET /api/books?page=2
```

esetén:

```javascript
console.log(req.path);
```

eredménye:

```text
/api/books
```

A query string tehát nem része a `req.path` értékének.

---

# 6. `req.params`

A **route paramétereket** a `req.params` objektumban érhetjük el.

Például:

```javascript
app.get('/api/books/:id', (req, res) => {
    console.log(req.params);
});
```

Ha a kliens ezt küldi:

```http
GET /api/books/15
```

akkor:

```javascript
req.params;
```

tartalma:

```javascript
{
    id: '15';
}
```

Az `id` értéke:

```javascript
req.params.id;
```

---

# 7. Több route paraméter

Például:

```javascript
app.get('/api/authors/:authorId/books/:bookId', (req, res) => {
    console.log(req.params);
});
```

Ha:

```text
/api/authors/5/books/20
```

érkezik:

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

---

# 8. `req.query`

A **query paramétereket** a `req.query` objektumból érhetjük el.

Például:

```text
GET /api/books?page=2&limit=10
```

Expressben:

```javascript
app.get('/api/books', (req, res) => {
    console.log(req.query);
});
```

A `req.query` például:

```javascript
{
    page: "2",
    limit: "10"
}
```

Az értékek:

```javascript
req.query.page;
req.query.limit;
```

---

# 9. Route paraméter vs. query paraméter

Ez nagyon fontos különbség.

### Route paraméter

```text
/api/books/15
```

Express:

```javascript
req.params.id;
```

### Query paraméter

```text
/api/books?id=15
```

Express:

```javascript
req.query.id;
```

Tehát:

```text
/api/books/15
          ↑
      route paraméter
```

míg:

```text
/api/books?id=15
           ↑
       query paraméter
```

---

# 10. `req.body`

A `req.body` tartalmazza a HTTP-kérés **törzsét (request body)**.

Ez különösen `POST`, `PUT` és `PATCH` esetén fontos.

Például a kliens elküldi:

```http
POST /api/books
Content-Type: application/json
```

Body:

```json
{
    "title": "Tüskevár",
    "author": "Fekete István",
    "price": 4500
}
```

Expressben:

```javascript
app.post('/api/books', (req, res) => {
    console.log(req.body);
});
```

A `req.body`:

```javascript
{
    title: "Tüskevár",
    author: "Fekete István",
    price: 4500
}
```

---

# 11. Az `express.json()` szerepe

Ahhoz, hogy Expressben a JSON body-t megfelelően feldolgozzuk, általában szükségünk van:

```javascript
app.use(express.json());
```

Ez egy middleware.

Például:

```javascript
import express from 'express';

const app = express();

app.use(express.json());

app.post('/api/books', (req, res) => {
    console.log(req.body);

    res.json({
        message: 'Könyv fogadva',
    });
});
```

Enélkül JSON kérés esetén a `req.body` nem feltétlenül lesz megfelelően feldolgozva.

---

# 12. `req.headers`

A HTTP-fejlécekhez a:

```javascript
req.headers;
```

segítségével férhetünk hozzá.

Például:

```javascript
app.get('/api/books', (req, res) => {
    console.log(req.headers);
});
```

A fejlécek között például ilyenek lehetnek:

```text
host
user-agent
accept
content-type
authorization
```

Egy konkrét fejléc:

```javascript
req.headers['user-agent'];
```

---

# 13. `req.get()`

Az Express biztosít egy kényelmes metódust is egy fejléc lekérdezésére:

```javascript
req.get('User-Agent');
```

Például:

```javascript
app.get('/', (req, res) => {
    const userAgent = req.get('User-Agent');

    console.log(userAgent);

    res.send('OK');
});
```

Ez gyakorlatilag a megfelelő HTTP-fejléc értékét adja vissza.

---

# 14. Authorization fejléc

API-k esetén nagyon gyakran találkozunk az:

```text
Authorization
```

fejléccel.

Például:

```http
Authorization: Bearer eyJhbGciOi...
```

Expressben:

```javascript
const authorization = req.get('Authorization');
```

vagy:

```javascript
const authorization = req.headers.authorization;
```

Ez például autentikációs token továbbítására használható.

---

# 15. `req.ip`

A kliens IP-címét az Expressben például:

```javascript
req.ip;
```

segítségével kérdezhetjük le.

```javascript
app.get('/', (req, res) => {
    console.log(req.ip);

    res.send('OK');
});
```

Proxy vagy reverse proxy használata esetén az IP kezeléséhez megfelelő Express-beállításokra is szükség lehet.

---

# 16. Cookie-k

Cookie-k esetén az Expressben gyakran a `cookie-parser` middleware-t használják.

Például:

```javascript
import cookieParser from 'cookie-parser';

app.use(cookieParser());
```

Ezután:

```javascript
req.cookies;
```

segítségével érhetjük el a cookie-kat.

Például:

```javascript
console.log(req.cookies);
```

---

# 17. A Request objektum összefoglaló képe

Egy HTTP-kérés:

```text
POST /api/books/15?draft=true
Content-Type: application/json
Authorization: Bearer ...
```

Body:

```json
{
    "title": "Tüskevár"
}
```

Expressben nagyjából így érhetjük el az adatokat:

```javascript
req.method;
req.url;
req.path;
req.params;
req.query;
req.headers;
req.body;
req.ip;
```

Például:

```javascript
app.post('/api/books/:id', (req, res) => {
    console.log(req.method);
    console.log(req.url);
    console.log(req.params);
    console.log(req.query);
    console.log(req.headers);
    console.log(req.body);
});
```

---

# 18. Request → Response

A Request objektumot általában a **Response objektummal együtt** használjuk.

Expressben:

```javascript
app.get('/api/books/:id', (req, res) => {
    const id = req.params.id;

    res.json({
        message: `A ${id} azonosítójú könyv`,
    });
});
```

Itt:

```text
req
↓
A kliens által küldött adatok
```

és:

```text
res
↓
A szerver által küldött válasz
```

Tehát:

```text
                 HTTP
                  │
       ┌──────────┴──────────┐
       │                     │
       ▼                     ▼
    Request               Response
       │                     │
       ▼                     ▼
     req                     res
       │                     │
       ▼                     ▼
Kliens adatai           Szerver válasza
```

---

# 19. A legfontosabb Request tulajdonságok

Érdemes ezt a táblázatot megjegyezni:

| Tulajdonság   | Mit tartalmaz?    |
| ------------- | ----------------- |
| `req.method`  | HTTP-metódus      |
| `req.url`     | kérés URL-je      |
| `req.path`    | URL útvonala      |
| `req.params`  | route paraméterek |
| `req.query`   | query paraméterek |
| `req.body`    | request body      |
| `req.headers` | HTTP-fejlécek     |
| `req.ip`      | kliens IP-címe    |
| `req.cookies` | cookie-k          |

A Request objektum tehát a backend egyik legfontosabb objektuma, mert **ezen keresztül fér hozzá a szerver a kliens által küldött HTTP-kérés információihoz**.
