# Mire használható a `node:http` beépített `Node.js` modul?

A **`node:http`** modul a Node.js egyik legfontosabb beépített modulja. Segítségével **HTTP szervereket és HTTP klienseket** készíthetünk JavaScript nyelven. Ez az a modul, amelyre a legtöbb webes alkalmazás és REST API alapvetően épül.

A `node:http` modul segítségével többek között:

- HTTP szervert indíthatunk;
- HTTP kéréseket fogadhatunk;
- HTTP válaszokat küldhetünk;
- HTTP klienst készíthetünk más szerverek elérésére;
- kezelhetjük a HTTP fejléceket (headers);
- kezelhetjük a különböző HTTP metódusokat (GET, POST, PUT, DELETE stb.).

---

# A modul importálása

## CommonJS

```javascript
const http = require('http');
```

## ECMAScript Modules (ESM)

```javascript
import http from 'node:http';
```

---

# Mire használható a `node:http`?

A leggyakoribb feladatai:

- HTTP szerver indítása;
- weboldalak kiszolgálása;
- REST API készítése;
- HTTP kérések küldése;
- HTTP fejlécek kezelése;
- URL-ek kezelése;
- státuszkódok küldése;
- JSON válaszok küldése.

---

# 1. Egyszerű HTTP szerver

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    res.end('Hello Node.js!');
});

server.listen(3000);
```

Ha a böngészőben megnyitjuk:

```text
http://localhost:3000
```

A válasz:

```text
Hello Node.js!
```

---

# 2. A `listen()` használata

```javascript
server.listen(3000, () => {
    console.log('A szerver elindult.');
});
```

Kimenet:

```text
A szerver elindult.
```

---

# 3. A kérés adatai (`IncomingMessage`)

A `req` objektum a kliens kérését tartalmazza.

```javascript
import http from 'node:http';

http.createServer((req, res) => {
    console.log(req.method);
    console.log(req.url);

    res.end();
}).listen(3000);
```

Ha megnyitjuk:

```text
http://localhost:3000/konyvek
```

Kimenet:

```text
GET
/konyvek
```

---

# 4. HTTP metódusok kezelése

```javascript
import http from 'node:http';

http.createServer((req, res) => {
    if (req.method === 'GET') {
        res.end('GET kérés');
    }
}).listen(3000);
```

Más metódusok:

- GET
- POST
- PUT
- PATCH
- DELETE
- OPTIONS
- HEAD

---

# 5. Útvonalak kezelése

```javascript
import http from 'node:http';

http.createServer((req, res) => {
    if (req.url === '/') {
        res.end('Főoldal');
    } else if (req.url === '/kapcsolat') {
        res.end('Kapcsolat');
    } else {
        res.statusCode = 404;
        res.end('Nem található');
    }
}).listen(3000);
```

---

# 6. HTTP státuszkód küldése

```javascript
res.statusCode = 200;
```

vagy

```javascript
res.statusCode = 404;
```

vagy

```javascript
res.statusCode = 500;
```

---

# 7. HTTP fejlécek küldése

```javascript
res.setHeader('Content-Type', 'text/plain');

res.end('Hello!');
```

---

# 8. JSON válasz küldése

```javascript
import http from 'node:http';

http.createServer((req, res) => {
    const adat = {
        nev: 'Anna',
        eletkor: 24,
    };

    res.setHeader('Content-Type', 'application/json');

    res.end(JSON.stringify(adat));
}).listen(3000);
```

Válasz:

```json
{
    "nev": "Anna",
    "eletkor": 24
}
```

---

# 9. HTML küldése

```javascript
import http from 'node:http';

http.createServer((req, res) => {
    res.setHeader('Content-Type', 'text/html');

    res.end(`
        <h1>Üdvözöl a Node.js!</h1>
    `);
}).listen(3000);
```

A böngésző HTML-oldalként jeleníti meg a választ.

---

# 10. HTTP fejlécek lekérdezése

```javascript
http.createServer((req, res) => {
    console.log(req.headers);

    res.end();
}).listen(3000);
```

Például:

```javascript
{
    host: "localhost:3000",
    connection: "keep-alive"
}
```

---

# 11. POST kérés fogadása

```javascript
import http from 'node:http';

http.createServer((req, res) => {
    let body = '';

    req.on('data', (chunk) => {
        body += chunk;
    });

    req.on('end', () => {
        console.log(body);

        res.end('Megérkezett.');
    });
}).listen(3000);
```

Ez az alacsony szintű módja a kérés törzsének (`body`) beolvasásának.

---

# 12. Saját HTTP kliens

A `node:http` nemcsak szerverként, hanem kliensként is használható.

```javascript
import http from 'node:http';

http.get('http://example.com', (res) => {
    console.log(res.statusCode);
});
```

---

# 13. Egyszerű REST API

```javascript
import http from 'node:http';

http.createServer((req, res) => {
    if (req.url === '/api') {
        res.setHeader('Content-Type', 'application/json');

        res.end(
            JSON.stringify({
                siker: true,
            }),
        );

        return;
    }

    res.statusCode = 404;

    res.end();
}).listen(3000);
```

Ha megnyitjuk:

```text
http://localhost:3000/api
```

A válasz:

```json
{
    "siker": true
}
```

---

# A `node:http` működése

```text
 Böngésző
     │
     ▼
HTTP kérés
     │
     ▼
node:http szerver
     │
     ▼
JavaScript callback
     │
     ▼
HTTP válasz
     │
     ▼
 Böngésző
```

---

# A legfontosabb objektumok

| Objektum                  | Feladata                       |
| ------------------------- | ------------------------------ |
| `http.createServer()`     | HTTP szerver létrehozása       |
| `IncomingMessage` (`req`) | A kliens HTTP kérése           |
| `ServerResponse` (`res`)  | A szerver HTTP válasza         |
| `server.listen()`         | Szerver indítása               |
| `http.get()`              | HTTP GET kérés küldése         |
| `http.request()`          | Tetszőleges HTTP kérés küldése |

---

# Mikor érdemes használni?

A `node:http` modult akkor érdemes közvetlenül használni, ha:

- szeretnéd megérteni, hogyan működik a HTTP a Node.js-ben;
- egyszerű szervert vagy REST API-t készítesz külső keretrendszer nélkül;
- tanulási vagy oktatási célból dolgozol;
- teljes kontrollra van szükséged a HTTP kommunikáció felett.

Nagyobb projektekben gyakran használnak magasabb szintű keretrendszereket, például az **Express**-t, amely a `node:http` modulra épül, és leegyszerűsíti a routingot, a middleware-kezelést és a kérésfeldolgozást.

---

# Összefoglalás

A **`node:http`** modul a Node.js alapvető hálózati modulja, amellyel HTTP szervereket és klienseket készíthetünk. Lehetővé teszi a HTTP kérések fogadását, válaszok küldését, fejlécek és státuszkódok kezelését, valamint weboldalak és REST API-k kiszolgálását.

Mivel beépített modul, külön telepítést nem igényel, és szinte minden Node.js-alapú webszerver működésének alapját képezi – akár közvetlenül használjuk, akár egy magasabb szintű keretrendszeren (például Expressen) keresztül.
