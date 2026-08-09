# Hogyan tudunk fájlokat írni `Node.js` segítségével?

A Node.js-ben fájlok írására a **`node:fs`** (File System) modul vagy annak Promise-alapú változata, a **`node:fs/promises`** modul használható.

A fájlírás történhet:

- **szinkron módon** (`writeFileSync()`);
- **aszinkron módon callbackkel** (`writeFile()`);
- **Promise-alapon** (`fs/promises.writeFile()`);
- **stream segítségével**, ha nagy mennyiségű adatot kell folyamatosan kiírni (`createWriteStream()`).

Általában a modern Node.js alkalmazásokban a **`node:fs/promises`** és az `async`/`await` használata ajánlott.

---

# 1. A `node:fs/promises` modul importálása

## ECMAScript Modules (ESM)

```javascript
import fs from 'node:fs/promises';
```

## CommonJS

```javascript
const fs = require('node:fs/promises');
```

---

# 2. Fájl írása (`writeFile()`)

A legegyszerűbb mód egy fájl létrehozására vagy felülírására:

```javascript
import fs from 'node:fs/promises';

await fs.writeFile('hello.txt', 'Hello Node.js!');

console.log('A fájl elkészült.');
```

Ha a `hello.txt` nem létezik, létrejön.

Ha már létezik, a tartalma felülíródik.

A fájl tartalma:

```text
Hello Node.js!
```

---

# 3. UTF-8 karakterkódolás megadása

Szöveges fájlok esetén célszerű megadni a karakterkódolást.

```javascript
import fs from 'node:fs/promises';

await fs.writeFile('hello.txt', 'Árvíztűrő tükörfúrógép', 'utf8');
```

---

# 4. Hibakezelés

```javascript
import fs from 'node:fs/promises';

try {
    await fs.writeFile('hello.txt', 'Sikeres mentés.');

    console.log('Kész.');
} catch (err) {
    console.error(err.message);
}
```

---

# 5. Objektum mentése JSON fájlba

```javascript
import fs from 'node:fs/promises';

const szemely = {
    nev: 'Anna',
    kor: 28,
};

await fs.writeFile(
    'adat.json',

    JSON.stringify(szemely, null, 4),
);
```

A létrejövő fájl:

```json
{
    "nev": "Anna",
    "kor": 28
}
```

A `null, 4` paraméter hatására a JSON szépen formázott lesz.

---

# 6. Szinkron fájlírás (`writeFileSync()`)

```javascript
import fs from 'node:fs';

fs.writeFileSync('hello.txt', 'Szinkron írás.');

console.log('Kész.');
```

A program megvárja, amíg az írás teljesen befejeződik.

---

# 7. Callback-alapú fájlírás

```javascript
import fs from 'node:fs';

fs.writeFile(
    'hello.txt',

    'Callback példa',

    (err) => {
        if (err) {
            console.error(err);
            return;
        }

        console.log('Mentés kész.');
    },
);
```

Ez a régebbi Node.js programokban gyakori megoldás.

---

# 8. Adatok hozzáfűzése egy fájlhoz (`appendFile()`)

A `writeFile()` felülírja a fájl teljes tartalmát.

Ha inkább hozzá szeretnénk fűzni:

```javascript
import fs from 'node:fs/promises';

await fs.appendFile(
    'naplo.txt',

    'Új sor\n',
);
```

Ha a fájl nem létezik, automatikusan létrejön.

---

# 9. Több sor hozzáfűzése

```javascript
import fs from 'node:fs/promises';

await fs.appendFile(
    'naplo.txt',

    `Első sor
Második sor
Harmadik sor
`,
);
```

---

# 10. Nagy fájl írása streammel

Ha sok adatot kell folyamatosan kiírni:

```javascript
import fs from 'node:fs';

const stream = fs.createWriteStream('nagyfajl.txt');

stream.write('Első sor\n');
stream.write('Második sor\n');
stream.write('Harmadik sor\n');

stream.end();
```

A stream fokozatosan írja az adatokat a fájlba, ezért memóriahatékony.

---

# 11. Bináris fájl írása

```javascript
import fs from 'node:fs/promises';

const buffer = Buffer.from([72, 101, 108, 108, 111]);

await fs.writeFile('adat.bin', buffer);
```

---

# 12. Relatív és abszolút útvonal

Relatív útvonal:

```javascript
await fs.writeFile('hello.txt', 'Hello');
```

Abszolút útvonal:

```javascript
await fs.writeFile('C:\\projekt\\hello.txt', 'Hello');
```

Platformfüggetlen megoldás:

```javascript
import fs from 'node:fs/promises';
import path from 'node:path';

const fajl = path.join(process.cwd(), 'hello.txt');

await fs.writeFile(fajl, 'Hello!');
```

---

# 13. Gyakori hibák

## Nincs jogosultság

```text
EACCES: permission denied
```

A program nem írhat a megadott helyre.

---

## Nem létező mappa

```javascript
await fs.writeFile('adatok/hello.txt', 'Hello');
```

Ha az `adatok` mappa nem létezik:

```text
ENOENT: no such file or directory
```

Megoldás:

```javascript
import fs from 'node:fs/promises';

await fs.mkdir('adatok', { recursive: true });

await fs.writeFile('adatok/hello.txt', 'Hello');
```

---

# A különböző írási módok összehasonlítása

| Módszer                   | Aszinkron | Felülír | Hozzáfűz   | Ajánlott              |
| ------------------------- | --------- | ------- | ---------- | --------------------- |
| `writeFileSync()`         | ✖         | ✔       | ✖          | Egyszerű programokhoz |
| `writeFile()`             | ✔         | ✔       | ✖          | Régebbi kódokban      |
| `fs/promises.writeFile()` | ✔         | ✔       | ✖          | **Igen**              |
| `appendFile()`            | ✔         | ✖       | ✔          | Naplózáshoz           |
| `createWriteStream()`     | ✔         | ✔       | Folyamatos | Nagy fájlokhoz        |

---

# Mikor melyiket használjuk?

- **`fs/promises.writeFile()`** – kisebb és közepes méretű fájlok létrehozására vagy felülírására.
- **`appendFile()`** – ha új adatokat szeretnénk hozzáfűzni egy meglévő fájlhoz (például naplófájlok esetén).
- **`createWriteStream()`** – nagy mennyiségű adat folyamatos kiírására.
- **`writeFileSync()`** – egyszerű segédprogramokban vagy inicializáláskor, amikor nem gond, hogy a program megvárja az írás befejezését.

---

# Összefoglalás

A Node.js több lehetőséget kínál fájlok írására. A modern alkalmazásokban a **`node:fs/promises`** modul `writeFile()` metódusa és az `async`/`await` használata a legkényelmesebb és legáttekinthetőbb megoldás. Ez automatikusan létrehozza a fájlt, ha még nem létezik, illetve felülírja annak tartalmát, ha már létezik.

Ha a meglévő tartalom megőrzése mellett szeretnénk új adatokat hozzáadni, az **`appendFile()`** használata a megfelelő választás. Nagy méretű fájlok vagy folyamatos adatfolyamok esetén pedig a **`createWriteStream()`** biztosítja a legjobb teljesítményt és a legalacsonyabb memóriahasználatot.
