# Mi az `import express from 'express';` utasítás feladata?

Az

```javascript
import express from 'express';
```

utasítás feladata, hogy **betöltse (importálja) az Express.js csomagot**, és elérhetővé tegye annak szolgáltatásait az aktuális JavaScript fájlban.

Enélkül nem tudnánk Express alkalmazást létrehozni.

---

# Mit jelent pontosan?

Az utasítás két részből áll:

```javascript
import express from 'express';
```

- **`import`** → az ECMAScript modulrendszer (ESM) import kulcsszava.
- **`express`** → egy tetszőlegesen választott változónév, amelyen keresztül az Express funkcióit használjuk.
- **`"express"`** → a telepített Express.js csomag neve.

A Node.js a `node_modules` mappában megkeresi az `express` csomagot, betölti azt, majd hozzárendeli az `express` változóhoz.

---

# Mi történik a háttérben?

Ha a projekt így néz ki:

```text
projekt/
│
├── node_modules/
│   └── express/
│
├── package.json
└── server.js
```

és a `server.js` fájlban szerepel:

```javascript
import express from 'express';
```

akkor a Node.js:

1. megkeresi az `express` csomagot a `node_modules` mappában;
2. betölti a csomagot;
3. létrehozza az `express` változót;
4. ezen keresztül elérhetővé teszi az Express összes funkcióját.

---

# Miért `express` a változó neve?

Az `express` csak egy **változónév**.

Írhatnánk akár ezt is:

```javascript
import framework from 'express';
```

vagy

```javascript
import web from 'express';
```

Majd:

```javascript
const app = framework();
```

Ez működne, de a közösségben szinte mindenki az `express` nevet használja, ezért ezt érdemes követni az olvashatóság érdekében.

---

# Mire használjuk az `express` objektumot?

Leggyakrabban egy alkalmazás létrehozására.

```javascript
import express from 'express';

const app = express();
```

Az `express()` függvény egy Express alkalmazást hoz létre.

---

# Egyszerű példa

```javascript
import express from 'express';

const app = express();

app.get('/', (req, res) => {
    res.send('Hello Express!');
});

app.listen(3000);
```

A folyamat:

```text
import express
        │
        ▼
Express betöltése
        │
        ▼
express()
        │
        ▼
Express alkalmazás (app)
        │
        ▼
app.get()
        │
        ▼
app.listen()
```

---

# Miért szükséges az import?

Ha kihagyjuk:

```javascript
const app = express();
```

akkor a program hibát jelez:

```text
ReferenceError: express is not defined
```

Mivel az `express` változó nem létezik.

---

# Az ESM feltétele

Az `import` használatához a projektnek ECMAScript modulokat kell használnia.

A `package.json` fájlban szerepeljen:

```json
{
    "type": "module"
}
```

Ekkor az `import` utasítás használható.

---

# CommonJS megfelelője

Régebbi Node.js projektekben gyakran ezt láthatjuk:

```javascript
const express = require('express');
```

Ez ugyanazt a célt szolgálja: betölti az Express csomagot.

---

# Miért az `import` az ajánlott?

Az újabb Node.js projektekben az **ECMAScript Modules (ESM)** használata ajánlott, mert:

- a JavaScript hivatalos modulrendszere;
- egységes a böngészőkkel;
- jobb eszköztámogatást biztosít;
- a modern Node.js fejlesztés ezt részesíti előnyben.

---

# Kapcsolata a `package.json`-nal

Amikor ezt írjuk:

```javascript
import express from 'express';
```

a Node.js a `package.json` alapján tudja, hogy az Express telepítve van, majd a `node_modules` mappából betölti a megfelelő verziót.

---

# Összefoglalás

A

```javascript
import express from 'express';
```

utasítás feladata az **Express.js csomag betöltése** az aktuális programba. Az `import` kulcsszó az ECMAScript modulrendszer része, az `express` változón keresztül pedig elérhetjük a keretrendszer szolgáltatásait. A betöltés után az `express()` függvénnyel létrehozhatunk egy Express alkalmazást (`app`), amelyre útvonalakat (route-okat), middleware-eket és egyéb szerveroldali funkciókat definiálhatunk. Ez az utasítás gyakorlatilag minden Express.js alkalmazás első lépése.
