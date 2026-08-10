# Mik azok az `endpointok`?

Az **endpoint** egy API-nak az a **konkrét, elérhető végpontja**, amelyen keresztül a kliens egy meghatározott erőforrást vagy szolgáltatást érhet el.

Egyszerűen:

> **Az endpoint az API egy konkrét címe és az ahhoz tartozó művelet, amelyen keresztül a kliens kommunikálhat a backenddel.**

---

# 1. Endpoint és URL

Egy API például a következő címen érhető el:

```text
https://example.com/api/books
```

Ez az API egyik végpontja lehet.

Ha a kliens elküldi:

```http
GET /api/books
```

akkor a backend az összes könyvet visszaadhatja.

Egy konkrét könyv endpointja:

```http
GET /api/books/15
```

Ez pedig a 15-ös azonosítójú könyvet kérheti le.

---

# 2. Az endpoint nem egyszerűen egy URL

Fontos pontosítás.

A következő két kérés:

```http
GET /api/books
```

és:

```http
POST /api/books
```

ugyanazt az URL-t használja:

```text
/api/books
```

de **két különböző API-műveletként** kezelhetők.

Ezért egy endpointot célszerű úgy elképzelni, mint:

```text
HTTP-metódus + útvonal
```

például:

```text
GET + /api/books
POST + /api/books
```

---

# 3. Példa egy könyvesbolt API-ra

Tegyük fel, hogy a backendünk könyveket kezel.

Az endpointok lehetnek:

```text
GET    /api/books
GET    /api/books/15
POST   /api/books
PUT    /api/books/15
PATCH  /api/books/15
DELETE /api/books/15
```

Ezek különböző műveleteket jelentenek.

| Endpoint               | Feladat                    |
| ---------------------- | -------------------------- |
| `GET /api/books`       | összes könyv lekérése      |
| `GET /api/books/15`    | 15-ös könyv lekérése       |
| `POST /api/books`      | új könyv létrehozása       |
| `PUT /api/books/15`    | könyv teljes módosítása    |
| `PATCH /api/books/15`  | könyv részleges módosítása |
| `DELETE /api/books/15` | könyv törlése              |

---

# 4. Endpoint és erőforrás kapcsolata

Az előzőekben megismertük az **erőforrás (resource)** fogalmát.

Például:

```text
books
```

az egyik erőforrásunk.

Ehhez tartozhat:

```text
/api/books
```

Az egyedi könyv:

```text
/api/books/15
```

Az endpoint pedig meghatározza, **hogyan szeretnénk az erőforrással kommunikálni**.

```text
               ERŐFORRÁS
                   │
                   ▼
              /api/books
                   │
        ┌──────────┼──────────┐
        ▼          ▼          ▼
       GET        POST       ...
        │          │
        ▼          ▼
    lekérdezés   létrehozás
```

---

# 5. Endpoint és CRUD

Az endpointok nagyon szorosan kapcsolódnak a CRUD műveletekhez.

```text
CREATE
   ↓
POST /api/books

READ
   ↓
GET /api/books
GET /api/books/15

UPDATE
   ↓
PUT /api/books/15
PATCH /api/books/15

DELETE
   ↓
DELETE /api/books/15
```

Így egy REST API-ban a CRUD műveleteket tipikusan endpointokon keresztül érjük el.

---

# 6. Endpoint paraméterrel

Az endpoint tartalmazhat **útvonalparamétert** is.

Például:

```text
/api/books/15
```

A `15` lehet egy `id`.

Express.js-ben:

```javascript
app.get('/api/books/:id', (req, res) => {
    const id = req.params.id;

    // ...
});
```

Ha a kliens ezt küldi:

```http
GET /api/books/15
```

akkor:

```javascript
req.params.id;
```

értéke:

```text
15
```

---

# 7. Query paraméterek

Az endpoint használhat **query paramétereket** is.

Például:

```text
/api/books?author=Gárdonyi
```

vagy:

```text
/api/books?page=2&limit=10
```

Expressben:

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

az endpoint útvonala, míg:

```text
?page=2&limit=10
```

query paramétereket tartalmaz.

---

# 8. Endpointok Express.js-ben

Egy Express alkalmazásban az endpointokat route-okkal definiálhatjuk.

Például:

```javascript
import express from 'express';

const app = express();

app.get('/api/books', (req, res) => {
    res.json({
        message: 'Összes könyv',
    });
});

app.get('/api/books/:id', (req, res) => {
    res.json({
        message: `Könyv: ${req.params.id}`,
    });
});

app.post('/api/books', (req, res) => {
    res.json({
        message: 'Új könyv létrehozása',
    });
});

app.delete('/api/books/:id', (req, res) => {
    res.json({
        message: `Könyv törlése: ${req.params.id}`,
    });
});

app.listen(5000);
```

Ebben több endpointot definiáltunk.

---

# 9. Endpoint és route

A két fogalmat gyakran egymás helyett használják, de érdemes megkülönböztetni őket.

### Route

A szerveren definiált **útvonal és annak kezelése**.

Például Expressben:

```javascript
app.get('/api/books', handler);
```

### Endpoint

A kliens által elérhető **konkrét API-végpont**.

Például:

```text
GET /api/books
```

A gyakorlatban azonban a fejlesztők gyakran egyszerűen azt mondják:

> „Hozzunk létre egy új endpointot.”

és erre egy Express route definiálásával válaszolnak.

---

# 10. Endpoint és HTTP request

Egy endpoint önmagában még nem feltétlenül jelent egy konkrét HTTP-kérést.

Például:

```text
/api/books
```

lehet több művelet alapja:

```text
GET  /api/books
POST /api/books
```

A teljes kéréshez hozzátartozik például:

```text
HTTP-metódus
URL
HTTP-fejlécek
request body
```

Például:

```http
POST /api/books HTTP/1.1
Content-Type: application/json
```

```json
{
    "title": "Tüskevár",
    "author": "Fekete István"
}
```

---

# 11. Endpointok csoportosítása

Egy nagyobb API sok endpointot tartalmazhat.

Például:

```text
/api/books
/api/books/:id

/api/users
/api/users/:id

/api/orders
/api/orders/:id

/api/products
/api/products/:id
```

Ezek logikailag erőforrások szerint csoportosíthatók.

```text
API
│
├── books
│   ├── GET
│   ├── POST
│   ├── PUT
│   ├── PATCH
│   └── DELETE
│
├── users
│   ├── GET
│   ├── POST
│   └── ...
│
└── orders
    ├── GET
    ├── POST
    └── ...
```

---

# 12. Endpoint a teljes backend architektúrában

Az endpoint a backend külső részén található.

Egy tipikus folyamat:

```text
Frontend
   │
   │ HTTP request
   ▼
Endpoint
   │
   ▼
Controller
   │
   ▼
Service
   │
   ▼
Repository
   │
   ▼
Database
```

Például:

```text
GET /api/books/15
        │
        ▼
BookController
        │
        ▼
BookService
        │
        ▼
BookRepository
        │
        ▼
Database
```

A válasz pedig visszafelé halad:

```text
Database
   ↓
Repository
   ↓
Service
   ↓
Controller
   ↓
HTTP Response
   ↓
Frontend
```

---

# 13. Endpoint és API kapcsolata

Az **API** az egész programozási felület.

Az **endpoint** ennek egy konkrét elérési pontja.

Jól szemléltethető így:

```text
              API
               │
       ┌───────┼────────┐
       │       │        │
       ▼       ▼        ▼
   Endpoint Endpoint Endpoint
       │       │        │
       ▼       ▼        ▼
   /books   /users   /orders
```

Tehát:

> **Az API sok endpointból állhat.**

---

# 14. Egy konkrét példa

Tegyük fel, hogy van egy könyvesbolt REST API:

```text
https://example.com/api
```

Az endpointjai:

```text
GET    /api/books
GET    /api/books/15
POST   /api/books
PATCH  /api/books/15
DELETE /api/books/15
```

A kliens például ezt küldi:

```javascript
fetch('https://example.com/api/books/15');
```

Ez egy:

```text
GET /api/books/15
```

kérést jelent.

A backend megkeresi a könyvet, majd válaszol:

```json
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

---

# Összefoglalás

Az **endpoint** egy API **konkrét elérési pontja**, amelyen keresztül egy meghatározott erőforrással vagy szolgáltatással kommunikálhatunk.

Például:

```text
GET /api/books
GET /api/books/15
POST /api/books
PATCH /api/books/15
DELETE /api/books/15
```

A legfontosabb kapcsolat:

```text
API
 │
 ├── Endpoint 1 → GET /api/books
 ├── Endpoint 2 → POST /api/books
 ├── Endpoint 3 → GET /api/books/15
 ├── Endpoint 4 → PATCH /api/books/15
 └── Endpoint 5 → DELETE /api/books/15
```

**Röviden:**

> **Az API a teljes kommunikációs felület, az endpoint pedig ennek egy konkrét, meghatározott műveletet biztosító végpontja.**
