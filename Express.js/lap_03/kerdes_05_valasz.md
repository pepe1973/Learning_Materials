# Hogyan lehet kezelni a hibákat az `Express.js`-ben?

A hibakezelés az **Express.js** egyik legfontosabb része. Egy jól megírt alkalmazásnak nem szabad összeomlania egy váratlan hiba miatt, hanem megfelelő **HTTP státuszkóddal** és **érthető hibaüzenettel** kell válaszolnia.

Az Express többféle hibakezelési lehetőséget is biztosít:

1. Szinkron hibák kezelése
2. Aszinkron hibák kezelése
3. Saját hibakezelő middleware használata
4. 404-es hibák kezelése
5. Globális (folyamat szintű) hibakezelés

---

# A hibakezelés folyamata

```text
HTTP kérés
      │
      ▼
Route
      │
      ▼
Controller
      │
      ▼
Hiba történik
      │
      ▼
next(err)
      │
      ▼
Error Middleware
      │
      ▼
HTTP válasz
```

---

# 1. Szinkron hibák kezelése

Ha egy szinkron művelet közben hiba keletkezik, használhatunk `try...catch` blokkot.

```javascript
app.get('/', (req, res) => {
    try {
        throw new Error('Valami hiba történt.');
    } catch (err) {
        res.status(500).send(err.message);
    }
});
```

Válasz:

```text
HTTP/1.1 500 Internal Server Error

Valami hiba történt.
```

---

# 2. Aszinkron hibák kezelése

Az `async/await` használatakor is `try...catch` ajánlott.

```javascript
app.get('/books', async (req, res) => {
    try {
        const books = await getBooks();

        res.json(books);
    } catch (err) {
        res.status(500).json({
            error: err.message,
        });
    }
});
```

---

# 3. A `next(err)` használata

Az Express ajánlott megoldása, hogy a hibát továbbadjuk a hibakezelő middleware-nek.

```javascript
app.get('/', (req, res, next) => {
    try {
        throw new Error('Hiba.');
    } catch (err) {
        next(err);
    }
});
```

A `next(err)` átadja a hibát a következő hibakezelő middleware-nek.

---

# 4. Hibakezelő middleware

Ez egy speciális middleware, amely **négy paramétert** kap.

```javascript
app.use((err, req, res, next) => {
    res.status(500).json({
        message: err.message,
    });
});
```

Fontos:

```javascript
(err, req, res, next);
```

Ha az első paraméter az `err`, az Express felismeri, hogy ez hibakezelő middleware.

---

# 5. Teljes példa

```javascript
import express from 'express';

const app = express();

app.get('/', (req, res, next) => {
    next(new Error('Teszthiba'));
});

app.use((err, req, res, next) => {
    res.status(500).json({
        error: err.message,
    });
});

app.listen(3000);
```

Kérés:

```text
GET /
```

Válasz:

```json
{
    "error": "Teszthiba"
}
```

---

# 6. 404-es hibák kezelése

Ha egyik route sem illeszkedik a kérésre, érdemes saját 404-es választ küldeni.

```javascript
app.use((req, res) => {
    res.status(404).json({
        error: 'Az oldal nem található.',
    });
});
```

Ez a middleware mindig **az összes route után** kerüljön.

---

# 7. Egyedi HTTP státuszkódok

```javascript
res.status(400).send('Hibás kérés');
```

```javascript
res.status(401).send('Nincs jogosultság');
```

```javascript
res.status(403).send('Tiltott');
```

```javascript
res.status(404).send('Nem található');
```

```javascript
res.status(500).send('Szerverhiba');
```

---

# 8. Saját Error osztály

Nagyobb projektekben gyakori.

```javascript
class AppError extends Error {
    constructor(message, statusCode) {
        super(message);

        this.statusCode = statusCode;
    }
}
```

Használat:

```javascript
next(new AppError('A könyv nem található.', 404));
```

Middleware:

```javascript
app.use((err, req, res, next) => {
    res.status(err.statusCode || 500).json({
        error: err.message,
    });
});
```

---

# 9. Hibakezelés MVC alkalmazásban

```text
Request
    │
    ▼
Route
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
Adatbázis
    │
    ▼
Hiba
    │
    ▼
next(err)
    │
    ▼
Error Middleware
    │
    ▼
HTTP válasz
```

---

# 10. Naplózás

Érdemes a hibákat naplózni.

```javascript
app.use((err, req, res, next) => {
    console.error(err);

    res.status(500).send('Szerverhiba');
});
```

Nagyobb projektekben erre gyakran külön naplózó könyvtárat (például Winston vagy Pino) használnak.

---

# 11. Express 5 és az aszinkron hibák

Az **Express 5** egyik fontos újdonsága, hogy az `async` route-okban keletkező hibákat automatikusan továbbítja a hibakezelő middleware felé.

```javascript
app.get('/', async (req, res) => {
    throw new Error('Hiba');
});
```

Nincs szükség külön `next(err)` hívásra; a hibát az Express automatikusan kezeli.

---

# Ajánlott projektstruktúra

```text
express-app/
│
├── controllers/
├── middleware/
│   └── errorHandler.js
├── routes/
├── app.js
└── server.js
```

`middleware/errorHandler.js`

```javascript
export default function errorHandler(err, req, res, next) {
    res.status(err.statusCode || 500).json({
        error: err.message,
    });
}
```

`app.js`

```javascript
import errorHandler from './middleware/errorHandler.js';

// Route-ok...

app.use(errorHandler);
```

---

# Összefoglalás

Az Express.js hibakezelése a middleware rendszerre épül. A route-okban keletkező hibák `try...catch` blokkal vagy `next(err)` segítségével továbbíthatók egy központi hibakezelő middleware-nek, amely egységes HTTP választ küld a kliensnek. Emellett érdemes külön kezelni a 404-es hibákat, naplózni a szerverhibákat, és nagyobb projektekben saját hibatípusokat (például `AppError`) létrehozni. Az **Express 5** tovább egyszerűsíti ezt a folyamatot azzal, hogy az `async` útvonalkezelőkben keletkező hibákat automatikusan a hibakezelő middleware felé irányítja. Ez a központi megközelítés átláthatóbb, könnyebben karbantartható és egységes hibakezelést eredményez az egész alkalmazásban.
