# Mit lehet tudni a `handlebars template engine`-ről?

# Mi az a Handlebars?

A **Handlebars** egy **template engine (sablonmotor)**, amelyet Node.js, Express.js és böngészős JavaScript alkalmazásokban is használnak dinamikus HTML oldalak létrehozására.

A Handlebars egyik legfontosabb jellemzője, hogy **elválasztja a megjelenítést (HTML) az alkalmazás logikájától**. A sablonokban kevés JavaScript szerepel, helyette egyszerű jelöléseket (placeholder-eket) és beépített segédeket (helpers) használ.

Egyszerűen megfogalmazva:

> A **Handlebars** egy logikamentes (logic-less) sablonmotor, amely változókat és egyszerű vezérlőszerkezeteket helyettesít be HTML sablonokba.

> **Megjegyzés:** A "logic-less" nem azt jelenti, hogy semmilyen logika nincs benne, hanem azt, hogy a bonyolult programlogikát nem a sablonban, hanem a JavaScript kódban érdemes megvalósítani.

---

# Rövid történeti áttekintés

A Handlebars a **Mustache** sablonnyelvre épül, amelynek célja az volt, hogy egyszerű és könnyen olvasható sablonokat biztosítson. A Handlebars ezt kibővítette saját **helper** függvényekkel, részsablonokkal (partials) és fejlettebb funkciókkal, ezért ma is az egyik legnépszerűbb sablonmotor.

---

# Miért használjuk?

HTML:

```html
<h1>Node.js</h1>
```

Handlebars:

```handlebars
<h1>{{title}}</h1>
```

Adat:

```javascript
{
    title: 'Node.js';
}
```

HTML eredmény:

```html
<h1>Node.js</h1>
```

---

# Telepítés

Express alkalmazásban általában a `express-handlebars` csomagot használjuk.

```bash
npm install express-handlebars
```

---

# Express konfiguráció

```javascript
import express from 'express';
import { engine } from 'express-handlebars';

const app = express();

app.engine('handlebars', engine());

app.set('view engine', 'handlebars');
```

---

# Projektstruktúra

```text
projekt/
│
├── app.js
│
├── views/
│   ├── home.handlebars
│   ├── books.handlebars
│   │
│   ├── layouts/
│   │     main.handlebars
│   │
│   └── partials/
│         header.handlebars
│         footer.handlebars
│
└── public/
```

---

# Egyszerű példa

## app.js

```javascript
app.get('/', (req, res) => {
    res.render('home', {
        title: 'Express.js',
    });
});
```

---

## home.handlebars

```handlebars
<h1>{{title}}</h1>
```

HTML:

```html
<h1>Express.js</h1>
```

---

# Változók

```handlebars
<p>{{author}}</p>
```

Adat:

```javascript
{
    author: 'Péter';
}
```

HTML:

```html
<p>Péter</p>
```

---

# Objektumok

Adat:

```javascript
{
    book: {
        title: "Node.js",
        author: "John"
    }
}
```

Handlebars:

```handlebars
<h1>{{book.title}}</h1>

<p>{{book.author}}</p>
```

---

# `if` szerkezet

```handlebars
{{#if isAdmin}}

    <h2>Admin felület</h2>

{{else}}

    <h2>Felhasználó</h2>

{{/if}}
```

---

# Lista bejárása (`each`)

```javascript
const books = ['Node.js', 'Express', 'React'];
```

```handlebars
<ul>

    {{#each books}}

        <li>{{this}}</li>

    {{/each}}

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

# Objektumlista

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

```handlebars
<ul>

    {{#each books}}

        <li>

            {{id}}

            -

            {{title}}

        </li>

    {{/each}}

</ul>
```

---

# Partials (részsablonok)

`header.handlebars`

```handlebars
<header>

    <h1>Könyvesbolt</h1>

</header>
```

Használata:

```handlebars
{{> header}}

<h2>Kezdőlap</h2>

{{> footer}}
```

---

# Layout

`layouts/main.handlebars`

```handlebars
<html>

    <head>

        <title>{{title}}</title>

    </head>

    <body>

        {{{body}}}

    </body>

</html>
```

A `{{{body}}}` helyére kerül az aktuális oldal tartalma.

---

# Helper függvények

Saját helper:

```javascript
app.engine(
    'handlebars',

    engine({
        helpers: {
            uppercase(text) {
                return text.toUpperCase();
            },
        },
    }),
);
```

Sablon:

```handlebars
{{uppercase title}}
```

HTML:

```html
NODE.JS
```

---

# HTML escape

Alapértelmezés szerint:

```handlebars
{{content}}
```

HTML escape történik.

Ha

```javascript
content = '<strong>Hello</strong>';
```

eredmény:

```html
&lt;strong&gt;Hello&lt;/strong&gt;
```

---

# Escape nélküli HTML

```handlebars
{{{content}}}
```

HTML:

```html
<strong>Hello</strong>
```

> **Figyelem!** A három kapcsos zárójel (`{{{ ... }}}`) nem végez HTML escape-et, ezért csak megbízható tartalom esetén használjuk.

---

# A működése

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

Handlebars

      │

HTML generálása

      │

      ▼

Böngésző
```

---

# Előnyök

- Egyszerű és jól olvasható szintaxis.
- Kevés JavaScript kerül a sablonokba.
- Jó elválasztás a logika és a megjelenítés között.
- Beépített `if` és `each` támogatás.
- Layoutok és részsablonok használata.
- Saját helper függvények készíthetők.
- Böngészőben és szerveren is használható.

---

# Hátrányok

- Kevesebb közvetlen JavaScript használható a sablonban, mint EJS esetén.
- Összetettebb megjelenítési logikához helper függvényeket kell írni.
- Nagyon dinamikus felületeknél a modern frontend keretrendszerek (React, Vue, Angular) rugalmasabbak.

---

# Handlebars, EJS és Pug összehasonlítása

| Tulajdonság                     | Handlebars  | EJS                                | Pug         |
| ------------------------------- | ----------- | ---------------------------------- | ----------- |
| HTML-szerű szintaxis            | ✔️          | ✔️                                 | ❌          |
| JavaScript közvetlen használata | Korlátozott | ✔️                                 | Korlátozott |
| `if` és ciklus támogatása       | ✔️          | ✔️                                 | ✔️          |
| Saját helper-ek                 | ✔️          | Függvényekkel                      | Mixinekkel  |
| Layout támogatás                | ✔️          | Külső csomaggal vagy include-okkal | ✔️          |
| Könnyen tanulható               | ✔️          | ✔️                                 | Kevésbé     |

---

# Mikor érdemes Handlebars-t használni?

A Handlebars jó választás, ha:

- fontos a megjelenítés és az üzleti logika szétválasztása;
- a HTML jól olvasható maradjon;
- a sablonokat frontend fejlesztők is szerkesztik;
- Express.js alkalmazásban szerveroldali HTML-t szeretnél generálni;
- layoutokat, részsablonokat és helper-eket szeretnél használni.

---

# Összefoglalás

A **Handlebars** egy népszerű, könnyen olvasható sablonmotor Node.js és Express.js alkalmazásokhoz. HTML-alapú szintaxist használ, amelyben `{{...}}` jelölésekkel jeleníthetők meg változók, míg a `{{#if}}`, `{{#each}}` és a saját **helper** függvények segítségével egyszerű vezérlési logika is megvalósítható. A **layoutok**, **részsablonok (partials)** és a logika–megjelenítés tiszta szétválasztása miatt a Handlebars kiváló választás közepes és nagyobb szerveroldali webalkalmazások fejlesztésére, különösen akkor, ha fontos a jól karbantartható sablonrendszer.
