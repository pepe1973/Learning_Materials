# Mire használható a `node:url` beépített `Node.js` modul?

A **`node:url`** modul a Node.js egyik beépített modulja, amely **URL-ek létrehozására, elemzésére és kezelésére** szolgál. Segítségével könnyen feldolgozhatjuk a webcímeket, lekérdezhetjük azok részeit (protokoll, hosztnév, útvonal, lekérdezési paraméterek stb.), illetve új URL-eket is összeállíthatunk.

A modern Node.js-ben a `node:url` modul elsősorban a **WHATWG URL API**-t biztosítja, amely megegyezik a böngészőkben használt `URL` objektummal.

---

# A modul importálása

## CommonJS

```javascript
const { URL } = require('node:url');
```

## ECMAScript Modules (ESM)

```javascript
import { URL } from 'node:url';
```

> **Megjegyzés:** A `URL` osztály a modern Node.js-ben globálisan is elérhető, ezért sok esetben importálás nélkül is használható. Oktatási célból azonban célszerű a `node:url` modulból importálni.

---

# Mire használható a `node:url`?

A leggyakoribb feladatai:

- URL-ek elemzése;
- URL-ek létrehozása;
- URL-részek lekérdezése;
- lekérdezési paraméterek (`query`) kezelése;
- paraméterek hozzáadása és módosítása;
- relatív URL-ek feloldása;
- fájlnevek URL-lé alakítása és visszaalakítása.

---

# 1. URL létrehozása

```javascript
import { URL } from 'node:url';

const url = new URL('https://example.com:8080/termekek?id=15#leiras');

console.log(url);
```

A `URL` objektum automatikusan feldolgozza a webcímet.

---

# 2. A protokoll lekérdezése

```javascript
import { URL } from 'node:url';

const url = new URL('https://example.com');

console.log(url.protocol);
```

Kimenet:

```text
https:
```

---

# 3. A hosztnév lekérdezése

```javascript
console.log(url.hostname);
```

Kimenet:

```text
example.com
```

---

# 4. A port lekérdezése

```javascript
const url = new URL('https://example.com:8080');

console.log(url.port);
```

Kimenet:

```text
8080
```

---

# 5. Az útvonal lekérdezése

```javascript
const url = new URL('https://example.com/konyvek/programozas');

console.log(url.pathname);
```

Kimenet:

```text
/konyvek/programozas
```

---

# 6. A lekérdezési paraméterek (`search`)

```javascript
const url = new URL('https://example.com/?id=15&nev=Anna');

console.log(url.search);
```

Kimenet:

```text
?id=15&nev=Anna
```

---

# 7. Paraméterek olvasása (`searchParams`)

```javascript
const url = new URL('https://example.com/?id=15&nev=Anna');

console.log(url.searchParams.get('id'));

console.log(url.searchParams.get('nev'));
```

Kimenet:

```text
15
Anna
```

---

# 8. Paraméter hozzáadása

```javascript
const url = new URL('https://example.com');

url.searchParams.append('oldal', '2');

console.log(url.href);
```

Kimenet:

```text
https://example.com/?oldal=2
```

---

# 9. Paraméter módosítása

```javascript
const url = new URL('https://example.com?id=5');

url.searchParams.set('id', '20');

console.log(url.href);
```

Kimenet:

```text
https://example.com/?id=20
```

---

# 10. Paraméter törlése

```javascript
const url = new URL('https://example.com?id=5&nev=Anna');

url.searchParams.delete('nev');

console.log(url.href);
```

Kimenet:

```text
https://example.com/?id=5
```

---

# 11. Az URL teljes címe

```javascript
console.log(url.href);
```

Példa:

```text
https://example.com:8080/termekek?id=15
```

---

# 12. A hash rész

```javascript
const url = new URL('https://example.com/#kapcsolat');

console.log(url.hash);
```

Kimenet:

```text
#kapcsolat
```

---

# 13. Relatív URL feloldása

```javascript
import { URL } from 'node:url';

const url = new URL('api/felhasznalok', 'https://example.com/');

console.log(url.href);
```

Kimenet:

```text
https://example.com/api/felhasznalok
```

---

# 14. Fájlútvonal URL-lé alakítása (`pathToFileURL()`)

```javascript
import { pathToFileURL } from 'node:url';

const url = pathToFileURL('C:\\projekt\\index.js');

console.log(url.href);
```

Windows alatt például:

```text
file:///C:/projekt/index.js
```

Linux alatt:

```text
file:///home/peter/projekt/index.js
```

---

# 15. `file:` URL visszaalakítása (`fileURLToPath()`)

```javascript
import { fileURLToPath } from 'node:url';

const utvonal = fileURLToPath('file:///home/peter/projekt/index.js');

console.log(utvonal);
```

Kimenet:

```text
/home/peter/projekt/index.js
```

---

# Gyakorlati példa

Egy HTTP kérés URL-jének feldolgozása:

```javascript
import http from 'node:http';
import { URL } from 'node:url';

http.createServer((req, res) => {
    const url = new URL(req.url, 'http://localhost:3000');

    console.log('Útvonal:', url.pathname);
    console.log('ID:', url.searchParams.get('id'));

    res.end('OK');
}).listen(3000);
```

Ha a böngészőben ezt nyitjuk meg:

```text
http://localhost:3000/konyvek?id=25
```

A konzolon:

```text
Útvonal: /konyvek
ID: 25
```

---

# A legfontosabb tulajdonságok

| Tulajdonság    | Jelentése                     |
| -------------- | ----------------------------- |
| `href`         | A teljes URL                  |
| `protocol`     | Protokoll (`http:`, `https:`) |
| `hostname`     | Hosztnév                      |
| `host`         | Hosztnév és port              |
| `port`         | Portszám                      |
| `pathname`     | Útvonal                       |
| `search`       | Lekérdezési rész              |
| `searchParams` | Lekérdezési paraméterek       |
| `hash`         | Horgonyrész (`#...`)          |
| `origin`       | Protokoll + hoszt + port      |

---

# A legfontosabb metódusok

| Metódus                 | Feladata                          |
| ----------------------- | --------------------------------- |
| `searchParams.get()`    | Paraméter lekérdezése             |
| `searchParams.set()`    | Paraméter módosítása              |
| `searchParams.append()` | Paraméter hozzáadása              |
| `searchParams.delete()` | Paraméter törlése                 |
| `searchParams.has()`    | Paraméter létezésének ellenőrzése |
| `toString()`            | URL szöveges formája              |

---

# Régi (`url.parse()`) és modern (`URL`) API

Régebbi Node.js verziókban gyakran használták a `url.parse()` függvényt:

```javascript
const url = require('node:url');

const adat = url.parse('https://example.com');
```

Ez a megközelítés ma már **örökölt (legacy)**. Új alkalmazásokban a **`URL` osztály** használata ajánlott, mert:

- szabványos (WHATWG URL API);
- megegyezik a böngészők API-jával;
- egyszerűbben kezeli a lekérdezési paramétereket.

---

# Összefoglalás

A **`node:url`** modul a Node.js szabványos eszköze URL-ek kezelésére. Segítségével elemezhetjük és összeállíthatjuk a webcímeket, kezelhetjük a lekérdezési paramétereket, valamint átalakíthatjuk a fájlútvonalakat `file:` URL-ekké és vissza.

Különösen hasznos HTTP szerverek, REST API-k és webes alkalmazások fejlesztésekor, ahol gyakran kell URL-eket feldolgozni vagy módosítani. A modern Node.js alkalmazásokban a **WHATWG `URL` API** használata javasolt, mert ez egységesen működik Node.js-ben és a böngészőkben is.
