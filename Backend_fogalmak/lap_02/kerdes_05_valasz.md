# A `backend architektúrának` milyen `rétegei` vannak?

A **backend architektúra** feladata, hogy a szerveroldali alkalmazás különböző feladatait logikailag elkülönítse. Egy jól felépített backendben nem célszerű minden kódot egyetlen fájlba vagy egyetlen osztályba tenni.

Egy tipikus backend például az alábbi rétegekre bontható:

```text
┌──────────────────────────────┐
│      Presentation Layer      │
│      Controller / API        │
├──────────────────────────────┤
│       Business Layer         │
│       Service / Logic        │
├──────────────────────────────┤
│      Data Access Layer       │
│       Repository / DAO       │
├──────────────────────────────┤
│       Database Layer         │
│     SQL / NoSQL Database     │
└──────────────────────────────┘
```

Ezekhez gyakran további, keresztülívelő komponensek is társulnak, például autentikáció, naplózás és hibakezelés.

---

# 1. Presentation Layer – megjelenítési/API réteg

A **Presentation Layer** a backend és a külvilág közötti kapcsolatot biztosítja.

Webes backend esetén általában itt találhatók:

- HTTP endpointok,
- route-ok,
- controllerek,
- requestek kezelése,
- response-ok előállítása,
- HTTP státuszkódok kezelése.

Például:

```text
GET /api/books
POST /api/books
GET /api/books/15
PUT /api/books/15
DELETE /api/books/15
```

Egy Express.js alkalmazásban például:

```javascript
app.get('/api/books', (req, res) => {
    // ...
});
```

A Presentation Layer feladata elsősorban az, hogy **fogadja a HTTP-kérést és továbbítsa a megfelelő üzleti logikának**.

---

# 2. Business Layer – üzleti logikai réteg

A **Business Layer** tartalmazza az alkalmazás tényleges **üzleti szabályait és logikáját**.

Például egy könyvesbolt esetén:

```text
- könyv árának kiszámítása
- kedvezmény meghatározása
- készlet ellenőrzése
- rendelés létrehozása
- rendelés jogosultságának ellenőrzése
```

Például:

```javascript
function calculateDiscount(price, percentage) {
    return price - (price * percentage) / 100;
}
```

A controllernek nem feltétlenül kell tudnia, hogyan történik a számítás:

```text
Controller
    │
    │ calculateDiscount(...)
    ▼
Service
    │
    ▼
eredmény
```

Ennek nagy előnye, hogy az üzleti logika **függetlenebb lesz a HTTP-től**.

---

# 3. Service Layer – szolgáltatási réteg

A Service Layer sok architektúrában a Business Layer megvalósításának helye.

Például:

```text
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

A `BookService` például:

```javascript
class BookService {
    async getBooks() {
        // üzleti logika
        // repository használata
    }
}
```

A service tehát gyakran összeköti:

```text
Controller
     ↓
Service
     ↓
Repository
```

---

# 4. Data Access Layer – adatelérési réteg

A **Data Access Layer (DAL)** feladata az adatok elérése.

Ide tartozhat:

- repository,
- DAO (Data Access Object),
- ORM használata,
- SQL-lekérdezések,
- adatbázis-műveletek.

Például:

```javascript
class BookRepository {
    async getAll() {
        // adatbázis lekérdezése
    }

    async getById(id) {
        // egy könyv lekérése
    }

    async create(book) {
        // könyv létrehozása
    }
}
```

A Service Layer így nem feltétlenül közvetlenül az adatbázissal kommunikál.

---

# 5. Database Layer – adatbázisréteg

A legalacsonyabb szinten található maga az **adatbázis**.

Például:

- SQLite
- MySQL
- PostgreSQL
- MongoDB
- SQL Server
- Oracle Database

Egy SQL-alapú alkalmazásnál például:

```text
Service
   ↓
Repository
   ↓
ORM / SQL
   ↓
PostgreSQL
```

Az adatbázis feladata az adatok **tartós tárolása és kezelése**.

---

# 6. Controller szerepe

A Controller általában a Presentation Layer része.

Feladata:

1. HTTP-kérés fogadása
2. paraméterek kiolvasása
3. Service meghívása
4. eredmény fogadása
5. HTTP-válasz elkészítése

Például:

```javascript
async function getBooks(req, res) {
    const books = await bookService.getBooks();

    res.json(books);
}
```

A controller ideális esetben **nem tartalmaz jelentős üzleti logikát**.

---

# 7. Repository szerepe

A Repository feladata az adatbázis elérésének elrejtése.

Például:

```text
BookService
     │
     │ getBooks()
     ▼
BookRepository
     │
     │ SELECT ...
     ▼
Database
```

A Service számára nem feltétlenül fontos, hogy a Repository:

- SQL-t használ,
- ORM-et használ,
- MongoDB-t használ,
- vagy valamilyen más adattárolót.

Ez javítja a rendszer elkülöníthetőségét.

---

# 8. Model / Entity réteg

Sok backendben találunk **Model** vagy **Entity** osztályokat is.

Ezek az alkalmazásban kezelt adatokat reprezentálják.

Például:

```javascript
class Book {
    constructor(id, title, author, price) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.price = price;
    }
}
```

Egy adatbázisban ez például egy `books` táblához kapcsolódhat.

```text
Book
 │
 ├── id
 ├── title
 ├── author
 └── price
```

Frameworktől függően a Model és az Entity fogalma eltérő jelentéssel is bírhat.

---

# 9. Middleware réteg

Webes backendekben gyakoriak a **middleware-ek**.

Ezek a kérés feldolgozási folyamatába épülnek be.

Például:

```text
HTTP Request
     │
     ▼
Authentication Middleware
     │
     ▼
Validation Middleware
     │
     ▼
Controller
     │
     ▼
Service
```

Tipikus middleware-feladatok:

- autentikáció,
- jogosultság-ellenőrzés,
- naplózás,
- CORS,
- hibakezelés,
- request validáció,
- JSON feldolgozás.

Expressben például:

```javascript
app.use(express.json());
```

Ez egy middleware használata.

---

# 10. Authentication és Authorization

Ezek nem feltétlenül önálló rétegek, de szinte minden komoly backendben fontosak.

### Authentication

Azt határozza meg:

> **Ki vagy?**

Például:

```text
felhasználónév + jelszó
        ↓
       login
        ↓
      token
```

### Authorization

Azt határozza meg:

> **Mit tehetsz?**

Például:

```text
Admin       → törölhet könyvet
User        → vásárolhat
Guest       → csak megtekinthet
```

---

# 11. Validation réteg

A kliens által küldött adatokat ellenőrizni kell.

Például:

```json
{
    "title": "",
    "price": -500
}
```

Ezek valószínűleg hibás adatok.

A validáció ellenőrizheti:

```text
title → kötelező
price → pozitív szám
author → kötelező
```

Fontos, hogy a frontend validációja **nem helyettesíti a backend validációját**.

---

# 12. Error Handling réteg

A backendnek a hibákat is megfelelően kell kezelnie.

Például:

```text
Controller
    ↓
Service
    ↓
Repository
    ↓
Database
    X
  hiba
```

A hiba továbbadható egy központi hibakezelőnek.

Expressben például:

```javascript
app.use((err, req, res, next) => {
    console.error(err);

    res.status(500).json({
        message: 'Szerverhiba',
    });
});
```

---

# 13. Egy tipikus backend teljes felépítése

Egy Express.js projekt például így nézhet ki:

```text
backend/
│
├── controllers/
│   └── bookController.js
│
├── services/
│   └── bookService.js
│
├── repositories/
│   └── bookRepository.js
│
├── models/
│   └── bookModel.js
│
├── routes/
│   └── bookRoutes.js
│
├── middleware/
│   ├── authMiddleware.js
│   ├── errorMiddleware.js
│   └── validationMiddleware.js
│
├── config/
│   └── database.js
│
├── app.js
└── server.js
```

A kérés feldolgozása nagyjából:

```text
HTTP Request
     │
     ▼
   Route
     │
     ▼
 Middleware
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
     │
     ▼
 Repository
     │
     ▼
  Service
     │
     ▼
 Controller
     │
     ▼
HTTP Response
```

---

# 14. Egy konkrét példa

A kliens elküldi:

```http
GET /api/books/15
```

A feldolgozás:

### 1. Route

```text
GET /api/books/:id
```

↓

### 2. Controller

```text
bookController.getBook(15)
```

↓

### 3. Service

```text
bookService.getBook(15)
```

↓

### 4. Repository

```text
bookRepository.findById(15)
```

↓

### 5. Database

```sql
SELECT * FROM books WHERE id = 15;
```

↓

### 6. Visszafelé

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
```

A kliens például ezt kapja:

```json
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

---

# 15. A legfontosabb rétegek összefoglalva

| Réteg                         | Feladata                          |
| ----------------------------- | --------------------------------- |
| **Presentation / Controller** | HTTP-kérések és válaszok kezelése |
| **Business / Service**        | Üzleti logika                     |
| **Data Access / Repository**  | Adatok elérése                    |
| **Database**                  | Adatok tartós tárolása            |
| **Model / Entity**            | Az adatok reprezentációja         |
| **Middleware**                | Kérések köztes feldolgozása       |
| **Validation**                | Bemeneti adatok ellenőrzése       |
| **Authentication**            | Felhasználó azonosítása           |
| **Authorization**             | Jogosultságok ellenőrzése         |
| **Error Handling**            | Hibák központi kezelése           |

Fontos, hogy **nem létezik egyetlen kötelező backend-rétegmodell**. Egy kisebb alkalmazásban például elég lehet:

```text
Route
  ↓
Controller
  ↓
Database
```

Egy nagyobb alkalmazásban viszont:

```text
Route
 ↓
Middleware
 ↓
Controller
 ↓
Service
 ↓
Repository
 ↓
ORM
 ↓
Database
```

A lényeg a **felelősségek elkülönítése**: a Controller elsősorban a HTTP-vel, a Service az üzleti logikával, a Repository az adateléréssel, az adatbázis pedig az adatok tárolásával foglalkozzon.
