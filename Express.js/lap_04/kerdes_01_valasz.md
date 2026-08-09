# Mik azok a `middleware` függvények, és mire használhatóak?

A **middleware függvények** az **Express.js** egyik legfontosabb építőelemei. Ezek olyan függvények, amelyek **a kliens HTTP kérése és a végleges route-kezelő (request handler) között futnak le**, és hozzáférnek a kéréshez (`req`), a válaszhoz (`res`) és a következő middleware-hez (`next`).

Egyszerűen megfogalmazva:

> A **middleware** egy olyan függvény, amely a HTTP kérés feldolgozásának egy részfeladatát végzi el, majd átadja a vezérlést a következő middleware-nek vagy a végleges route-kezelőnek.

---

# A middleware helye a kérés feldolgozásában

```text
HTTP Request
      │
      ▼
Middleware 1
      │
      ▼
Middleware 2
      │
      ▼
Middleware 3
      │
      ▼
Route Handler
      │
      ▼
HTTP Response
```

---

# Egy middleware felépítése

```javascript
function middleware(req, res, next) {
    console.log('Middleware lefutott.');

    next();
}
```

A három paraméter:

| Paraméter | Feladata                                    |
| --------- | ------------------------------------------- |
| `req`     | A HTTP kérés objektuma                      |
| `res`     | A HTTP válasz objektuma                     |
| `next`    | A következő middleware vagy route meghívása |

---

# Mi a `next()` szerepe?

A `next()` adja át a vezérlést a következő middleware-nek.

```javascript
app.use((req, res, next) => {
    console.log('Első middleware');

    next();
});

app.use((req, res, next) => {
    console.log('Második middleware');

    next();
});

app.get('/', (req, res) => {
    res.send('Hello!');
});
```

Konzol:

```text
Első middleware

Második middleware
```

---

# Mi történik, ha nem hívjuk meg a `next()`-et?

```javascript
app.use((req, res, next) => {
    console.log('Megálltam.');
});
```

Ebben az esetben:

- a következő middleware nem fut le;
- a route handler sem fut le;
- a böngésző várakozni fog, mert nem érkezik válasz.

---

# 1. Globális middleware

Minden kérés előtt lefut.

```javascript
app.use((req, res, next) => {
    console.log(`${req.method} ${req.url}`);

    next();
});
```

Kérés:

```text
GET /books
```

Konzol:

```text
GET /books
```

---

# 2. Route-specifikus middleware

Csak egy adott útvonalhoz tartozik.

```javascript
app.get(
    '/books',

    (req, res, next) => {
        console.log('Books middleware');

        next();
    },

    (req, res) => {
        res.send('Könyvek');
    },
);
```

---

# 3. Middleware külön fájlban

`middlewares/logger.js`

```javascript
export default function logger(req, res, next) {
    console.log(`${req.method} ${req.url}`);

    next();
}
```

Használata:

```javascript
import logger from './middlewares/logger.js';

app.use(logger);
```

---

# 4. Hitelesítés (Authentication)

```javascript
function auth(req, res, next) {
    if (!req.headers.authorization) {
        return res.status(401).json({
            error: 'Nincs jogosultság.',
        });
    }

    next();
}
```

Használata:

```javascript
app.get(
    '/admin',

    auth,

    (req, res) => {
        res.send('Admin oldal');
    },
);
```

---

# 5. Naplózás (Logging)

```javascript
function logger(req, res, next) {
    console.log(`[${new Date().toISOString()}] ${req.method} ${req.url}`);

    next();
}
```

---

# 6. Kérés idejének mérése

```javascript
app.use((req, res, next) => {
    const start = Date.now();

    res.on('finish', () => {
        console.log(
            Date.now() - start,

            'ms',
        );
    });

    next();
});
```

---

# 7. Saját adat hozzáadása a `req` objektumhoz

```javascript
app.use((req, res, next) => {
    req.user = {
        id: 1,

        name: 'Péter',
    };

    next();
});
```

Később:

```javascript
app.get('/profile', (req, res) => {
    res.json(req.user);
});
```

---

# 8. JSON feldolgozása

Az `express.json()` is middleware.

```javascript
app.use(express.json());
```

Feladata:

```text
JSON szöveg
      │
      ▼
JavaScript objektum
      │
      ▼
req.body
```

---

# 9. Statikus fájlok kiszolgálása

Az `express.static()` szintén middleware.

```javascript
app.use(express.static('public'));
```

Projekt:

```text
public/
│
├── index.html
├── style.css
└── logo.png
```

Ekkor ezek közvetlenül elérhetők:

```text
http://localhost:3000/index.html

http://localhost:3000/style.css

http://localhost:3000/logo.png
```

---

# 10. Hibakezelő middleware

A hibakezelő middleware négy paramétert kap.

```javascript
app.use((err, req, res, next) => {
    console.error(err);

    res.status(500).json({
        error: 'Szerverhiba',
    });
});
```

---

# Middleware-ek sorrendje

A middleware-ek mindig **abban a sorrendben futnak le**, amelyben regisztráltuk őket.

```javascript
app.use(first);

app.use(second);

app.use(third);
```

Futási sorrend:

```text
first

↓

second

↓

third
```

---

# A middleware működése

```text
HTTP Request

      │

      ▼

Logger

      │

      ▼

Authentication

      │

      ▼

express.json()

      │

      ▼

Route Handler

      │

      ▼

HTTP Response
```

---

# A leggyakoribb beépített middleware-ek

| Middleware             | Feladata                     |
| ---------------------- | ---------------------------- |
| `express.json()`       | JSON feldolgozása            |
| `express.urlencoded()` | HTML űrlapok feldolgozása    |
| `express.static()`     | Statikus fájlok kiszolgálása |

---

# Népszerű külső middleware-ek

| Csomag          | Mire használható?                   |
| --------------- | ----------------------------------- |
| `morgan`        | HTTP kérések naplózása              |
| `cors`          | CORS engedélyezése                  |
| `cookie-parser` | Cookie-k feldolgozása               |
| `helmet`        | Biztonsági HTTP fejlécek beállítása |
| `compression`   | HTTP válaszok tömörítése            |

---

# Mikor készítsünk saját middleware-t?

Saját middleware használata ajánlott például:

- naplózáshoz;
- hitelesítéshez;
- jogosultság-ellenőrzéshez;
- bemeneti adatok ellenőrzéséhez;
- válaszidő méréséhez;
- egyedi fejlécek beállításához;
- gyakran ismétlődő logika újrafelhasználásához.

---

# Összefoglalás

A **middleware függvények** az Express.js kérésfeldolgozási láncának alapvető elemei. A HTTP kérés és a route-kezelő között futnak le, hozzáférnek a `req` és `res` objektumokhoz, valamint a `next()` függvény segítségével továbbadhatják a vezérlést a következő middleware-nek vagy a route-kezelőnek. Middleware-ek segítségével könnyen megvalósítható a naplózás, a hitelesítés, a jogosultság-ellenőrzés, a bemeneti adatok feldolgozása, a statikus fájlok kiszolgálása vagy a hibakezelés. Az Express beépített middleware-eket is biztosít (`express.json()`, `express.urlencoded()`, `express.static()`), de saját middleware-eket is készíthetünk az alkalmazás igényeinek megfelelően.
