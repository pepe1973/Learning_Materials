# Mit értünk `event loop`-on `Node.js` esetén és mi a kapcsolata az eseményekkel?

Az **Event Loop (eseményciklus)** a **Node.js futtatókörnyezetének központi mechanizmusa**, amely folyamatosan figyeli az **eseményeket (events)** és az **aszinkron műveletek befejeződését**, majd a megfelelő időben végrehajtja a hozzájuk tartozó kódot.

Egyszerűen megfogalmazva:

> Az **esemény (event)** azt jelzi, hogy **valami történt**, az **Event Loop** pedig gondoskodik arról, hogy **az eseményhez tartozó eseménykezelő (event listener vagy callback) megfelelő időben lefusson**.

Az Event Loop és az események tehát szorosan összetartoznak.

---

# Az esemény és az Event Loop kapcsolata

Képzeljük el egy étterem működését:

- Az **esemény** az, hogy egy vendég rendel.
- Az **Event Loop** a pincér.
- Az **eseménykezelő** pedig a szakács, aki elkészíti az ételt.

```text
Vendég rendel
      │
      ▼
Esemény keletkezik
      │
      ▼
Event Loop észleli
      │
      ▼
Meghívja az eseménykezelőt
      │
      ▼
A megfelelő kód lefut
```

---

# Mi az esemény?

Az esemény egy olyan jelzés, hogy valami megtörtént.

Például:

- HTTP kérés érkezett.
- Elkészült egy fájl olvasása.
- Lejárt egy időzítő.
- Hiba történt.
- TCP kapcsolat létrejött.
- Egy stream új adatot kapott.

---

# Mi az Event Loop?

Az Event Loop egy folyamatos ciklus.

```text
while (a program fut) {

    eseményeket figyel;

    ha van végrehajtható callback {

        végrehajtja;

    }

}
```

Természetesen a Node.js belső működése ennél jóval összetettebb, de az alapelv ez.

---

# Példa 1 – Egyszerű esemény

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('hello', () => {
    console.log('Hello!');
});

emitter.emit('hello');
```

Kimenet:

```text
Hello!
```

Mi történik?

```text
emit("hello")
      │
      ▼
"hello" esemény keletkezik
      │
      ▼
Event Loop
      │
      ▼
on("hello") callback
      │
      ▼
console.log()
```

---

# Példa 2 – Időzítő

```javascript
console.log('Start');

setTimeout(() => {
    console.log('Timer');
}, 1000);

console.log('End');
```

Kimenet:

```text
Start
End
Timer
```

### Mi történik?

```text
console.log(Start)
        │
        ▼
kiírja

setTimeout(...)
        │
        ▼
Node.js időzítőt indít

console.log(End)
        │
        ▼
kiírja

1 másodperc letelik
        │
        ▼
Timer esemény
        │
        ▼
Event Loop
        │
        ▼
callback lefut
```

---

# Példa 3 – Fájl olvasása

```javascript
import fs from 'node:fs';

console.log('1');

fs.readFile('hello.txt', () => {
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
readFile()
      │
      ▼
Node.js elkezdi olvasni a fájlt

A JavaScript tovább fut

↓

A fájl elkészül

↓

File Read esemény

↓

Event Loop

↓

Callback lefut
```

---

# Példa 4 – HTTP kérés

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    console.log('Új kérés');

    res.end('Hello');
});

server.listen(3000);
```

Amikor valaki megnyitja:

```text
http://localhost:3000
```

akkor:

```text
HTTP kérés
      │
      ▼
request esemény
      │
      ▼
Event Loop
      │
      ▼
callback lefut
```

---

# Példa 5 – Saját esemény

```javascript
import { EventEmitter } from 'node:events';

const emitter = new EventEmitter();

emitter.on('save', () => {
    console.log('Mentés kész.');
});

console.log('Program indul');

emitter.emit('save');

console.log('Program vége');
```

Kimenet:

```text
Program indul
Mentés kész.
Program vége
```

---

# Az Event Loop működése

Egyszerűsített ábra:

```text
JavaScript kód
       │
       ▼
Call Stack
       │
       ▼
Aszinkron művelet
       │
       ▼
Node.js API
       │
       ▼
Esemény keletkezik
       │
       ▼
Event Queue
       │
       ▼
Event Loop
       │
       ▼
Callback végrehajtása
```

---

# A Call Stack szerepe

Az Event Loop csak akkor tud új callbacket futtatni, ha a Call Stack üres.

Példa:

```javascript
console.log('A');

setTimeout(() => {
    console.log('B');
}, 0);

console.log('C');
```

Kimenet:

```text
A
C
B
```

A `setTimeout(..., 0)` nem azt jelenti, hogy a callback azonnal lefut, hanem azt, hogy **legkorábban** akkor hajtható végre, amikor:

- letelt a megadott idő,
- és a Call Stack már üres.

---

# Az Event Loop főbb fázisai

A Node.js Event Loop több fázison halad végig.

```text
┌──────────────────────┐
│ Timers               │
├──────────────────────┤
│ Pending Callbacks    │
├──────────────────────┤
│ Poll                 │
├──────────────────────┤
│ Check                │
├──────────────────────┤
│ Close Callbacks      │
└──────────────────────┘
```

A legfontosabbak:

| Fázis               | Kezelt események                |
| ------------------- | ------------------------------- |
| **Timers**          | `setTimeout()`, `setInterval()` |
| **Poll**            | fájlműveletek, hálózati I/O     |
| **Check**           | `setImmediate()`                |
| **Close Callbacks** | kapcsolatok lezárása            |

---

# Mi történik egyszerre több eseménynél?

```javascript
console.log('Start');

setTimeout(() => {
    console.log('Timer');
}, 100);

setImmediate(() => {
    console.log('Immediate');
});

console.log('End');
```

A `"Start"` és `"End"` mindig előbb jelenik meg. Az, hogy a `setImmediate()` vagy a `setTimeout()` callbackje fut-e le előbb, bizonyos helyzetekben a futtatási környezettől és attól függ, hogy a hívások melyik Event Loop fázisban történtek. Például egy I/O callbacken belül a `setImmediate()` jellemzően megelőzi a `setTimeout(..., 0)` callbackjét.

---

# Miért fontos az Event Loop?

Ennek köszönhetően a Node.js:

- egyszerre több ezer hálózati kapcsolatot képes kezelni;
- nem blokkolódik fájlműveletek közben;
- jól skálázható webszervereket tesz lehetővé;
- hatékonyan használja a memóriát és a CPU-t I/O-intenzív feladatoknál.

---

# Mikor akad meg?

Ha hosszú ideig futó, CPU-igényes JavaScript kód fut:

```javascript
while (true) {}
```

akkor:

```text
Call Stack
      │
      ▼
soha nem ürül ki
      │
      ▼
Event Loop nem tud dolgozni
      │
      ▼
Minden esemény várakozik
```

Ezért az ilyen feladatokat célszerű külön **Worker Thread** vagy külön folyamat segítségével végrehajtani.

---

# Az esemény és az Event Loop kapcsolata

```text
Valami történik
      │
      ▼
Esemény (Event)
      │
      ▼
Node.js eltárolja
      │
      ▼
Event Loop
      │
      ▼
Megkeresi a megfelelő eseménykezelőt
      │
      ▼
A callback lefut
      │
      ▼
A program folytatódik
```

---

# Összefoglalás

Az **esemény (event)** a Node.js-ben egy jelzés arról, hogy egy művelet vagy állapotváltozás bekövetkezett, például egy fájl beolvasása befejeződött, HTTP kérés érkezett vagy lejárt egy időzítő. Az **Event Loop** az a mechanizmus, amely folyamatosan figyeli ezeket az eseményeket és az aszinkron műveletek eredményét, majd amikor a JavaScript végrehajtási verem (Call Stack) szabaddá válik, végrehajtja a hozzájuk tartozó callback függvényeket.

Az események és az Event Loop együtt alkotják a Node.js eseményvezérelt működésének alapját. Az események jelzik, hogy valami történt, az Event Loop pedig biztosítja, hogy a megfelelő eseménykezelők a megfelelő időben fussanak le. Ennek köszönhetően a Node.js egyetlen JavaScript szál használata mellett is képes nagyszámú egyidejű I/O műveletet és hálózati kapcsolatot hatékonyan kezelni.
