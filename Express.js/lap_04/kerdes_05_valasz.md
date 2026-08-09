# Mire használható az `app.use(express.urlencoded({extended: false}));` middleware?

Az **`app.use(express.urlencoded({ extended: false }));`** middleware feladata, hogy **feldolgozza a HTML űrlapok (`<form>`) által küldött adatokat**, és azokat a **`req.body`** objektumban elérhetővé tegye.

Egyszerűen megfogalmazva:

> Az **`express.urlencoded()`** middleware nélkül a HTML űrlapból érkező adatokat az Express nem tudná automatikusan feldolgozni, ezért a `req.body` üres vagy `undefined` lenne.

---

# Mikor használjuk?

Elsősorban akkor, amikor egy HTML űrlap `POST` metódussal adatokat küld.

Példa:

```html
<form
    action="/books"
    method="POST"
>
    <input
        type="text"
        name="title"
    />
    <input
        type="text"
        name="author"
    />
    <button>Küldés</button>
</form>
```

A böngésző ilyenkor alapértelmezés szerint **nem JSON-t**, hanem URL-kódolt adatokat küld.

Például:

```text
title=Node.js&author=Péter
```

Ezt az `express.urlencoded()` middleware alakítja JavaScript objektummá.

---

# Szintaxis

```javascript
import express from 'express';

const app = express();

app.use(express.urlencoded({ extended: false }));
```

---

# Mi történik a háttérben?

A böngésző elküldi:

```http
POST /books
Content-Type: application/x-www-form-urlencoded
```

Kérés törzse:

```text
title=Node.js&author=Péter
```

Az `express.urlencoded()` ezt átalakítja:

```javascript
{
    title: "Node.js",
    author: "Péter"
}
```

Ezután az adat elérhető lesz:

```javascript
req.body.title;
req.body.author;
```

---

# A folyamat

```text
HTML űrlap

     │

POST

     │

title=Node.js&author=Péter

     │

     ▼

express.urlencoded()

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

Konzol:

```text
undefined
```

---

# Ugyanez middleware-rel

```javascript
import express from 'express';

const app = express();

app.use(express.urlencoded({ extended: false }));

app.post('/books', (req, res) => {
    console.log(req.body);

    res.send('OK');
});
```

Ha az űrlap ezt küldi:

```text
title=Express&author=Péter
```

A konzolon:

```javascript
{
    title: "Express",
    author: "Péter"
}
```

---

# HTML példa

```html
<form
    action="/books"
    method="POST"
>
    <label>Cím</label>

    <input
        type="text"
        name="title"
    />

    <label>Szerző</label>

    <input
        type="text"
        name="author"
    />

    <button>Mentés</button>
</form>
```

Express:

```javascript
app.post('/books', (req, res) => {
    console.log(req.body);

    res.send('Mentve.');
});
```

---

# Mit jelent az `extended`?

Az `extended` határozza meg, hogy **milyen összetett adatstruktúrákat** tud feldolgozni.

## `extended: false`

Egyszerű kulcs–érték párokat támogat.

```text
title=Node.js&author=Péter
```

Eredmény:

```javascript
{
    title: "Node.js",
    author: "Péter"
}
```

Ez a legtöbb egyszerű HTML űrlaphoz elegendő.

---

## `extended: true`

Összetettebb, beágyazott objektumokat és tömböket is képes feldolgozni.

Például:

```text
user[name]=Péter&user[age]=30
```

Eredmény:

```javascript
{
    user: {
        name: "Péter",
        age: "30"
    }
}
```

Tömb:

```text
colors[]=red&colors[]=blue
```

Eredmény:

```javascript
{
    colors: ['red', 'blue'];
}
```

---

# `extended: false` és `extended: true` összehasonlítása

| Beállítás | Mit támogat?                       |
| --------- | ---------------------------------- |
| `false`   | Egyszerű kulcs–érték párok         |
| `true`    | Beágyazott objektumok és tömbök is |

---

# Mikor melyiket használjuk?

### Egyszerű HTML űrlapok

```javascript
app.use(
    express.urlencoded({
        extended: false,
    }),
);
```

---

### Összetettebb adatszerkezetek

```javascript
app.use(
    express.urlencoded({
        extended: true,
    }),
);
```

---

# JSON és URL-encoded együtt

Sok Express alkalmazás mindkét adattípust támogatja.

```javascript
app.use(express.json());

app.use(
    express.urlencoded({
        extended: false,
    }),
);
```

Így az alkalmazás képes feldolgozni:

- REST API-k JSON kéréseit;
- hagyományos HTML űrlapok adatait.

---

# Az `express.urlencoded()` működése

```text
HTML Form

      │

POST

      │

application/x-www-form-urlencoded

      │

      ▼

express.urlencoded()

      │

      ▼

req.body

      │

      ▼

Route Handler
```

---

# Jó gyakorlatok

- REST API-k esetén, ahol a kliens JSON-t küld, elegendő az `express.json()`.
- Ha HTML űrlapokat is kezelsz, használd az `express.urlencoded()` middleware-t is.
- Egyszerű űrlapokhoz általában elegendő az `extended: false`.
- Ha beágyazott objektumokat vagy tömböket vársz, válaszd az `extended: true` beállítást.

---

# Összefoglalás

Az **`app.use(express.urlencoded({ extended: false }));`** middleware feladata, hogy a **`application/x-www-form-urlencoded`** formátumban érkező adatokat – amelyeket a hagyományos HTML űrlapok küldenek – feldolgozza, és JavaScript objektumként a **`req.body`** tulajdonságban elérhetővé tegye. Az **`extended: false`** beállítás egyszerű kulcs–érték párok kezelésére szolgál, míg az **`extended: true`** összetettebb, beágyazott objektumok és tömbök feldolgozását is támogatja. A legtöbb Express alkalmazásban az `express.urlencoded()` middleware-t az `express.json()` middleware-rel együtt használják, hogy az alkalmazás mind a HTML űrlapok, mind a JSON-alapú API-kérések kezelésére képes legyen.
