# Mi a feladata `req objektumnak` és milyen adattagjai lehetnek?

A **`req` objektum** (teljes nevén **Request** vagy pontosabban `http.IncomingMessage`) a Node.js HTTP szerverében a **kliens HTTP kérését** reprezentálja.

Valahányszor egy kliens (például egy böngésző vagy egy mobilalkalmazás) HTTP kérést küld a szervernek, a Node.js létrehoz egy `req` objektumot, amely tartalmazza a kérés összes fontos adatát.

---

# Mi a feladata a `req` objektumnak?

A `req` objektum feladata, hogy hozzáférést biztosítson a kliens által küldött adatokhoz, például:

- a HTTP metódushoz (`GET`, `POST`, `PUT`, `DELETE`, stb.);
- a kért URL-hez;
- a lekérdezési paraméterekhez (query string);
- a HTTP fejlécekhez (headers);
- a kérés törzséhez (body);
- a kliens IP-címéhez;
- a HTTP verzióhoz.

Egyszerűen:

```text
Böngésző
     │
     │  HTTP kérés
     ▼
Node.js
     │
     ▼
req objektum
     │
     ▼
A szerver feldolgozza az adatokat
```

---

# A `req` objektum a `createServer()` metódusban

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    console.log(req);

    res.end();
});

server.listen(3000);
```

A `req` automatikusan létrejön minden kérésnél.

---

# A legfontosabb adattagok

## 1. `req.method`

A HTTP metódust tartalmazza.

```javascript
console.log(req.method);
```

Ha a böngésző megnyitja:

```
http://localhost:3000
```

akkor:

```text
GET
```

Más lehetőségek:

```text
GET
POST
PUT
DELETE
PATCH
HEAD
OPTIONS
```

---

## 2. `req.url`

A kért útvonal.

```javascript
console.log(req.url);
```

Ha:

```
http://localhost:3000/books
```

akkor:

```text
/books
```

Ha:

```
http://localhost:3000/books/15
```

akkor:

```text
/books/15
```

---

## 3. `req.headers`

A kliens által küldött HTTP fejlécek.

```javascript
console.log(req.headers);
```

Példa:

```javascript
{
  host: 'localhost:3000',
  connection: 'keep-alive',
  accept: 'text/html',
  'user-agent': 'Mozilla/5.0 ...'
}
```

Egy fejléc kiolvasása:

```javascript
console.log(req.headers['user-agent']);
```

Lehetséges eredmény:

```text
Mozilla/5.0 ...
```

---

## 4. `req.httpVersion`

A HTTP protokoll verziója.

```javascript
console.log(req.httpVersion);
```

Kimenet:

```text
1.1
```

vagy

```text
2.0
```

---

## 5. `req.socket`

A kliens hálózati kapcsolatát reprezentálja.

Például az IP-cím:

```javascript
console.log(req.socket.remoteAddress);
```

Lehetséges eredmény:

```text
::1
```

vagy

```text
127.0.0.1
```

---

## 6. `req.complete`

Megmutatja, hogy a kérés teljes egészében megérkezett-e.

```javascript
console.log(req.complete);
```

Kimenet:

```text
true
```

---

## 7. `req.rawHeaders`

A HTTP fejlécek eredeti formában.

```javascript
console.log(req.rawHeaders);
```

Példa:

```javascript
['Host', 'localhost:3000', 'Connection', 'keep-alive', 'Accept', '*/*'];
```

---

## 8. `req.trailers`

A HTTP Trailer fejlécek.

Ritkán használják.

```javascript
console.log(req.trailers);
```

---

## 9. `req.body`

A `node:http` modul **nem tölti ki automatikusan** ezt a mezőt.

POST kérésnél a body adatfolyamként érkezik.

---

# A kérés törzsének (Body) olvasása

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    let body = '';

    req.on('data', (chunk) => {
        body += chunk;
    });

    req.on('end', () => {
        console.log(body);

        res.end('OK');
    });
});

server.listen(3000);
```

Ha a kliens ezt küldi:

```json
{
    "name": "Péter"
}
```

akkor:

```text
{"name":"Péter"}
```

---

# Query paraméterek

Ha a böngésző ezt nyitja meg:

```
http://localhost:3000/books?id=25&sort=asc
```

akkor:

```javascript
console.log(req.url);
```

eredménye:

```text
/books?id=25&sort=asc
```

A paraméterek feldolgozásához általában a `URL` osztályt használjuk:

```javascript
const url = new URL(req.url, 'http://localhost');

console.log(url.searchParams.get('id'));
```

Kimenet:

```text
25
```

---

# Példa az adattagok használatára

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    console.log('Metódus:', req.method);

    console.log('URL:', req.url);

    console.log('HTTP:', req.httpVersion);

    console.log('IP:', req.socket.remoteAddress);

    console.log('Böngésző:');

    console.log(req.headers['user-agent']);

    res.end('OK');
});

server.listen(3000);
```

Például a konzolban:

```text
Metódus: GET
URL: /books
HTTP: 1.1
IP: ::1
Böngésző:
Mozilla/5.0 ...
```

---

# A leggyakrabban használt adattagok

| Adattag                    | Jelentése        | Gyakori felhasználás                       |
| -------------------------- | ---------------- | ------------------------------------------ |
| `req.method`               | HTTP metódus     | `GET`, `POST`, `PUT`, `DELETE` ellenőrzése |
| `req.url`                  | Kért útvonal     | Routing                                    |
| `req.headers`              | HTTP fejlécek    | Azonosítás, hitelesítés, tartalomtípus     |
| `req.httpVersion`          | HTTP verzió      | Diagnosztika                               |
| `req.socket.remoteAddress` | Kliens IP-címe   | Naplózás, biztonság                        |
| `req.complete`             | A kérés teljes-e | Diagnosztika                               |
| `req.rawHeaders`           | Eredeti fejlécek | Hibakeresés                                |
| `req.trailers`             | Trailer fejlécek | Ritka speciális esetek                     |

---

# Fontos megjegyzés

A **`node:http`** modul alacsony szintű API. Ezért például a `req.body` feldolgozását vagy az útvonalak kezelését nekünk kell megvalósítani. Magasabb szintű keretrendszerek, mint például az **Express.js**, ezeket a feladatokat egyszerűbbé teszik: automatikusan feldolgozzák a kérés törzsét, kezelik az útvonalakat és számos további kényelmi funkciót biztosítanak.

---

# Összefoglalás

A **`req` objektum** a Node.js HTTP szerveréhez érkező klienskérést reprezentálja. Segítségével hozzáférhetünk a HTTP metódushoz, az URL-hez, a fejlécekhez, a hálózati kapcsolat adataihoz és – megfelelő feldolgozással – a kérés törzséhez is. A leggyakrabban használt adattagok a `req.method`, `req.url`, `req.headers` és `req.socket.remoteAddress`, amelyek elegendő információt biztosítanak a legtöbb HTTP kérés feldolgozásához.
