# Mire használható az `app.use(express.json());` middleware?

A **`app.use(cors());`** middleware az **Express.js** alkalmazásban a **CORS (Cross-Origin Resource Sharing)** kezelésére szolgál. Segítségével szabályozhatjuk, hogy **mely weboldalak (origin-ek) férhetnek hozzá a szerver API-jához**.

Egyszerűen megfogalmazva:

> A **CORS middleware** lehetővé teszi, hogy egy másik domainről, portról vagy protokollról futó webalkalmazás HTTP kéréseket küldhessen az Express.js szervernek.

---

# Mi az a CORS?

A böngészők biztonsági okokból alkalmazzák a **Same-Origin Policy** szabályt.

Ez azt jelenti, hogy egy weboldal alapértelmezés szerint **csak ugyanazzal az originnel** kommunikálhat.

Az **origin** három részből áll:

- protokoll (`http`, `https`)
- domain (`localhost`, `example.com`)
- port (`3000`, `5173`)

Például:

Frontend:

```text
http://localhost:5173
```

Backend:

```text
http://localhost:3000
```

Hiába ugyanaz a gép (`localhost`), a **port különbözik**, ezért a böngésző más originnek tekinti őket.

---

# Mi történik CORS nélkül?

Frontend:

```javascript
fetch('http://localhost:3000/books');
```

A böngésző hibát jelezhet:

```text
Access to fetch at 'http://localhost:3000'
from origin 'http://localhost:5173'
has been blocked by CORS policy.
```

---

# A megoldás

Telepítsük a `cors` csomagot:

```bash
npm install cors
```

Használat:

```javascript
import express from 'express';
import cors from 'cors';

const app = express();

app.use(cors());
```

Most már minden origin hozzáférhet az API-hoz.

---

# Hogyan működik?

```text
Frontend

http://localhost:5173

        │

HTTP GET

        │

        ▼

Express

app.use(cors())

        │

Access-Control-Allow-Origin

        │

        ▼

Böngésző

        │

Kérés engedélyezve
```

---

# Alapértelmezett használat

```javascript
app.use(cors());
```

Ez azt jelenti:

- minden origin engedélyezett;
- minden HTTP metódus engedélyezett;
- alapértelmezett fejlécek engedélyezettek.

Fejlesztés során ez kényelmes, éles környezetben azonban általában túl megengedő.

---

# Gyakoribb beállítások

## 1. Egyetlen origin engedélyezése

```javascript
app.use(
    cors({
        origin: 'http://localhost:5173',
    }),
);
```

Csak ez a frontend érheti el az API-t.

---

## 2. Több origin engedélyezése

```javascript
app.use(
    cors({
        origin: ['http://localhost:5173', 'https://example.com'],
    }),
);
```

---

## 3. Engedélyezett HTTP metódusok

```javascript
app.use(
    cors({
        methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE'],
    }),
);
```

---

## 4. Engedélyezett fejlécek

```javascript
app.use(
    cors({
        allowedHeaders: ['Content-Type', 'Authorization'],
    }),
);
```

---

## 5. Cookie-k és hitelesítési adatok

Ha cookie-kat vagy más hitelesítési adatokat is szeretnénk küldeni:

```javascript
app.use(
    cors({
        origin: 'http://localhost:5173',

        credentials: true,
    }),
);
```

A kliens oldalon ilyenkor például:

```javascript
fetch('http://localhost:3000/books', {
    credentials: 'include',
});
```

---

## 6. Kiválasztott origin-ek dinamikus engedélyezése

```javascript
const allowedOrigins = ['http://localhost:5173', 'https://example.com'];

app.use(
    cors({
        origin(origin, callback) {
            if (!origin || allowedOrigins.includes(origin)) {
                callback(null, true);
            } else {
                callback(new Error('A hozzáférés nem engedélyezett.'));
            }
        },
    }),
);
```

Ez hasznos lehet több frontend vagy különböző környezetek (fejlesztői, teszt, éles) esetén.

---

# Route szintű használat

Nem kötelező az egész alkalmazásra engedélyezni.

```javascript
app.get(
    '/books',

    cors(),

    (req, res) => {
        res.json([]);
    },
);
```

Ebben az esetben csak a `/books` útvonal használ CORS-t.

---

# Fontos beállítások

| Beállítás              | Feladata                                                             |
| ---------------------- | -------------------------------------------------------------------- |
| `origin`               | Meghatározza, mely origin-ek férhetnek hozzá                         |
| `methods`              | Engedélyezett HTTP metódusok                                         |
| `allowedHeaders`       | Engedélyezett HTTP fejlécek                                          |
| `exposedHeaders`       | A kliens számára láthatóvá tett válaszfejlécek                       |
| `credentials`          | Cookie-k és hitelesítési adatok engedélyezése                        |
| `maxAge`               | A preflight (`OPTIONS`) válasz gyorsítótárazási ideje másodpercben   |
| `optionsSuccessStatus` | Az `OPTIONS` kérés sikeres státuszkódja (pl. `200`)                  |
| `preflightContinue`    | Ha `true`, az `OPTIONS` kérés továbbhalad a következő middleware-hez |

---

# Gyakorlati példa

```javascript
import express from 'express';
import cors from 'cors';

const app = express();

app.use(
    cors({
        origin: 'http://localhost:5173',

        methods: ['GET', 'POST', 'PUT', 'DELETE'],

        credentials: true,
    }),
);

app.get('/books', (req, res) => {
    res.json([
        {
            id: 1,

            title: 'Node.js',
        },
    ]);
});

app.listen(3000);
```

---

# Mikor használjuk?

✔ SPA alkalmazások (React, Vue, Angular)

✔ Mobilalkalmazások

✔ REST API-k

✔ Mikro-szolgáltatások

✔ Frontend és backend külön szerveren fut

---

# Mikor nincs rá szükség?

Ha a frontend és a backend **ugyanazon az originen** fut.

Például:

```text
https://example.com
```

Frontend:

```text
https://example.com/index.html
```

Backend:

```text
https://example.com/api/books
```

Ebben az esetben a böngésző nem alkalmaz CORS-korlátozást.

---

# Összefoglalás

Az **`app.use(cors());`** middleware az Express.js alkalmazásokban a **Cross-Origin Resource Sharing (CORS)** kezelésére szolgál. Segítségével szabályozható, hogy mely domainek, HTTP metódusok és fejlécek használhatják az API-t. Fejlesztés során gyakran elegendő az egyszerű `app.use(cors())` használata, amely minden origin számára engedélyezi a hozzáférést. Éles környezetben azonban ajánlott a hozzáférést korlátozni az `origin`, `methods`, `allowedHeaders` és `credentials` beállításokkal, hogy csak a megbízható kliensek érhessék el a szolgáltatást. Ez növeli az alkalmazás biztonságát és jobban megfelel a modern webes alkalmazások működési elveinek.
