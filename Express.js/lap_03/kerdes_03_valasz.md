# Mi a feladata a `const router = express.Router();` utasításnak?

A

```javascript
const router = express.Router();
```

utasítás feladata, hogy **létrehozzon egy új Router objektumot**, amelyre külön route-okat (útvonalakat) és middleware-eket definiálhatunk.

Egyszerűen megfogalmazva:

> **A Router egy "mini Express alkalmazás", amely egy adott funkcióhoz tartozó útvonalakat fogja össze.**

Segítségével a nagy alkalmazások útvonalai külön fájlokba szervezhetők.

---

# Miért van rá szükség?

Kis projektekben minden route elférhet egyetlen fájlban.

```javascript
app.get("/", ...);

app.get("/books", ...);

app.post("/books", ...);

app.get("/users", ...);

app.post("/users", ...);

app.delete("/users/:id", ...);
```

Ahogy nő az alkalmazás, ez a fájl egyre hosszabb és nehezebben karbantartható lesz.

Ilyenkor érdemes a route-okat külön fájlokba szervezni.

Például:

```text
routes/
│
├── books.js
├── users.js
├── auth.js
└── orders.js
```

Mindegyik fájl egy saját `Router` objektumot használ.

---

# Mit csinál a `Router()`?

```javascript
const router = express.Router();
```

Ez létrehoz egy új útválasztót (Router objektumot).

Erre ugyanazokat a metódusokat használhatjuk, mint az `app` objektumra:

- `router.get()`
- `router.post()`
- `router.put()`
- `router.patch()`
- `router.delete()`
- `router.use()`

---

# Az `app` és a `router` kapcsolata

```text
            app
             │
      ┌──────┴──────┐
      ▼             ▼
  booksRouter   usersRouter
      │             │
      ▼             ▼
  Könyvek       Felhasználók
```

Az `app` a teljes alkalmazást kezeli, míg a `router` csak egy részét.

---

# Egyszerű példa

## `routes/books.js`

```javascript
import express from 'express';

const router = express.Router();

router.get('/', (req, res) => {
    res.send('Könyvek listája');
});

router.get('/:id', (req, res) => {
    res.send(`Könyv: ${req.params.id}`);
});

export default router;
```

---

## `app.js`

```javascript
import express from 'express';
import booksRouter from './routes/books.js';

const app = express();

app.use('/books', booksRouter);
```

---

# Mi történik?

Amikor a felhasználó ezt nyitja meg:

```text
/books
```

akkor az Express:

```text
HTTP kérés

      │

      ▼

app.use("/books")

      │

      ▼

booksRouter

      │

      ▼

router.get("/")
```

Ha pedig:

```text
/books/12
```

akkor:

```text
HTTP kérés

      │

      ▼

booksRouter

      │

      ▼

router.get("/:id")
```

---

# Miért nincs `/books` a routerben?

Figyeld meg ezt:

```javascript
router.get("/", ...);
```

és ezt:

```javascript
app.use('/books', booksRouter);
```

A kettő együtt ezt jelenti:

```text
/books
```

Hasonlóan:

```javascript
router.get('/:id');
```

az alkalmazásban ezt eredményezi:

```text
/books/:id
```

Ezért a routerben **nem kell újra kiírni** a `/books` előtagot.

---

# Router és middleware

A Router saját middleware-eket is használhat.

```javascript
router.use((req, res, next) => {
    console.log('Books router');

    next();
});
```

Ez a middleware csak a `booksRouter` útvonalaira fut le.

---

# Több Router

```text
App

│

├── booksRouter

├── usersRouter

├── authRouter

├── adminRouter

└── ordersRouter
```

Mindegyik külön fájlban lehet.

---

# Router működése

```text
HTTP kérés

      │

      ▼

app.use("/books")

      │

      ▼

booksRouter

      │

      ▼

router.get()

      │

      ▼

Request Handler

      │

      ▼

HTTP válasz
```

---

# `app` és `router` összehasonlítása

| Tulajdonság                                     | `app`                         | `router`                  |
| ----------------------------------------------- | ----------------------------- | ------------------------- |
| Express alkalmazás                              | ✔️                            | ❌                        |
| Route-ok kezelése                               | ✔️                            | ✔️                        |
| Middleware                                      | ✔️                            | ✔️                        |
| Szerver indítása (`listen`)                     | ✔️                            | ❌                        |
| Exportálható más fájlba                         | ✔️                            | ✔️                        |
| Egy funkcióhoz tartozó útvonalak csoportosítása | ⚠️ Lehetséges, de nem ideális | ✔️ Kifejezetten erre való |

A `router` nem tud szervert indítani (`listen()` metódusa nincs), mert nem egy teljes alkalmazás, hanem egy útválasztó.

---

# Miért jobb Routert használni?

Nagyobb projektekben:

- könnyebben átlátható a kód;
- az útvonalak logikusan csoportosíthatók;
- egyszerűbb a karbantartás;
- több fejlesztő is dolgozhat külön modulokon;
- ugyanaz a Router akár más projektekben is újra felhasználható.

---

# Ajánlott projektstruktúra

```text
express-app/
│
├── app.js
├── server.js
│
├── routes/
│   ├── books.js
│   ├── users.js
│   ├── auth.js
│   └── orders.js
│
├── controllers/
├── models/
├── middleware/
└── public/
```

Ebben a felépítésben minden `routes/*.js` fájl általában egy saját

```javascript
const router = express.Router();
```

utasítással kezdődik.

---

# Összefoglalás

A

```javascript
const router = express.Router();
```

utasítás létrehoz egy **Router objektumot**, amely az Express alkalmazás egy elkülönített útválasztója. A Router segítségével egy adott funkcióhoz tartozó route-ok és middleware-ek külön fájlokba szervezhetők, így a projekt áttekinthetőbbé és könnyebben karbantarthatóvá válik. A Router ugyanazokat a route-definiáló metódusokat (`get()`, `post()`, `put()`, `delete()`, `use()`) biztosítja, mint az `app` objektum, de önállóan nem indítható el; az alkalmazásba az `app.use()` metódussal illeszthető be. Ez a moduláris felépítés a legtöbb közepes és nagy Express.js alkalmazásban bevett gyakorlat.
