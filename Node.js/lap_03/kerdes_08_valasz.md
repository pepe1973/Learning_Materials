# Mire használható a `node:events` beépített `Node.js` modul?

A **`node:events`** modul a Node.js egyik alapvető beépített modulja. Feladata az **eseményvezérelt programozás (Event-Driven Programming)** támogatása, vagyis lehetővé teszi, hogy objektumok eseményeket bocsássanak ki, amelyekre a program különböző részei reagálhatnak.

A modul központi eleme az **`EventEmitter`** osztály, amelyre a Node.js számos más beépített modulja (például a `node:http`, a `node:net`, a `node:stream` és a `node:process`) is épül.

---

# Mire használható a `node:events` modul?

A modul segítségével:

- saját eseményeket hozhatunk létre;
- eseménykezelőket (listenereket) regisztrálhatunk;
- eseményeket válthatunk ki;
- adatokat adhatunk át az eseményekkel;
- egyszer lefutó eseményeket kezelhetünk;
- eltávolíthatjuk a már regisztrált eseménykezelőket.

---

# A modul importálása

## ECMAScript Modules (ESM)

```javascript
import { EventEmitter } from 'node:events';
```

## CommonJS

```javascript
const { EventEmitter } = require('node:events');
```

---

# 1. Egyszerű esemény létrehozása

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('hello', () => {
    console.log('Hello Node.js!');
});

emitter.emit('hello');
```

Kimenet:

```text
Hello Node.js!
```

**Magyarázat**

- `on()` → eseményfigyelő regisztrálása.
- `emit()` → esemény kiváltása.

---

# 2. Esemény paraméterekkel

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('login', (nev) => {
    console.log(`${nev} bejelentkezett.`);
});

emitter.emit('login', 'Péter');
```

Kimenet:

```text
Péter bejelentkezett.
```

---

# 3. Több paraméter átadása

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('osszead', (a, b) => {
    console.log(a + b);
});

emitter.emit('osszead', 15, 25);
```

Kimenet:

```text
40
```

---

# 4. Több eseménykezelő ugyanarra az eseményre

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('start', () => {
    console.log('Első művelet.');
});

emitter.on('start', () => {
    console.log('Második művelet.');
});

emitter.emit('start');
```

Kimenet:

```text
Első művelet.
Második művelet.
```

---

# 5. Egyszer lefutó esemény (`once()`)

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.once('welcome', () => {
    console.log('Ez csak egyszer jelenik meg.');
});

emitter.emit('welcome');
emitter.emit('welcome');
```

Kimenet:

```text
Ez csak egyszer jelenik meg.
```

---

# 6. Eseménykezelő eltávolítása (`off()`)

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

function koszon() {
    console.log('Szia!');
}

emitter.on('hello', koszon);

emitter.off('hello', koszon);

emitter.emit('hello');
```

Kimenet:

```text

```

Semmi sem történik, mert a kezelőt eltávolítottuk.

---

# 7. Eseménykezelők számának lekérdezése

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('hello', () => {});
emitter.on('hello', () => {});

console.log(emitter.listenerCount('hello'));
```

Kimenet:

```text
2
```

---

# 8. Az összes eseménynév lekérdezése

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('start', () => {});
emitter.on('stop', () => {});

console.log(emitter.eventNames());
```

Kimenet:

```text
[ 'start', 'stop' ]
```

---

# 9. Az összes figyelő eltávolítása

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('hello', () => {
    console.log('Hello!');
});

emitter.removeAllListeners('hello');

emitter.emit('hello');
```

Nem történik semmi.

---

# 10. Saját osztály készítése `EventEmitter` öröklésével

```javascript
import { EventEmitter } from 'node:events';

class Letoltes extends EventEmitter {
    start() {
        console.log('Letöltés...');

        this.emit('kesz');
    }
}

const letoltes = new Letoltes();

letoltes.on('kesz', () => {
    console.log('A letöltés befejeződött.');
});

letoltes.start();
```

Kimenet:

```text
Letöltés...
A letöltés befejeződött.
```

---

# 11. Hibakezelés (`error` esemény)

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('error', (err) => {
    console.log(err.message);
});

emitter.emit('error', new Error('Valami hiba történt.'));
```

Kimenet:

```text
Valami hiba történt.
```

> **Fontos:** Az `error` esemény különleges. Ha nincs hozzá eseménykezelő regisztrálva, a Node.js kivételt dobhat és leállíthatja a programot.

---

# 12. Gyakorlati példa: rendelés feldolgozása

```javascript
import { EventEmitter } from 'node:events';

const rendeles = new EventEmitter();

rendeles.on('uj', (nev) => {
    console.log(`${nev} új rendelést adott le.`);
});

rendeles.on('uj', () => {
    console.log('Értesítés elküldve.');
});

rendeles.emit('uj', 'Anna');
```

Kimenet:

```text
Anna új rendelést adott le.
Értesítés elküldve.
```

---

# A legfontosabb metódusok

| Metódus                | Feladata                                   |
| ---------------------- | ------------------------------------------ |
| `on()`                 | Eseményfigyelő regisztrálása               |
| `once()`               | Egyszer lefutó eseményfigyelő              |
| `emit()`               | Esemény kiváltása                          |
| `off()`                | Eseményfigyelő eltávolítása                |
| `removeAllListeners()` | Minden eseményfigyelő eltávolítása         |
| `listenerCount()`      | Figyelők számának lekérdezése              |
| `eventNames()`         | Regisztrált események neveinek lekérdezése |

---

# Hol használja a Node.js a `node:events` modult?

Számos beépített modul erre épül:

| Modul                | Példa események                 |
| -------------------- | ------------------------------- |
| `node:http`          | `request`, `close`, `listening` |
| `node:fs` (streamek) | `data`, `end`, `error`          |
| `node:net`           | `connect`, `close`              |
| `node:process`       | `exit`, `beforeExit`            |
| `node:readline`      | `line`, `close`                 |

---

# Mikor érdemes használni?

A `node:events` modult akkor érdemes használni, ha:

- egy alkalmazás különböző részei egymástól függetlenül reagáljanak eseményekre;
- egy művelet befejeződéséről több komponensnek is értesülnie kell;
- saját eseményvezérelt API-t szeretnénk készíteni;
- bővíthető, lazán csatolt alkalmazásarchitektúrát szeretnénk kialakítani.

---

# Összefoglalás

A **`node:events`** modul a Node.js eseménykezelő rendszerének alapja. Az **`EventEmitter`** osztály segítségével saját eseményeket hozhatunk létre, eseményfigyelőket regisztrálhatunk, adatokat adhatunk át az eseményekkel, valamint kezelhetjük és eltávolíthatjuk az eseménykezelőket.

Ez a modul kulcsszerepet játszik a Node.js eseményvezérelt működésében, és számos beépített modul is erre épül. Ennek köszönhetően a Node.js hatékonyan tud reagálni különböző eseményekre, miközben a program felépítése rugalmas és jól bővíthető marad.
