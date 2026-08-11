# Mi a `CORS` és mi a feladata?

A **CORS (Cross-Origin Resource Sharing)** egy böngészőben alkalmazott biztonsági mechanizmus, amely lehetővé teszi, hogy egy webalkalmazás **másik originről származó szerverhez is hozzáférjen**, ha azt a szerver engedélyezi.

A CORS megértéséhez először az **origin** fogalmát kell ismerni.

---

# 1. Mi az Origin?

Egy URL originje három részből áll:

```text
scheme + host + port
```

Például:

```text
https://example.com:443
```

Itt:

```text
https  → scheme
example.com → host
443     → port
```

Ha ezek közül akár egy is eltér, akkor **más originről** beszélünk.

Például:

```text
https://example.com
https://api.example.com
```

különböző origin, mert a host eltér.

Ugyanígy:

```text
http://localhost:3000
http://localhost:5000
```

is különböző origin, mert a port eltér.

---

# 2. Miért van szükség CORS-ra?

A böngészők alkalmazzák a **Same-Origin Policy (SOP)** biztonsági szabályt.

Ennek lényege, hogy egy weboldal JavaScript-kódja **nem férhet hozzá korlátozás nélkül egy másik origin erőforrásaihoz**.

Tegyük fel, hogy van:

```text
Frontend:
http://localhost:3000
```

és:

```text
Backend:
http://localhost:5000
```

A frontend JavaScriptje:

```javascript
fetch('http://localhost:5000/api/books');
```

cross-origin kérést indít, mert:

```text
http://localhost:3000
              ↑
             port

http://localhost:5000
              ↑
             port
```

A portok különböznek.

Ilyenkor a böngésző alkalmazza a CORS szabályait.

---

# 3. A CORS feladata

A CORS lehetővé teszi, hogy a **szerver megmondja a böngészőnek**, mely más origin-ekről érkező kérések esetén engedélyezi a hozzáférést.

Például a szerver válaszában:

```http
Access-Control-Allow-Origin: http://localhost:3000
```

Ez lényegében azt jelenti:

> A `http://localhost:3000` originről érkező frontend számára engedélyezem ennek az erőforrásnak a használatát.

---

# 4. Hogyan működik?

Tegyük fel:

```text
Frontend
http://localhost:3000
```

Backend:

```text
http://localhost:5000
```

A frontend:

```javascript
fetch('http://localhost:5000/api/books');
```

A böngésző elküldi a kérést a backendnek.

A backend válaszolhat például:

```http
HTTP/1.1 200 OK
Access-Control-Allow-Origin: http://localhost:3000
Content-Type: application/json
```

A böngésző ellenőrzi az `Access-Control-Allow-Origin` fejlécet.

Ha az origin engedélyezett:

```text
http://localhost:3000
        ↓
engedélyezve
        ↓
JavaScript megkapja a választ
```

---

# 5. Mi történik, ha nincs megfelelő CORS-beállítás?

Tegyük fel, hogy a backend nem engedélyezi:

```text
http://localhost:3000
```

A böngésző megakadályozhatja, hogy a frontend JavaScriptje hozzáférjen a válaszhoz.

A fejlesztői konzolban ehhez hasonló hiba jelenhet meg:

```text
Access to fetch at 'http://localhost:5000/api/books'
from origin 'http://localhost:3000'
has been blocked by CORS policy.
```

Ezért gyakori probléma fejlesztés közben:

```text
React
localhost:3000
     │
     │ fetch()
     ▼
Express
localhost:5000
     │
     X
   CORS
```

---

# 6. A CORS nem a frontend feladata

Ez egy nagyon fontos pont.

A CORS-t **elsősorban a szerver oldalon konfiguráljuk**.

Például egy Express alkalmazásban:

```javascript
import cors from 'cors';

app.use(cors());
```

Ezzel az Express alkalmazás CORS-kezelést kap.

Megadhatjuk azt is, hogy pontosan mely origin legyen engedélyezve:

```javascript
app.use(
    cors({
        origin: 'http://localhost:3000',
    }),
);
```

Ebben az esetben a szerver azt mondja:

```text
http://localhost:3000
        ↓
     engedélyezett
```

---

# 7. Egyszerű Express példa

Telepítés:

```bash
npm install cors
```

Ezután:

```javascript
import express from 'express';
import cors from 'cors';

const app = express();

app.use(
    cors({
        origin: 'http://localhost:3000',
    }),
);

app.get('/api/books', (req, res) => {
    res.json([
        {
            id: 1,
            title: 'Egri csillagok',
        },
        {
            id: 2,
            title: 'A Pál utcai fiúk',
        },
    ]);
});

app.listen(5000);
```

A frontend:

```javascript
fetch('http://localhost:5000/api/books')
    .then((response) => response.json())
    .then((data) => console.log(data));
```

Ebben az esetben:

```text
┌──────────────────────┐
│ React / Frontend     │
│ localhost:3000       │
└──────────┬───────────┘
           │
           │ fetch()
           ▼
┌──────────────────────┐
│ Express / Backend    │
│ localhost:5000       │
│                      │
│ CORS engedélyezve    │
└──────────────────────┘
```

---

# 8. Fontos CORS fejlécek

A CORS több HTTP-fejléc segítségével működik.

## Access-Control-Allow-Origin

Megadja, mely origin férhet hozzá.

```http
Access-Control-Allow-Origin: https://example.com
```

---

## Access-Control-Allow-Methods

Megadhatjuk, milyen HTTP-metódusokat engedélyezünk:

```http
Access-Control-Allow-Methods: GET, POST, PUT, DELETE
```

---

## Access-Control-Allow-Headers

Megadhatjuk, milyen HTTP-fejlécek használhatók:

```http
Access-Control-Allow-Headers: Content-Type, Authorization
```

---

## Access-Control-Allow-Credentials

Bizonyos hitelesítési adatok, például cookie-k használatát szabályozhatja:

```http
Access-Control-Allow-Credentials: true
```

---

# 9. Mi az a preflight kérés?

Bizonyos cross-origin HTTP-kérések előtt a böngésző egy **előzetes ellenőrző kérést** küld.

Ezt nevezzük **preflight requestnek**.

Ez egy:

```http
OPTIONS
```

kérés.

Például:

```http
OPTIONS /api/books HTTP/1.1
Origin: http://localhost:3000
Access-Control-Request-Method: POST
Access-Control-Request-Headers: Content-Type
```

A szerver válaszolhat:

```http
HTTP/1.1 204 No Content
Access-Control-Allow-Origin: http://localhost:3000
Access-Control-Allow-Methods: POST
Access-Control-Allow-Headers: Content-Type
```

A böngésző ezután elküldheti a tényleges:

```http
POST /api/books
```

kérést.

---

# 10. Mikor fordulhat elő preflight?

Például ha a frontend:

```javascript
fetch('http://localhost:5000/api/books', {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json',
    },
    body: JSON.stringify({
        title: 'Egri csillagok',
    }),
});
```

kérést küld.

A böngésző bizonyos esetekben először:

```text
OPTIONS
```

kérést küld a szervernek, hogy ellenőrizze, engedélyezett-e a művelet.

---

# 11. CORS és Same-Origin Policy kapcsolata

A két fogalom szorosan összetartozik:

```text
Same-Origin Policy
        │
        │ korlátozza
        ▼
Cross-Origin hozzáférések
        │
        │ engedélyezésének szabályozása
        ▼
       CORS
```

Másképpen:

> A **Same-Origin Policy** az alapvető böngészőbiztonsági korlátozás, a **CORS** pedig egy szabványos mechanizmus, amellyel a szerver meghatározhatja, hogy bizonyos cross-origin hozzáféréseket engedélyez-e.

---

# 12. CORS ≠ szerverek közötti tiltás

Nagyon fontos:

**A CORS elsősorban a böngésző viselkedéséhez kapcsolódik.**

Például:

```text
React böngészőben
      │
      │ cross-origin
      ▼
Express API
```

Itt a böngésző CORS-szabályokat alkalmaz.

Viszont ha két backend szerver kommunikál:

```text
Node.js szerver
      │
      │ HTTP
      ▼
Másik Node.js szerver
```

ott a böngésző CORS-mechanizmusa nem vesz részt ugyanilyen módon.

---

# 13. Tipikus fejlesztési helyzet

Nagyon gyakori, hogy frontend és backend külön porton fut:

```text
Frontend:
http://localhost:5173

Backend:
http://localhost:5000
```

A frontend:

```javascript
fetch('http://localhost:5000/api/books');
```

Ez cross-origin kérés.

Ezért a backendben például:

```javascript
app.use(
    cors({
        origin: 'http://localhost:5173',
    }),
);
```

engedélyezhetjük a frontend originjét.

---

# Összefoglalás

A **CORS (Cross-Origin Resource Sharing)** egy webes biztonsági mechanizmus, amely lehetővé teszi, hogy a szerver meghatározza, **mely más origin-ekről érkező böngészős kérések férhetnek hozzá az erőforrásaihoz**.

A legfontosabb összefüggés:

```text
┌───────────────────────┐
│      FRONTEND         │
│ http://localhost:3000 │
└──────────┬────────────┘
           │
           │ cross-origin
           │ fetch()
           ▼
┌───────────────────────┐
│       BACKEND         │
│ http://localhost:5000 │
│                       │
│ CORS                  │
│ └─ engedélyezi         │
│    localhost:3000      │
└───────────────────────┘
```

**Egy mondatban:**

> **A CORS segítségével a szerver szabályozhatja, hogy a böngésző mely más origin-ekről érkező frontendkód számára engedélyezze az erőforrásaihoz való hozzáférést.**
