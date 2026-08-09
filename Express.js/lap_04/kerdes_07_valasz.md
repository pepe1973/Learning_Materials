# Mire használható az `app.set('view engine', 'ejs');` utasítás?

Az alábbi utasítás:

```javascript
app.set('view engine', 'ejs');
```

az **Express.js** alkalmazásban beállítja, hogy a **nézetek (view-k) megjelenítéséhez az EJS (Embedded JavaScript)** sablonmotort használja.

Egyszerűen megfogalmazva:

> Az `app.set("view engine", "ejs")` utasítás megmondja az Expressnek, hogy a `res.render()` metódus hívásakor **EJS sablonfájlokat** keressen és dolgozzon fel.

---

# Mi az a View Engine?

A **View Engine** (nézetmotor vagy sablonmotor) egy olyan rendszer, amely **dinamikusan HTML oldalakat készít**.

Ahelyett, hogy minden HTML oldalt kézzel írnánk meg:

```html
<h1>Node.js könyvek</h1>
```

a szerver képes adatokat behelyettesíteni:

```ejs
<h1><%= title %></h1>
```

Ha

```javascript
title = 'Node.js könyvek';
```

akkor az elküldött HTML:

```html
<h1>Node.js könyvek</h1>
```

---

# Mit csinál pontosan az `app.set()`?

```javascript
app.set('view engine', 'ejs');
```

Ez egy Express konfigurációs beállítás.

Azt jelenti:

```text
view engine = ejs
```

Innentől kezdve:

```javascript
res.render('index');
```

automatikusan ezt keresi:

```text
views/index.ejs
```

nem pedig

```text
views/index.html
```

vagy

```text
views/index.pug
```

---

# Projektstruktúra

```text
projekt/
│
├── app.js
│
├── views/
│   ├── index.ejs
│   ├── books.ejs
│   └── users.ejs
│
└── public/
```

---

# Egyszerű példa

## app.js

```javascript
import express from 'express';

const app = express();

app.set('view engine', 'ejs');

app.get('/', (req, res) => {
    res.render('index');
});

app.listen(3000);
```

---

## views/index.ejs

```html
<!DOCTYPE html>

<html>
    <head>
        <title>Kezdőlap</title>
    </head>

    <body>
        <h1>Hello Express!</h1>
    </body>
</html>
```

Böngésző:

```text
http://localhost:3000
```

Eredmény:

```html
<h1>Hello Express!</h1>
```

---

# Adatok átadása

A `render()` második paramétere egy objektum.

```javascript
app.get('/', (req, res) => {
    res.render('index', {
        title: 'Express.js',

        author: 'Péter',
    });
});
```

---

## index.ejs

```html
<h1><%= title %></h1>

<p><%= author %></p>
```

A böngészőben:

```html
<h1>Express.js</h1>

<p>Péter</p>
```

---

# Lista megjelenítése

```javascript
const books = ['Node.js', 'Express', 'React'];

app.get('/', (req, res) => {
    res.render('books', {
        books,
    });
});
```

---

## books.ejs

```ejs
<ul>

<% books.forEach(book => { %>

    <li><%= book %></li>

<% }); %>

</ul>
```

HTML:

```html
<ul>
    <li>Node.js</li>

    <li>Express</li>

    <li>React</li>
</ul>
```

---

# Mi történik a háttérben?

```text
Böngésző

      │

GET /

      │

      ▼

Express

      │

res.render("index")

      │

      ▼

views/index.ejs

      │

EJS feldolgozza

      │

      ▼

HTML

      │

      ▼

Böngésző
```

---

# Miért jó?

Nincs szükség arra, hogy:

```javascript
res.send(`
<html>

<body>

<h1>${title}</h1>

</body>

</html>
`);
```

helyette:

```javascript
res.render('index', {
    title,
});
```

Ez:

- sokkal olvashatóbb;
- könnyebben karbantartható;
- elválasztja a HTML-t a JavaScript kódtól.

---

# Mi történik az `app.set()` nélkül?

Ha nincs:

```javascript
app.set('view engine', 'ejs');
```

akkor:

```javascript
res.render('index');
```

nem tudja, milyen sablonmotort kell használni, és az Express hibát jelez.

---

# Az EJS telepítése

```bash
npm install ejs
```

---

# Más View Engine-ek

Az Express több sablonmotort is támogat.

| View Engine | Beállítás                       |
| ----------- | ------------------------------- |
| EJS         | `app.set("view engine", "ejs")` |
| Pug         | `app.set("view engine", "pug")` |
| Handlebars  | `app.set("view engine", "hbs")` |
| Nunjucks    | Egyedi konfiguráció szükséges   |

---

# Kapcsolat a `views` mappával

Alapértelmezés szerint az Express a következő mappában keresi a nézeteket:

```text
views/
```

Ez módosítható:

```javascript
app.set('views', './templates');
```

Ekkor:

```javascript
res.render('index');
```

ezt fogja keresni:

```text
templates/index.ejs
```

---

# Összefoglalás

Az

```javascript
app.set('view engine', 'ejs');
```

utasítás beállítja, hogy az Express.js alkalmazás az **EJS sablonmotort** használja a dinamikus HTML oldalak előállítására. Ennek köszönhetően a `res.render()` metódus automatikusan a `views` mappában található `.ejs` fájlokat keresi, feldolgozza őket a megadott adatokkal, majd a létrejött HTML-t küldi vissza a böngészőnek. Ez jelentősen egyszerűsíti a dinamikus weboldalak készítését, és tisztán elválasztja a megjelenítést (HTML) az alkalmazás logikájától.
