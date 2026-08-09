# Mik a `Node.js` és a `böngészőbeli JavaScript` közötti különbségek?

Bár a **Node.js** és a **böngészőben futó JavaScript** ugyanazt a programozási nyelvet (JavaScript/ECMAScript) használják, a futtatási környezetük és a rendelkezésre álló API-k jelentősen eltérnek.

## 1. Futtatási környezet

### Böngésző

A JavaScript a webböngészőben fut (pl. Chrome, Firefox, Edge).

Feladata:

- a weboldal interaktivitásának biztosítása,
- a felhasználói események kezelése,
- a HTML és CSS módosítása.

Példa:

```javascript
document.querySelector('h1').textContent = 'Hello!';
```

Ez csak böngészőben működik.

---

### Node.js

A JavaScript közvetlenül az operációs rendszeren fut.

Feladata:

- webszerver készítése,
- fájlkezelés,
- adatbázis-kezelés,
- háttérfolyamatok futtatása,
- API-k készítése.

Példa:

```javascript
const fs = require('fs');

const szoveg = fs.readFileSync('adat.txt', 'utf8');
console.log(szoveg);
```

Ez böngészőben nem működik.

---

## 2. A globális objektum

| Böngésző | Node.js                                 |
| -------- | --------------------------------------- |
| `window` | `global` (és a szabványos `globalThis`) |

Böngésző:

```javascript
console.log(window.location.href);
```

Node.js:

```javascript
console.log(global);
```

A modern JavaScriptben a `globalThis` mindkét környezetben elérhető.

---

## 3. DOM elérése

### Böngésző

Van DOM (Document Object Model).

Lehet:

- HTML módosítása
- gombokra kattintani
- animációkat készíteni

```javascript
document.body.style.background = 'red';
```

---

### Node.js

Nincs DOM.

Ezért ezek hibát okoznak:

```javascript
document.querySelector('h1');
```

```
ReferenceError: document is not defined
```

---

## 4. Fájlkezelés

### Böngésző

A biztonság érdekében a JavaScript nem férhet hozzá tetszőleges fájlokhoz a felhasználó gépén.

---

### Node.js

Teljes fájlkezelési API áll rendelkezésre.

```javascript
const fs = require('fs');

fs.writeFileSync('teszt.txt', 'Hello');
```

---

## 5. HTTP szerver

### Böngésző

Nem lehet saját HTTP szervert indítani.

---

### Node.js

Egyszerűen készíthető webszerver.

```javascript
const http = require('http');

http.createServer((req, res) => {
    res.end('Hello');
}).listen(3000);
```

---

## 6. Operációs rendszer elérése

### Böngésző

Erősen korlátozott hozzáférés.

Nem lehet:

- folyamatokat indítani,
- könyvtárakat listázni,
- rendszerszintű információkat lekérni.

---

### Node.js

Elérhetők például:

```javascript
const os = require('os');

console.log(os.platform());
console.log(os.cpus());
```

---

## 7. Modulok

### Böngésző

Elsősorban ECMAScript modulokat használ.

```javascript
import { add } from './math.js';
```

---

### Node.js

Két modulrendszert is támogat:

- CommonJS (`require`)
- ECMAScript Modules (`import`)

---

## 8. Telepíthető csomagok

### Böngésző

Nincs beépített csomagkezelő.

A könyvtárakat általában:

- CDN-ről,
- vagy egy build eszköz segítségével használjuk.

---

### Node.js

Beépített csomagkezelője az **npm**, amellyel több százezer csomag telepíthető.

```bash
npm install express
```

---

## 9. Biztonság

### Böngésző

A JavaScript szigorú biztonsági szabályok között fut.

Például:

- Same Origin Policy
- Sandbox
- CORS

A felhasználó gépének védelme elsődleges szempont.

---

### Node.js

A program általában a futtató felhasználó jogosultságaival rendelkezik.

Ezért:

- fájlokat olvashat,
- fájlokat törölhet,
- hálózati kapcsolatokat nyithat.

Ennek megfelelően különösen fontos a megfelelő jogosultságkezelés és a biztonságos kódírás.

---

## 10. Fő felhasználási terület

| Böngésző                        | Node.js                            |
| ------------------------------- | ---------------------------------- |
| Felhasználói felület (Frontend) | Szerveroldali fejlesztés (Backend) |
| DOM kezelés                     | API készítés                       |
| Animációk                       | Adatbázis-kezelés                  |
| Eseménykezelés                  | Fájlkezelés                        |
| Űrlapkezelés                    | Hitelesítés                        |
| Weboldalak interaktivitása      | Háttérfolyamatok                   |

---

## 11. Elérhető API-k

| API            |       Böngésző       |              Node.js              |
| -------------- | :------------------: | :-------------------------------: |
| `document`     |          ✔           |                 ✖                 |
| `window`       |          ✔           |                 ✖                 |
| `fetch()`      |          ✔           | ✔ _(a modern Node.js verziókban)_ |
| `fs`           |          ✖           |                 ✔                 |
| `http`         |          ✖           |                 ✔                 |
| `path`         |          ✖           |                 ✔                 |
| `os`           |          ✖           |                 ✔                 |
| `crypto`       | ✔ _(Web Crypto API)_ |   ✔ _(Node.js `crypto` modul)_    |
| `localStorage` |          ✔           |                 ✖                 |
| `process`      |          ✖           |                 ✔                 |

---

## 12. Egyszerű összehasonlító példa

### Böngésző

```javascript
const gomb = document.querySelector('button');

gomb.addEventListener('click', () => {
    alert('Kattintottál!');
});
```

A program egy weboldalon fut, és a felhasználó kattintására reagál.

---

### Node.js

```javascript
const http = require('http');

http.createServer((req, res) => {
    res.end('Hello Node.js');
}).listen(3000);
```

A program egy HTTP szervert indít, amely a 3000-es porton várja a beérkező kéréseket.

---

# Összefoglalás

| Jellemző                   | Böngészőbeli JavaScript    | Node.js                             |
| -------------------------- | -------------------------- | ----------------------------------- |
| Futtatási környezet        | Böngésző                   | Operációs rendszer                  |
| Fő cél                     | Weboldalak interaktivitása | Szerveroldali és háttéralkalmazások |
| DOM hozzáférés             | ✔                          | ✖                                   |
| HTML/CSS kezelése          | ✔                          | ✖                                   |
| Fájlkezelés                | ✖                          | ✔                                   |
| HTTP szerver indítása      | ✖                          | ✔                                   |
| Operációs rendszer elérése | Korlátozott                | ✔                                   |
| Csomagkezelő               | Nincs beépítve             | npm                                 |
| Modulrendszer              | ESM                        | CommonJS és ESM                     |
| Tipikus feladat            | Frontend                   | Backend                             |

**Lényeg:** a JavaScript nyelv ugyanaz mindkét környezetben, de a köré épített futtatókörnyezet más. A böngésző a weboldalak kezelésére szolgáló API-kat (például DOM és `window`) biztosítja, míg a Node.js olyan szerveroldali API-kat kínál (például `fs`, `http` és `process`), amelyekkel fájlokat kezelhetünk, hálózati szolgáltatásokat építhetünk és közvetlenül együttműködhetünk az operációs rendszerrel.
