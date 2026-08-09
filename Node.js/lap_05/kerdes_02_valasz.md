# Mi a `callback függvények` és az `aszinkronitás` kapcsolata `Node.js` esetén?

A **callback függvény** és az **aszinkronitás** szorosan összekapcsolódik a Node.js-ben. A callbackek voltak az elsődleges eszközök arra, hogy a Node.js értesítse a programot egy aszinkron művelet befejeződéséről.

Bár ma már a **Promise** és az **`async`/`await`** használata az ajánlott, a Node.js számos beépített modulja és régebbi alkalmazása továbbra is callbackeket használ.

---

# Mi az a callback függvény?

A **callback függvény** egy olyan függvény, amelyet argumentumként adunk át egy másik függvénynek, és amelyet az eredeti függvény **később**, egy adott esemény vagy művelet befejeződése után hív meg.

Egyszerű példa:

```javascript
function koszon(nev, callback) {
    console.log(`Szia ${nev}!`);

    callback();
}

koszon('Anna', () => {
    console.log('Örülök, hogy itt vagy!');
});
```

Kimenet:

```text
Szia Anna!
Örülök, hogy itt vagy!
```

Ebben a példában a callback szinkron módon fut le, de ugyanaz az elv működik az aszinkron műveleteknél is.

---

# Mi a kapcsolat az aszinkronitással?

Amikor a Node.js elindít egy hosszabb ideig tartó műveletet (például egy fájl olvasását), **nem várakozik** annak befejeződésére.

Helyette:

1. elindítja a műveletet;
2. eltárolja a callback függvényt;
3. folytatja a program végrehajtását;
4. amikor a művelet elkészül, az Event Loop meghívja a callbacket.

---

# Az aszinkron működés folyamata

```text
Program indul
      │
      ▼
readFile(callback)
      │
      ▼
Node.js háttérben olvas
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
Callback végrehajtása
```

---

# Példa 1 – Aszinkron fájlolvasás

```javascript
import fs from 'node:fs';

console.log('1');

fs.readFile('hello.txt', 'utf8', (err, data) => {
    if (err) {
        console.error(err);
        return;
    }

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

### Mi történt?

1. A `readFile()` elindította a fájl olvasását.
2. A callbacket eltárolta.
3. A `console.log("2")` azonnal lefutott.
4. A fájl elkészülése után az Event Loop meghívta a callbacket.

---

# Miért nem várakozik?

Szinkron működés:

```text
readFileSync()
      │
      ▼
Várakozás...
      │
      ▼
Program folytatódik
```

Aszinkron működés:

```text
readFile()
      │
      ▼
Program azonnal folytatódik
      │
      ▼
Később callback fut
```

---

# Példa 2 – Időzítő

```javascript
console.log('Start');

setTimeout(() => {
    console.log('Timer lejárt');
}, 2000);

console.log('End');
```

Kimenet:

```text
Start
End
Timer lejárt
```

A `setTimeout()` második paramétere után megadott függvény egy callback, amely csak a megadott idő letelte után fut le.

---

# Példa 3 – HTTP szerver

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    res.end('Hello!');
});

server.listen(3000);
```

A `createServer()` paramétereként átadott függvény callback.

Minden új HTTP kérésnél lefut.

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
Callback
```

---

# Példa 4 – Saját callback

```javascript
function letoltes(callback) {
    console.log('Letöltés indul...');

    setTimeout(() => {
        console.log('Letöltés kész.');

        callback();
    }, 3000);
}

letoltes(() => {
    console.log('Feldolgozás indul.');
});
```

Kimenet:

```text
Letöltés indul...
Letöltés kész.
Feldolgozás indul.
```

A callback csak akkor fut le, amikor a letöltés befejeződött.

---

# Callback és Event Loop

```text
Aszinkron művelet
        │
        ▼
Node.js háttérben dolgozik
        │
        ▼
Callback eltárolva
        │
        ▼
Művelet elkészül
        │
        ▼
Event Queue
        │
        ▼
Event Loop
        │
        ▼
Callback lefut
```

A callbacket **nem a programozó hívja meg**, hanem a Node.js, amikor a művelet befejeződött.

---

# A klasszikus Node.js callback minta

A legtöbb régebbi Node.js API ezt a formát használja:

```javascript
function(err, result) {

}
```

Példa:

```javascript
fs.readFile('hello.txt', 'utf8', (err, data) => {
    if (err) {
        console.error(err);
        return;
    }

    console.log(data);
});
```

Az első paraméter mindig a hiba (`err`), a második pedig az eredmény (`data`).

---

# A callbackek problémája

Ha sok egymás utáni aszinkron műveletet callbackekkel írunk meg, a kód egyre mélyebben egymásba ágyazódik.

```javascript
readFile(() => {
    writeFile(() => {
        rename(() => {
            unlink(() => {
                console.log('Kész');
            });
        });
    });
});
```

Ezt nevezik **Callback Hell**-nek vagy **Pyramid of Doom**-nak.

---

# A modern megoldás: Promise

```javascript
import fs from 'node:fs/promises';

fs.readFile('hello.txt', 'utf8').then((data) => {
    console.log(data);
});
```

---

# A legmodernebb megoldás: `async` / `await`

```javascript
import fs from 'node:fs/promises';

async function main() {
    const data = await fs.readFile('hello.txt', 'utf8');

    console.log(data);
}

main();
```

Ez ugyanazt az aszinkron működést valósítja meg, de a kód olvashatóbb és könnyebben karbantartható.

---

# Mikor használunk még callbackeket?

Napjainkban is gyakoriak:

- eseménykezelőknél (`EventEmitter`);
- `setTimeout()` és `setInterval()` használatakor;
- régebbi Node.js API-kban;
- olyan könyvtáraknál, amelyek még nem Promise-alapúak.

---

# Callback, Promise és `async`/`await` összehasonlítása

| Megoldás          | Előny                                 | Hátrány                                           |
| ----------------- | ------------------------------------- | ------------------------------------------------- |
| Callback          | Egyszerű, gyors                       | Nagyobb projektekben nehezen követhető            |
| Promise           | Jobb hibakezelés, láncolható          | Sok `.then()` esetén hosszabb lehet               |
| `async` / `await` | Jól olvasható, könnyen karbantartható | Csak Promise-t visszaadó műveletekkel használható |

---

# Összefoglalás

A **callback függvények** a Node.js aszinkron működésének alapvető építőelemei voltak. Egy aszinkron művelet (például fájlolvasás, HTTP kérés vagy időzítő) elindítása után a Node.js nem várja meg annak befejeződését, hanem folytatja a program végrehajtását. Amikor a művelet elkészül, az **Event Loop** meghívja a korábban átadott callback függvényt.

A modern Node.js fejlesztésben a **Promise** és az **`async`/`await`** használata javasolt, mert ugyanazt az aszinkron működést biztosítják, de a kód olvashatóbb, könnyebben karbantartható és elkerülhető vele a callbackek mély egymásba ágyazása (Callback Hell). A callbackek azonban továbbra is fontos szerepet játszanak, különösen az eseménykezelésben és számos beépített vagy régebbi API használatakor.
