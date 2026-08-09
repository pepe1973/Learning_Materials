# Hogyan érdemes kialakítani az `Express.js` alkalmazás könyvtárstruktúráját?

Az Express.js nem ír elő kötelező könyvtárstruktúrát, ezért többféle megközelítés is létezik. Kis projektekben elegendő néhány fájl, nagyobb alkalmazásoknál azonban érdemes **rétegekre (MVC vagy hasonló architektúrára)** bontani a kódot. Ez áttekinthetőbbé, könnyebben karbantarthatóvá és bővíthetővé teszi az alkalmazást.

Az alábbi sorrend egy **kezdőtől haladóig jól használható, általánosan ajánlott struktúra**.

---

# 1. Egyszerű projekt (kezdőknek)

Ha még csak most ismerkedsz az Express.js-szel, elegendő egy egyszerű struktúra.

```text
express-app/
│
├── node_modules/
├── package.json
├── package-lock.json
├── server.js
└── public/
    ├── css/
    ├── images/
    └── js/
```

### Mire valók?

| Mappa/Fájl      | Feladata                                 |
| --------------- | ---------------------------------------- |
| `server.js`     | Az alkalmazás belépési pontja            |
| `public/`       | Statikus fájlok (CSS, JavaScript, képek) |
| `package.json`  | A projekt adatai és függőségei           |
| `node_modules/` | Telepített csomagok                      |

Ez kisebb gyakorlóprojektekhez tökéletes.

---

# 2. Közepes méretű projekt

Néhány útvonal és HTML oldal esetén már érdemes külön mappákat használni.

```text
express-app/
│
├── public/
│   ├── css/
│   ├── js/
│   └── images/
│
├── routes/
│   ├── books.js
│   ├── users.js
│   └── index.js
│
├── views/
│   ├── index.ejs
│   ├── books.ejs
│   └── users.ejs
│
├── server.js
├── package.json
└── package-lock.json
```

---

# 3. MVC struktúra (ajánlott)

Ez a legelterjedtebb felépítés.

```text
express-app/
│
├── controllers/
├── models/
├── routes/
├── views/
├── public/
├── middleware/
├── config/
├── server.js
├── package.json
└── package-lock.json
```

---

# A mappák szerepe

## `controllers/`

Az üzleti logika helye.

```text
controllers/
│
├── booksController.js
├── usersController.js
└── authController.js
```

Például:

```javascript
export function getBooks(req, res) {
    res.send('Könyvek');
}
```

---

## `models/`

Az adatbázissal kapcsolatos műveletek.

```text
models/
│
├── Book.js
├── User.js
└── Order.js
```

Például:

```javascript
export class Book {}
```

---

## `routes/`

Az URL-ek kezelése.

```text
routes/
│
├── books.js
├── users.js
└── auth.js
```

Példa:

```javascript
router.get('/', getBooks);
```

---

## `views/`

HTML sablonok.

```text
views/
│
├── home.ejs
├── books.ejs
└── login.ejs
```

Ha nem használsz sablonmotort (például EJS-t), ez a mappa elhagyható.

---

## `public/`

Statikus fájlok.

```text
public/
│
├── css/
├── js/
├── images/
└── fonts/
```

Példa:

```javascript
app.use(express.static('public'));
```

---

## `middleware/`

Saját middleware-ek.

```text
middleware/
│
├── auth.js
├── logger.js
└── errorHandler.js
```

---

## `config/`

Konfigurációs fájlok.

```text
config/
│
├── database.js
├── server.js
└── env.js
```

---

# Haladó struktúra

Nagyobb projektekhez.

```text
express-app/
│
├── config/
├── controllers/
├── middleware/
├── models/
├── public/
│
├── routes/
│
├── services/
│
├── repositories/
│
├── utils/
│
├── validators/
│
├── tests/
│
├── uploads/
│
├── logs/
│
├── .env
├── .gitignore
├── server.js
├── package.json
└── package-lock.json
```

---

# További mappák

## `services/`

Összetettebb üzleti logika.

```text
services/

    emailService.js

    paymentService.js
```

---

## `repositories/`

Adatbázis-hozzáférési réteg.

```text
repositories/

    bookRepository.js
```

---

## `validators/`

Adatok ellenőrzése.

```text
validators/

    bookValidator.js
```

---

## `utils/`

Segédfüggvények.

```text
utils/

    logger.js

    date.js

    hash.js
```

---

## `uploads/`

Feltöltött fájlok.

```text
uploads/

    users/

    books/
```

---

## `tests/`

Automatizált tesztek.

```text
tests/

    books.test.js

    users.test.js
```

---

# Belépési pont

A legtöbb Express alkalmazásban a belépési pont valamelyik alábbi fájl:

```text
server.js
```

vagy

```text
app.js
```

### Mi a különbség?

**`app.js`**

- az Express alkalmazás konfigurálása;
- middleware-ek regisztrálása;
- route-ok betöltése.

**`server.js`**

- importálja az `app.js`-t;
- elindítja a szervert (`app.listen()`).

Például:

```text
server.js

↓

import app

↓

app.listen()
```

Ez különösen hasznos teszteléskor.

---

# Ajánlott fejlődési út

```text
1. server.js
        │
        ▼
2. public/
        │
        ▼
3. routes/
        │
        ▼
4. controllers/
        │
        ▼
5. models/
        │
        ▼
6. middleware/
        │
        ▼
7. config/
        │
        ▼
8. services/
```

---

# Ajánlott könyvtárstruktúra tanuláshoz

```text
express-app/
│
├── config/
├── controllers/
├── middleware/
├── models/
├── public/
│   ├── css/
│   ├── images/
│   └── js/
├── routes/
├── views/
├── .env
├── .gitignore
├── app.js
├── server.js
├── package.json
└── package-lock.json
```

Ez a felépítés egyszerre egyszerű és jól skálázható, ezért kiváló választás tanuláshoz és kisebb-közepes projektekhez.

---

# Összefoglalás

Az Express.js nem kényszerít egyetlen könyvtárstruktúrára, de a gyakorlatban érdemes a különböző feladatokat elkülönített mappákba szervezni. Kezdőként elegendő egy `server.js` fájl és egy `public` mappa, később azonban ajánlott külön `routes`, `controllers`, `models`, `middleware`, `config` és – sablonmotor használata esetén – `views` könyvtárakat létrehozni. Ez a felépítés átláthatóbbá teszi a projektet, megkönnyíti a karbantartást, és lehetővé teszi, hogy az alkalmazás növekedésével is rendezett maradjon.
