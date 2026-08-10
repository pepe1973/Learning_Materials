# Mi a `REST API`, és mi a kapcsolata a `RESTful API`-val?

A **REST API** és a **RESTful API** fogalmak szorosan összetartoznak. Mindkettő olyan webes API-ra utal, amely a **REST (Representational State Transfer)** architekturális szemléletét követi.

A legegyszerűbb megfogalmazás:

> **A REST API egy API, amely REST elveket használ. A RESTful API pedig olyan API, amely még szigorúbban megfelel a REST alapelveinek.**

A gyakorlatban a két kifejezést nagyon gyakran **szinonimaként használják**.

---

# 1. Mi a REST?

A **REST (Representational State Transfer)** nem egy programozási nyelv és nem egy protokoll.

Ez egy **architekturális stílus**, amelyet Roy Fielding definiált a doktori disszertációjában 2000-ben.

A REST egyik legfontosabb gondolata:

> Az alkalmazás erőforrásokat (resource) kezel, és ezekhez szabványos HTTP-műveleteket használ.

Például egy könyvesbolt esetén az erőforrások lehetnek:

```text
books
authors
users
orders
categories
```

---

# 2. Erőforrások

REST esetén az alkalmazásban lévő fontos objektumokat **erőforrásoknak (resource)** tekintjük.

Például:

```text
/api/books
```

a könyvek erőforrásait jelenti.

Egy konkrét könyv:

```text
/api/books/15
```

A `15` az adott könyv azonosítója.

---

# 3. HTTP-metódusok használata

A REST egyik fontos eleme, hogy a műveleteket a HTTP-metódusokkal fejezzük ki.

| HTTP-metódus | Tipikus jelentés    |
| ------------ | ------------------- |
| `GET`        | lekérdezés          |
| `POST`       | létrehozás          |
| `PUT`        | teljes módosítás    |
| `PATCH`      | részleges módosítás |
| `DELETE`     | törlés              |

Például:

```text
GET    /api/books
POST   /api/books
GET    /api/books/15
PUT    /api/books/15
PATCH  /api/books/15
DELETE /api/books/15
```

---

# 4. REST API példa

Tegyük fel, hogy egy könyvesbolt API-ját készítjük.

### Könyvek lekérése

```http
GET /api/books
```

Válasz:

```json
[
    {
        "id": 1,
        "title": "Egri csillagok"
    },
    {
        "id": 2,
        "title": "A Pál utcai fiúk"
    }
]
```

### Egy könyv lekérése

```http
GET /api/books/1
```

### Új könyv létrehozása

```http
POST /api/books
```

Body:

```json
{
    "title": "Tüskevár",
    "author": "Fekete István"
}
```

### Könyv törlése

```http
DELETE /api/books/1
```

Ez már egy tipikus REST API-szerkezet.

---

# 5. Miért nem így?

REST szemléletben nem szerencsés például:

```text
/api/getBooks
/api/getBook/15
/api/createBook
/api/deleteBook/15
```

Miért?

Mert az URL-ekben megjelenik a **művelet**.

REST esetén inkább:

```text
GET    /api/books
GET    /api/books/15
POST   /api/books
DELETE /api/books/15
```

Az URL az **erőforrást** azonosítja:

```text
/api/books
```

A HTTP-metódus pedig megmondja, hogy **mit szeretnénk vele csinálni**.

---

# 6. REST alapelvei

A RESTnek több fontos architekturális korlátozása van.

## 1. Client–Server

A kliens és a szerver felelőssége elkülönül.

```text
┌──────────────┐
│    Client    │
│   Frontend   │
└──────┬───────┘
       │
       │ HTTP
       ▼
┌──────────────┐
│    Server    │
│   Backend    │
└──────────────┘
```

A frontend elsősorban a felhasználói felülettel, a backend pedig az üzleti logikával és az adatok kezelésével foglalkozik.

---

# 7. Stateless – állapotmentesség

Ez az egyik legfontosabb REST-elv.

A **stateless** azt jelenti, hogy a szerver az egyes HTTP-kérések között nem támaszkodik a kliens korábbi kérésének állapotára.

Például:

```http
GET /api/books/15
Authorization: Bearer eyJ...
```

A kérésnek önmagában elegendő információt kell tartalmaznia a feldolgozáshoz.

Egyszerűsítve:

```text
Request 1 → önálló
Request 2 → önálló
Request 3 → önálló
```

---

# 8. Cacheable – gyorsítótárazhatóság

A REST lehetővé teszi, hogy a válaszok jelezzék, **gyorsítótárazhatók-e**.

Például:

```http
Cache-Control: max-age=3600
```

Ez javíthatja a teljesítményt, mert nem feltétlenül kell minden alkalommal újra lekérni ugyanazt az adatot.

---

# 9. Uniform Interface – egységes interfész

A REST egyik legfontosabb alapelve az **egységes interfész**.

A kliensnek nem kell ismernie a szerver belső működését.

Például:

```text
GET /api/books/15
```

A kliensnek csak azt kell tudnia, hogy:

> Ezzel lekérhetem a 15-ös könyvet.

Nem kell tudnia, hogy a backend mögött:

```text
PostgreSQL
```

vagy:

```text
MongoDB
```

vagy:

```text
SQLite
```

található.

---

# 10. Representation – reprezentáció

A kliens általában nem magát az adatbázisban található objektumot kapja meg, hanem annak **reprezentációját**.

Például az adatbázisban lehet:

```text
Book
 ├── Id
 ├── Title
 ├── AuthorId
 └── Price
```

A REST API pedig JSON formában küldi:

```json
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza",
    "price": 4500
}
```

A JSON tehát az erőforrás egyik lehetséges **reprezentációja**.

---

# 11. Layered System – réteges rendszer

A kliensnek nem feltétlenül kell tudnia, hogy közvetlenül melyik szerverrel kommunikál.

A háttérben lehet:

```text
Client
   ↓
API Gateway
   ↓
Backend
   ↓
Service
   ↓
Database
```

A kliens csak az API-val kommunikál.

---

# 12. REST API és RESTful API kapcsolata

Most jön a kérdés lényegi része.

A **REST API** általában azt jelenti:

> Olyan API, amely REST-szerű módon működik.

A **RESTful API** pedig:

> Olyan API, amely a REST alapelveit követi.

A gyakorlatban azonban a két kifejezést gyakran felcserélve használják.

Például:

```text
REST API
RESTful API
```

mindkettővel találkozhatunk ugyanannak a HTTP-alapú API-nak a leírására.

---

# 13. REST API vs. RESTful API

Egyszerűsítve:

| REST API                         | RESTful API                             |
| -------------------------------- | --------------------------------------- |
| REST szemléletet használ         | REST elveit követő API                  |
| Gyakran általánosabb megnevezés  | Inkább a REST-konformitást hangsúlyozza |
| A gyakorlatban gyakran szinonima | A gyakorlatban gyakran szinonima        |

Tehát nem érdemes úgy gondolni rájuk, mintha két teljesen különböző technológia lennének.

---

# 14. Egy jó RESTful API példája

Tegyük fel:

```text
/api/books
```

### Összes könyv

```http
GET /api/books
```

### Egy könyv

```http
GET /api/books/15
```

### Új könyv

```http
POST /api/books
```

### Könyv módosítása

```http
PUT /api/books/15
```

### Könyv részleges módosítása

```http
PATCH /api/books/15
```

### Könyv törlése

```http
DELETE /api/books/15
```

Ez sokkal inkább megfelel a REST szemléletnek, mint:

```text
GET  /api/getBooks
POST /api/createBook
POST /api/deleteBook
```

---

# 15. REST API nem egyenlő JSON API-val

Fontos különbség.

A REST **nem írja elő kötelezően a JSON használatát**.

Egy REST API használhat például:

```text
JSON
XML
HTML
```

formátumot is.

A modern webes API-kban azonban a **JSON nagyon gyakori**.

Ezért gyakran találkozunk ilyennel:

```http
Content-Type: application/json
```

---

# 16. REST API nem egy protokoll

A REST:

> **architekturális stílus**

A HTTP:

> **protokoll**

A JSON:

> **adatcsere-formátum**

Ezért:

```text
REST
 ↓
architekturális stílus

HTTP
 ↓
kommunikációs protokoll

JSON
 ↓
adatcsere-formátum
```

Egy tipikus webes REST API:

```text
REST
 │
 ├── HTTP
 │
 └── JSON
```

---

# 17. REST API egy teljes alkalmazásban

Egy tipikus frontend-backend alkalmazásban:

```text
┌─────────────────────────┐
│        FRONTEND         │
│                         │
│ React / Angular / Vue   │
└───────────┬─────────────┘
            │
            │ HTTP / HTTPS
            ▼
┌─────────────────────────┐
│        REST API         │
│                         │
│ /api/books              │
│ /api/users              │
│ /api/orders             │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│         BACKEND         │
│                         │
│ Controller              │
│ Service                 │
│ Repository              │
└───────────┬─────────────┘
            │
            ▼
┌─────────────────────────┐
│       DATABASE          │
└─────────────────────────┘
```

---

# Összefoglalás

### REST

**Representational State Transfer**, egy architekturális stílus.

### REST API

Egy olyan API, amely REST-szerű elveket alkalmaz, például erőforrásokra és HTTP-metódusokra épít.

### RESTful API

Olyan API, amely a REST alapelveit követi.

### Kapcsolatuk

```text
REST
 │
 │ alapján
 ▼
REST API
 │
 │ REST elveit követi
 ▼
RESTful API
```

A gyakorlatban azonban:

> **A REST API és a RESTful API kifejezéseket többnyire egymás szinonimájaként használják.**

A legfontosabb REST-szemlélet pedig:

```text
ERŐFORRÁS          HTTP-METÓDUS

/books       ←───  GET
/books       ←───  POST
/books/15    ←───  GET
/books/15    ←───  PUT
/books/15    ←───  PATCH
/books/15    ←───  DELETE
```

Vagyis **az URL elsősorban azt mondja meg, milyen erőforrással dolgozunk, a HTTP-metódus pedig azt, milyen műveletet szeretnénk végrehajtani rajta.**
