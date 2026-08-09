# Mit lehet tudni a `req objektumról`, és milyen adattagjai vannak?

A **`req`** (Request) objektum az **Express.js** egyik legfontosabb objektuma. Feladata, hogy **a kliens (böngésző, mobilalkalmazás, REST kliens stb.) által küldött HTTP kérés minden fontos adatát tartalmazza**.

Egyszerűen megfogalmazva:

> A **`req` objektum** az Express számára átadott **HTTP kérés reprezentációja**, amelyből kiolvashatjuk az URL-t, a HTTP metódust, a paramétereket, a lekérdezési adatokat, a kérés törzsét, a fejléceket és sok más információt.

---

# Hol találkozunk vele?

A `req` objektum a request handler függvény első paramétere.

```javascript
app.get('/', (req, res) => {
    res.send('Hello!');
});
```

vagy

```javascript
router.post('/books', (req, res) => {
    console.log(req.body);
});
```

---

# A `req` objektum felépítése

```text
HTTP kérés
      │
      ▼
Express
      │
      ▼
req objektum
│
├── params
├── query
├── body
├── headers
├── method
├── url
├── path
├── hostname
├── protocol
├── ip
├── cookies
└── ...
```

---

# A legfontosabb adattagok

## `req.params`

Az URL paramétereit tartalmazza.

Route:

```javascript
router.get('/books/:id', (req, res) => {
    console.log(req.params);
});
```

Kérés:

```text
GET /books/15
```

Eredmény:

```javascript
{
    id: '15';
}
```

Lekérés:

```javascript
const id = req.params.id;
```

---

## `req.query`

A query paramétereket tartalmazza.

Kérés:

```text
GET /books?page=2&author=Péter
```

Eredmény:

```javascript
{
    page: "2",
    author: "Péter"
}
```

Lekérés:

```javascript
req.query.page;

req.query.author;
```

---

## `req.body`

A kliens által küldött adatokat tartalmazza.

Példa:

```http
POST /books
Content-Type: application/json
```

```json
{
    "title": "Node.js",
    "author": "Péter"
}
```

Express:

```javascript
console.log(req.body);
```

Eredmény:

```javascript
{
    title: "Node.js",
    author: "Péter"
}
```

Ehhez szükséges:

```javascript
app.use(express.json());
```

---

## `req.method`

A HTTP metódus.

```javascript
console.log(req.method);
```

Lehetséges értékek:

```text
GET
POST
PUT
PATCH
DELETE
```

---

## `req.url`

A teljes URL.

```text
/books/15?page=2
```

Lekérés:

```javascript
console.log(req.url);
```

Eredmény:

```text
/books/15?page=2
```

---

## `req.path`

Csak az útvonal.

```javascript
console.log(req.path);
```

Eredmény:

```text
/books/15
```

---

## `req.headers`

A HTTP fejlécek.

```javascript
console.log(req.headers);
```

Példa:

```javascript
{
    host: "localhost:3000",
    "content-type": "application/json",
    "user-agent": "Mozilla/5.0"
}
```

Egy fejléc lekérése:

```javascript
req.headers['content-type'];
```

vagy

```javascript
req.get('Content-Type');
```

---

## `req.hostname`

A kiszolgáló neve.

```javascript
console.log(req.hostname);
```

Eredmény:

```text
localhost
```

---

## `req.protocol`

A használt protokoll.

```javascript
console.log(req.protocol);
```

Eredmény:

```text
http
```

vagy

```text
https
```

---

## `req.ip`

A kliens IP címe.

```javascript
console.log(req.ip);
```

---

## `req.originalUrl`

Az eredeti URL.

```text
/books/5?page=1
```

---

## `req.cookies`

A cookie-k.

Ehhez szükséges a `cookie-parser` middleware.

```javascript
console.log(req.cookies);
```

---

## `req.secure`

Igaz, ha HTTPS kapcsolat.

```javascript
console.log(req.secure);
```

---

## `req.route`

Az aktuális route.

```javascript
console.log(req.route);
```

---

# Gyakori metódusok

## `req.get()`

Egy fejléc lekérése.

```javascript
req.get('User-Agent');
```

---

## `req.is()`

Megvizsgálja a Content-Type értékét.

```javascript
req.is('application/json');
```

---

## `req.accepts()`

Megnézi, hogy milyen formátumot fogad el a kliens.

```javascript
req.accepts('json');
```

---

# Példa

```javascript
router.post('/books/:id', (req, res) => {
    console.log(req.method);

    console.log(req.params.id);

    console.log(req.query);

    console.log(req.body);

    console.log(req.headers);

    res.send('OK');
});
```

Kérés:

```http
POST /books/12?page=3
```

```json
{
    "title": "Express"
}
```

Konzol:

```text
POST

12

{ page: '3' }

{ title: 'Express' }

{ ...headers... }
```

---

# A `req` objektum és a HTTP kérés kapcsolata

```text
Böngésző

     │

HTTP Request

     │

     ▼

Express

     │

     ▼

req objektum

     │

     ├── body

     ├── params

     ├── query

     ├── headers

     ├── method

     └── url
```

---

# A legfontosabb adattagok összefoglalása

| Tulajdonság       | Leírás             | Példa                      |
| ----------------- | ------------------ | -------------------------- |
| `req.params`      | Útvonalparaméterek | `/books/:id`               |
| `req.query`       | Query paraméterek  | `?page=2`                  |
| `req.body`        | A kérés törzse     | POST, PUT, PATCH           |
| `req.method`      | HTTP metódus       | `GET`                      |
| `req.url`         | Teljes URL         | `/books?page=2`            |
| `req.path`        | Csak az útvonal    | `/books`                   |
| `req.headers`     | HTTP fejlécek      | `Content-Type`             |
| `req.hostname`    | Gépnév             | `localhost`                |
| `req.protocol`    | Protokoll          | `http`                     |
| `req.ip`          | Kliens IP címe     | `::1` vagy IPv4 cím        |
| `req.originalUrl` | Eredeti URL        | `/books/5?page=1`          |
| `req.cookies`     | Cookie-k           | Bejelentkezési adatok stb. |
| `req.secure`      | HTTPS kapcsolat    | `true` vagy `false`        |

---

# Összefoglalás

A **`req` (Request)** objektum az Express.js-ben a kliens által küldött HTTP kérés teljes tartalmát reprezentálja. Segítségével hozzáférhetünk az útvonalparaméterekhez (`req.params`), a lekérdezési paraméterekhez (`req.query`), a kérés törzséhez (`req.body`), a HTTP fejlécekhez (`req.headers`), valamint számos egyéb információhoz, például a HTTP metódushoz (`req.method`), az URL-hez (`req.url`), az útvonalhoz (`req.path`), a protokollhoz (`req.protocol`) vagy a kliens IP-címéhez (`req.ip`). A `req` objektum minden request handler első paramétere, és a szerveroldali kérésfeldolgozás egyik legfontosabb adatforrása az Express.js alkalmazásokban.
