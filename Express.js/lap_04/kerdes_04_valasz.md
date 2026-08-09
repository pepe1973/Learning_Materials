# Mire használható az `app.use(express.json());` middleware?

Az **`app.use(express.json());`** middleware feladata, hogy **feldolgozza a kliens által küldött JSON formátumú HTTP kérés törzsét (body), és azt JavaScript objektummá alakítsa**.

Egyszerűen megfogalmazva:

> Az **`express.json()`** middleware nélkül a szerver **nem tudná automatikusan kiolvasni a JSON adatokat**, ezért a `req.body` értéke `undefined` lenne.

---

# Szintaxis

```javascript
import express from 'express';

const app = express();

app.use(express.json());
```

Az `app.use()` metódussal regisztráljuk a middleware-t, így az **minden beérkező kérésre lefut**, amelynek `Content-Type` fejlécében `application/json` szerepel.

---

# Mi történik a háttérben?

A kliens például a következő JSON adatokat küldi:

```http
POST /books
Content-Type: application/json
```

```json
{
    "title": "Node.js",
    "author": "Péter"
}
```

A middleware:

1. elolvassa a kérés törzsét;
2. felismeri, hogy az JSON formátumú;
3. `JSON.parse()` segítségével JavaScript objektummá alakítja;
4. az eredményt elhelyezi a `req.body` objektumban.

---

# A folyamat

```text
Kliens

     │

POST /books

     │

{
    "title": "Node.js",
    "author": "Péter"
}

     │

     ▼

express.json()

     │

JSON.parse()

     │

     ▼

req.body

     │

{
    title: "Node.js",
    author: "Péter"
}
```

---

# Példa middleware nélkül

```javascript
import express from 'express';

const app = express();

app.post('/books', (req, res) => {
    console.log(req.body);

    res.send('OK');
});

app.listen(3000);
```

Kérés:

```http
POST /books
Content-Type: application/json
```

```json
{
    "title": "Node.js"
}
```

Konzol:

```text
undefined
```

Mivel nem használtuk az `express.json()` middleware-t, az Express nem dolgozta fel a kérés törzsét.

---

# Ugyanez middleware-rel

```javascript
import express from 'express';

const app = express();

app.use(express.json());

app.post('/books', (req, res) => {
    console.log(req.body);

    res.send('OK');
});

app.listen(3000);
```

Konzol:

```javascript
{
    title: 'Node.js';
}
```

---

# Az adatok elérése

```javascript
app.post('/books', (req, res) => {
    console.log(req.body.title);

    console.log(req.body.author);

    res.send('OK');
});
```

Kérés:

```json
{
    "title": "Express.js",
    "author": "Péter"
}
```

Konzol:

```text
Express.js
Péter
```

---

# POST művelet

```javascript
app.post('/books', (req, res) => {
    const book = {
        id: 1,

        title: req.body.title,

        author: req.body.author,
    };

    res.status(201).json(book);
});
```

---

# PUT művelet

```javascript
app.put('/books/:id', (req, res) => {
    const updatedBook = {
        id: Number(req.params.id),

        title: req.body.title,

        author: req.body.author,
    };

    res.json(updatedBook);
});
```

---

# PATCH művelet

```javascript
app.patch('/books/:id', (req, res) => {
    if (req.body.title !== undefined) {
        console.log('Új cím:', req.body.title);
    }

    res.send('Frissítve');
});
```

---

# Mi történik hibás JSON esetén?

Ha a kliens érvénytelen JSON-t küld:

```json
{
    "title": "Node.js"
}
```

(az utolsó vessző miatt hibás)

akkor az `express.json()` hibát jelez, és az Express **400 Bad Request** választ küld.

---

# Csak JSON adatokra működik

Az `express.json()` csak akkor dolgozza fel a kérést, ha a fejléc:

```text
Content-Type: application/json
```

Ha HTML űrlapot küldünk:

```text
Content-Type: application/x-www-form-urlencoded
```

akkor az alábbi middleware szükséges:

```javascript
app.use(express.urlencoded({ extended: true }));
```

Ha mindkét adattípust szeretnénk kezelni:

```javascript
app.use(express.json());

app.use(express.urlencoded({ extended: true }));
```

---

# Miért middleware?

Az `express.json()` egy middleware, ezért a route-ok előtt kell regisztrálni.

```javascript
app.use(express.json());

app.post('/books', (req, res) => {
    res.json(req.body);
});
```

Ha a route után regisztráljuk:

```javascript
app.post('/books', (req, res) => {
    console.log(req.body);
});

app.use(express.json());
```

akkor már **nem fog hatni** az előtte definiált route-ra.

---

# Az `express.json()` működése

```text
HTTP kérés

     │

Content-Type: application/json

     │

     ▼

express.json()

     │

JSON.parse()

     │

     ▼

req.body

     │

     ▼

Route Handler
```

---

# Előnyök

- Automatikusan feldolgozza a JSON adatokat.
- Nem kell kézzel meghívni a `JSON.parse()` függvényt.
- Egyszerűen használható a `req.body`.
- Hibás JSON esetén automatikusan hibát jelez.
- A legtöbb REST API alapvető middleware-e.

---

# Összefoglalás

Az **`app.use(express.json());`** middleware az Express.js alkalmazás egyik legfontosabb eleme. Feladata, hogy a **`Content-Type: application/json`** fejlécű HTTP kérések törzsét automatikusan feldolgozza, majd a JSON adatokat JavaScript objektummá alakítsa és a **`req.body`** objektumban elérhetővé tegye. Enélkül a `req.body` nem tartalmazná a kliens által küldött adatokat, így a **POST**, **PUT** és **PATCH** műveletek során nem tudnánk egyszerűen fogadni és feldolgozni a beküldött információkat. Ezért szinte minden JSON-alapú REST API elsőként regisztrálja ezt a middleware-t az alkalmazásban.
