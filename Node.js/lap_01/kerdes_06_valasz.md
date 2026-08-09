# Hogyan lehet használni az `ECMAScript Modules (ESM)` modulrendszert?

Az **ECMAScript Modules (ESM)** a JavaScript hivatalos modulrendszere. Segítségével a programot több, egymástól független fájlra bonthatjuk, amelyek között egyszerűen megoszthatók a függvények, objektumok, osztályok és változók.

Az ESM a modern JavaScript szabvány része, ezért **a böngészők és a Node.js is támogatják**.

Az ESM két legfontosabb kulcsszava:

- **`export`** – értékek exportálása.
- **`import`** – más modulok importálása.

---

# Az ESM engedélyezése Node.js-ben

Az ESM használatához két lehetőség közül választhatunk.

## 1. A `package.json` állományban

A leggyakoribb megoldás a következő beállítás:

```json
{
    "type": "module"
}
```

Ekkor minden `.js` fájl automatikusan ESM-modulként működik.

---

## 2. `.mjs` kiterjesztés használata

Ha nem szeretnénk módosítani a `package.json` fájlt, akkor használhatjuk a `.mjs` kiterjesztést.

Például:

```text
app.mjs
```

Ebben az esetben a Node.js automatikusan ESM-modulnak tekinti a fájlt.

---

# 1. Egyetlen függvény exportálása

**koszon.js**

```javascript
export function koszon(nev) {
    return `Szia, ${nev}!`;
}
```

Felhasználás:

**app.js**

```javascript
import { koszon } from './koszon.js';

console.log(koszon('Péter'));
```

### Kimenet

```text
Szia, Péter!
```

---

# 2. Default export

Ha egy modulnak csak egy fő eleme van, célszerű **default exportot** használni.

**koszon.js**

```javascript
export default function (nev) {
    return `Szia, ${nev}!`;
}
```

Felhasználás:

```javascript
import koszon from './koszon.js';

console.log(koszon('Anna'));
```

### Kimenet

```text
Szia, Anna!
```

Default export esetén az importált név szabadon választható.

```javascript
import udvozol from './koszon.js';
```

Ez is teljesen helyes.

---

# 3. Több függvény exportálása

**matematika.js**

```javascript
export function osszead(a, b) {
    return a + b;
}

export function kivon(a, b) {
    return a - b;
}

export function szoroz(a, b) {
    return a * b;
}
```

Felhasználás:

```javascript
import { osszead, kivon, szoroz } from './matematika.js';

console.log(osszead(5, 3));
console.log(kivon(10, 6));
console.log(szoroz(4, 7));
```

---

# 4. Exportálás a fájl végén

Sokan ezt a stílust részesítik előnyben.

```javascript
function osszead(a, b) {
    return a + b;
}

function kivon(a, b) {
    return a - b;
}

export { osszead, kivon };
```

Importálás:

```javascript
import { osszead, kivon } from './matematika.js';
```

---

# 5. Objektum exportálása

```javascript
export const szemely = {
    nev: 'Péter',
    eletkor: 28,
    varos: 'Szeged',
};
```

Felhasználás:

```javascript
import { szemely } from './szemely.js';

console.log(szemely.nev);
```

---

# 6. Osztály exportálása

```javascript
export class Auto {
    constructor(marka) {
        this.marka = marka;
    }

    indit() {
        console.log(`${this.marka} elindult.`);
    }
}
```

Felhasználás:

```javascript
import { Auto } from './Auto.js';

const auto = new Auto('Toyota');

auto.indit();
```

### Kimenet

```text
Toyota elindult.
```

---

# 7. Importálás más néven (alias)

Ha az eredeti név túl hosszú vagy ütközik egy másik névvel, használhatunk álnevet.

```javascript
import { osszead as add } from './matematika.js';

console.log(add(2, 3));
```

---

# 8. Minden export importálása

```javascript
import * as matek from './matematika.js';

console.log(matek.osszead(4, 6));
console.log(matek.szoroz(3, 5));
```

---

# 9. Beépített Node.js modulok használata

A Node.js beépített moduljai is importálhatók ESM használatával.

```javascript
import fs from 'node:fs';

const tartalom = fs.readFileSync('pelda.txt', 'utf8');

console.log(tartalom);
```

Vagy:

```javascript
import path from 'node:path';

console.log(path.basename('/projekt/index.js'));
```

### Kimenet

```text
index.js
```

A `node:` előtag egyértelműen jelzi, hogy **beépített Node.js modulról** van szó. Bár sok esetben nélküle is működik, használata ajánlott.

---

# Fontos különbség a CommonJS-hez képest

CommonJS esetén elegendő volt ezt írni:

```javascript
require('./matematika');
```

ESM használatakor viszont **meg kell adni a fájl kiterjesztését is**:

```javascript
import { osszead } from './matematika.js';
```

Ez a Node.js ESM egyik fontos sajátossága.

---

# CommonJS és ESM ugyanabban a projektben

A Node.js képes együtt kezelni a két modulrendszert, de ez odafigyelést igényel. Például egy ESM-modul nem használhatja közvetlenül a `require()` függvényt, míg egy CommonJS-modul nem tudja minden esetben egyszerűen importálni az ESM-modulokat. Emiatt célszerű egy projekten belül következetesen **egy modulrendszert használni**.

---

# Mikor használjuk az ESM-et?

Az ESM használata ajánlott:

- új Node.js projektekben;
- böngészőben futó JavaScript esetén;
- modern keretrendszerek (React, Vue, Angular, Svelte stb.) használatakor;
- olyan projektekben, ahol fontos a szabványos JavaScript támogatása.

---

# Összefoglalás

Az **ECMAScript Modules (ESM)** a JavaScript hivatalos modulrendszere, amely az `import` és `export` kulcsszavakat használja. Segítségével könnyen szervezhetők a programok kisebb, újrafelhasználható modulokra. Az ESM támogatja a név szerinti és az alapértelmezett (_default_) exportot, valamint lehetőséget biztosít aliasok és teljes modulok importálására is. Mivel a böngészők és a Node.js egyaránt támogatják, napjainkban ez számít a modern JavaScript-fejlesztés ajánlott modulrendszerének.
