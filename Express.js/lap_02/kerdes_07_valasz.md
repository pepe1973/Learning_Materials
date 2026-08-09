# Mi a szerepe az `app.js` és a `server.js` állománynak az webszerver működésében?

Az **`app.js`** és a **`server.js`** fájlok szerepe nem kötelező az Express.js-ben, de **széles körben alkalmazott minta**, amely szétválasztja az alkalmazás konfigurációját a szerver indításától.

Ennek a felosztásnak több előnye is van:

- áttekinthetőbb projektstruktúra;
- könnyebb tesztelhetőség;
- egyszerűbb karbantartás;
- ugyanaz az Express alkalmazás többféleképpen is indítható (például HTTP vagy HTTPS szerverként).

---

# Az egyszerű megoldás

Kis projektekben minden egy fájlban található.

```text
server.js
```

Például:

```javascript
import express from 'express';

const app = express();

app.get('/', (req, res) => {
    res.send('Hello!');
});

app.listen(3000);
```

Ez teljesen megfelelő gyakorlóprojektekhez.

---

# Nagyobb projektek

Nagyobb alkalmazásoknál célszerű kettéválasztani a feladatokat.

```text
server.js
      │
      ▼
   app.js
      │
      ▼
Express alkalmazás
```

---

# Az `app.js` feladata

Az **`app.js`** létrehozza és konfigurálja az Express alkalmazást.

Itt általában:

- létrejön az `app` objektum;
- regisztráljuk a middleware-eket;
- beállítjuk a statikus fájlokat;
- betöltjük a route-okat;
- konfiguráljuk a sablonmotort (ha használunk);
- beállítjuk a hibakezelést.

**Fontos:** az `app.js` **nem indítja el a szervert**.

---

## Példa `app.js`

```javascript
import express from 'express';

const app = express();

app.use(express.json());

app.use(express.static('public'));

app.get('/', (req, res) => {
    res.send('Hello Express!');
});

export default app;
```

A fájl végén:

```javascript
export default app;
```

visszaadja az elkészített Express alkalmazást.

---

# Az `server.js` feladata

A **`server.js`** feladata:

- importálni az `app.js`-t;
- kiválasztani a portot;
- elindítani a szervert.

Példa:

```javascript
import app from './app.js';

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`A szerver fut a ${PORT} porton.`);
});
```

Itt történik meg a webszerver tényleges elindítása.

---

# A két fájl együtt

```text
server.js

    │

    ▼

import app

    │

    ▼

app.js

    │

    ▼

express()

    │

    ▼

Middleware

    │

    ▼

Route-ok

    │

    ▼

Visszaadja az app objektumot

    │

    ▼

server.js

    │

    ▼

app.listen()

    │

    ▼

HTTP szerver
```

---

# Melyik fájl mit tartalmaz?

## app.js

```javascript
const app = express();

app.use(...);

app.set(...);

app.get(...);

app.post(...);

export default app;
```

Feladata:

- Express konfigurálása.

---

## server.js

```javascript
import app from "./app.js";

app.listen(...);
```

Feladata:

- a szerver indítása.

---

# Miért jó ez a szétválasztás?

## 1. Könnyebb tesztelés

Ha az alkalmazás külön fájlban van:

```javascript
import app from './app.js';
```

akkor tesztprogramok közvetlenül importálhatják az alkalmazást anélkül, hogy valóban elindítanák a szervert.

---

## 2. Könnyebb karbantartás

A konfiguráció és az indítás külön helyen található.

Nem keveredik:

- middleware;
- route;
- szerverindítás.

---

## 3. Több szerver is használhatja ugyanazt az alkalmazást

Például:

```text
             app.js
                │
      ┌─────────┴─────────┐
      ▼                   ▼
 HTTP szerver        HTTPS szerver
```

Mindkettő ugyanazt az Express alkalmazást használhatja.

---

## 4. Különböző környezetek

Például:

```text
app.js

↓

Fejlesztői szerver

↓

Teszt szerver

↓

Éles szerver
```

Mindegyik ugyanazt az alkalmazást indíthatja.

---

# Kapcsolata a Node.js HTTP szerverrel

A háttérben ez történik:

```javascript
import http from 'node:http';

const server = http.createServer(app);

server.listen(3000);
```

Az Express ezt elrejti előlünk.

---

# A teljes folyamat

```text
Program indul

      │

      ▼

server.js

      │

      ▼

import app.js

      │

      ▼

express()

      │

      ▼

Middleware-ek

      │

      ▼

Route-ok

      │

      ▼

Visszatér az app objektum

      │

      ▼

app.listen()

      │

      ▼

HTTP szerver indul

      │

      ▼

HTTP kérések fogadása
```

---

# Kis projekt vs. nagy projekt

### Kis projekt

```text
server.js

↓

Minden egy fájlban
```

---

### Nagy projekt

```text
server.js

↓

app.js

↓

routes/

↓

controllers/

↓

models/

↓

middleware/
```

Ez a felépítés sokkal könnyebben bővíthető.

---

# Összefoglalás

Az **`app.js`** és a **`server.js`** szerepének szétválasztása az Express.js alkalmazások egyik bevált gyakorlata. Az **`app.js`** feladata az Express alkalmazás létrehozása és konfigurálása: itt történik a middleware-ek, az útvonalak, a statikus fájlok és egyéb beállítások regisztrálása, majd az alkalmazás exportálása. A **`server.js`** ezzel szemben csak az alkalmazás indításáért felel: importálja az `app.js`-ben létrehozott alkalmazást, meghatározza a portot, és az `app.listen()` meghívásával elindítja a HTTP szervert. Ez a felosztás áttekinthetőbbé teszi a projektet, megkönnyíti a tesztelést, és lehetővé teszi, hogy ugyanazt az Express alkalmazást különböző környezetekben vagy akár különböző típusú szerverekkel is felhasználjuk.
