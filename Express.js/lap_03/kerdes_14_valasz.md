# Mik azok a `route paraméterek` és mire használhatóak?

A **route paraméterek** (útvonalparaméterek vagy URL paraméterek) az **Express.js** útvonalának olyan **dinamikus részei**, amelyek segítségével az URL-ben adatokat adhatunk át a szervernek.

Egyszerűen megfogalmazva:

> A **route paraméter** az URL egy változó része, amelynek értékét az Express automatikusan a **`req.params`** objektumban teszi elérhetővé.

---

# Miért használjuk?

Route paramétereket akkor használunk, amikor **egy konkrét erőforrást szeretnénk azonosítani**.

Például:

- egy könyv azonosítója;
- egy felhasználó neve;
- egy termék azonosítója;
- egy kategória neve.

Példák:

```text
/books/15
/users/8
/products/123
/categories/programming
```

---

# A route paraméter szintaxisa

A paraméter neve elé kettőspont (`:`) kerül.

```javascript
app.get('/books/:id', (req, res) => {
    res.send(req.params.id);
});
```

A `:id` azt jelenti, hogy az URL ezen része tetszőleges értéket felvehet.

---

# Példa

Route:

```javascript
app.get('/books/:id', (req, res) => {
    console.log(req.params);

    res.send(`Könyv azonosítója: ${req.params.id}`);
});
```

Kérés:

```text
GET /books/15
```

A `req.params` tartalma:

```javascript
{
    id: '15';
}
```

Válasz:

```text
Könyv azonosítója: 15
```

---

# Több route paraméter

Egyszerre több paraméter is megadható.

```javascript
app.get('/users/:userId/books/:bookId', (req, res) => {
    res.json(req.params);
});
```

Kérés:

```text
GET /users/12/books/8
```

A `req.params` értéke:

```javascript
{
    userId: "12",
    bookId: "8"
}
```

---

# Route paraméterek elérése

A paraméterek név alapján érhetők el.

```javascript
const userId = req.params.userId;

const bookId = req.params.bookId;
```

---

# Route paraméterek és CRUD

A route paramétereket leggyakrabban a következő műveleteknél használjuk.

### Egy könyv lekérése

```javascript
app.get('/books/:id', (req, res) => {
    const id = Number(req.params.id);
});
```

Kérés:

```text
GET /books/5
```

---

### Könyv módosítása

```javascript
app.put('/books/:id', (req, res) => {
    const id = Number(req.params.id);
});
```

---

### Könyv részleges módosítása

```javascript
app.patch('/books/:id', (req, res) => {
    const id = Number(req.params.id);
});
```

---

### Könyv törlése

```javascript
app.delete('/books/:id', (req, res) => {
    const id = Number(req.params.id);
});
```

---

# Route paraméter és query paraméter különbsége

Sokan összekeverik a kettőt.

## Route paraméter

Az URL része.

```text
/books/15
```

```javascript
req.params.id;
```

---

## Query paraméter

Az URL végén található.

```text
/books?page=2
```

```javascript
req.query.page;
```

---

# Összehasonlítás

| Route paraméter                 | Query paraméter                            |
| ------------------------------- | ------------------------------------------ |
| `/books/15`                     | `/books?page=2`                            |
| `req.params.id`                 | `req.query.page`                           |
| Egy konkrét erőforrást azonosít | Szűrésre, rendezésre, lapozásra használjuk |

---

# Route paraméter ellenőrzése

A route paraméter mindig **szövegként (string)** érkezik.

```javascript
console.log(typeof req.params.id);
```

Eredmény:

```text
string
```

Ezért gyakran számmá alakítjuk.

```javascript
const id = Number(req.params.id);
```

Érdemes ellenőrizni is:

```javascript
const id = Number(req.params.id);

if (Number.isNaN(id)) {
    return res.status(400).json({
        error: 'Érvénytelen azonosító.',
    });
}
```

---

# Gyakorlati példa

```javascript
import express from 'express';

const app = express();

const books = [
    {
        id: 1,
        title: 'Node.js',
    },

    {
        id: 2,
        title: 'Express.js',
    },
];

app.get('/books/:id', (req, res) => {
    const id = Number(req.params.id);

    const book = books.find((book) => book.id === id);

    if (!book) {
        return res.status(404).json({
            error: 'A könyv nem található.',
        });
    }

    res.json(book);
});

app.listen(3000);
```

Kérés:

```text
GET /books/2
```

Válasz:

```json
{
    "id": 2,
    "title": "Express.js"
}
```

---

# A route paraméter működése

```text
Böngésző

     │

GET /books/15

     │

     ▼

Express Router

     │

"/books/:id"

     │

     ▼

req.params

     │

{ id: "15" }

     │

     ▼

Request Handler
```

---

# Jó gyakorlatok

- Használjunk beszédes paraméterneveket (`:bookId`, `:userId`, `:orderId`).
- Az azonosítókat alakítsuk át a megfelelő típusra (`Number()`, ha számot várunk).
- Ellenőrizzük a paraméterek érvényességét.
- Ha a keresett erőforrás nem létezik, adjunk vissza **404 Not Found** választ.

---

# Összefoglalás

A **route paraméterek** az Express.js útvonalainak dinamikus részei, amelyeket kettősponttal (`:`) jelölünk (például `/books/:id`). Az Express a paraméterek értékét automatikusan a **`req.params`** objektumban teszi elérhetővé. A route paramétereket leggyakrabban egy konkrét erőforrás azonosítására használjuk, például egy könyv, felhasználó vagy termék lekéréséhez, módosításához vagy törléséhez. Fontos különbség, hogy míg a **route paraméterek** az erőforrást azonosítják, addig a **query paraméterek** (`req.query`) jellemzően szűrésre, rendezésre és lapozásra szolgálnak.
