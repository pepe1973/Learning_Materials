# Mire használható a `node:path` beépített `Node.js` modul?

A **`node:path`** modul a Node.js egyik beépített modulja, amely **fájl- és könyvtárútvonalak (path-ok) kezelésére** szolgál. Segítségével biztonságosan és platformfüggetlen módon dolgozhatunk útvonalakkal, anélkül hogy kézzel kellene kezelni a különböző operációs rendszerek eltérő elválasztó karaktereit.

Például:

- **Windows:** `C:\Users\Peter\Documents`
- **Linux/macOS:** `/home/peter/Documents`

A `node:path` gondoskodik arról, hogy ugyanaz a JavaScript kód mindkét környezetben helyesen működjön.

---

# A modul importálása

## CommonJS

```javascript
const path = require('path');
```

## ECMAScript Modules (ESM)

```javascript
import path from 'node:path';
```

---

# Mire használható a `node:path`?

A leggyakoribb feladatai:

- útvonalak összefűzése;
- fájlnevek és könyvtárnevek kinyerése;
- fájlkiterjesztések lekérdezése;
- abszolút útvonalak előállítása;
- relatív útvonalak számítása;
- útvonalak normalizálása;
- útvonalak elemzése.

---

# 1. Útvonalak összefűzése (`join()`)

A `join()` több útvonalrészt fűz össze.

```javascript
import path from 'node:path';

const utvonal = path.join('kepek', 'nyar', 'tenger.jpg');

console.log(utvonal);
```

Linux/macOS:

```text
kepek/nyar/tenger.jpg
```

Windows:

```text
kepek\nyar\tenger.jpg
```

A megfelelő elválasztó karaktert a rendszernek megfelelően választja ki.

---

# 2. Abszolút útvonal készítése (`resolve()`)

```javascript
import path from 'node:path';

const utvonal = path.resolve('kepek', 'kutya.jpg');

console.log(utvonal);
```

Lehetséges eredmény:

Linux:

```text
/home/peter/projekt/kepek/kutya.jpg
```

Windows:

```text
C:\Users\Peter\projekt\kepek\kutya.jpg
```

---

# 3. A fájlnév lekérdezése (`basename()`)

```javascript
import path from 'node:path';

console.log(path.basename('/home/peter/dokumentumok/adat.txt'));
```

Kimenet:

```text
adat.txt
```

---

Kiterjesztés nélkül:

```javascript
console.log(path.basename('adat.txt', '.txt'));
```

Kimenet:

```text
adat
```

---

# 4. A könyvtár neve (`dirname()`)

```javascript
import path from 'node:path';

console.log(path.dirname('/home/peter/adat.txt'));
```

Kimenet:

```text
/home/peter
```

---

# 5. A fájl kiterjesztése (`extname()`)

```javascript
import path from 'node:path';

console.log(path.extname('foto.jpg'));
```

Kimenet:

```text
.jpg
```

Másik példa:

```javascript
console.log(path.extname('archiv.tar.gz'));
```

Kimenet:

```text
.gz
```

> **Megjegyzés:** Az `extname()` mindig az **utolsó** kiterjesztést adja vissza.

---

# 6. Útvonal normalizálása (`normalize()`)

```javascript
import path from 'node:path';

console.log(path.normalize('kepek//nyar/../tel'));
```

Kimenet:

```text
kepek/tel
```

A `normalize()`:

- eltávolítja a felesleges `/` vagy `\` jeleket;
- feldolgozza a `.` és `..` elemeket.

---

# 7. Útvonal felbontása (`parse()`)

```javascript
import path from 'node:path';

const adat = path.parse('/home/peter/foto.jpg');

console.log(adat);
```

Eredmény:

```javascript
{
  root: "/",
  dir: "/home/peter",
  base: "foto.jpg",
  ext: ".jpg",
  name: "foto"
}
```

---

# 8. Útvonal összeállítása (`format()`)

A `parse()` ellentéte.

```javascript
import path from 'node:path';

const utvonal = path.format({
    dir: '/home/peter',
    name: 'kep',
    ext: '.png',
});

console.log(utvonal);
```

Kimenet:

```text
/home/peter/kep.png
```

---

# 9. Relatív útvonal meghatározása (`relative()`)

```javascript
import path from 'node:path';

console.log(path.relative('/home/peter', '/home/peter/projekt/index.js'));
```

Kimenet:

```text
projekt/index.js
```

---

# 10. Az aktuális elválasztó karakter (`sep`)

```javascript
import path from 'node:path';

console.log(path.sep);
```

Linux:

```text
/
```

Windows:

```text
\
```

---

# 11. A környezeti változók elválasztója (`delimiter`)

```javascript
import path from 'node:path';

console.log(path.delimiter);
```

Linux:

```text
:
```

Windows:

```text
;
```

Ezt például a `PATH` környezeti változó feldolgozásakor használhatjuk.

---

# 12. Platformspecifikus objektumok

A `path` modul külön objektumokat is biztosít:

```javascript
path.posix;
path.win32;
```

Példa:

```javascript
import path from 'node:path';

console.log(path.win32.basename('C:\\Users\\Peter\\adat.txt'));
```

Kimenet:

```text
adat.txt
```

---

# Gyakorlati példa

Egy konfigurációs fájl elérési útjának elkészítése:

```javascript
import path from 'node:path';

const konfiguracio = path.join('config', 'adatbazis.json');

console.log(konfiguracio);
```

Windows alatt:

```text
config\adatbazis.json
```

Linux alatt:

```text
config/adatbazis.json
```

Nem kell külön figyelni az operációs rendszerre.

---

# A legfontosabb függvények

| Függvény      | Feladata                      |
| ------------- | ----------------------------- |
| `join()`      | Útvonalrészek összefűzése     |
| `resolve()`   | Abszolút útvonal készítése    |
| `basename()`  | Fájlnév lekérdezése           |
| `dirname()`   | Könyvtár neve                 |
| `extname()`   | Fájlkiterjesztés              |
| `normalize()` | Útvonal normalizálása         |
| `parse()`     | Útvonal felbontása objektummá |
| `format()`    | Objektumból útvonal készítése |
| `relative()`  | Relatív útvonal meghatározása |

---

# `join()` vagy `resolve()`?

Ez az egyik leggyakoribb kérdés a `node:path` modullal kapcsolatban.

| `join()`                                                  | `resolve()`                                                            |
| --------------------------------------------------------- | ---------------------------------------------------------------------- |
| Egyszerűen összefűzi az útvonalrészeket.                  | Mindig egy abszolút útvonalat állít elő.                               |
| Nem feltétlenül eredményez abszolút útvonalat.            | Az aktuális munkakönyvtárból (`process.cwd()`) indul ki, ha szükséges. |
| Gyakran használják fájlnevek és mappák összekapcsolására. | Gyakran használják teljes fájlútvonalak meghatározására.               |

Példa:

```javascript
import path from 'node:path';

console.log(path.join('kepek', 'macska.jpg'));
// kepek/macska.jpg (vagy Windows alatt: kepek\macska.jpg)

console.log(path.resolve('kepek', 'macska.jpg'));
// /aktuális/mappa/kepek/macska.jpg
```

---

# Összefoglalás

A **`node:path`** modul a Node.js egyik legfontosabb segédmodulja. Lehetővé teszi a fájl- és könyvtárútvonalak biztonságos, platformfüggetlen kezelését. Használatával elkerülhetők a Windows és a Linux/macOS közötti eltérésekből adódó hibák, és egyszerűen végezhetünk olyan műveleteket, mint az útvonalak összefűzése, elemzése vagy abszolút útvonalak előállítása.

A `node:path` különösen hasznos, ha alkalmazásunk fájlokat kezel, konfigurációs állományokat tölt be, vagy különböző operációs rendszereken is futnia kell.
