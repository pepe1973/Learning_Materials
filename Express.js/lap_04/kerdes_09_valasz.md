# Mit lehet tudni az `pug template engine`-ről?

# Mi az a Pug?

A **Pug** egy **template engine (sablonmotor)**, amelyet elsősorban **Node.js** és **Express.js** alkalmazásokban használnak dinamikus HTML oldalak létrehozására.

A Pug legfontosabb sajátossága, hogy **nem hagyományos HTML szintaxist használ**, hanem egy rövidebb, behúzásalapú nyelvet. A Pug sablonokat a szerver HTML-lé alakítja, amelyet aztán elküld a böngészőnek.

Egyszerűen megfogalmazva:

> A **Pug** egy tömör, behúzásalapú sablonnyelv, amelyből a szerver HTML-t generál.

---

# Rövid történeti áttekintés

A Pug eredeti neve **Jade** volt. 2016-ban védjegyjogi okok miatt átnevezték **Pug**-ra, de a működése és a szintaxisa lényegében változatlan maradt. A Pug ma is az egyik legismertebb sablonmotor az Express.js ökoszisztémában.

---

# Miért használjuk?

A hagyományos HTML:

```html
<!DOCTYPE html>
<html>
    <head>
        <title>Kezdőlap</title>
    </head>
    <body>
        <h1>Hello!</h1>
    </body>
</html>
```

Ugyanez Pugban:

```pug
doctype html

html
    head
        title Kezdőlap

    body
        h1 Hello!
```

Látható, hogy:

- nincsenek záró tagek;
- nincsenek `<` és `>` karakterek;
- a szerkezetet a **behúzás** határozza meg.

---

# Telepítés

```bash
npm install pug
```

Express konfiguráció:

```javascript
import express from 'express';

const app = express();

app.set('view engine', 'pug');
```

---

# Projektstruktúra

```text
projekt/
│
├── app.js
│
├── views/
│   ├── index.pug
│   ├── books.pug
│   └── about.pug
│
└── public/
```

---

# Egyszerű példa

## app.js

```javascript
import express from 'express';

const app = express();

app.set('view engine', 'pug');

app.get('/', (req, res) => {
    res.render('index');
});

app.listen(3000);
```

---

## views/index.pug

```pug
doctype html

html

    head

        title Kezdőlap

    body

        h1 Hello Express!
```

HTML eredmény:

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

---

# Adatok átadása

Express:

```javascript
app.get('/', (req, res) => {
    res.render('index', {
        title: 'Node.js',

        author: 'Péter',
    });
});
```

Pug:

```pug
h1= title

p= author
```

HTML:

```html
<h1>Node.js</h1>

<p>Péter</p>
```

---

# Változók használata

```pug
- const year = 2026

p= year
```

Eredmény:

```html
<p>2026</p>
```

---

# If szerkezet

```pug
if isAdmin

    h2 Admin felület

else

    h2 Felhasználói felület
```

---

# Ciklus

```pug
ul

    each book in books

        li= book
```

Express:

```javascript
const books = ['Node.js', 'Express', 'React'];

res.render('books', {
    books,
});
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

Pug:

```pug
ul

    each book in books

        li #{book.id} - #{book.title}
```

HTML:

```html
<li>1 - Node.js</li>

<li>2 - Express</li>
```

---

# Attribútumok

HTML:

```html
<a href="/books">Könyvek</a>
```

Pug:

```pug
a(href="/books") Könyvek
```

---

# CSS osztály

HTML:

```html
<div class="container"></div>
```

Pug:

```pug
.container
```

vagy

```pug
div.container
```

---

# Azonosító

HTML:

```html
<div id="menu"></div>
```

Pug:

```pug
#menu
```

---

# Több osztály

```pug
.card.shadow.rounded
```

HTML:

```html
<div class="card shadow rounded"></div>
```

---

# Részsablonok (Include)

```pug
include partials/header

h1 Kezdőlap

include partials/footer
```

---

# Layout használata

`layout.pug`

```pug
doctype html

html

    head

        title= title

    body

        block content
```

`index.pug`

```pug
extends layout

block content

    h1 Kezdőlap
```

Ez a Pug egyik legerősebb funkciója: a sablonöröklés (template inheritance), amely csökkenti az ismétlődő kódot.

---

# A Pug működése

```text
Böngésző

      │

GET /

      │

      ▼

Express

      │

res.render()

      │

      ▼

index.pug

      │

Pug feldolgozza

      │

      ▼

HTML

      │

      ▼

Böngésző
```

---

# Előnyök

- Rövid, tömör szintaxis.
- Kevesebb ismétlődő HTML.
- Könnyű sablonöröklés (`extends`, `block`).
- Részsablonok (`include`) támogatása.
- Jó Express.js integráció.
- Jól olvasható nagyobb projektekben is.

---

# Hátrányok

- A szintaxisa jelentősen eltér a HTML-től.
- A behúzásokra nagyon érzékeny.
- HTML-fejlesztők számára eleinte szokatlan lehet.
- Ha hibás a behúzás, nehezebb megtalálni a problémát.

---

# Pug és EJS összehasonlítása

| Tulajdonság                       | EJS         | Pug     |
| --------------------------------- | ----------- | ------- |
| HTML-szerű szintaxis              | ✔️          | ❌      |
| Behúzásalapú                      | ❌          | ✔️      |
| JavaScript beágyazása             | ✔️          | ✔️      |
| Könnyen tanulható HTML-ismerettel | ✔️          | Kevésbé |
| Rövidebb sablonok                 | ❌          | ✔️      |
| Template öröklés                  | Korlátozott | ✔️      |

---

# Mikor érdemes Pugot használni?

A Pug különösen jó választás, ha:

- sok HTML oldalt kell készíteni;
- fontos a kevés ismétlődő kód;
- szeretnéd kihasználni a sablonöröklést (`extends`, `block`);
- nem zavar, hogy a szintaxisa eltér a HTML-től.

Ha a csapatban sok frontend fejlesztő dolgozik, akik közvetlenül HTML-ben szeretnek dolgozni, akkor gyakran az EJS könnyebben elfogadható.

---

# Összefoglalás

A **Pug** egy Express.js-szel kiválóan együttműködő szerveroldali sablonmotor, amely **behúzásalapú, tömör szintaxissal** készít dinamikus HTML oldalakat. A hagyományos HTML tagek helyett egyszerűbb jelölést használ, támogatja a változókat, ciklusokat, elágazásokat, a részsablonokat (`include`) és a sablonöröklést (`extends`, `block`). Ennek köszönhetően a Pug különösen alkalmas közepes és nagyobb szerveroldali webalkalmazások fejlesztésére, ahol fontos a jól szervezett és könnyen karbantartható nézetréteg.
