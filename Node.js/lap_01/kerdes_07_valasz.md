# Milyen modulokat használ a `Node.js`?

A **Node.js** moduláris felépítésű. Ez azt jelenti, hogy a különböző funkciókat modulokba szervezi, amelyeket szükség szerint lehet használni. A Node.js moduljai három fő csoportba sorolhatók:

1. **Beépített (Core) modulok**
2. **Saját (User-defined) modulok**
3. **Külső (Third-party) modulok**

---

# 1. Beépített (Core) modulok

Ezek a Node.js részei, ezért **nem kell külön telepíteni** őket. Egyszerűen importálhatók.

Példa (CommonJS):

```javascript
const fs = require('fs');
```

Példa (ESM):

```javascript
import fs from 'node:fs';
```

## Legfontosabb beépített modulok

| Modul            | Feladata                               |
| ---------------- | -------------------------------------- |
| `fs`             | Fájlok és könyvtárak kezelése          |
| `path`           | Fájl- és könyvtárútvonalak kezelése    |
| `http`           | HTTP szerver készítése                 |
| `https`          | HTTPS szerver készítése                |
| `url`            | URL-ek feldolgozása                    |
| `os`             | Operációs rendszer információi         |
| `events`         | Eseménykezelés (`EventEmitter`)        |
| `stream`         | Adatfolyamok kezelése                  |
| `buffer`         | Bináris adatok kezelése                |
| `crypto`         | Titkosítás és hash-elés                |
| `timers`         | Időzítők (`setTimeout`, `setInterval`) |
| `process`        | Az aktuális Node.js folyamat kezelése  |
| `util`           | Segédfüggvények                        |
| `child_process`  | Külső folyamatok indítása              |
| `worker_threads` | Többszálú feldolgozás                  |
| `net`            | TCP kapcsolatok                        |
| `dns`            | DNS lekérdezések                       |
| `zlib`           | Tömörítés                              |
| `readline`       | Konzolos bemenet kezelése              |

---

## Példa: `fs`

```javascript
const fs = require('fs');

const tartalom = fs.readFileSync('adat.txt', 'utf8');

console.log(tartalom);
```

---

## Példa: `path`

```javascript
const path = require('path');

console.log(path.basename('/home/user/file.txt'));
```

Kimenet:

```text
file.txt
```

---

## Példa: `os`

```javascript
const os = require('os');

console.log(os.platform());
console.log(os.arch());
```

---

## Példa: `http`

```javascript
const http = require('http');

http.createServer((req, res) => {
    res.end('Hello!');
}).listen(3000);
```

---

# 2. Saját (User-defined) modulok

Ezeket a fejlesztő készíti az alkalmazás részeként.

## Példa

**matematika.js**

```javascript
function osszead(a, b) {
    return a + b;
}

module.exports = { osszead };
```

**app.js**

```javascript
const matek = require('./matematika');

console.log(matek.osszead(4, 7));
```

---

# 3. Külső (Third-party) modulok

Ezeket más fejlesztők készítik, és általában az **npm** segítségével telepíthetők.

Telepítés:

```bash
npm install express
```

Használat:

```javascript
const express = require('express');

const app = express();
```

---

## Gyakori külső modulok

| Modul          | Mire használható?                            |
| -------------- | -------------------------------------------- |
| `express`      | Webszerver és REST API fejlesztés            |
| `mongoose`     | MongoDB kezelése                             |
| `mysql2`       | MySQL adatbázis-kezelés                      |
| `pg`           | PostgreSQL kezelése                          |
| `sqlite3`      | SQLite adatbázis-kezelés                     |
| `dotenv`       | Környezeti változók betöltése `.env` fájlból |
| `jsonwebtoken` | JWT tokenek létrehozása és ellenőrzése       |
| `bcrypt`       | Jelszavak biztonságos hash-elése             |
| `cors`         | CORS fejlécek kezelése                       |
| `nodemon`      | Fejlesztés közbeni automatikus újraindítás   |
| `axios`        | HTTP kérések küldése                         |
| `socket.io`    | Valós idejű kommunikáció (WebSocket)         |
| `multer`       | Fájlfeltöltés kezelése                       |
| `joi`          | Adatvalidálás                                |
| `winston`      | Naplózás (logging)                           |

---

# CommonJS és ESM importálás

## CommonJS

```javascript
const fs = require('fs');
const path = require('path');
```

---

## ECMAScript Modules (ESM)

```javascript
import fs from 'node:fs';
import path from 'node:path';
```

A `node:` előtag egyértelművé teszi, hogy beépített Node.js modulról van szó. Használata ajánlott ESM esetén.

---

# A modulok kapcsolata

```text
                 Node.js modulok
                       │
        ┌──────────────┼──────────────┐
        │              │              │
        ▼              ▼              ▼
 Beépített        Saját modulok    Külső modulok
 (Core)           (User-defined)   (Third-party)
        │              │              │
        ▼              ▼              ▼
 fs              matematika.js     express
 path            auth.js           mongoose
 http            utils.js          dotenv
 os              database.js       bcrypt
 crypto          logger.js         axios
```

---

# Összefoglalás

| Modultípus               | Telepítés szükséges?   | Példák                                   |
| ------------------------ | ---------------------- | ---------------------------------------- |
| **Beépített (Core)**     | ✖ Nem                  | `fs`, `path`, `http`, `os`, `crypto`     |
| **Saját (User-defined)** | ✖ Nem                  | `./math.js`, `./database.js`             |
| **Külső (Third-party)**  | ✔ Igen (`npm install`) | `express`, `dotenv`, `mongoose`, `axios` |

A Node.js ereje a moduláris felépítésében rejlik: a beépített modulok biztosítják az alapvető rendszerfunkciókat, a saját modulok segítik a kód szervezését és újrafelhasználását, míg a külső modulok révén szinte bármilyen funkció könnyen hozzáadható az alkalmazáshoz.
