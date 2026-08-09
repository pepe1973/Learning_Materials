# Mi a `request handler` (`kéréskezelő`) függvény feladata?

A **request handler** (kéréskezelő) függvény feladata, hogy **feldolgozza a kliens által küldött HTTP kérést, majd elkészítse és elküldje a megfelelő HTTP választ**.

Egyszerűen megfogalmazva:

> A request handler a HTTP szerver "agya": minden beérkező kérésnél ez dönti el, hogy mit tegyen a szerver.

---

# Hol található?

A request handler függvényt a `http.createServer()` metódusnak adjuk át.

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    // Ez a request handler
});
```

A fenti nyílfüggvény (`(req, res) => { ... }`) maga a request handler.

---

# Mikor fut le?

A request handler **minden egyes HTTP kérésnél automatikusan lefut**.

Ha például három kérés érkezik:

```text
1. kérés
    │
    ▼
Request Handler

2. kérés
    │
    ▼
Request Handler

3. kérés
    │
    ▼
Request Handler
```

A Node.js minden kéréshez újra meghívja ugyanazt a függvényt.

---

# A request handler feladatai

Egy tipikus request handler a következő lépéseket végzi:

1. Fogadja a kliens kérését (`req`).
2. Kiolvassa a kérés adatait (URL, HTTP metódus, fejlécek stb.).
3. Eldönti, hogy mit kell tenni.
4. Szükség esetén adatokat olvas vagy módosít (fájl, adatbázis stb.).
5. Elkészíti a választ.
6. Elküldi a választ (`res.end()`).

---

# A működés folyamata

```text
HTTP kérés érkezik
        │
        ▼
Request Handler indul
        │
        ▼
req feldolgozása
        │
        ▼
Üzleti logika
        │
        ▼
res összeállítása
        │
        ▼
res.end()
        │
        ▼
HTTP válasz
```

---

# Egyszerű példa

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    res.end('Hello Node.js!');
});

server.listen(3000);
```

Ha a böngésző megnyitja:

```
http://localhost:3000
```

akkor a request handler lefut, majd elküldi:

```
Hello Node.js!
```

---

# A kérés adatainak feldolgozása

```javascript
const server = http.createServer((req, res) => {
    console.log(req.method);

    console.log(req.url);

    res.end('OK');
});
```

Ha a böngésző ezt nyitja meg:

```
http://localhost:3000/books
```

akkor például ezt írja ki:

```text
GET
/books
```

---

# Útvonalkezelés (Routing)

A request handler egyik legfontosabb feladata eldönteni, hogy melyik URL-re milyen választ adjon.

```javascript
const server = http.createServer((req, res) => {
    if (req.url === '/') {
        res.end('Főoldal');
    } else if (req.url === '/books') {
        res.end('Könyvek');
    } else {
        res.statusCode = 404;

        res.end('Nem található');
    }
});
```

---

# HTTP metódus kezelése

Nemcsak az URL, hanem a HTTP metódus is vizsgálható.

```javascript
const server = http.createServer((req, res) => {
    if (req.method === 'GET') {
        res.end('GET kérés');
    }
});
```

vagy:

```javascript
if (req.method === 'POST') {
    // új adat létrehozása
}
```

---

# HTML küldése

```javascript
const server = http.createServer((req, res) => {
    res.setHeader('Content-Type', 'text/html; charset=utf-8');

    res.end('<h1>Helló!</h1>');
});
```

---

# JSON küldése

```javascript
const server = http.createServer((req, res) => {
    const book = {
        id: 1,
        title: 'Node.js',
    };

    res.setHeader('Content-Type', 'application/json');

    res.end(JSON.stringify(book));
});
```

---

# Aszinkron request handler

A request handler gyakran végez aszinkron műveleteket, például fájlolvasást vagy adatbázis-lekérdezést.

```javascript
import fs from 'node:fs/promises';
import http from 'node:http';

const server = http.createServer(async (req, res) => {
    const text = await fs.readFile('hello.txt', 'utf8');

    res.end(text);
});

server.listen(3000);
```

Ebben az esetben a kérés feldolgozása csak a fájl beolvasása után folytatódik.

---

# Hibakezelés

A request handlerben célszerű kezelni az esetleges hibákat.

```javascript
const server = http.createServer(async (req, res) => {
    try {
        throw new Error('Valami hiba.');
    } catch {
        res.statusCode = 500;

        res.end('Szerverhiba.');
    }
});
```

---

# Kapcsolata az Event Loop-pal

```text
HTTP kérés érkezik
        │
        ▼
request esemény
        │
        ▼
Event Loop
        │
        ▼
Request Handler
        │
        ▼
Válasz elkészítése
        │
        ▼
res.end()
```

A request handler nem folyamatosan fut, hanem csak akkor, amikor az Event Loop egy új HTTP kérést észlel.

---

# Mit **nem** csinál a request handler?

A request handler:

- **nem indítja el** a szervert (ezt a `server.listen()` végzi);
- **nem fogadja** a hálózati kapcsolatokat közvetlenül (ezt a Node.js HTTP szervere kezeli);
- **nem fut folyamatosan**, csak egy-egy kérés feldolgozásának idejére.

---

# Összefoglalás

A **request handler** a Node.js HTTP szerverének központi feldolgozó függvénye. Minden beérkező HTTP kérés esetén automatikusan lefut, megkapja a kérés (`req`) és a válasz (`res`) objektumokat, majd ezek segítségével feldolgozza a kérést és elkészíti a megfelelő választ. A request handler feladatai közé tartozik az URL és a HTTP metódus vizsgálata, az üzleti logika végrehajtása (például fájl- vagy adatbázis-kezelés), a hibák kezelése, valamint a válasz elküldése a kliensnek. Gyakorlatilag minden Node.js alapú webszerver és REST API működésének ez a legfontosabb része.
