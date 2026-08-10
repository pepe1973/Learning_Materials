# Mit értünk `HTTP kérés` alatt?

A **HTTP kérés (HTTP Request)** egy kliens által a szervernek küldött üzenet, amelyben a kliens valamilyen **erőforrást kér le, adatot küld, módosítást kér vagy más műveletet kezdeményez**.

A kliens lehet például:

- webböngésző,
- mobilalkalmazás,
- frontend JavaScript-kód,
- másik szerver,
- Postmanhez hasonló API-kliens.

Egyszerűen:

```text
Kliens
   │
   │ HTTP kérés
   ▼
Szerver
   │
   │ HTTP válasz
   ▼
Kliens
```

---

## 1. Egy HTTP kérés felépítése

Egy HTTP kérésnek négy fontos része lehet:

```text
┌─────────────────────────────┐
│ Request line                │
├─────────────────────────────┤
│ Headers                     │
├─────────────────────────────┤
│ Üres sor                    │
├─────────────────────────────┤
│ Body                        │
└─────────────────────────────┘
```

Például:

```http
POST /api/books HTTP/1.1
Host: example.com
Content-Type: application/json
Accept: application/json

{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

Nézzük meg ezeket külön-külön.

---

# 2. Request line

A kérés első sora az úgynevezett **request line**.

Például:

```http
GET /books/10 HTTP/1.1
```

Három fontos része van:

```text
GET
 ↓
HTTP metódus

/books/10
 ↓
kért erőforrás

HTTP/1.1
 ↓
HTTP verzió
```

---

# 3. HTTP metódus

A metódus határozza meg, hogy a kliens **milyen műveletet szeretne végrehajtani**.

A legfontosabbak:

| Metódus   | Szerepe                                 |
| --------- | --------------------------------------- |
| `GET`     | Adat lekérése                           |
| `POST`    | Adat küldése / új erőforrás létrehozása |
| `PUT`     | Erőforrás teljes módosítása             |
| `PATCH`   | Erőforrás részleges módosítása          |
| `DELETE`  | Erőforrás törlése                       |
| `HEAD`    | A válasz fejléceinek lekérése           |
| `OPTIONS` | A támogatott műveletek lekérdezése      |

Például:

```http
GET /books
```

jelentése:

> Kérem a `/books` erőforrást.

Míg:

```http
DELETE /books/15
```

jelentése:

> Kérem a 15-ös könyv törlését.

---

# 4. URL és útvonal

A HTTP kérésben megjelenik a kért erőforrás útvonala.

Például:

```http
GET /api/books/15 HTTP/1.1
```

Itt:

```text
/api/books/15
```

az **útvonal (path)**.

Ha query paramétereket is használunk:

```http
GET /api/books?author=Gárdonyi HTTP/1.1
```

akkor:

```text
/api/books
     ↓
   path

?author=Gárdonyi
     ↓
query string
```

---

# 5. HTTP fejlécek

A request line után **HTTP fejlécek (headers)** következhetnek.

Például:

```http
GET /books HTTP/1.1
Host: example.com
Accept: application/json
User-Agent: Mozilla/5.0
```

A fejlécek különböző információkat közölnek a szerverrel.

### `Host`

Megadja, melyik hosthoz intézzük a kérést:

```http
Host: example.com
```

### `Accept`

Megadhatjuk, milyen választ szeretnénk:

```http
Accept: application/json
```

Ez például azt jelzi, hogy a kliens JSON választ szeretne.

### `Content-Type`

Azt határozza meg, hogy a kérés törzsében milyen formátumú adat található:

```http
Content-Type: application/json
```

---

# 6. Request body

A HTTP kérésnek lehet **törzse (body)**.

Ez főleg akkor jellemző, amikor a kliens adatot küld a szervernek.

Például:

```http
POST /api/books HTTP/1.1
Host: example.com
Content-Type: application/json

{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

Itt a body:

```json
{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

---

# 7. A GET és POST közötti különbség

Egy `GET` kérés például:

```http
GET /api/books/15 HTTP/1.1
Host: example.com
```

A kliens adatot szeretne **lekérni**.

Egy `POST` kérés:

```http
POST /api/books HTTP/1.1
Host: example.com
Content-Type: application/json

{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

Itt a kliens adatot **küld a szervernek**.

Egyszerűen:

```text
GET
 ↓
"Adj nekem adatot!"

POST
 ↓
"Itt van ez az adat, dolgozd fel!"
```

---

# 8. HTTP kérés és HTTP válasz

A HTTP kommunikáció általában kérés-válasz modellben működik:

```text
             HTTP kérés
Kliens ─────────────────────► Szerver
      ◄─────────────────────
             HTTP válasz
```

Például:

```text
GET /books
       │
       ▼
   Webszerver
       │
       ▼
200 OK
[
    {
        "id": 1,
        "title": "Egri csillagok"
    }
]
```

A kliens elküldi a kérést, a szerver pedig HTTP válasszal reagál.

---

# 9. Példa egy teljes HTTP kérésre

Nézzünk egy összetettebb példát:

```http
POST /api/books HTTP/1.1
Host: localhost:3000
Content-Type: application/json
Accept: application/json
Authorization: Bearer token123

{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

Ennek részei:

```text
POST
 ↓
metódus

/api/books
 ↓
útvonal

HTTP/1.1
 ↓
HTTP verzió

Host
 ↓
célállomás

Content-Type
 ↓
a body formátuma

Accept
 ↓
elvárt válaszformátum

Authorization
 ↓
hitelesítési információ

JSON
 ↓
request body
```

---

# 10. HTTP kérés böngészőből

Ha a böngészőben megnyitod:

```text
https://example.com/books
```

a böngésző egy HTTP-kérést kezdeményezhet:

```http
GET /books HTTP/1.1
Host: example.com
Accept: text/html
```

A szerver pedig például:

```http
HTTP/1.1 200 OK
Content-Type: text/html

<!DOCTYPE html>
<html>
    ...
</html>
```

választ küld.

---

# 11. HTTP kérés JavaScriptből

JavaScriptből a `fetch()` segítségével is küldhetünk HTTP-kérést.

Például:

```javascript
const response = await fetch('https://example.com/api/books');

const books = await response.json();

console.log(books);
```

Ez lényegében egy:

```text
GET /api/books
```

kérést eredményez.

POST esetén:

```javascript
const response = await fetch('/api/books', {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json',
    },
    body: JSON.stringify({
        title: 'Egri csillagok',
        author: 'Gárdonyi Géza',
    }),
});
```

Itt már megadjuk:

- a HTTP metódust,
- a headereket,
- a request body-t.

---

# 12. HTTP kérés Express.js-ben

A korábbi Express.js-ismereteidhez kapcsolódva a szerveroldalon a HTTP kérés a `req` objektumon keresztül érhető el.

Például:

```javascript
app.get('/books', (req, res) => {
    console.log(req.method);
    console.log(req.url);
});
```

A `req` (_request_) objektum tartalmazza a kliens által küldött kérés adatait.

Gyakran használt tulajdonságok:

```text
req.method
req.url
req.params
req.query
req.body
req.headers
```

Például:

```javascript
app.get('/books/:id', (req, res) => {
    console.log(req.params.id);
});
```

Ha a kliens ezt kéri:

```text
GET /books/15
```

akkor:

```javascript
req.params.id;
```

értéke:

```text
15
```

---

# 13. HTTP kérés és HTTPS

Ha HTTPS-t használunk, a HTTP kérés továbbra is létezik, csak **TLS által védett kapcsolaton keresztül továbbítjuk**.

```text
HTTP kérés
    ↓
TLS titkosítás
    ↓
hálózat
    ↓
TLS visszafejtés
    ↓
HTTP kérés feldolgozása
```

Ezért a:

```text
HTTP
```

és:

```text
HTTPS
```

között nem az a különbség, hogy HTTPS esetén nincs HTTP kérés.

A HTTPS esetén a **HTTP-kommunikáció védett TLS-kapcsolaton keresztül történik**.

---

# 14. A HTTP kérés legfontosabb részei

Érdemes ezt a szerkezetet megjegyezni:

```text
HTTP kérés
│
├── Request line
│   ├── Method
│   ├── Path
│   └── HTTP version
│
├── Headers
│
├── Üres sor
│
└── Body
```

Például:

```http
POST /api/books HTTP/1.1
Host: localhost:3000
Content-Type: application/json

{
    "title": "Egri csillagok"
}
```

---

## Összefoglalás

A **HTTP kérés** egy kliens által a szervernek küldött üzenet, amelyben a kliens meghatározza, hogy **milyen erőforrással és milyen művelettel szeretne kommunikálni**, és szükség esetén adatokat is küld.

A legfontosabb részei:

```text
              HTTP REQUEST
                   │
       ┌───────────┴───────────┐
       │                       │
 Request line               Headers
       │                       │
 GET /books              Content-Type: ...
       │                       │
       └───────────┬───────────┘
                   │
                 Body
                   │
              JSON / adat
```

A teljes webes kommunikáció pedig:

```text
Kliens
  │
  │ HTTP kérés
  ▼
Szerver
  │
  │ HTTP válasz
  ▼
Kliens
```

A **HTTP kérés** tehát a kliens → szerver irányú kommunikáció, míg a **HTTP válasz** a szerver → kliens irányú kommunikáció.
