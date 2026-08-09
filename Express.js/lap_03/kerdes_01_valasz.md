# Mik azok a `route`-ok, és mire használjuk őket?

A **route** (útvonal) az Express.js egyik legalapvetőbb fogalma. Egy route határozza meg, hogy **egy adott HTTP kérésre (URL + HTTP metódus) hogyan reagáljon a szerver**.

Egyszerűen megfogalmazva:

> **A route összekapcsol egy URL-t és egy HTTP metódust egy kezelőfüggvénnyel (request handlerrel).**

Amikor a kliens (például egy böngésző vagy mobilalkalmazás) kérést küld a szervernek, az Express megkeresi a megfelelő route-ot, majd végrehajtja a hozzá tartozó függvényt.

---

# Miért van szükség route-okra?

Egy webalkalmazásban több különböző oldal és szolgáltatás is lehet.

Például:

| URL         | Feladat              |
| ----------- | -------------------- |
| `/`         | Főoldal              |
| `/books`    | Könyvek listája      |
| `/books/12` | Egy könyv adatai     |
| `/users`    | Felhasználók listája |
| `/login`    | Bejelentkezés        |

A route-ok segítségével a szerver tudja, hogy melyik kérésre milyen választ kell adnia.

---

# A route felépítése

Egy route három fő részből áll:

```text
HTTP metódus
        │
        ▼
     URL útvonal
        │
        ▼
 Request Handler
```

Express szintaxisa:

```javascript
app.METÓDUS(útvonal, requestHandler);
```

Például:

```javascript
app.get('/', (req, res) => {
    res.send('Hello Express!');
});
```

---

# A route működése

```text
Böngésző

     │

GET /

     │

     ▼

Express Router

     │

     ▼

app.get("/")

     │

     ▼

Request Handler

     │

     ▼

HTTP válasz
```

---

# Egyszerű példa

```javascript
import express from 'express';

const app = express();

app.get('/', (req, res) => {
    res.send('Főoldal');
});

app.listen(3000);
```

Ha a böngésző megnyitja:

```text
http://localhost:3000/
```

akkor a válasz:

```text
Főoldal
```

---

# Több route

```javascript
app.get('/', (req, res) => {
    res.send('Főoldal');
});

app.get('/books', (req, res) => {
    res.send('Könyvek');
});

app.get('/about', (req, res) => {
    res.send('Rólunk');
});
```

Kérések:

| Kérés    | Válasz  |
| -------- | ------- |
| `/`      | Főoldal |
| `/books` | Könyvek |
| `/about` | Rólunk  |

---

# HTTP metódusok

A route nemcsak az URL-től, hanem a HTTP metódustól is függ.

```javascript
app.get("/books", ...);

app.post("/books", ...);

app.put("/books/:id", ...);

app.delete("/books/:id", ...);
```

---

## GET

Adatok lekérése.

```javascript
app.get('/books', (req, res) => {
    res.send('Összes könyv');
});
```

---

## POST

Új adat létrehozása.

```javascript
app.post('/books', (req, res) => {
    res.send('Új könyv');
});
```

---

## PUT

Meglévő adat teljes módosítása.

```javascript
app.put('/books/15', (req, res) => {
    res.send('Könyv módosítva');
});
```

---

## DELETE

Adat törlése.

```javascript
app.delete('/books/15', (req, res) => {
    res.send('Könyv törölve');
});
```

---

# Route paraméterek

Dinamikus URL-ek készíthetők.

```javascript
app.get('/books/:id', (req, res) => {
    res.send(req.params.id);
});
```

Ha:

```text
/books/25
```

akkor:

```text
25
```

A `:id` egy útvonalparaméter.

---

# Query paraméterek

```text
/books?page=2&sort=title
```

Lekérdezés:

```javascript
app.get('/books', (req, res) => {
    console.log(req.query.page);
});
```

Eredmény:

```text
2
```

---

# Több route külön fájlban

Kisebb projektnél elegendő minden route-ot a `server.js` fájlban elhelyezni, de nagyobb alkalmazásoknál célszerű őket külön fájlokba szervezni.

```text
routes/
│
├── books.js
├── users.js
└── auth.js
```

Példa:

```javascript
import { Router } from 'express';

const router = Router();

router.get('/', (req, res) => {
    res.send('Könyvek');
});

export default router;
```

Majd az alkalmazásban:

```javascript
import bookRoutes from './routes/books.js';

app.use('/books', bookRoutes);
```

---

# Route és request handler kapcsolata

```text
HTTP kérés

      │

      ▼

Route

      │

      ▼

Request Handler

      │

      ▼

HTTP válasz
```

A route kiválasztja a megfelelő kezelőfüggvényt, amely feldolgozza a kérést és elküldi a választ.

---

# Mi történik, ha nincs megfelelő route?

Ha egyik route sem illeszkedik a kérésre, az Express alapértelmezés szerint **404 Not Found** választ ad.

Ezt egy saját route-tal is kezelhetjük:

```javascript
app.use((req, res) => {
    res.status(404).send('Az oldal nem található.');
});
```

---

# Route-ok és REST API

REST API készítésekor a route-ok általában egy-egy erőforrást (resource) reprezentálnak.

Példa:

| Metódus | URL        | Jelentés             |
| ------- | ---------- | -------------------- |
| GET     | `/books`   | Könyvek listája      |
| GET     | `/books/5` | Egy könyv lekérése   |
| POST    | `/books`   | Új könyv létrehozása |
| PUT     | `/books/5` | Könyv módosítása     |
| DELETE  | `/books/5` | Könyv törlése        |

---

# Összefoglalás

A **route** az Express.js-ben egy **URL**, egy **HTTP metódus** és egy **request handler** összekapcsolása. Feladata, hogy meghatározza, hogyan reagáljon a szerver egy adott kérésre. A route-ok segítségével valósíthatók meg a weboldalak, a REST API-k végpontjai, valamint a különböző üzleti funkciók. Az Express egyik legnagyobb előnye, hogy a route-ok definiálása egyszerű, jól olvasható, és nagyobb projektekben külön `routes` fájlokba szervezhetők, ami jelentősen javítja a kód áttekinthetőségét és karbantarthatóságát.
