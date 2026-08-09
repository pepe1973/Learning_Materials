# Mi a feladata a `http.createServer()` metódusnak?

A **`http.createServer()`** metódus feladata egy **HTTP szerver létrehozása**, amely képes figyelni a beérkező HTTP kéréseket, azokat feldolgozni, majd HTTP választ küldeni a kliensnek.

A metódus a **`node:http`** beépített modul része.

---

# Szintaxis

```javascript
import http from 'node:http';

const server = http.createServer(requestListener);
```

vagy

```javascript
const server = http.createServer((req, res) => {
    // Kérés feldolgozása
});
```

A `createServer()` egy **`Server` objektumot** ad vissza, amelyet később a `listen()` metódussal indíthatunk el.

---

# Mit csinál a `createServer()`?

A metódus:

1. létrehoz egy HTTP szervert;
2. regisztrál egy kéréskezelő függvényt (request listener);
3. minden beérkező HTTP kérésnél meghívja ezt a függvényt;
4. átadja a kérés (`req`) és a válasz (`res`) objektumokat;
5. lehetővé teszi a kliens kiszolgálását.

---

# A működés folyamata

```text
http.createServer()
          │
          ▼
HTTP szerver létrejön
          │
          ▼
server.listen()
          │
          ▼
A szerver figyeli a portot
          │
          ▼
HTTP kérés érkezik
          │
          ▼
createServer callbackje lefut
          │
          ▼
req és res objektumok használhatók
          │
          ▼
A válasz elküldése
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

Mi történik?

1. Létrejön a HTTP szerver.
2. A szerver a `3000`-es porton figyel.
3. Böngészőből megnyitjuk:

```
http://localhost:3000
```

4. A callback lefut.
5. A kliens megkapja:

```
Hello Node.js!
```

---

# A callback szerepe

A `createServer()` paramétere egy függvény.

```javascript
(req, res) => {
    // ...
};
```

Ez a függvény **minden egyes HTTP kérésnél újra lefut**.

Ha öt kérés érkezik:

```text
1. kérés

↓

callback lefut

2. kérés

↓

callback lefut

3. kérés

↓

callback lefut

...
```

A szerver nem csak egyszer futtatja ezt a függvényt, hanem minden kéréskor.

---

# A `req` objektum

A `req` (**IncomingMessage**) tartalmazza a kliens kérésének adatait.

Például:

```javascript
const server = http.createServer((req, res) => {
    console.log(req.method);
    console.log(req.url);

    res.end();
});
```

Ha megnyitjuk:

```
http://localhost:3000/books
```

akkor a konzolra kerülhet:

```text
GET
/books
```

A `req` objektumból többek között kiolvasható:

- HTTP metódus (`GET`, `POST`, `PUT`, `DELETE`)
- URL
- fejlécek (`headers`)
- HTTP verzió
- kérés törzse (body, például POST kérésnél)

---

# A `res` objektum

A `res` (**ServerResponse**) segítségével állítjuk össze a választ.

```javascript
const server = http.createServer((req, res) => {
    res.writeHead(200, {
        'Content-Type': 'text/plain',
    });

    res.end('Hello!');
});
```

A `res` objektummal:

- HTTP státuszkód állítható be;
- fejlécek küldhetők;
- adat írható a válaszba;
- lezárható a válasz.

---

# Több oldal kiszolgálása

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    if (req.url === '/') {
        res.end('Főoldal');
    } else if (req.url === '/about') {
        res.end('Rólunk');
    } else {
        res.statusCode = 404;

        res.end('Nem található');
    }
});

server.listen(3000);
```

A `createServer()` callbackje dönti el, hogy melyik URL-re milyen választ küldjön.

---

# JSON API készítése

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    res.setHeader('Content-Type', 'application/json');

    res.end(
        JSON.stringify({
            id: 1,
            title: 'Node.js',
        }),
    );
});

server.listen(3000);
```

A kliens JSON választ kap.

---

# Mit ad vissza a `createServer()`?

A metódus egy **Server objektumot** ad vissza.

```javascript
const server = http.createServer(...);
```

Ezen később meghívhatjuk például:

```javascript
server.listen(3000);
```

```javascript
server.close();
```

```javascript
server.on('error', callback);
```

```javascript
server.on('request', callback);
```

---

# Kapcsolata az Event Loop-pal

A `createServer()` önmagában még nem dolgozza fel a kéréseket.

Miután meghívjuk:

```javascript
server.listen(3000);
```

a Node.js:

```text
Event Loop

↓

várakozik

↓

HTTP kérés érkezik

↓

request esemény

↓

createServer callback

↓

válasz elkészül

↓

res.end()
```

A `createServer()` által megadott callback tehát egy **eseménykezelő**, amelyet az Event Loop minden beérkező kéréskor meghív.

---

# Összefoglalás

A **`http.createServer()`** metódus feladata egy HTTP szerver létrehozása és egy kéréskezelő (request listener) függvény regisztrálása. Ez a függvény minden beérkező HTTP kérés esetén automatikusan lefut, megkapja a kérés (`req`) és a válasz (`res`) objektumokat, majd ezek segítségével feldolgozza a kérést és elküldi a megfelelő választ a kliensnek. A `createServer()` egy `Server` objektumot ad vissza, amelyet a `listen()` metódussal indíthatunk el, így a szerver készen áll a HTTP kérések fogadására.
