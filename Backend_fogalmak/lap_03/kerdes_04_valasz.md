# Mik azok a `CRUD műveletek`?

A **CRUD** egy mozaikszó, amely az adatokkal végezhető négy alapvető műveletet jelenti:

```text
C → Create  → létrehozás
R → Read    → lekérdezés / olvasás
U → Update  → módosítás
D → Delete  → törlés
```

A CRUD szinte minden adatbázis-alapú alkalmazásban megtalálható, és különösen fontos a **REST API-k** esetében.

---

# 1. Create – létrehozás

A **Create** művelet során új adatot hozunk létre.

Például egy új könyvet szeretnénk felvenni:

```json
{
    "title": "Tüskevár",
    "author": "Fekete István"
}
```

REST API esetén ehhez tipikusan a:

```http
POST /api/books
```

HTTP-kérést használjuk.

A folyamat:

```text
Frontend
   │
   │ POST /api/books
   ▼
Backend
   │
   ▼
Adatbázis
   │
   ▼
Új könyv
```

---

# 2. Read – lekérdezés

A **Read** művelettel meglévő adatokat kérünk le.

Például az összes könyv:

```http
GET /api/books
```

Egy konkrét könyv:

```http
GET /api/books/15
```

A szerver például ezt adhatja vissza:

```json
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

---

# 3. Update – módosítás

Az **Update** művelettel egy meglévő adatot módosítunk.

Például a 15-ös könyv címét szeretnénk módosítani.

Teljes módosítás esetén:

```http
PUT /api/books/15
```

Részleges módosítás esetén:

```http
PATCH /api/books/15
```

Például:

```json
{
    "title": "Egri csillagok – új kiadás"
}
```

### PUT és PATCH

A két metódust gyakran így különböztetjük meg:

```text
PUT
→ teljes erőforrás módosítása/cseréje

PATCH
→ az erőforrás egy részének módosítása
```

---

# 4. Delete – törlés

A **Delete** művelettel töröljük az adatot.

Például:

```http
DELETE /api/books/15
```

Ez a 15-ös azonosítójú könyv törlését jelentheti.

```text
Frontend
   │
   │ DELETE /api/books/15
   ▼
Backend
   │
   ▼
Adatbázis
   │
   X
Könyv törölve
```

---

# 5. CRUD és HTTP-metódusok kapcsolata

REST API esetén a CRUD műveletekhez tipikusan a következő HTTP-metódusokat társítjuk:

| CRUD       | Jelentés   | HTTP            | Példa                  |
| ---------- | ---------- | --------------- | ---------------------- |
| **Create** | létrehozás | `POST`          | `POST /api/books`      |
| **Read**   | lekérdezés | `GET`           | `GET /api/books/15`    |
| **Update** | módosítás  | `PUT` / `PATCH` | `PATCH /api/books/15`  |
| **Delete** | törlés     | `DELETE`        | `DELETE /api/books/15` |

Ezt érdemes megjegyezni:

```text
CREATE → POST
READ   → GET
UPDATE → PUT / PATCH
DELETE → DELETE
```

---

# 6. CRUD egy könyvesbolt példáján

Tegyük fel, hogy az API-ban van egy:

```text
/api/books
```

erőforrás.

## Create

Új könyv:

```http
POST /api/books
```

```json
{
    "title": "Tüskevár",
    "author": "Fekete István",
    "price": 4500
}
```

---

## Read

Összes könyv:

```http
GET /api/books
```

Egy könyv:

```http
GET /api/books/15
```

---

## Update

```http
PATCH /api/books/15
```

```json
{
    "price": 5000
}
```

---

## Delete

```http
DELETE /api/books/15
```

---

# 7. CRUD és adatbázis

A CRUD nem csak REST API-kban létezik.

Közvetlenül az adatbázisban is megjelenik.

SQL esetén:

### Create

```sql
INSERT INTO books (title, author)
VALUES ('Tüskevár', 'Fekete István');
```

### Read

```sql
SELECT * FROM books;
```

### Update

```sql
UPDATE books
SET price = 5000
WHERE id = 15;
```

### Delete

```sql
DELETE FROM books
WHERE id = 15;
```

Vagyis:

```text
CRUD
 │
 ├── Create → INSERT
 ├── Read   → SELECT
 ├── Update → UPDATE
 └── Delete → DELETE
```

---

# 8. CRUD egy backendben

Egy tipikus backendben a CRUD műveletek több rétegen keresztül valósulhatnak meg:

```text
Frontend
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

Például egy könyv létrehozása:

```text
POST /api/books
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

---

# 9. CRUD nem teljesen ugyanaz, mint REST

Ezt is érdemes megjegyezni.

A **CRUD** az adatokkal végezhető alapvető műveleteket írja le:

```text
Create
Read
Update
Delete
```

A **REST** pedig egy architekturális stílus.

A kettő jól együtt használható:

```text
REST API
   │
   ├── POST   → Create
   ├── GET    → Read
   ├── PUT    → Update
   ├── PATCH  → Update
   └── DELETE → Delete
```

---

# Összefoglalás

A **CRUD** négy alapvető adatkezelési művelet rövidítése:

> **C – Create:** új adat létrehozása
> **R – Read:** adat lekérdezése
> **U – Update:** adat módosítása
> **D – Delete:** adat törlése

REST API esetén általában:

```text
CREATE → POST
READ   → GET
UPDATE → PUT / PATCH
DELETE → DELETE
```

Egy könyv erőforrásra alkalmazva:

```text
POST   /api/books       → új könyv
GET    /api/books       → könyvek lekérése
GET    /api/books/15    → egy könyv lekérése
PATCH  /api/books/15   → könyv módosítása
DELETE /api/books/15   → könyv törlése
```

**A CRUD tehát az adatkezelés négy alapművelete, amelyekre egy tipikus REST API jelentős része épül.**
