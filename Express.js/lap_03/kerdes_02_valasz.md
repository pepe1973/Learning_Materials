# Mi az összefüggés a `HTTP metódusok`, a `CRUD műveletek` és a `route`-ok között?

A **HTTP metódusok**, a **CRUD műveletek** és a **route-ok** szorosan összetartoznak az Express.js-ben és általában a REST API-k tervezésében.

Egyszerűen megfogalmazva:

- **A CRUD műveletek** azt írják le, hogy **mit szeretnénk tenni az adatokkal**.
- **A HTTP metódusok** azt határozzák meg, hogy **milyen típusú kérést küld a kliens**.
- **A route-ok** összekapcsolják a **HTTP metódust** és az **URL-t** a megfelelő kezelőfüggvénnyel.

---

# A három fogalom kapcsolata

```text
Felhasználó

      │

      ▼

CRUD művelet
(Create, Read, Update, Delete)

      │

      ▼

HTTP metódus
(GET, POST, PUT, DELETE)

      │

      ▼

Express Route

      │

      ▼

Request Handler

      │

      ▼

Adatbázis
```

---

# Mi az a CRUD?

A CRUD az adatkezelés négy alapműveletének rövidítése.

| Betű | Jelentés | Magyarul   |
| ---- | -------- | ---------- |
| C    | Create   | Létrehozás |
| R    | Read     | Lekérdezés |
| U    | Update   | Módosítás  |
| D    | Delete   | Törlés     |

Ezeket szinte minden adatbázis-kezelő alkalmazás használja.

---

# Mi az a HTTP metódus?

A HTTP metódus azt mondja meg a szervernek, hogy mit szeretne tenni a kliens.

A legfontosabbak:

- GET
- POST
- PUT
- PATCH
- DELETE

---

# Mi az a route?

A route egy **HTTP metódus + URL + kezelőfüggvény**.

Például:

```javascript
app.get('/books', handler);
```

Itt:

- HTTP metódus → GET
- URL → `/books`
- Handler → `handler`

---

# A kapcsolat egy táblázatban

Tegyük fel, hogy egy könyvtár alkalmazást készítünk.

| CRUD   | HTTP metódus | Route        | Feladat                        |
| ------ | ------------ | ------------ | ------------------------------ |
| Create | POST         | `/books`     | Új könyv létrehozása           |
| Read   | GET          | `/books`     | Könyvek listája                |
| Read   | GET          | `/books/:id` | Egy könyv lekérése             |
| Update | PUT          | `/books/:id` | Egy könyv teljes módosítása    |
| Update | PATCH        | `/books/:id` | Egy könyv részleges módosítása |
| Delete | DELETE       | `/books/:id` | Egy könyv törlése              |

Ez az úgynevezett **RESTful útvonaltervezés**, amelyet a legtöbb modern API követ.

---

# Példa Express alkalmazás

```javascript
import express from 'express';

const app = express();

app.get('/books', (req, res) => {
    res.send('Összes könyv');
});

app.get('/books/:id', (req, res) => {
    res.send(`Könyv: ${req.params.id}`);
});

app.post('/books', (req, res) => {
    res.send('Új könyv létrehozva');
});

app.put('/books/:id', (req, res) => {
    res.send(`Könyv ${req.params.id} módosítva`);
});

app.delete('/books/:id', (req, res) => {
    res.send(`Könyv ${req.params.id} törölve`);
});
```

---

# Egy kérés útja

Ha a kliens ezt küldi:

```http
GET /books/15
```

akkor a folyamat:

```text
Böngésző

      │

GET /books/15

      │

      ▼

Express Router

      │

      ▼

app.get("/books/:id")

      │

      ▼

Request Handler

      │

      ▼

Adatbázis

      │

      ▼

HTTP válasz
```

---

# Miért ugyanaz az URL?

Észreveheted, hogy ugyanaz az URL több route-ban is szerepelhet.

```javascript
app.get("/books", ...);

app.post("/books", ...);
```

Ez nem probléma, mert a HTTP metódus különbözik.

| HTTP kérés    | Meghívott route |
| ------------- | --------------- |
| GET `/books`  | `app.get()`     |
| POST `/books` | `app.post()`    |

Az Express mindig **a HTTP metódus és az URL együttesét** vizsgálja.

---

# PUT és PATCH különbsége

Mindkettő módosításra szolgál, de nem ugyanazt jelenti.

## PUT

A teljes erőforrást cseréli.

```http
PUT /books/15
```

Például:

```json
{
    "title": "Node.js",
    "author": "Kiss Péter"
}
```

A könyv minden módosítható mezőjét elküldjük.

---

## PATCH

Csak a módosítandó mezőket küldjük.

```http
PATCH /books/15
```

```json
{
    "title": "Express.js"
}
```

Csak a cím változik.

---

# Adatbázis-műveletek

A route végén általában adatbázis-művelet történik.

```text
GET

↓

SELECT
```

```text
POST

↓

INSERT
```

```text
PUT

↓

UPDATE
```

```text
DELETE

↓

DELETE
```

Így a CRUD műveletek közvetlenül leképezhetők SQL műveletekre is.

---

# Valós példa

Egy könyv törlése:

```text
Felhasználó

↓

Törlés gomb

↓

DELETE /books/8

↓

Express Route

↓

Controller

↓

DELETE FROM books WHERE id = 8

↓

HTTP 200
```

---

# Miért jó ez a felépítés?

- Egységes API-k alakíthatók ki.
- Könnyen olvasható és karbantartható.
- A frontend fejlesztők számára kiszámítható.
- Szinte minden modern keretrendszer ezt a mintát követi.

---

# Összefoglalás

A **CRUD műveletek**, a **HTTP metódusok** és a **route-ok** ugyanannak a kérésfeldolgozási folyamatnak különböző szintjeit jelentik. A CRUD írja le, hogy milyen adatkezelési műveletet szeretnénk végrehajtani (létrehozás, lekérdezés, módosítás vagy törlés), a HTTP metódus ezt közli a szerverrel (`POST`, `GET`, `PUT`/`PATCH`, `DELETE`), míg a route meghatározza, hogy az adott **HTTP metódus + URL** kombinációhoz melyik Express-kezelőfüggvény tartozik. Egy jól megtervezett REST API-ban ez a három fogalom szorosan együttműködik, így az alkalmazás felépítése egységes, átlátható és könnyen bővíthető.
