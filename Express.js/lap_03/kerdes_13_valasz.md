# Mire lehet használni az `app.all();` metódust?

Az **`app.all()`** metódus az **Express.js** egyik route-kezelő metódusa. Segítségével **egy adott útvonalra érkező összes HTTP metódust (GET, POST, PUT, PATCH, DELETE stb.) egyszerre kezelhetjük**.

Egyszerűen megfogalmazva:

> Az **`app.all()`** egy olyan útvonalkezelő, amely **minden HTTP kérésre lefut**, függetlenül attól, hogy GET, POST, PUT vagy más metódussal érkezett.

---

# Szintaxis

```javascript
app.all(path, callback);
```

vagy több middleware használatával:

```javascript
app.all(path, middleware1, middleware2, callback);
```

---

# Paraméterei

| Paraméter    | Leírás                   |
| ------------ | ------------------------ |
| `path`       | Az útvonal (route)       |
| `callback`   | A kérést kezelő függvény |
| `middleware` | Opcionális middleware-ek |

---

# Milyen HTTP metódusokra működik?

Az `app.all()` minden szabványos HTTP metódust kezel.

```text
GET
POST
PUT
PATCH
DELETE
HEAD
OPTIONS
```

---

# 1. Egyszerű példa

```javascript
import express from 'express';

const app = express();

app.all('/hello', (req, res) => {
    res.send(`HTTP metódus: ${req.method}`);
});

app.listen(3000);
```

---

## Kérések

```http
GET /hello
```

Válasz:

```text
HTTP metódus: GET
```

---

```http
POST /hello
```

Válasz:

```text
HTTP metódus: POST
```

---

```http
DELETE /hello
```

Válasz:

```text
HTTP metódus: DELETE
```

Ugyanaz a függvény kezeli az összes kérést.

---

# 2. Naplózás (Logging)

Az `app.all()` gyakran használható naplózásra.

```javascript
app.all('/books', (req, res) => {
    console.log(`${req.method} kérés érkezett.`);

    res.send('OK');
});
```

Konzol:

```text
GET kérés érkezett.

POST kérés érkezett.

DELETE kérés érkezett.
```

---

# 3. Jogosultság ellenőrzése

Gyakori felhasználási terület.

```javascript
app.all('/admin', (req, res, next) => {
    if (!req.headers.authorization) {
        return res.status(401).send('Nincs jogosultság.');
    }

    next();
});
```

Ezután:

```javascript
app.get('/admin', (req, res) => {
    res.send('Admin oldal');
});
```

Minden `/admin` kérés először az `app.all()` middleware-en halad át.

---

# 4. Middleware szerepkör

Az `app.all()` middleware-ként is működhet.

```javascript
app.all('/books/*', (req, res, next) => {
    console.log('Books route');

    next();
});
```

Ezután:

```javascript
app.get("/books", ...);

app.post("/books", ...);

app.put("/books/:id", ...);
```

Mindegyik kérés előtt lefut a middleware.

---

# 5. Több middleware

```javascript
app.all(
    '/admin',

    authMiddleware,

    logMiddleware,

    (req, res) => {
        res.send('Admin');
    },
);
```

---

# Az `app.all()` működése

```text
HTTP kérés

      │

      ▼

GET /books

      │

      ▼

app.all("/books")

      │

      ▼

Handler
```

vagy

```text
HTTP kérés

      │

      ▼

POST /books

      │

      ▼

app.all("/books")

      │

      ▼

Handler
```

---

# Mikor használjuk?

Az `app.all()` akkor hasznos, amikor:

- minden HTTP metódusra ugyanazt a műveletet szeretnénk végrehajtani;
- naplózni szeretnénk a kéréseket;
- hitelesítést vagy jogosultság-ellenőrzést végzünk;
- middleware-t szeretnénk futtatni egy adott útvonal előtt;
- közös előfeldolgozást szeretnénk alkalmazni.

---

# Mikor ne használjuk?

Ha a különböző HTTP metódusok eltérő műveleteket végeznek.

Például:

```javascript
app.get("/books", ...);

app.post("/books", ...);

app.put("/books/:id", ...);

app.delete("/books/:id", ...);
```

Ez sokkal átláthatóbb, mint egyetlen `app.all()` metódusban vizsgálni a `req.method` értékét:

```javascript
app.all("/books", (req, res) => {

    switch (req.method) {

        case "GET":
            ...
            break;

        case "POST":
            ...
            break;

    }

});
```

Ez a megoldás nem illeszkedik jól a REST API-k tervezési elveihez.

---

# `app.all()` és `app.use()` összehasonlítása

| Jellemző                                 | `app.all()` | `app.use()` |
| ---------------------------------------- | ----------- | ----------- |
| Minden HTTP metódusra lefut              | ✔️          | ✔️          |
| Konkrét útvonalhoz köthető               | ✔️          | ✔️          |
| Middleware-ként használható              | ✔️          | ✔️          |
| Route-kezelőként is használható          | ✔️          | ❌          |
| Általában válasz küldésére is használják | ✔️          | Ritkábban   |

**Megjegyzés:** Az `app.use()` nem veszi figyelembe a HTTP metódust, és gyakran útvonal-előtagokra (például `/api`) vagy globális middleware-ek regisztrálására használják. Az `app.all()` ezzel szemben egy konkrét route-hoz kapcsolódó kezelő, amely minden HTTP metódusra reagál.

---

# Összefoglalás

Az **`app.all()`** metódus lehetővé teszi, hogy **egy adott útvonalhoz tartozó összes HTTP metódust** (GET, POST, PUT, PATCH, DELETE stb.) egyetlen helyen kezeljük. Leggyakrabban közös feladatokra – például naplózásra, hitelesítésre, jogosultság-ellenőrzésre vagy más middleware-ek futtatására – használják. REST API-kban azonban az egyes HTTP metódusokhoz általában külön route-kezelőt (`app.get()`, `app.post()`, `app.put()`, `app.patch()`, `app.delete()`) érdemes létrehozni, mert ez átláthatóbb és jobban követi a REST szemléletét.
