# Mire használható a `node:fs/promise` beépített `Node.js` modul?

A **`node:fs/promises`** modul a **`node:fs`** modul Promise-alapú változata. Ugyanazokat a fájl- és könyvtárműveleteket teszi lehetővé, mint a `node:fs`, de **callback függvények helyett Promise objektumokat ad vissza**, ezért kiválóan használható az `async`/`await` szintaxissal.

A modern Node.js alkalmazásokban ez az ajánlott megoldás, mert a kód olvashatóbb, könnyebben karbantartható és egyszerűbb a hibakezelés.

---

# A `node:fs/promises` főbb feladatai

A modul segítségével:

- fájlokat olvashatunk;
- fájlokat írhatunk;
- fájlokhoz fűzhetünk hozzá adatokat;
- fájlokat másolhatunk;
- fájlokat nevezhetünk át;
- fájlokat törölhetünk;
- könyvtárakat hozhatunk létre;
- könyvtárakat törölhetünk;
- könyvtárak tartalmát listázhatjuk;
- fájlok adatait kérdezhetjük le.

---

# A modul importálása

```javascript
import * as fs from 'node:fs/promises';
```

vagy

```javascript
import { readFile, writeFile } from 'node:fs/promises';
```

---

# 1. Fájl olvasása

```javascript
import { readFile } from 'node:fs/promises';

async function beolvas() {
    try {
        const adat = await readFile('adat.txt', 'utf8');
        console.log(adat);
    } catch (hiba) {
        console.error(hiba.message);
    }
}

beolvas();
```

Ha az `adat.txt` tartalma:

```text
Hello Node.js!
```

A kimenet:

```text
Hello Node.js!
```

---

# 2. Fájl írása

```javascript
import { writeFile } from 'node:fs/promises';

async function mentes() {
    await writeFile('naplo.txt', 'Első sor');
}

mentes();
```

Ha a fájl nem létezik, létrejön.

Ha már létezik, a tartalma felülíródik.

---

# 3. Szöveg hozzáfűzése

```javascript
import { appendFile } from 'node:fs/promises';

async function bovites() {
    await appendFile('naplo.txt', '\nMásodik sor');
}

bovites();
```

Eredmény:

```text
Első sor
Második sor
```

---

# 4. Fájl másolása

```javascript
import { copyFile } from 'node:fs/promises';

async function masolas() {
    await copyFile('forras.txt', 'masolat.txt');
}

masolas();
```

---

# 5. Fájl átnevezése

```javascript
import { rename } from 'node:fs/promises';

async function atnevez() {
    await rename('regi.txt', 'uj.txt');
}

atnevez();
```

---

# 6. Fájl törlése

```javascript
import { unlink } from 'node:fs/promises';

async function torles() {
    await unlink('naplo.txt');
}

torles();
```

---

# 7. Könyvtár létrehozása

```javascript
import { mkdir } from 'node:fs/promises';

async function letrehoz() {
    await mkdir('dokumentumok');
}

letrehoz();
```

Alkönyvtárak automatikus létrehozása:

```javascript
import { mkdir } from 'node:fs/promises';

await mkdir('projekt/src/views', {
    recursive: true,
});
```

---

# 8. Könyvtár tartalmának lekérdezése

```javascript
import { readdir } from 'node:fs/promises';

async function lista() {
    const fajlok = await readdir('.');
    console.log(fajlok);
}

lista();
```

Lehetséges eredmény:

```text
[
  "app.js",
  "package.json",
  "adat.txt"
]
```

---

# 9. Fájl adatainak lekérdezése

```javascript
import { stat } from 'node:fs/promises';

async function adatok() {
    const info = await stat('adat.txt');

    console.log(info.size);
    console.log(info.isFile());
    console.log(info.isDirectory());
}

adatok();
```

Például:

```text
245
true
false
```

---

# 10. Könyvtár törlése

Üres könyvtár törlése:

```javascript
import { rmdir } from 'node:fs/promises';

await rmdir('ures');
```

Modern Node.js verziókban inkább a `rm()` használata ajánlott:

```javascript
import { rm } from 'node:fs/promises';

await rm('ures', {
    recursive: true,
    force: true,
});
```

Ez nemcsak üres, hanem teljes könyvtárstruktúrák törlésére is alkalmas.

---

# 11. Fájl létezésének ellenőrzése

A `node:fs/promises` modul **nem tartalmaz** `exists()` vagy `existsSync()` függvényt.

Helyette célszerű a `stat()` hívását használni:

```javascript
import { stat } from 'node:fs/promises';

try {
    await stat('adat.txt');
    console.log('A fájl létezik.');
} catch {
    console.log('A fájl nem található.');
}
```

Ez a Promise-alapú API-val összhangban lévő megoldás.

---

# 12. Több fájl párhuzamos olvasása

A Promise API jól együttműködik a `Promise.all()` függvénnyel:

```javascript
import { readFile } from 'node:fs/promises';

async function beolvas() {
    const [a, b] = await Promise.all([
        readFile('a.txt', 'utf8'),
        readFile('b.txt', 'utf8'),
    ]);

    console.log(a);
    console.log(b);
}

beolvas();
```

A két fájl olvasása párhuzamosan indul el, ami gyakran gyorsabb, mint egymás után olvasni őket.

---

# `node:fs` és `node:fs/promises` összehasonlítása

| Jellemző                        | `node:fs`        | `node:fs/promises` |
| ------------------------------- | ---------------- | ------------------ |
| Callback API                    | ✔                | ✖                  |
| Promise API                     | ✖                | ✔                  |
| `async/await` támogatás         | Csak burkolással | ✔                  |
| Szinkron (`Sync`) metódusok     | ✔                | ✖                  |
| Modern alkalmazásokhoz ajánlott | Részben          | ✔                  |

---

# Mikor melyiket érdemes használni?

| Helyzet                        | Ajánlott modul               |
| ------------------------------ | ---------------------------- |
| Régi callback-alapú projekt    | `node:fs`                    |
| Új Node.js alkalmazás          | `node:fs/promises`           |
| `async/await` használata       | `node:fs/promises`           |
| Szinkron műveletek szükségesek | `node:fs` (`Sync` metódusok) |

---

# Összefoglalás

A **`node:fs/promises`** modul a `node:fs` korszerű, Promise-alapú változata. Ugyanazokat a fájl- és könyvtárműveleteket kínálja, de callbackek helyett Promise-okat használ, így természetesen illeszkedik az `async`/`await` programozási modellhez.

A legtöbb új Node.js projektben ezt a modult érdemes választani, mert:

- a kód egyszerűbb és áttekinthetőbb;
- a hibakezelés `try...catch` blokkokkal történhet;
- könnyen kombinálható más Promise-alapú műveletekkel (például `Promise.all()` használatával);
- nem blokkolja az eseménykezelő ciklust (Event Loop), ezért jól skálázható szerveroldali alkalmazásokban.
