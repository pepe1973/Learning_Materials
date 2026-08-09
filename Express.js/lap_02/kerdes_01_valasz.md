# Hogyan kell telepíteni a `Express.js`-t?

Az **Express.js** egy Node.js csomag, amelyet az **npm (Node Package Manager)** segítségével telepíthetünk. Az Express mindig egy meglévő Node.js projektbe kerül telepítésre.

---

# Előfeltételek

Az Express telepítése előtt szükség van:

- telepített **Node.js**-re;
- telepített **npm**-re (a Node.js része).

Ellenőrzés:

```bash
node -v
```

```bash
npm -v
```

Ha mindkét parancs verziószámot ír ki, akkor minden készen áll.

---

# 1. Projekt létrehozása

Hozzunk létre egy új mappát.

```bash
mkdir express-demo
```

Lépjünk be:

```bash
cd express-demo
```

---

# 2. package.json létrehozása

Inicializáljuk a projektet.

```bash
npm init
```

vagy automatikus válaszokkal:

```bash
npm init -y
```

Létrejön:

```text
express-demo/
│
└── package.json
```

---

# 3. Express telepítése

Most telepítsük az Express-t.

```bash
npm install express
```

Röviden:

```bash
npm i express
```

---

# Mi történik telepítéskor?

Az npm:

- letölti az Express.js csomagot;
- letölti annak függőségeit;
- létrehozza a `node_modules` mappát;
- frissíti a `package.json` fájlt;
- létrehozza vagy módosítja a `package-lock.json` fájlt.

Projektstruktúra:

```text
express-demo/
│
├── node_modules/
├── package.json
└── package-lock.json
```

---

# 4. package.json

Telepítés után például ezt láthatjuk:

```json
{
    "dependencies": {
        "express": "^5.1.0"
    }
}
```

A verziószám idővel eltérhet, mert mindig az aktuális stabil verzió települ.

---

# 5. Express importálása

Ha **ESM (ECMAScript Modules)** modult használunk, a `package.json`-ban szerepeljen:

```json
{
    "type": "module"
}
```

Ezután:

```javascript
import express from 'express';
```

---

## CommonJS használata

Ha a projekt nem ESM, akkor:

```javascript
const express = require('express');
```

---

# 6. Az első Express alkalmazás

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

---

# 7. A program futtatása

Ha a fájl neve:

```text
server.js
```

akkor:

```bash
node server.js
```

Ha minden rendben:

```text
A szerver elindult.
```

A böngészőben:

```text
http://localhost:3000
```

Megjelenik:

```text
Hello Express!
```

---

# 8. Indítás npm script segítségével

A `package.json` fájlban:

```json
{
    "scripts": {
        "start": "node server.js"
    }
}
```

Ezután elegendő:

```bash
npm start
```

---

# 9. Fejlesztői mód (opcionális)

Fejlesztés közben hasznos a **Nodemon**, amely automatikusan újraindítja a szervert fájlmódosításkor.

Telepítés:

```bash
npm install --save-dev nodemon
```

A `package.json`:

```json
{
    "scripts": {
        "dev": "nodemon server.js"
    }
}
```

Indítás:

```bash
npm run dev
```

---

# 10. A teljes telepítési folyamat

```text
Node.js telepítése
        │
        ▼
Új projektmappa létrehozása
        │
        ▼
npm init -y
        │
        ▼
package.json
        │
        ▼
npm install express
        │
        ▼
node_modules
        │
        ▼
server.js elkészítése
        │
        ▼
node server.js
        │
        ▼
http://localhost:3000
```

---

# Gyakori parancsok

| Parancs                          | Feladata                              |
| -------------------------------- | ------------------------------------- |
| `npm init -y`                    | Projekt inicializálása                |
| `npm install express`            | Express telepítése                    |
| `npm i express`                  | Rövidített telepítés                  |
| `node server.js`                 | Az alkalmazás indítása                |
| `npm start`                      | Indítás a `start` script segítségével |
| `npm install --save-dev nodemon` | Nodemon telepítése                    |
| `npm run dev`                    | Fejlesztői mód indítása               |

---

# Összefoglalás

Az Express.js telepítéséhez először létre kell hozni egy Node.js projektet (`npm init` vagy `npm init -y`), majd az `npm install express` paranccsal telepíteni a keretrendszert. A telepítés során létrejön a `node_modules` mappa, valamint a `package.json` és a `package-lock.json` fájl frissül a szükséges függőségekkel. Ezután az Express importálható (`import express from "express"` vagy `require("express")`), és néhány sor kóddal elkészíthető az első webalkalmazás. Fejlesztés közben érdemes a **Nodemon** használata is, amely automatikusan újraindítja a szervert a forráskód módosításakor.
