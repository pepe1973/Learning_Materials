# Milyen `HTTP metódusok` vannak?

A **HTTP metódusok** azt határozzák meg, hogy a kliens **milyen műveletet szeretne végrehajtani egy szerveren található erőforrással**.

Például egy könyveket kezelő API esetén:

```text
GET    /books
POST   /books
GET    /books/15
PUT    /books/15
PATCH  /books/15
DELETE /books/15
```

A legfontosabb HTTP metódusok a következők:

| Metódus   | Jelentés                 | Tipikus használat                                |
| --------- | ------------------------ | ------------------------------------------------ |
| `GET`     | Lekérés                  | Adatok lekérése                                  |
| `POST`    | Létrehozás / feldolgozás | Új adat küldése                                  |
| `PUT`     | Teljes módosítás         | Egy erőforrás teljes cseréje                     |
| `PATCH`   | Részleges módosítás      | Egy erőforrás egy részének módosítása            |
| `DELETE`  | Törlés                   | Erőforrás törlése                                |
| `HEAD`    | Fejlécek lekérése        | A body nélküli GET-szerű lekérés                 |
| `OPTIONS` | Lehetőségek lekérése     | Támogatott metódusok / kommunikációs lehetőségek |
| `TRACE`   | Diagnosztikai visszhang  | A kérés útjának vizsgálata                       |
| `CONNECT` | Alagút létrehozása       | Proxyval való kapcsolat, például TLS-alagút      |

A webfejlesztésben azonban elsősorban az első **öt** metódussal találkozol.

---

# 1. GET

A `GET` feladata egy erőforrás **lekérése**.

Például:

```http
GET /books
```

Jelentése:

> Add vissza a könyvek listáját!

Egy konkrét könyv:

```http
GET /books/15
```

Jelentése:

> Add vissza a 15-ös azonosítójú könyvet!

Egy GET kéréshez általában nem tartozik request body.

### Express.js-ben

```javascript
app.get('/books', (req, res) => {
    res.json(books);
});
```

---

# 2. POST

A `POST` általában **új erőforrás létrehozására**, illetve valamilyen adat szervernek történő elküldésére használatos.

Például:

```http
POST /books
Content-Type: application/json

{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

A szerver feldolgozza az adatot, majd létrehozhat egy új könyvet.

Például:

```http
HTTP/1.1 201 Created
```

### Express.js-ben

```javascript
app.post('/books', (req, res) => {
    // új könyv létrehozása
});
```

---

# 3. PUT

A `PUT` egy meglévő erőforrás **teljes módosítására vagy cseréjére** használható.

Például:

```http
PUT /books/15
Content-Type: application/json

{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza",
    "year": 1899
}
```

A gondolat lényege:

> A 15-ös könyv teljes új állapotát ez az adat írja le.

Például:

```javascript
app.put('/books/:id', (req, res) => {
    // könyv teljes módosítása
});
```

---

# 4. PATCH

A `PATCH` egy meglévő erőforrás **részleges módosítására** szolgál.

Tegyük fel, hogy egy könyv:

```json
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza",
    "year": 1899
}
```

Csak a címet szeretnénk módosítani:

```http
PATCH /books/15
Content-Type: application/json

{
    "title": "Egri csillagok - új kiadás"
}
```

Nem kell elküldenünk az összes tulajdonságot.

### Express.js-ben

```javascript
app.patch('/books/:id', (req, res) => {
    // könyv részleges módosítása
});
```

---

# 5. DELETE

A `DELETE` egy erőforrás **törlésére** használható.

Például:

```http
DELETE /books/15
```

Jelentése:

> Töröld a 15-ös könyvet!

Express.js-ben:

```javascript
app.delete('/books/:id', (req, res) => {
    // könyv törlése
});
```

Sikeres törlés után gyakori válasz:

```http
HTTP/1.1 204 No Content
```

---

# 6. HEAD

A `HEAD` hasonló a `GET` metódushoz, de a szervernek **nem kell válaszbody-t küldenie**.

Például:

```http
HEAD /books/15
```

A szerver küldhet:

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 1250
```

de maga a tartalom nem kerül elküldésre.

Használható például annak ellenőrzésére, hogy egy erőforrás létezik-e, illetve információk lekérésére a tartalom tényleges letöltése nélkül.

---

# 7. OPTIONS

Az `OPTIONS` metódussal lekérdezhetők egy adott erőforrással vagy szerverrel kapcsolatos kommunikációs lehetőségek.

Például:

```http
OPTIONS /books
```

A válasz tartalmazhatja:

```http
Allow: GET, POST, PUT, PATCH, DELETE
```

A böngészők és a webes API-k világában az `OPTIONS` különösen a **CORS** működésében fontos.

Például egy böngésző bizonyos esetekben úgynevezett **preflight** kérést küld:

```text
OPTIONS
   ↓
szerver ellenőrzi
   ↓
engedélyezett?
   ↓
tényleges kérés
```

---

# 8. TRACE

A `TRACE` diagnosztikai célú metódus.

A szerver a kérés feldolgozási útjának ellenőrzésében segíthet vele.

Például:

```http
TRACE / HTTP/1.1
```

A gyakorlatban alkalmazásoknál ritkán használjuk, és biztonsági okokból sok szerver letiltja.

---

# 9. CONNECT

A `CONNECT` egy hálózati alagút létrehozására szolgál, jellemzően proxy használata esetén.

Például HTTPS proxyzása esetén:

```text
Kliens
   │
   │ CONNECT
   ▼
Proxy
   │
   │ titkosított alagút
   ▼
Webszerver
```

A böngésző és a proxy között létrehozható egy olyan alagút, amelyen keresztül később TLS-kommunikáció folyhat.

---

# 10. A legfontosabb öt metódus együtt

REST API-k esetén gyakran találkozol ezzel a mintával:

```text
GET
 ↓
Lekérés

POST
 ↓
Létrehozás

PUT
 ↓
Teljes módosítás

PATCH
 ↓
Részleges módosítás

DELETE
 ↓
Törlés
```

Egy könyves API esetén:

| Művelet                    | HTTP kérés         |
| -------------------------- | ------------------ |
| Összes könyv lekérése      | `GET /books`       |
| Új könyv létrehozása       | `POST /books`      |
| Egy könyv lekérése         | `GET /books/15`    |
| Könyv teljes módosítása    | `PUT /books/15`    |
| Könyv részleges módosítása | `PATCH /books/15`  |
| Könyv törlése              | `DELETE /books/15` |

---

# 11. Fontos: a HTTP metódus nem ugyanaz, mint a CRUD

A **CRUD** négy alapvető adatkezelési műveletet jelent:

```text
C → Create   → létrehozás
R → Read     → lekérés
U → Update   → módosítás
D → Delete   → törlés
```

Ezeket gyakran HTTP metódusokkal valósítjuk meg:

```text
CRUD             HTTP

Create    →      POST
Read      →      GET
Update    →      PUT / PATCH
Delete    →      DELETE
```

De a kettő **nem teljesen ugyanaz a fogalom**. A CRUD egy adatkezelési modell, a HTTP metódusok pedig a HTTP protokoll által definiált műveletjelölők.

---

# 12. Biztonságos és idempotens metódusok

Két fontos HTTP-fogalmat is érdemes megismerni.

### Safe – biztonságos

A **safe** metódusok alapvetően nem arra szolgálnak, hogy szerveroldali erőforrásokat módosítsanak.

Ilyen például:

```text
GET
HEAD
OPTIONS
TRACE
```

### Idempotens

Egy metódus **idempotens**, ha ugyanazt a kérést többször végrehajtva a szerver szempontjából ugyanazt a kívánt állapotot eredményezi.

Tipikusan:

```text
GET
HEAD
PUT
DELETE
OPTIONS
TRACE
```

idempotensnek tekinthető.

A `POST` általában **nem idempotens**.

Például ha kétszer küldünk:

```http
POST /books
```

kérést, előfordulhat, hogy két könyv jön létre.

---

# 13. A HTTP metódusok áttekintése

```text
┌──────────┬─────────────────────────────────┐
│ GET      │ Erőforrás lekérése              │
├──────────┼─────────────────────────────────┤
│ POST     │ Adat küldése / létrehozás       │
├──────────┼─────────────────────────────────┤
│ PUT      │ Teljes módosítás / csere        │
├──────────┼─────────────────────────────────┤
│ PATCH    │ Részleges módosítás             │
├──────────┼─────────────────────────────────┤
│ DELETE   │ Erőforrás törlése               │
├──────────┼─────────────────────────────────┤
│ HEAD     │ GET body nélkül                 │
├──────────┼─────────────────────────────────┤
│ OPTIONS  │ Kommunikációs lehetőségek       │
├──────────┼─────────────────────────────────┤
│ TRACE    │ Diagnosztikai kérés              │
├──────────┼─────────────────────────────────┤
│ CONNECT  │ Alagút létrehozása               │
└──────────┴─────────────────────────────────┘
```

## Amit backend-fejlesztőként mindenképpen érdemes megtanulni

A gyakorlati munkában elsősorban ezt az ötöt fogod használni:

**`GET` → lekérés**
**`POST` → létrehozás / küldés**
**`PUT` → teljes módosítás**
**`PATCH` → részleges módosítás**
**`DELETE` → törlés**

Ezekre épül a REST API-k jelentős része, így például Express.js, ASP.NET Core vagy más backend technológiák használatakor is nagyon gyakran találkozni fogsz velük.
