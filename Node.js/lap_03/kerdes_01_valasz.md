# Mire használható a `node:fs` beépített `Node.js` modul?

A **`node:fs`** (File System) a Node.js egyik legfontosabb beépített modulja. Segítségével fájlokat és könyvtárakat kezelhetünk, például létrehozhatunk, olvashatunk, módosíthatunk, átnevezhetünk vagy törölhetünk fájlokat és mappákat.

A `node:` előtag azt jelzi, hogy **beépített Node.js modulról** van szó. Bár a `fs` név önmagában is működik, ESM (ECMAScript Modules) esetén ajánlott a `node:fs` használata.

---

# A `node:fs` főbb feladatai

A `node:fs` modul számos fájl- és könyvtárműveletet támogat:

- Fájlok olvasása
- Fájlok írása
- Fájlok létrehozása
- Fájlok módosítása
- Fájlok törlése
- Könyvtárak létrehozása
- Könyvtárak törlése
- Könyvtárak tartalmának listázása
- Fájlok átnevezése
- Fájlok másolása
- Fájlok áthelyezése (átnevezéssel)
- Fájlok adatainak (méret, dátum, jogosultságok) lekérdezése

---

# A modul importálása

## CommonJS

```javascript
const fs = require('fs');
```

## ECMAScript Modules (ESM)

```javascript
import fs from 'node:fs';
```

---

# 1. Fájl olvasása (szinkron)

```javascript
import fs from 'node:fs';

const tartalom = fs.readFileSync('adat.txt', 'utf8');

console.log(tartalom);
```

Ha az `adat.txt` tartalma:

```text
Hello Node.js!
```

A kimenet:

```text
Hello Node.js!
```

A `readFileSync()` blokkolja a program futását, amíg a fájl be nem olvasódik.

---

# 2. Fájl olvasása (aszinkron)

```javascript
import fs from 'node:fs';

fs.readFile('adat.txt', 'utf8', (hiba, adat) => {
    if (hiba) {
        console.error(hiba);
        return;
    }

    console.log(adat);
});
```

Az aszinkron változat nem állítja meg a program futását, ezért nagyobb teljesítményű alkalmazásoknál ezt érdemes használni.

---

# 3. Fájl írása

```javascript
import fs from 'node:fs';

fs.writeFileSync('naplo.txt', 'Első sor');
```

Ha a fájl nem létezik, létrejön. Ha már létezik, a tartalma felülíródik.

---

# 4. Szöveg hozzáfűzése egy fájlhoz

```javascript
import fs from 'node:fs';

fs.appendFileSync('naplo.txt', '\nMásodik sor');
```

Eredmény:

```text
Első sor
Második sor
```

---

# 5. Fájl létezésének ellenőrzése

```javascript
import fs from 'node:fs';

if (fs.existsSync('adat.txt')) {
    console.log('A fájl létezik.');
}
```

> **Megjegyzés:** Az `existsSync()` egyszerű ellenőrzésekre megfelelő. Összetettebb alkalmazásokban gyakran célszerű közvetlenül megpróbálni a műveletet, és a hibát (`try...catch` vagy callback/Promise hiba) kezelni.

---

# 6. Fájl törlése

```javascript
import fs from 'node:fs';

fs.unlinkSync('naplo.txt');
```

---

# 7. Fájl átnevezése

```javascript
import fs from 'node:fs';

fs.renameSync('regi.txt', 'uj.txt');
```

---

# 8. Fájl másolása

```javascript
import fs from 'node:fs';

fs.copyFileSync('forras.txt', 'masolat.txt');
```

---

# 9. Könyvtár létrehozása

```javascript
import fs from 'node:fs';

fs.mkdirSync('dokumentumok');
```

---

# 10. Könyvtár tartalmának lekérdezése

```javascript
import fs from 'node:fs';

const fajlok = fs.readdirSync('.');

console.log(fajlok);
```

Például:

```text
[
  "app.js",
  "package.json",
  "adat.txt"
]
```

---

# 11. Fájl adatainak lekérdezése

```javascript
import fs from 'node:fs';

const info = fs.statSync('adat.txt');

console.log(info.size);
console.log(info.isFile());
console.log(info.isDirectory());
```

Lehetséges kimenet:

```text
128
true
false
```

---

# 12. Könyvtár törlése

```javascript
import fs from 'node:fs';

fs.rmdirSync('ures_mappa');
```

Ez a metódus csak üres könyvtárak törlésére használható.

---

# Szinkron és aszinkron műveletek

A legtöbb `fs` függvénynek két változata van:

| Szinkron           | Aszinkron      |
| ------------------ | -------------- |
| `readFileSync()`   | `readFile()`   |
| `writeFileSync()`  | `writeFile()`  |
| `appendFileSync()` | `appendFile()` |
| `renameSync()`     | `rename()`     |
| `unlinkSync()`     | `unlink()`     |
| `mkdirSync()`      | `mkdir()`      |
| `readdirSync()`    | `readdir()`    |
| `statSync()`       | `stat()`       |

- **Szinkron (`Sync`)**: megvárja a művelet befejezését, ezért egyszerűbb, de blokkolja a futást.
- **Aszinkron**: a művelet a háttérben zajlik, így a program közben más feladatokat is végezhet.

---

# Promise-alapú használat

A modern Node.js-ben gyakran a `node:fs/promises` modult használják, amely `Promise`-okat ad vissza, és jól együttműködik az `async`/`await` szintaxissal.

```javascript
import { readFile } from 'node:fs/promises';

async function beolvas() {
    try {
        const tartalom = await readFile('adat.txt', 'utf8');
        console.log(tartalom);
    } catch (hiba) {
        console.error(hiba);
    }
}

beolvas();
```

---

# Összefoglalás

| Művelet              | Függvény                           |
| -------------------- | ---------------------------------- |
| Fájl olvasása        | `readFile()`, `readFileSync()`     |
| Fájl írása           | `writeFile()`, `writeFileSync()`   |
| Fájl bővítése        | `appendFile()`, `appendFileSync()` |
| Fájl törlése         | `unlink()`, `unlinkSync()`         |
| Fájl átnevezése      | `rename()`, `renameSync()`         |
| Fájl másolása        | `copyFile()`, `copyFileSync()`     |
| Könyvtár létrehozása | `mkdir()`, `mkdirSync()`           |
| Könyvtár listázása   | `readdir()`, `readdirSync()`       |
| Fájl adatai          | `stat()`, `statSync()`             |

A `node:fs` modul az egyik leggyakrabban használt Node.js modul, mivel szinte minden szerveroldali alkalmazásnak szüksége van valamilyen fájl- vagy könyvtárműveletre. Kis segédprogramokban a `Sync` metódusok is megfelelőek lehetnek, de webszerverek és nagyobb alkalmazások esetén általában az **aszinkron** vagy a **Promise-alapú** API használata javasolt, mert ezek nem blokkolják az eseménykezelő ciklust (Event Loop).
