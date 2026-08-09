# Hogyan lehet saját eseményt készíteni `Node.js` esetén?

A **Node.js-ben saját eseményeket** a **`node:events`** modul **`EventEmitter`** osztályának segítségével hozhatunk létre. Ez lehetővé teszi, hogy alkalmazásunk különböző részei **egymástól függetlenül kommunikáljanak** eseményeken keresztül.

A saját események használatának három alapvető lépése van:

1. létrehozunk egy `EventEmitter` objektumot;
2. regisztrálunk egy vagy több eseménykezelőt (`on()` vagy `once()`);
3. kiváltjuk az eseményt az `emit()` metódussal.

---

# 1. Egyszerű saját esemény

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

### Mi történik?

1. Létrejön egy `EventEmitter`.
2. Regisztráljuk a `hello` eseményt.
3. Az `emit("hello")` kiváltja az eseményt.
4. Lefut a callback függvény.

---

# Az esemény működése

```text
EventEmitter
      │
      ▼
on("hello", callback)
      │
      ▼
emit("hello")
      │
      ▼
callback lefut
```

---

# 2. Saját esemény paraméterrel

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('koszon', (nev) => {
    console.log(`Szia ${nev}!`);
});

emitter.emit('koszon', 'Péter');
```

Kimenet:

```text
Szia Péter!
```

Az `emit()` második paramétere kerül átadásra a callback függvénynek.

---

# 3. Több paraméter átadása

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('osszead', (a, b) => {
    console.log(a + b);
});

emitter.emit('osszead', 25, 17);
```

Kimenet:

```text
42
```

---

# 4. Objektum átadása

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('userCreated', (user) => {
    console.log(user.name);
    console.log(user.age);
});

emitter.emit('userCreated', {
    name: 'Anna',
    age: 28,
});
```

Kimenet:

```text
Anna
28
```

---

# 5. Több eseménykezelő ugyanarra az eseményre

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('start', () => {
    console.log('Első.');
});

emitter.on('start', () => {
    console.log('Második.');
});

emitter.on('start', () => {
    console.log('Harmadik.');
});

emitter.emit('start');
```

Kimenet:

```text
Első.
Második.
Harmadik.
```

Egy eseményhez tetszőleges számú figyelő tartozhat.

---

# 6. Egyszer lefutó esemény

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.once('login', () => {
    console.log('Bejelentkezés.');
});

emitter.emit('login');
emitter.emit('login');
```

Kimenet:

```text
Bejelentkezés.
```

A `once()` csak az első eseménynél fut le.

---

# 7. Saját osztály készítése

Az `EventEmitter` örökölhető.

```javascript
import { EventEmitter } from 'node:events';

class Downloader extends EventEmitter {
    start() {
        console.log('Letöltés...');

        this.emit('finished');
    }
}

const d = new Downloader();

d.on('finished', () => {
    console.log('A letöltés befejeződött.');
});

d.start();
```

Kimenet:

```text
Letöltés...
A letöltés befejeződött.
```

---

# 8. Valós példa – rendelés feldolgozása

```javascript
import { EventEmitter } from 'node:events';

const order = new EventEmitter();

order.on('created', (customer) => {
    console.log(`${customer} rendelése rögzítve.`);
});

order.on('created', () => {
    console.log('Email elküldve.');
});

order.on('created', () => {
    console.log('Raktár értesítve.');
});

order.emit('created', 'Kovács Anna');
```

Kimenet:

```text
Kovács Anna rendelése rögzítve.
Email elküldve.
Raktár értesítve.
```

Egyetlen esemény több különböző műveletet is elindíthat.

---

# 9. Hibakezelő esemény

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('error', (err) => {
    console.log('Hiba:', err.message);
});

emitter.emit('error', new Error('Nem sikerült a mentés.'));
```

Kimenet:

```text
Hiba: Nem sikerült a mentés.
```

> **Fontos:** Az `error` esemény különleges. Ha kiváltod, de nincs hozzá eseménykezelő (`on("error", ...)`), akkor a Node.js kivételt dobhat és leállíthatja a programot.

---

# 10. Eseménykezelő eltávolítása

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

function hello() {
    console.log('Hello!');
}

emitter.on('hello', hello);

emitter.off('hello', hello);

emitter.emit('hello');
```

Mivel a figyelőt eltávolítottuk, nem történik semmi.

---

# Egy tipikus esemény életciklusa

```text
Program indul
      │
      ▼
EventEmitter létrejön
      │
      ▼
on("save", callback)
      │
      ▼
emit("save")
      │
      ▼
callback lefut
      │
      ▼
A program folytatódik
```

---

# Mikor érdemes saját eseményeket használni?

Saját események különösen hasznosak, ha:

- egy művelet befejeződéséről több komponensnek is tudnia kell;
- lazán csatolt (loosely coupled) alkalmazást szeretnél építeni;
- plugineket vagy bővíthető rendszert készítesz;
- naplózást, értesítést vagy statisztikagyűjtést szeretnél egy központi eseményhez kapcsolni.

Például:

- felhasználó regisztrált;
- rendelés elkészült;
- fájl feltöltése befejeződött;
- új üzenet érkezett;
- fizetés sikeres volt.

---

# A legfontosabb metódusok

| Metódus                | Feladata                              |
| ---------------------- | ------------------------------------- |
| `new EventEmitter()`   | Új eseménykezelő objektum létrehozása |
| `on()`                 | Eseményfigyelő regisztrálása          |
| `once()`               | Egyszer lefutó figyelő regisztrálása  |
| `emit()`               | Esemény kiváltása                     |
| `off()`                | Eseményfigyelő eltávolítása           |
| `removeAllListeners()` | Az összes figyelő eltávolítása        |

---

# Összefoglalás

A Node.js-ben saját eseményeket a **`node:events`** modul **`EventEmitter`** osztályával készíthetünk. A folyamat egyszerű: létrehozunk egy `EventEmitter` példányt, regisztráljuk az eseménykezelőket az `on()` vagy `once()` metódussal, majd az `emit()` metódussal kiváltjuk az eseményt.

A saját események segítségével az alkalmazás különböző részei egymástól függetlenül működhetnek együtt. Ez tisztább, könnyebben karbantartható és jól bővíthető programstruktúrát eredményez, ezért az eseményvezérelt programozás a Node.js egyik legfontosabb tervezési mintája.
