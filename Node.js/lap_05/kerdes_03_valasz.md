# Mi a `promise`-ok és az `aszinkronitás` kapcsolata `Node.js` esetén?

A **Promise (ígéret)** és az **aszinkronitás** szorosan összefügg a Node.js-ben. A Promise-ok azért jöttek létre, hogy **egyszerűbbé és áttekinthetőbbé tegyék az aszinkron műveletek kezelését**, valamint kiváltsák a sokszor nehezen követhető callback-alapú megoldásokat.

Egyszerűen megfogalmazva:

> Egy **Promise** egy olyan objektum, amely egy **még be nem fejezett aszinkron művelet eredményét** képviseli.

A Promise nem maga hajtja végre az aszinkron műveletet, hanem **annak későbbi eredményét reprezentálja**.

---

# Mi a kapcsolat az aszinkronitással?

Amikor egy aszinkron művelet elindul:

- a JavaScript nem várakozik;
- a Node.js a háttérben végrehajtja a műveletet;
- a Promise "emlékszik" arra, hogy a művelet még folyamatban van;
- amikor elkészül, a Promise automatikusan értesíti a programot.

---

# Az aszinkron működés Promise segítségével

```text
Program indul
      │
      ▼
Aszinkron művelet indul
      │
      ▼
Promise létrejön
      │
      ▼
A JavaScript tovább fut
      │
      ▼
A művelet elkészül
      │
      ▼
Promise teljesül
      │
      ▼
.then() vagy await fut le
```

---

# Callback helyett Promise

## Callback

```javascript
import fs from 'node:fs';

fs.readFile('hello.txt', 'utf8', (err, data) => {
    if (err) {
        console.error(err);
        return;
    }

    console.log(data);
});
```

---

## Promise

```javascript
import fs from 'node:fs/promises';

fs.readFile('hello.txt', 'utf8')
    .then((data) => {
        console.log(data);
    })
    .catch((err) => {
        console.error(err);
    });
```

A működés ugyanaz, de a Promise olvashatóbb és könnyebben láncolható.

---

# A Promise állapotai

Egy Promise három állapot valamelyikében lehet.

```text
              Pending
                 │
      ┌──────────┴──────────┐
      ▼                     ▼
 Fulfilled             Rejected
```

## 1. Pending

A művelet még folyamatban van.

```text
Fájl olvasása...
```

---

## 2. Fulfilled

A művelet sikeresen befejeződött.

```text
A fájl elkészült.
```

---

## 3. Rejected

Hiba történt.

```text
A fájl nem található.
```

---

# Egyszerű Promise

```javascript
const promise = new Promise((resolve, reject) => {
    resolve('Siker!');
});

promise.then((result) => {
    console.log(result);
});
```

Kimenet:

```text
Siker!
```

---

# Hiba kezelése

```javascript
const promise = new Promise((resolve, reject) => {
    reject(new Error('Valami hiba történt.'));
});

promise.catch((err) => {
    console.log(err.message);
});
```

Kimenet:

```text
Valami hiba történt.
```

---

# Saját Promise

```javascript
function letoltes() {
    return new Promise((resolve) => {
        setTimeout(() => {
            resolve('Letöltés kész.');
        }, 2000);
    });
}

letoltes().then((result) => {
    console.log(result);
});
```

Kimenet:

```text
Letöltés kész.
```

---

# Több `.then()`

```javascript
Promise.resolve(5)

    .then((x) => x * 2)

    .then((x) => x + 10)

    .then(console.log);
```

Kimenet:

```text
20
```

Minden `.then()` az előző eredményét kapja meg.

---

# Promise és Event Loop

A Promise is aszinkron módon működik.

```javascript
console.log('1');

Promise.resolve()

    .then(() => {
        console.log('2');
    });

console.log('3');
```

Kimenet:

```text
1
3
2
```

Mi történik?

```text
Promise létrejön
        │
        ▼
A JavaScript tovább fut
        │
        ▼
Call Stack kiürül
        │
        ▼
Promise callback lefut
```

---

# Promise fájlolvasással

```javascript
import fs from 'node:fs/promises';

console.log('Start');

fs.readFile('hello.txt', 'utf8')

    .then((text) => {
        console.log(text);
    });

console.log('End');
```

Kimenet:

```text
Start
End
Hello Node.js!
```

---

# Promise és async/await

A `await` valójában Promise-okra épül.

```javascript
import fs from 'node:fs/promises';

async function main() {
    const text = await fs.readFile('hello.txt', 'utf8');

    console.log(text);
}

main();
```

A `readFile()` Promise-t ad vissza.

Az `await` megvárja annak teljesülését **az adott `async` függvényen belül**, miközben a Node.js továbbra is képes más aszinkron feladatokat kezelni.

---

# Több Promise egyszerre

```javascript
const p1 = Promise.resolve('A');
const p2 = Promise.resolve('B');
const p3 = Promise.resolve('C');

Promise.all([p1, p2, p3])

    .then(console.log);
```

Kimenet:

```text
[ 'A', 'B', 'C' ]
```

A `Promise.all()` akkor teljesül, amikor az összes Promise sikeresen befejeződött.

---

# Promise.race()

```javascript
const p1 = new Promise((resolve) => setTimeout(() => resolve('Első'), 1000));

const p2 = new Promise((resolve) => setTimeout(() => resolve('Második'), 2000));

Promise.race([p1, p2])

    .then(console.log);
```

Kimenet:

```text
Első
```

Az elsőként teljesülő Promise eredménye lesz a végeredmény.

---

# Callback és Promise összehasonlítása

## Callback

```javascript
readFile(() => {
    writeFile(() => {
        rename(() => {
            console.log('Kész');
        });
    });
});
```

---

## Promise

```javascript
readFile()
    .then(writeFile)

    .then(rename)

    .then(() => {
        console.log('Kész');
    });
```

A Promise-ok segítségével elkerülhető a **Callback Hell** (mélyen egymásba ágyazott callbackek).

---

# Promise és async/await összehasonlítása

## Promise

```javascript
readFile().then((data) => {
    console.log(data);
});
```

---

## async/await

```javascript
const data = await readFile();

console.log(data);
```

Az `async`/`await` a Promise-ok kényelmesebb szintaktikai formája.

---

# Mikor használjunk Promise-okat?

Promise-ok használata ajánlott:

- fájlműveleteknél (`node:fs/promises`);
- adatbázis-kezelésnél;
- HTTP API hívásoknál;
- hálózati kommunikációnál;
- több aszinkron művelet összehangolásánál.

---

# Összefoglalás

A **Promise** egy olyan objektum, amely egy **aszinkron művelet jövőbeli eredményét** képviseli. A Node.js elindítja az aszinkron műveletet, miközben a JavaScript kód tovább fut. Amikor a művelet sikeresen befejeződik vagy hibával végződik, a Promise állapota megváltozik, és lefutnak a hozzá tartozó `.then()` vagy `.catch()` kezelők. Az `async`/`await` ugyanerre a mechanizmusra épül, csak olvashatóbb szintaxist biztosít.

A Promise-ok egyszerűbbé teszik az aszinkron programozást, megkönnyítik a hibakezelést és lehetővé teszik több aszinkron művelet áttekinthető összekapcsolását, ezért a modern Node.js alkalmazásokban ezek használata javasolt a callback-alapú megoldások helyett.
