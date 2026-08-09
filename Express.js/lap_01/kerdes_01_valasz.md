# Mi az `Express.js` és mire használható? (Rövid történelmi áttekintéssel)

Az **Express.js** egy **nyílt forráskódú, könnyű és rugalmas webes keretrendszer (web framework)** a **Node.js** platformhoz. Segítségével egyszerűen készíthetünk webalkalmazásokat, REST API-kat és backend szolgáltatásokat anélkül, hogy a Node.js alacsony szintű HTTP-kezelésével kellene részletesen foglalkoznunk.

Az Express.js a Node.js egyik legnépszerűbb keretrendszere, és számos más Node.js alapú keretrendszer (például NestJS vagy Sails.js) is részben erre épül.

---

# Rövid történeti áttekintés

- **2009** – Megjelent a **Node.js**, amely lehetővé tette a JavaScript szerveroldali futtatását.
- **2010** – TJ Holowaychuk elkészítette az Express.js első verzióját.
- Az Express célja az volt, hogy leegyszerűsítse a Node.js-ben történő webszerver-fejlesztést.
- Az évek során az Express.js a Node.js ökoszisztéma egyik legismertebb és legelterjedtebb keretrendszerévé vált.
- Ma is aktívan karbantartott projekt, amelyet világszerte fejlesztők milliói használnak.

---

# Miért jött létre az Express.js?

A Node.js beépített **`node:http`** modulja ugyan lehetővé teszi HTTP szerver készítését, de sok feladatot kézzel kell megírni:

- útvonalkezelés (routing);
- statikus fájlok kiszolgálása;
- űrlapadatok feldolgozása;
- JSON válaszok készítése;
- hibakezelés.

Például egy egyszerű útvonalkezelés `node:http` használatával:

```javascript
if (req.url === "/") {

    ...

}
else if (req.url === "/about") {

    ...

}
else if (...)
```

Nagyobb alkalmazásoknál ez hamar áttekinthetetlenné válik.

Az Express.js ezeket a feladatokat sokkal egyszerűbbé teszi.

---

# Mi az Express.js?

Az Express.js egy olyan keretrendszer, amely a Node.js HTTP moduljára épül, és számos kényelmi funkciót biztosít.

Egyszerű például egy útvonal létrehozása:

```javascript
app.get('/', (req, res) => {
    res.send('Hello Express!');
});
```

Ugyanez `node:http` használatával lényegesen több kódot igényel.

---

# Mire használható?

Az Express.js számos szerveroldali alkalmazás fejlesztésére alkalmas.

## 1. Weboldalak készítése

HTML oldalak kiszolgálása.

```text
Böngésző
      │
      ▼
Express
      │
      ▼
HTML
```

---

## 2. REST API készítése

JSON válaszok küldése.

```text
Mobil alkalmazás

        │
        ▼

     Express

        │
        ▼

      JSON
```

---

## 3. CRUD alkalmazások

- könyvtár
- webshop
- blog
- ügyfélkezelő
- raktárkezelő

---

## 4. Adatbázis-kezelés

Kapcsolódhat például:

- MySQL
- PostgreSQL
- SQLite
- MongoDB

adatbázisokhoz.

---

## 5. Hitelesítés

Bejelentkezés.

```text
Felhasználó

      │

      ▼

 Login

      │

      ▼

Express

      │

      ▼

Adatbázis
```

---

## 6. Webszolgáltatások

Más alkalmazások számára API biztosítása.

---

## 7. SPA backend

React, Vue vagy Angular alkalmazások kiszolgálása.

---

## 8. Mikro-szolgáltatások

Kisebb backend szolgáltatások készítése.

---

# Az Express.js fő szolgáltatásai

## Routing

Egyszerű útvonalkezelés.

```javascript
app.get("/books", ...);

app.post("/books", ...);

app.put("/books/:id", ...);

app.delete("/books/:id", ...);
```

---

## Middleware

A middleware-ek a kérés feldolgozása előtt vagy után futnak le.

```text
HTTP kérés

      │

      ▼

Middleware

      │

      ▼

Request Handler

      │

      ▼

HTTP válasz
```

---

## Request objektum

Az Express kibővíti a Node.js `req` objektumát.

Például:

```javascript
req.params;

req.query;

req.body;
```

---

## Response objektum

A válasz küldése egyszerűbb.

```javascript
res.send();

res.json();

res.redirect();

res.download();
```

---

## Statikus fájlok

Egyetlen sor:

```javascript
app.use(express.static('public'));
```

Ettől kezdve:

- HTML
- CSS
- JavaScript
- képek

automatikusan elérhetők.

---

## Router

Nagy projektek könnyen felbonthatók.

```text
routes/

    books.js

    users.js

    admin.js
```

---

# Express alkalmazás felépítése

```text
Kliens

    │

    ▼

HTTP kérés

    │

    ▼

Express

    │

    ▼

Middleware

    │

    ▼

Router

    │

    ▼

Controller

    │

    ▼

Adatbázis

    │

    ▼

HTTP válasz
```

---

# Node.js és Express.js kapcsolata

```text
JavaScript

     │

     ▼

Node.js

     │

     ▼

node:http

     │

     ▼

Express.js

     │

     ▼

Webalkalmazás
```

Az Express.js **nem helyettesíti** a Node.js-t, hanem **rá épül**. Minden Express alkalmazás Node.js alkalmazás is.

---

# Előnyök

- Egyszerűen megtanulható.
- Kevés kóddal készíthetők webalkalmazások.
- Beépített útvonalkezelés.
- Middleware támogatás.
- Könnyen bővíthető.
- Nagy ökoszisztéma.
- Számos külső csomag érhető el hozzá.
- Ideális REST API-k készítésére.

---

# Hátrányok

- Kevésbé kötött felépítés, ezért nagy projektekben könnyebb rendezetlen struktúrát kialakítani, ha nincs egységes architektúra.
- Sok funkcióhoz külső csomagokat kell telepíteni.
- Nagyvállalati projektekben gyakran további architekturális megoldásokra van szükség.

---

# Egyszerű Express alkalmazás

```javascript
import express from 'express';

const app = express();

app.get('/', (req, res) => {
    res.send('Hello Express!');
});

app.listen(3000, () => {
    console.log('A szerver elindult.');
});
```

Ebben a néhány soros programban az Express elvégzi mindazt, amihez a `node:http` modul használatával több kézzel írt kódra lenne szükség.

---

# Összefoglalás

Az **Express.js** egy könnyű, gyors és rugalmas webes keretrendszer a Node.js platformhoz, amely leegyszerűsíti webszerverek, webalkalmazások és REST API-k fejlesztését. 2010-ben hozta létre TJ Holowaychuk azzal a céllal, hogy a Node.js alacsony szintű HTTP-kezelésére egy magasabb szintű, könnyebben használható programozási modellt biztosítson. Az Express olyan szolgáltatásokat kínál, mint az útvonalkezelés (routing), a middleware-ek használata, a statikus fájlok kiszolgálása és az egyszerű válaszküldés, ezért napjainkban a Node.js-alapú backend fejlesztés egyik legfontosabb és legszélesebb körben használt eszköze.
