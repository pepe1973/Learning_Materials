# Hogyan lehet használni a `CommonJS` modulrendszert?

A **CommonJS (CJS)** a Node.js eredeti modulrendszere. Segítségével a programot több fájlra bonthatjuk, így az áttekinthetőbb, könnyebben karbantartható és újrafelhasználható lesz.

A CommonJS két legfontosabb eleme:

- **`module.exports`** vagy **`exports`** – értékek exportálására.
- **`require()`** – más modulok importálására.

---

## 1. Egy egyszerű függvény exportálása

Tegyük fel, hogy van egy **koszon.js** állomány.

```javascript
// koszon.js

function koszon(nev) {
    return `Szia, ${nev}!`;
}

module.exports = koszon;
```

Ez a modul egyetlen függvényt exportál.

Most hozzunk létre egy másik fájlt.

```javascript
// app.js

const koszon = require('./koszon');

console.log(koszon('Péter'));
```

### Kimenet

```text
Szia, Péter!
```

---

## 2. Több függvény exportálása

Egy modul több függvényt is tartalmazhat.

```javascript
// matematika.js

function osszead(a, b) {
    return a + b;
}

function kivon(a, b) {
    return a - b;
}

module.exports = {
    osszead,
    kivon,
};
```

Felhasználás:

```javascript
// app.js

const matek = require('./matematika');

console.log(matek.osszead(5, 3));
console.log(matek.kivon(10, 4));
```

### Kimenet

```text
8
6
```

---

## 3. Objektum destrukturálása

Ha csak néhány függvényt szeretnénk használni, akkor alkalmazhatjuk a destrukturálást.

```javascript
const { osszead, kivon } = require('./matematika');

console.log(osszead(7, 2));
console.log(kivon(9, 5));
```

Ez rövidebb és áttekinthetőbb.

---

## 4. Az `exports` használata

A `module.exports` helyett használható az `exports` is.

```javascript
// uzenetek.js

exports.hello = function () {
    console.log('Hello');
};

exports.szia = function () {
    console.log('Szia');
};
```

Felhasználás:

```javascript
const uzenetek = require('./uzenetek');

uzenetek.hello();
uzenetek.szia();
```

---

## 5. Objektum exportálása

Nemcsak függvény, hanem bármilyen objektum exportálható.

```javascript
// szemely.js

module.exports = {
    nev: 'Péter',
    eletkor: 28,
    varos: 'Szeged',
};
```

Felhasználás:

```javascript
const szemely = require('./szemely');

console.log(szemely.nev);
console.log(szemely.varos);
```

### Kimenet

```text
Péter
Szeged
```

---

## 6. Osztály exportálása

CommonJS segítségével osztály is exportálható.

```javascript
// Auto.js

class Auto {
    constructor(marka) {
        this.marka = marka;
    }

    indit() {
        console.log(`${this.marka} elindult.`);
    }
}

module.exports = Auto;
```

Felhasználás:

```javascript
const Auto = require('./Auto');

const auto = new Auto('Toyota');

auto.indit();
```

### Kimenet

```text
Toyota elindult.
```

---

## 7. Beépített Node.js modulok használata

A `require()` nemcsak saját modulokat, hanem a Node.js beépített moduljait is képes betölteni.

Például a **`fs`** (File System) modul:

```javascript
const fs = require('fs');

const tartalom = fs.readFileSync('pelda.txt', 'utf8');

console.log(tartalom);
```

Vagy a **`path`** modul:

```javascript
const path = require('path');

console.log(path.basename('/projektek/app/index.js'));
```

### Kimenet

```text
index.js
```

---

## Hogyan működik a `require()`?

Amikor a Node.js végrehajtja a következő utasítást:

```javascript
const matek = require('./matematika');
```

akkor:

1. megkeresi a `matematika.js` fájlt;
2. lefuttatja annak kódját (ha még nem futott);
3. eltárolja a memóriában (cache);
4. visszaadja a `module.exports` értékét.

Ennek köszönhetően ugyanaz a modul csak **egyszer** töltődik be, még akkor is, ha több helyen használjuk.

---

## `module.exports` és `exports` kapcsolata

Kezdetben a két változó ugyanarra az objektumra mutat.

```javascript
exports === module.exports;
```

Ezért működik például:

```javascript
exports.nev = 'Péter';
exports.kor = 28;
```

Viszont a következő **hibás**:

```javascript
exports = {
    nev: 'Péter',
};
```

Ennek oka, hogy ilyenkor az `exports` már nem ugyanarra az objektumra mutat, mint a `module.exports`.

Ha egy teljes objektumot szeretnénk exportálni, mindig ezt használjuk:

```javascript
module.exports = {
    nev: 'Péter',
};
```

---

## Mikor használjuk a CommonJS modult?

A CommonJS ma is gyakori:

- régebbi Node.js projektekben;
- sok npm-csomagban;
- olyan alkalmazásokban, amelyek még nem tértek át az ECMAScript Modules (ESM) használatára.

Új projektek esetén azonban általában már az **ESM (`import` és `export`)** használata ajánlott.

---

## Összefoglalás

A **CommonJS** a Node.js hagyományos modulrendszere. Az exportálás a `module.exports` vagy az `exports`, míg az importálás a `require()` segítségével történik. Segítségével függvényeket, objektumokat, osztályokat és egyéb értékeket oszthatunk meg a program különböző fájljai között. Bár a modern Node.js egyre inkább az **ECMAScript Modules** használatát támogatja, a CommonJS továbbra is széles körben elterjedt, ezért ismerete minden Node.js fejlesztő számára fontos.
