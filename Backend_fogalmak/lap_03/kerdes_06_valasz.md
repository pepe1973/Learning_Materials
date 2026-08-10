# Mik azok a `route`-ok?

A **route** (útvonal) a webalkalmazásban azt határozza meg, hogy **egy adott URL-re és HTTP-metódusra érkező kérés esetén milyen kód fusson le**.

Egyszerűen:

> **A route mondja meg a szervernek, hogy egy adott HTTP-kérést hová és hogyan kell továbbítani.**

A route-ok különösen fontosak backendfejlesztésben, például **Express.js**, Django, ASP.NET Core stb. használatakor.

---

# 1. Egy egyszerű példa

Express.js-ben:

```javascript
app.get('/api/books', (req, res) => {
    res.json({
        message: 'A könyvek listája',
    });
});
```

Ebben:

```text
GET /api/books
```

egy **route**.

Azt mondja:

> Ha `GET` kérést kapunk a `/api/books` útvonalra, akkor hajtsd végre ezt a függvényt.

---

# 2. A route részei

Egy route általában három fontos részből áll:

```text
HTTP-metódus + útvonal + kezelőfüggvény
```

Például:

```javascript
app.get('/api/books', handler);
```

ahol:

```text
app.get()
    │
    ├── GET          → HTTP-metódus
    │
    ├── /api/books   → útvonal
    │
    └── handler      → kérés kezelése
```

---

# 3. Route és endpoint

A **route** és az **endpoint** nagyon közeli fogalmak, ezért gyakran összekeverik őket.

Például:

```javascript
app.get('/api/books', (req, res) => {
    // ...
});
```

Ez a szerveren egy **route definíció**.

A kliens szempontjából pedig:

```text
GET /api/books
```

egy **API endpoint**.

Egyszerűsítve:

> **A route a szerveren definiált szabály, az endpoint pedig az API elérhető végpontja, amelyhez ez a szabály tartozik.**

A gyakorlatban azonban a fejlesztők sokszor a két kifejezést egymás helyett használják.

---

# 4. Több route egy alkalmazásban

Egy könyvesbolt backendben például:

```javascript
app.get('/api/books', (req, res) => {
    // könyvek lekérése
});

app.get('/api/books/:id', (req, res) => {
    // egy könyv lekérése
});

app.post('/api/books', (req, res) => {
    // új könyv létrehozása
});

app.patch('/api/books/:id', (req, res) => {
    // könyv módosítása
});

app.delete('/api/books/:id', (req, res) => {
    // könyv törlése
});
```

Ezzel egy teljes CRUD API alapvető route-jait definiáltuk.

---

# 5. Route és HTTP-metódus

A route nem pusztán az URL-ből áll.

Fontos a **HTTP-metódus** is.

Például:

```text
GET  /api/books
POST /api/books
```

ugyanazt az útvonalat használja:

```text
/api/books
```

de két különböző route-ról beszélhetünk, mert más HTTP-metódus tartozik hozzájuk.

```text
GET /api/books
    ↓
könyvek lekérése

POST /api/books
    ↓
új könyv létrehozása
```

---

# 6. Route paraméterek

A route tartalmazhat változó részeket is.

Például:

```javascript
app.get('/api/books/:id', (req, res) => {
    console.log(req.params.id);
});
```

A `:id` egy **route paraméter**.

Ha a kérés:

```text
GET /api/books/25
```

akkor:

```javascript
req.params.id;
```

értéke:

```text
25
```

Ha pedig:

```text
GET /api/books/100
```

akkor:

```javascript
req.params.id;
```

értéke:

```text
100
```

---

# 7. Több route paraméter

Akár több paramétert is használhatunk:

```javascript
app.get('/api/authors/:authorId/books/:bookId', (req, res) => {
    console.log(req.params.authorId);
    console.log(req.params.bookId);
});
```

Például:

```text
GET /api/authors/5/books/20
```

esetén:

```text
authorId → 5
bookId   → 20
```

---

# 8. Query paraméterek és route-ok

A route-okhoz query paramétereket is használhatunk.

Például:

```text
GET /api/books?page=2&limit=10
```

A route:

```javascript
app.get('/api/books', (req, res) => {
    const page = req.query.page;
    const limit = req.query.limit;
});
```

Itt:

```text
/api/books
```

az útvonal,

míg:

```text
?page=2&limit=10
```

a query string.

---

# 9. Route handler

A route-hoz tartozó függvényt gyakran **route handlernek** vagy **request handlernek** nevezzük.

Például:

```javascript
app.get('/api/books', (req, res) => {
    res.json([
        {
            id: 1,
            title: 'Egri csillagok',
        },
    ]);
});
```

Ebben:

```javascript
(req, res) => {
    res.json(...);
}
```

a route handler.

Feladata:

1. megkapja a HTTP-kérést,
2. feldolgozza azt,
3. elvégzi a szükséges műveleteket,
4. választ küld.

---

# 10. Route-ok és middleware-ek

A route-ok előtt vagy közben middleware-ek is futhatnak.

Például:

```javascript
app.use(express.json());

app.get('/api/books', (req, res) => {
    res.json([]);
});
```

A folyamat:

```text
HTTP Request
      ↓
Middleware
      ↓
Route
      ↓
Route Handler
      ↓
HTTP Response
```

Összetettebb alkalmazásban:

```text
Request
   ↓
Logger middleware
   ↓
Authentication middleware
   ↓
Validation middleware
   ↓
Route
   ↓
Controller
   ↓
Service
   ↓
Database
```

---

# 11. Route-ok külön fájlban

Nagyobb Express alkalmazásban nem célszerű minden route-ot az `app.js` fájlban tartani.

Használhatunk például:

```text
project/
│
├── app.js
│
├── routes/
│   ├── books.routes.js
│   ├── users.routes.js
│   └── orders.routes.js
│
├── controllers/
│   ├── books.controller.js
│   └── users.controller.js
│
└── services/
```

A könyvek route-jai:

```javascript
import express from 'express';

const router = express.Router();

router.get('/', (req, res) => {
    // könyvek lekérése
});

router.get('/:id', (req, res) => {
    // egy könyv lekérése
});

router.post('/', (req, res) => {
    // új könyv
});

export default router;
```

Majd az `app.js`-ben:

```javascript
import bookRouter from './routes/books.routes.js';

app.use('/api/books', bookRouter);
```

Így:

```text
router.get("/")
        ↓
GET /api/books

router.get("/:id")
        ↓
GET /api/books/:id
```

---

# 12. Route-ok és Controller

Nagyobb alkalmazásokban érdemes a route-ot és az üzleti logikát szétválasztani.

Például:

### Route

```javascript
router.get('/', getBooks);
```

### Controller

```javascript
export const getBooks = async (req, res) => {
    const books = await bookService.getAll();

    res.json(books);
};
```

A route feladata elsősorban:

> **Meghatározni, hogy melyik kéréshez melyik kezelő tartozik.**

A controller feladata pedig:

> **A kérés feldolgozásának irányítása.**

---

# 13. Route-ok és REST

A REST API-kban a route-ok általában erőforrásokra épülnek.

Például:

```text
/api/books
/api/users
/api/orders
```

és a HTTP-metódus határozza meg a műveletet:

```text
GET    /api/books       → Read
POST   /api/books       → Create

GET    /api/books/15    → Read
PUT    /api/books/15    → Update
PATCH  /api/books/15    → Update
DELETE /api/books/15    → Delete
```

---

# 14. Route-ok és a backend architektúra

A route a backend külső rétegének egyik fontos része:

```text
                 HTTP Request
                      │
                      ▼
                   ROUTE
                      │
                      ▼
                 CONTROLLER
                      │
                      ▼
                   SERVICE
                      │
                      ▼
                 REPOSITORY
                      │
                      ▼
                  DATABASE
```

Például:

```text
GET /api/books/15
       │
       ▼
books.routes.js
       │
       ▼
books.controller.js
       │
       ▼
books.service.js
       │
       ▼
books.repository.js
       │
       ▼
Database
```

---

# 15. Route, endpoint, URL – mi a különbség?

Ezeket érdemes egymástól megkülönböztetni:

| Fogalom          | Jelentés                                                    |
| ---------------- | ----------------------------------------------------------- |
| **URL/URI**      | Egy erőforrás címe/azonosítója                              |
| **Route**        | Szerveroldali szabály, amely meghatározza a kérés kezelését |
| **Endpoint**     | Az API egy konkrét elérési pontja                           |
| **HTTP-metódus** | Meghatározza a művelet jellegét                             |

Például:

```text
GET /api/books/15
```

esetén:

```text
GET
 ↓
HTTP-metódus

/api/books/15
 ↓
útvonal

GET /api/books/15
 ↓
API endpoint

Express route
 ↓
a szerveren ezt a kérést kezelő szabály
```

---

# Összefoglalás

A **route** egy szerveroldali szabály, amely megmondja:

> **„Ha ilyen HTTP-kérés érkezik erre az útvonalra, akkor ezt a kezelőt futtasd le.”**

Például:

```javascript
app.get('/api/books/:id', (req, res) => {
    // ...
});
```

Ez azt jelenti:

```text
GET /api/books/15
       ↓
   illeszkedik
       ↓
     route
       ↓
 route handler
       ↓
   válasz
```

A REST API-kban a route-ok gyakran így néznek ki:

```text
GET    /api/books
POST   /api/books
GET    /api/books/:id
PUT    /api/books/:id
PATCH  /api/books/:id
DELETE /api/books/:id
```

**Röviden:**

> **Az endpoint a kliens számára elérhető API-végpont, a route pedig a szerveroldalon definiált szabály, amely meghatározza, hogyan kezelje a szerver az adott kérést.**
