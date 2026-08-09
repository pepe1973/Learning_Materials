# Milyen modulrendszereket támogat a `Node.js`?

A **Node.js** két hivatalos modulrendszert támogat:

1. **CommonJS (CJS)**
2. **ECMAScript Modules (ESM)**

A modulrendszer célja, hogy a programot kisebb, egymástól független fájlokra (modulokra) lehessen bontani, amelyeket szükség szerint importálhatunk más fájlokba.

---

## 1. CommonJS (CJS)

A **CommonJS** a Node.js eredeti modulrendszere, amelyet a Node.js első verzióitól kezdve használnak.

### Importálás

```javascript
const fs = require('fs');
```

### Exportálás

```javascript
function koszon() {
    console.log('Szia!');
}

module.exports = koszon;
```

vagy

```javascript
exports.koszon = koszon;
```

### Jellemzői

- A `require()` függvényt használja.
- Az exportálás `module.exports` vagy `exports` segítségével történik.
- Szinkron módon tölti be a modulokat.
- Hosszú ideig ez volt a Node.js alapértelmezett modulrendszere.
- Rengeteg régebbi Node.js projekt ma is ezt használja.

---

## 2. ECMAScript Modules (ESM)

Az **ECMAScript Modules (ESM)** a JavaScript hivatalos modulrendszere, amelyet az ECMAScript szabvány vezetett be.

Ma már a Node.js teljes körűen támogatja, és új projektek esetén gyakran ezt ajánlják.

### Importálás

```javascript
import fs from 'node:fs';
```

### Exportálás

```javascript
export function koszon() {
    console.log('Szia!');
}
```

vagy

```javascript
function koszon() {
    console.log('Szia!');
}

export default koszon;
```

### Jellemzői

- Az `import` és `export` kulcsszavakat használja.
- A böngészők is ezt a modultípust támogatják.
- Statikusan elemezhető, ezért a fordítóeszközök (pl. Vite, Webpack, Rollup) könnyebben optimalizálják.
- Ez a modern JavaScript szabvány.

---

## Hogyan használható az ESM a Node.js-ben?

Kétféleképpen lehet engedélyezni:

### 1. A `package.json` állományban

```json
{
    "type": "module"
}
```

Ebben az esetben minden `.js` fájl ESM-modulként működik.

### 2. `.mjs` kiterjesztéssel

```text
app.mjs
```

Ebben az esetben nincs szükség a `"type": "module"` beállításra.

---

## CommonJS és ESM összehasonlítása

| CommonJS                       | ECMAScript Modules                           |
| ------------------------------ | -------------------------------------------- |
| `require()`                    | `import`                                     |
| `module.exports`               | `export`                                     |
| Node.js-ben jelent meg először | Az ECMAScript szabvány része                 |
| Főként régebbi projektekben    | Modern projektekben ajánlott                 |
| Szinkron betöltés              | Statikus importok, hatékonyabb optimalizálás |
| Böngészőben nem natív          | Böngészőben natív támogatás                  |

---

## Melyiket érdemes használni?

- **Régebbi Node.js projektekben** gyakran még **CommonJS** található.
- **Új projektekben** általában az **ECMAScript Modules (ESM)** használata ajánlott, mert ez a JavaScript hivatalos modulrendszere, és a böngészők, valamint a modern fejlesztőeszközök is ezt részesítik előnyben.

---

## Összefoglalás

A Node.js két hivatalos modulrendszert támogat: a **CommonJS** és az **ECMAScript Modules (ESM)** rendszert. A CommonJS a Node.js eredeti megoldása, amely a `require()` és a `module.exports` használatára épül. Az ESM ezzel szemben a JavaScript szabványos modulrendszere, amely az `import` és `export` kulcsszavakat alkalmazza. Napjainkban új Node.js projektek fejlesztésekor az **ESM** használata tekinthető a korszerű és ajánlott megoldásnak.
