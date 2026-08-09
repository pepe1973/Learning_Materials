# Mi az `event loop` és az `aszinkronitás` kapcsolata `Node.js` esetén?

Az **Event Loop (eseményciklus)** és az **aszinkronitás** a Node.js működésének két egymást kiegészítő alapfogalma.

- Az **aszinkronitás** azt jelenti, hogy a program **nem várakozik** egy hosszabb ideig tartó művelet befejeződésére.
- Az **Event Loop** pedig az a mechanizmus, amely gondoskodik arról, hogy **a befejeződött aszinkron műveletekhez tartozó kód a megfelelő időben lefusson**.

Egyszerűen megfogalmazva:

> **Az aszinkronitás elindítja a hosszabb műveleteket a háttérben, az Event Loop pedig visszahozza az eredményüket a JavaScript programba.**

---

# Miért van szükség Event Loopra?

A JavaScript **egyszálú (single-threaded)**.

Ez azt jelenti, hogy egyszerre csak **egy JavaScript utasítás** hajtható végre.

Ha minden művelet szinkron lenne:

```text
Program indul
      │
      ▼
Fájl olvasása
      │
      ▼
5 másodperc várakozás
      │
      ▼
Program folytatódik
```

A program ezalatt semmi mást nem tudna csinálni.

---

# Az aszinkron működés

Node.js-ben inkább ez történik:

```text
Program indul
      │
      ▼
Fájl olvasása elindul
      │
      ▼
Program tovább fut
      │
      ▼
Fájl elkészül
      │
      ▼
Event Loop meghívja a callbacket
```

---

# Az Event Loop szerepe

Az Event Loop folyamatosan ismétli a következő lépéseket:

```text
while (program fut) {

    figyeli az eseményeket;

    ha egy aszinkron művelet elkészült {

        végrehajtja
        a hozzá tartozó callbacket;

    }

}
```

---

# Az aszinkron művelet életciklusa

```text
JavaScript kód
      │
      ▼
Aszinkron művelet indul
      │
      ▼
Node.js háttérben dolgozik
      │
      ▼
JavaScript más feladatokat végez
      │
      ▼
A művelet elkészül
      │
      ▼
Event Queue
      │
      ▼
Event Loop
      │
      ▼
Callback / Promise / await folytatása
```

---

# Példa 1 – Fájl olvasása

```javascript
import fs from 'node:fs';

console.log('1');

fs.readFile('hello.txt', 'utf8', (err, data) => {
    console.log(data);
});

console.log('2');
```

Kimenet:

```text
1
2
Hello Node.js!
```

## Mi történik?

### 1.

```text
readFile()
```

elindítja a fájl olvasását.

---

### 2.

A Node.js háttérben dolgozik.

---

### 3.

A JavaScript tovább fut.

```text
console.log("2")
```

---

### 4.

A fájl elkészül.

---

### 5.

Az Event Loop meghívja a callbacket.

```text
console.log(data)
```

---

# Példa 2 – Időzítő

```javascript
console.log('Start');

setTimeout(() => {
    console.log('Timer');
}, 2000);

console.log('End');
```

Kimenet:

```text
Start
End
Timer
```

### Mi történt?

```text
setTimeout()

↓

Node.js időzítőt indít

↓

Program tovább fut

↓

2 másodperc letelik

↓

Event Loop

↓

Callback lefut
```

---

# Példa 3 – Promise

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

↓

JavaScript tovább fut

↓

Call Stack kiürül

↓

Event Loop

↓

.then()
```

---

# Példa 4 – async/await

```javascript
async function main() {
    console.log('A');

    await Promise.resolve();

    console.log('B');
}

main();

console.log('C');
```

Kimenet:

```text
A
C
B
```

Az `await` nem állítja meg a Node.js működését.

Csak a `main()` függvény várakozik.

---

# Példa 5 – HTTP szerver

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    console.log('Új kérés');

    res.end('Hello');
});

server.listen(3000);
```

Mi történik?

```text
Szerver várakozik

↓

HTTP kérés

↓

request esemény

↓

Event Loop

↓

Callback
```

---

# Az Event Loop nélkül

Ha nem lenne Event Loop:

```text
Fájl olvasása

↓

A program vár

↓

Semmi más nem történik
```

Ez nagyon lassú lenne.

---

# Az Event Loop-val

```text
Fájl olvasása

↓

Program dolgozik tovább

↓

Új HTTP kérés

↓

Időzítő lejár

↓

DNS válasz érkezik

↓

Fájl elkészül

↓

Event Loop sorban végrehajtja
a callbackeket
```

---

# Az Event Loop és a Call Stack

Az Event Loop csak akkor futtat új callbacket, ha a Call Stack üres.

```javascript
console.log('1');

setTimeout(() => {
    console.log('2');
}, 0);

console.log('3');
```

Kimenet:

```text
1
3
2
```

A `setTimeout(..., 0)` nem azt jelenti, hogy a callback azonnal lefut.

A callback csak akkor hajtható végre, amikor:

- letelt a minimális várakozási idő;
- a Call Stack kiürült.

---

# Az Event Loop főbb fázisai

A Node.js Event Loop több egymást követő fázisban dolgozik:

```text
┌─────────────────────────┐
│ Timers                  │
├─────────────────────────┤
│ Pending Callbacks       │
├─────────────────────────┤
│ Idle / Prepare          │
├─────────────────────────┤
│ Poll                    │
├─────────────────────────┤
│ Check                   │
├─────────────────────────┤
│ Close Callbacks         │
└─────────────────────────┘
```

A legfontosabbak:

| Fázis  | Mit kezel?                      |
| ------ | ------------------------------- |
| Timers | `setTimeout()`, `setInterval()` |
| Poll   | fájlműveletek, hálózati I/O     |
| Check  | `setImmediate()`                |
| Close  | kapcsolatok lezárása            |

---

# Mire nem képes az Event Loop?

Ha a JavaScript hosszú ideig CPU-igényes feladatot végez:

```javascript
while (true) {}
```

akkor:

```text
Call Stack

↓

nem ürül ki

↓

Event Loop nem dolgozhat

↓

Minden esemény várakozik
```

Ezért CPU-igényes feladatokat célszerű **Worker Threadekben** vagy külön folyamatokban futtatni.

---

# Az Event Loop és az aszinkronitás kapcsolata

```text
Aszinkron művelet indul
          │
          ▼
Node.js háttérben dolgozik
          │
          ▼
JavaScript más feladatokat végez
          │
          ▼
A művelet elkészül
          │
          ▼
Event Queue
          │
          ▼
Event Loop
          │
          ▼
Callback / Promise / await folytatása
          │
          ▼
Program tovább fut
```

---

# Összefoglalás

Az **aszinkronitás** és az **Event Loop** együtt alkotják a Node.js működésének alapját. Az aszinkronitás lehetővé teszi, hogy a hosszabb ideig tartó I/O műveletek – például fájlolvasás, adatbázis-lekérdezés vagy HTTP kérés – ne blokkolják a JavaScript kód végrehajtását. Az **Event Loop** pedig folyamatosan figyeli, hogy ezek a műveletek mikor fejeződnek be, és amikor a JavaScript végrehajtási verem (Call Stack) szabaddá válik, végrehajtja a hozzájuk tartozó callbackeket vagy folytatja a Promise-okhoz és `async`/`await`-hez kapcsolódó kódot.

Ennek a két mechanizmusnak az együttműködése teszi lehetővé, hogy a Node.js egyetlen JavaScript szál használata mellett is nagy teljesítményű, nem blokkoló, I/O-intenzív alkalmazásokat – például webszervereket, API-kat vagy valós idejű rendszereket – tudjon kiszolgálni.
