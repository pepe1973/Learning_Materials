# Hogyan épül fel a `Node.js`? Mi a `V8 JavaScript motor` szerepe?

A **Node.js** több egymásra épülő komponensből áll. A legismertebb ezek közül a **V8 JavaScript motor**, de önmagában a V8 még nem Node.js. A Node.js a V8-at kiegészíti olyan könyvtárakkal és API-kkal, amelyek lehetővé teszik például a fájlkezelést, a hálózati kommunikációt vagy a szerveroldali programozást.

## A Node.js felépítése

A Node.js architektúrája leegyszerűsítve így néz ki:

```text
+------------------------------------------------------+
|            Saját JavaScript alkalmazás               |
+------------------------------------------------------+
|          Node.js beépített JavaScript API-k          |
| fs | http | path | os | crypto | events | ...        |
+------------------------------------------------------+
|              C/C++ Binding réteg                     |
+------------------------------------------------------+
|                     libuv                            |
|   Event Loop | Thread Pool | Aszinkron I/O           |
+------------------------------------------------------+
|                      V8                              |
|           JavaScript Engine (Google)                 |
+------------------------------------------------------+
|          Operációs rendszer (Windows, Linux, macOS)  |
+------------------------------------------------------+
```

---

## 1. Saját JavaScript alkalmazás

Ez az a program, amelyet te írsz.

Például:

```javascript
const http = require('http');

http.createServer((req, res) => {
    res.end('Hello Node.js');
}).listen(3000);
```

A kód JavaScript, de nem közvetlenül az operációs rendszer hajtja végre.

---

## 2. Node.js API-k

A Node.js számos beépített modult biztosít.

Néhány fontosabb:

| Modul    | Feladata                       |
| -------- | ------------------------------ |
| `fs`     | fájlkezelés                    |
| `http`   | webszerver                     |
| `https`  | HTTPS                          |
| `path`   | útvonalkezelés                 |
| `os`     | operációs rendszer információi |
| `crypto` | titkosítás                     |
| `events` | eseménykezelés                 |
| `stream` | adatfolyamok                   |
| `buffer` | bináris adatok                 |

Ezek JavaScriptből használhatók.

---

## 3. C/C++ Binding réteg

A JavaScript önmagában nem tud közvetlenül kommunikálni az operációs rendszerrel.

A Node.js ezért egy C/C++ réteget használ.

Feladata:

- JavaScript hívások fogadása
- operációs rendszer függvények meghívása
- eredmények visszaadása JavaScriptnek

Például:

```javascript
fs.readFile('adat.txt');
```

A háttérben:

```text
JavaScript
      ↓
Node API
      ↓
C/C++
      ↓
Windows/Linux fájlkezelő
```

---

## 4. libuv

A **libuv** a Node.js egyik legfontosabb része.

Feladata:

- Event Loop
- aszinkron fájlműveletek
- hálózati kommunikáció
- Thread Pool
- időzítők (`setTimeout`)
- TCP kapcsolatok
- DNS lekérdezések

A Node.js aszinkron működésének jelentős része a libuv-ra épül.

---

## 5. V8 JavaScript motor

A V8 a Google által fejlesztett JavaScript motor.

Eredetileg a Chrome böngésző számára készült.

Feladata:

- JavaScript kód értelmezése
- fordítása gépi kódra
- futtatása

Példa:

```javascript
let x = 10;
let y = 20;

console.log(x + y);
```

A V8 ezt lefordítja natív gépi kódra, amelyet a processzor közvetlenül végrehajthat.

---

## Miért különleges a V8?

Régebbi JavaScript motorok főként értelmezték (interpretálták) a kódot.

A V8 ezzel szemben **Just-In-Time (JIT)** fordítást használ.

A folyamat:

```text
JavaScript
      ↓
Parser
      ↓
Absztrakt szintaxisfa (AST)
      ↓
Bytecode
      ↓
JIT fordító
      ↓
Natív gépi kód
      ↓
CPU
```

Ennek eredményeként a JavaScript sokkal gyorsabban fut.

---

## 6. Operációs rendszer

A Node.js végül az operációs rendszer szolgáltatásait használja.

Például:

- fájl megnyitása
- hálózati kapcsolat
- memóriafoglalás
- szálkezelés
- időzítők

A Node.js nem közvetlenül végzi ezeket a műveleteket, hanem az operációs rendszer megfelelő szolgáltatásait hívja meg.

---

# A V8 szerepe röviden

A V8 kizárólag a **JavaScript kód végrehajtásáért** felel.

Feladatai:

- JavaScript forráskód beolvasása
- szintaktikai elemzés
- optimalizálás
- JIT fordítás
- memóriafoglalás
- szemétgyűjtés (Garbage Collection)
- natív gépi kód futtatása

A V8 **nem** kezeli például:

- a fájlokat,
- a hálózati kapcsolatokat,
- a HTTP-kéréseket,
- az adatbázisokat.

Ezeket a Node.js és a libuv biztosítják.

---

# A Node.js és a V8 kapcsolata

```text
                 Node.js
+----------------------------------------+
| Saját JavaScript program               |
|----------------------------------------|
| Node.js API-k                          |
|----------------------------------------|
| libuv                                  |
|----------------------------------------|
| V8 JavaScript Engine                   |
+----------------------------------------+
             ↓
      Operációs rendszer
```

A **V8** tehát a Node.js „motorja”: végrehajtja a JavaScript kódot. A **Node.js** erre építve biztosítja azokat a szerveroldali képességeket (fájlkezelés, hálózat, folyamatkezelés stb.), amelyek önmagukban nem részei a JavaScript nyelvnek. A kettő együtt teszi lehetővé, hogy ugyanazzal a nyelvvel (JavaScript) böngészőben és szerveroldalon is fejleszthessünk alkalmazásokat.
