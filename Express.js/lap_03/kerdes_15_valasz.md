# Mik azok a `query paraméterek` és mire használhatóak?

A **query paraméterek** (lekérdezési paraméterek) az URL végén található **kulcs–érték párok**, amelyekkel **kiegészítő információkat** küldhetünk a szervernek. Az Express.js ezeket automatikusan a **`req.query`** objektumban teszi elérhetővé.

Egyszerűen megfogalmazva:

> A **query paraméter** az URL `?` karakter utáni része, amelyet leggyakrabban **szűrésre, rendezésre, keresésre és lapozásra** használunk.

---

# A query paraméter felépítése

Az URL-ben a query paraméterek a `?` karakter után kezdődnek.

```text
/books?page=2
```

Itt:

- `page` → a paraméter neve
- `2` → a paraméter értéke

Több paraméter esetén azokat `&` karakter választja el.

```text
/books?page=2&limit=10&author=Péter
```

---

# Hol érhetők el?

Az Express a query paramétereket a `req.query` objektumba helyezi.

```javascript
app.get('/books', (req, res) => {
    console.log(req.query);

    res.send('OK');
});
```

Kérés:

```text
GET /books?page=2&limit=10
```

A `req.query` értéke:

```javascript
{
    page: "2",
    limit: "10"
}
```

---

# Egyszerű példa

```javascript
app.get('/books', (req, res) => {
    const page = req.query.page;

    res.send(`Oldal: ${page}`);
});
```

Kérés:

```text
GET /books?page=3
```

Válasz:

```text
Oldal: 3
```

---

# Több query paraméter

```javascript
app.get('/books', (req, res) => {
    console.log(req.query);
});
```

Kérés:

```text
GET /books?page=2&limit=20&author=Péter
```

Eredmény:

```javascript
{
    page: "2",
    limit: "20",
    author: "Péter"
}
```

---

# Mire használjuk?

## 1. Lapozás (Pagination)

```text
GET /books?page=2&limit=10
```

Express:

```javascript
const page = Number(req.query.page);

const limit = Number(req.query.limit);
```

---

## 2. Szűrés

```text
GET /books?author=Péter
```

```javascript
const author = req.query.author;
```

---

## 3. Keresés

```text
GET /books?search=node
```

```javascript
const keyword = req.query.search;
```

---

## 4. Rendezés

```text
GET /books?sort=title
```

```javascript
const sort = req.query.sort;
```

---

## 5. Csökkenő vagy növekvő sorrend

```text
GET /books?sort=title&order=desc
```

```javascript
const order = req.query.order;
```

---

# Gyakorlati példa

```javascript
const books = [
    { id: 1, title: 'Node.js', author: 'Péter' },

    { id: 2, title: 'Express.js', author: 'János' },

    { id: 3, title: 'React', author: 'Péter' },
];

app.get('/books', (req, res) => {
    let result = books;

    if (req.query.author) {
        result = result.filter((book) => book.author === req.query.author);
    }

    res.json(result);
});
```

Kérés:

```text
GET /books?author=Péter
```

Válasz:

```json
[
    {
        "id": 1,
        "title": "Node.js",
        "author": "Péter"
    },
    {
        "id": 3,
        "title": "React",
        "author": "Péter"
    }
]
```

---

# Lapozási példa

```javascript
app.get('/books', (req, res) => {
    const page = Number(req.query.page) || 1;

    const limit = Number(req.query.limit) || 5;

    const start = (page - 1) * limit;

    const end = start + limit;

    res.json(books.slice(start, end));
});
```

Kérés:

```text
GET /books?page=2&limit=2
```

---

# Fontos tudnivaló

A query paraméterek **mindig szövegként (string)** érkeznek.

```javascript
console.log(typeof req.query.page);
```

Eredmény:

```text
string
```

Ezért gyakran átalakítjuk őket.

```javascript
const page = Number(req.query.page);
```

---

# Route paraméter és query paraméter összehasonlítása

## Route paraméter

Egy konkrét erőforrást azonosít.

```text
/books/15
```

```javascript
req.params.id;
```

---

## Query paraméter

A lekérdezés módját határozza meg.

```text
/books?page=2
```

```javascript
req.query.page;
```

---

# Összehasonlítás

| Route paraméter              | Query paraméter          |
| ---------------------------- | ------------------------ |
| `/books/15`                  | `/books?page=2`          |
| `req.params.id`              | `req.query.page`         |
| Erőforrás azonosítása        | Szűrés, keresés, lapozás |
| Kötelező része az útvonalnak | Opcionális               |

---

# Mikor használjunk route és mikor query paramétert?

### Route paraméter

Ha **egy konkrét objektumot** szeretnénk elérni.

```text
GET /books/5
```

---

### Query paraméter

Ha **az objektumok listáját szeretnénk befolyásolni**.

```text
GET /books?page=2&author=Péter
```

---

# A query paraméter működése

```text
Böngésző

     │

GET /books?page=2&author=Péter

     │

     ▼

Express

     │

     ▼

req.query

     │

{
    page: "2",
    author: "Péter"
}

     │

     ▼

Request Handler
```

---

# Jó gyakorlatok

- Használjunk beszédes paraméterneveket (`page`, `limit`, `sort`, `order`, `search`).
- Számként használt értékeket alakítsuk át `Number()` segítségével.
- Ellenőrizzük a paraméterek érvényességét (például a `page` és `limit` legyen pozitív szám).
- Adjunk alapértelmezett értékeket, ha a paraméter hiányzik.

Például:

```javascript
const page = Number(req.query.page) || 1;
const limit = Number(req.query.limit) || 10;
```

---

# Összefoglalás

A **query paraméterek** az URL `?` karakter utáni kulcs–érték párok, amelyeket az Express.js automatikusan a **`req.query`** objektumban tesz elérhetővé. Leggyakrabban **szűrésre**, **keresésre**, **rendezésre**, **lapozásra** és egyéb lekérdezési beállításokra használjuk. A route paraméterekkel ellentétben nem egy konkrét erőforrást azonosítanak, hanem azt határozzák meg, **hogyan szeretnénk lekérni az erőforrások listáját**. Mivel minden query paraméter szövegként érkezik, szükség esetén célszerű a megfelelő adattípusra átalakítani és ellenőrizni az értékét.
