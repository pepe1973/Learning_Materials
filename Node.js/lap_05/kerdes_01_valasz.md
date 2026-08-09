# Mit értünk `aszinkronitás` alatt `Node.js` esetén?

Az **aszinkronitás (Asynchronous Programming)** a Node.js egyik legfontosabb tulajdonsága. Azt jelenti, hogy a program **nem várja meg egy hosszabb ideig tartó művelet befejeződését**, hanem közben más feladatokat is végrehajthat.

Ez különösen fontos olyan műveleteknél, mint:

- fájlok olvasása és írása;
- adatbázis-műveletek;
- HTTP kérések;
- hálózati kommunikáció;
- időzítők.

Az aszinkron működés teszi lehetővé, hogy a Node.js egyetlen JavaScript szálon is nagy számú egyidejű kérést hatékonyan kezeljen.

---

# Mi az aszinkronitás?

Képzeljük el, hogy egy könyvtárból szeretnél kikérni egy könyvet.

## Szinkron működés

```text
Kéred a könyvet
      │
      ▼
Várakozol
      │
      ▼
Megkapod
      │
      ▼
Folytatod a munkát
```

A várakozás alatt semmi mást nem tudsz csinálni.

---

## Aszinkron működés

```text
Kéred a könyvet
      │
      ▼
Folytatod a munkát
      │
      ▼
Megérkezik a könyv
      │
      ▼
Elolvasod
```

A várakozási idő alatt más feladatokkal is foglalkozhatsz.

---

# Szinkron példa

```javascript
import fs from 'node:fs';

console.log('1');

const text = fs.readFileSync('hello.txt', 'utf8');

console.log(text);

console.log('2');
```

Kimenet:

```text
1
Hello Node.js!
2
```

A program megvárja a fájl teljes beolvasását.

---

# Aszinkron példa

```javascript
import fs from 'node:fs';

console.log('1');

fs.readFile('hello.txt', 'utf8', (err, text) => {
    console.log(text);
});

console.log('2');
```

Kimenet:

```text
1
2
Hello Node.js!
```

A fájl olvasása közben a program tovább fut.

---

# Mi történik a háttérben?

```text
readFile()
      │
      ▼
Node.js elindítja a fájl olvasását
      │
      ▼
A JavaScript tovább fut
      │
      ▼
A fájl elkészül
      │
      ▼
Event Loop
      │
      ▼
Callback lefut
```

---

# Miért gyors?

Ha egyszerre sok felhasználó csatlakozik egy webszerverhez:

```text
Felhasználó 1
Felhasználó 2
Felhasználó 3
Felhasználó 4
```

szinkron működés esetén minden kérés megvárná az előző végét.

Aszinkron működésnél:

```text
Kérés 1 indul
Kérés 2 indul
Kérés 3 indul
Kérés 4 indul

↓

Amelyik előbb elkészül,
annak a callbackje fut le előbb.
```

Ezért tud a Node.js egyszerre sok kapcsolatot kezelni.

---

# Callback-alapú aszinkronitás

Régebbi Node.js kódokban:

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

A callback csak akkor fut le, amikor a fájl elkészült.

---

# Promise-alapú aszinkronitás

Modern Node.js-ben:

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

A `readFile()` egy Promise objektumot ad vissza.

---

# `async` / `await`

A leggyakrabban használt modern megoldás:

```javascript
import fs from 'node:fs/promises';

async function main() {
    const text = await fs.readFile('hello.txt', 'utf8');

    console.log(text);
}

main();
```

Az `await` csak az adott `async` függvény végrehajtását függeszti fel, miközben a Node.js közben más aszinkron feladatokat továbbra is kezelhet.

---

# Időzítők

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

A két másodperces várakozás nem állítja meg a programot.

---

# HTTP szerver

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    res.end('Hello');
});

server.listen(3000);
```

Amikor több felhasználó csatlakozik:

```text
Felhasználó A
Felhasználó B
Felhasználó C
```

a Node.js nem várja meg az egyik kérés végét, mielőtt a következővel foglalkozna. Az I/O műveleteket aszinkron kezeli, és az elkészült műveletek callbackjeit az Event Loop megfelelő időben futtatja.

---

# Több aszinkron művelet

```javascript
console.log('1');

setTimeout(() => {
    console.log('2');
}, 1000);

setTimeout(() => {
    console.log('3');
}, 500);

console.log('4');
```

Kimenet:

```text
1
4
3
2
```

Mindkét időzítő egyszerre indul.

---

# Szinkron és aszinkron összehasonlítása

| Szinkron              | Aszinkron                             |
| --------------------- | ------------------------------------- |
| A program várakozik   | A program tovább fut                  |
| Egyszerre egy feladat | Több I/O művelet folyamatban lehet    |
| Egyszerűbb megérteni  | Hatékonyabb I/O-intenzív feladatoknál |
| Blokkoló működés      | Nem blokkoló működés                  |

---

# Milyen műveletek aszinkronok?

A Node.js-ben tipikusan aszinkron:

- fájlkezelés (`fs.readFile()`, `fs.writeFile()`);
- HTTP kérések;
- adatbázis-műveletek;
- DNS lekérdezések;
- TCP kapcsolatok;
- streamek;
- időzítők (`setTimeout()`, `setInterval()`).

---

# Mi történik hosszú számításoknál?

```javascript
while (true) {}
```

Ez nem aszinkron.

Ilyenkor:

- a JavaScript szál foglalt;
- az Event Loop nem tud új callbackeket futtatni;
- a szerver nem válaszol.

Ezért CPU-igényes feladatokat érdemes **Worker Threadekben** vagy külön folyamatokban futtatni.

---

# Az aszinkron működés áttekintése

```text
Program indul
      │
      ▼
Aszinkron művelet indul
      │
      ▼
Node.js háttérben dolgozik
      │
      ▼
A JavaScript más feladatokat végez
      │
      ▼
A művelet elkészül
      │
      ▼
Event Loop
      │
      ▼
Callback / Promise / await folytatódik
```

---

# Összefoglalás

Az **aszinkronitás** azt jelenti, hogy a Node.js nem blokkolja a program futását egy hosszabb ideig tartó művelet miatt. Ehelyett elindítja a műveletet, majd közben más feladatokat is végrehajthat. Amikor a művelet befejeződik, az **Event Loop** gondoskodik arról, hogy a hozzá tartozó callback, Promise vagy `async`/`await` folytatása lefusson.

Ez a nem blokkoló működés teszi a Node.js-t különösen alkalmassá webszerverek, API-k, valós idejű alkalmazások és más I/O-intenzív rendszerek fejlesztésére, ahol egyszerre sok fájlműveletet, hálózati kapcsolatot vagy adatbázis-kérést kell hatékonyan kezelni.
