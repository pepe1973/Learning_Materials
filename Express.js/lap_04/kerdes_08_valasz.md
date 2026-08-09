# Mit lehet tudni az `ejs template engine`-ről?

# Mi az EJS (Embedded JavaScript)?

Az **EJS (Embedded JavaScript)** egy **template engine (sablonmotor)**, amelyet elsősorban **Node.js** és **Express.js** alkalmazásokban használnak dinamikus HTML oldalak létrehozására.

Az EJS lehetővé teszi, hogy **JavaScript kódot ágyazzunk be HTML fájlokba**, így a szerverről érkező adatokat egyszerűen megjeleníthetjük a weboldalon.

Egyszerűen megfogalmazva:

> Az **EJS** egy olyan sablonnyelv, amely a HTML és a JavaScript kombinációjával dinamikus weboldalakat készít.

---

# Rövid történeti áttekintés

Az EJS az egyik legrégebbi és legismertebb Node.js sablonmotor. Már a Node.js korai éveiben megjelent, és az Express.js első verzióitól kezdve széles körben használták. Egyszerű szintaxisa és a hagyományos HTML-hez való hasonlósága miatt ma is népszerű, különösen kisebb és közepes méretű szerveroldali alkalmazásoknál.

---

# Miért használjuk?

Statikus HTML esetén:

```html
<h1>Üdvözlünk!</h1>
```

Dinamikus HTML esetén:

```ejs
<h1><%= title %></h1>
```

Ha a szerver átadja:

```javascript
{
    title: 'Node.js tanfolyam';
}
```

A böngésző ezt kapja:

```html
<h1>Node.js tanfolyam</h1>
```

---

# Telepítése

```bash
npm install ejs
```

Express alkalmazásban:

```javascript
import express from 'express';

const app = express();

app.set('view engine', 'ejs');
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
│   └── about.ejs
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
    res.render('index', {
        title: 'Express.js',
    });
});

app.listen(3000);
```

---

## views/index.ejs

```html
<!DOCTYPE html>

<html>
    <body>
        <h1><%= title %></h1>
    </body>
</html>
```

Eredmény:

```html
<h1>Express.js</h1>
```

---

# Az EJS jelölései

Az EJS többféle tag-et (jelölést) használ.

| Jelölés  | Feladata                      |
| -------- | ----------------------------- |
| `<%= %>` | Érték kiírása HTML escape-pel |
| `<%- %>` | Érték kiírása escape nélkül   |
| `<% %>`  | JavaScript kód futtatása      |
| `<%# %>` | Megjegyzés                    |
| `<%%`    | `<%` karakter kiírása         |

---

# `<%= %>` – Érték kiírása

```ejs
<h1><%= title %></h1>
```

Adat:

```javascript
{
    title: 'Node.js';
}
```

HTML:

```html
<h1>Node.js</h1>
```

---

# `<%- %>` – HTML kiírása

```javascript
{
    content: '<strong>Hello</strong>';
}
```

```ejs
<%- content %>
```

HTML:

```html
<strong>Hello</strong>
```

> **Figyelem!** Mivel nem történik HTML escape, csak megbízható tartalom esetén használjuk, különben XSS (Cross-Site Scripting) sérülékenységet okozhat.

---

# `<% %>` – JavaScript kód

```ejs
<%

const title = "Express";

%>

<h1><%= title %></h1>
```

---

# If szerkezet

```ejs
<% if(isAdmin) { %>

    <h2>Admin felület</h2>

<% } %>
```

---

# For ciklus

```ejs
<ul>

<% books.forEach(book => { %>

    <li><%= book %></li>

<% }) %>

</ul>
```

HTML:

```html
<ul>
    <li>Node.js</li>

    <li>React</li>

    <li>Express</li>
</ul>
```

---

# Objektumok listája

```javascript
const books = [
    {
        id: 1,
        title: 'Node.js',
    },

    {
        id: 2,
        title: 'Express',
    },
];
```

```ejs
<ul>

<% books.forEach(book => { %>

<li>

<%= book.id %>

-

<%= book.title %>

</li>

<% }) %>

</ul>
```

---

# Részsablonok (Partial)

Fejléc:

```text
views/
│
├── partials/
│   ├── header.ejs
│   └── footer.ejs
```

`header.ejs`

```html
<header>
    <h1>Könyvesbolt</h1>
</header>
```

Használata:

```ejs
<%- include("partials/header") %>

<h2>Kezdőlap</h2>

<%- include("partials/footer") %>
```

Ez nagyon hasznos közös elemek (fejléc, lábléc, navigáció) újrafelhasználására.

---

# Adatok átadása

```javascript
app.get('/', (req, res) => {
    res.render('index', {
        title: 'Node.js',

        author: 'Péter',

        year: 2026,
    });
});
```

EJS:

```ejs
<h1><%= title %></h1>

<p><%= author %></p>

<p><%= year %></p>
```

---

# EJS működése

```text
Böngésző

      │

HTTP GET

      │

      ▼

Express

      │

res.render()

      │

      ▼

index.ejs

      │

JavaScript + HTML

      │

      ▼

Kész HTML

      │

      ▼

Böngésző
```

---

# Előnyök

- Egyszerű, könnyen megtanulható szintaxis.
- A HTML szerkezete jól olvasható marad.
- Közvetlenül használható JavaScript kód.
- Jól integrálható az Express.js-szel.
- Támogatja a ciklusokat, elágazásokat és részsablonokat.
- Nem szükséges külön frontend keretrendszer kisebb alkalmazásokhoz.

---

# Hátrányok

- Nagy projektekben a sablonok könnyen túl sok JavaScriptet tartalmazhatnak.
- Kliensoldali interaktivitásra nem alkalmas úgy, mint a React, Vue vagy Angular.
- Összetett felhasználói felületeknél nehezebb karbantartani.

---

# EJS és más sablonmotorok

| Sablonmotor | Jellemző                              |
| ----------- | ------------------------------------- |
| EJS         | HTML + beágyazott JavaScript          |
| Pug         | Behúzásalapú, tömörebb szintaxis      |
| Handlebars  | Logikamentes sablonok                 |
| Nunjucks    | A Jinja2-höz hasonló, gazdag funkciók |

---

# Mikor érdemes EJS-t használni?

Az EJS jó választás, ha:

- Express.js alkalmazást fejlesztesz;
- szerveroldalon szeretnél HTML-t generálni;
- kisebb vagy közepes méretű webalkalmazást készítesz;
- SEO-barát, szerveroldalon renderelt oldalakat szeretnél;
- egyszerű és gyors sablonkezelésre van szükséged.

Ha viszont egy nagy, erősen interaktív egyoldalas alkalmazást (SPA) készítesz, akkor gyakran célszerűbb Reactet, Vue-t vagy Angulart használni.

---

# Összefoglalás

Az **EJS (Embedded JavaScript)** egy egyszerű és népszerű szerveroldali sablonmotor Node.js és Express.js alkalmazásokhoz. Lehetővé teszi, hogy HTML fájlokba JavaScript kódot ágyazzunk, így a szerverről érkező adatokat dinamikusan jeleníthetjük meg. Az Express.js a `res.render()` metódussal dolgozza fel az `.ejs` fájlokat, amelyekben ciklusok, elágazások, változók és részsablonok is használhatók. Egyszerűsége és Express-szel való szoros integrációja miatt kiváló választás hagyományos, szerveroldalon renderelt webalkalmazások fejlesztéséhez.
