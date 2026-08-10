# Mit értünk `HTTP válasz` alatt?

A **HTTP válasz (HTTP Response)** a szerver által a kliensnek küldött üzenet, amely egy HTTP kérésre adott választ tartalmazza.

A folyamat:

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

A kliens lehet például egy webböngésző, frontend alkalmazás, mobilalkalmazás vagy másik szerver.

---

# 1. Egy HTTP válasz felépítése

A HTTP válasz alapvetően négy részből állhat:

```text
┌─────────────────────────────┐
│ Status line                 │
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
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 58

{
    "id": 10,
    "title": "Egri csillagok"
}
```

Nézzük meg a részeit.

---

# 2. Status line

A HTTP válasz első sora az úgynevezett **status line**, amely tartalmazza:

1. a HTTP-verziót,
2. a státuszkódot,
3. a státuszkódhoz tartozó szöveges megnevezést.

Például:

```http
HTTP/1.1 200 OK
```

Ez azt jelenti:

```text
HTTP/1.1
   ↓
HTTP verzió

200
   ↓
státuszkód

OK
   ↓
szöveges megnevezés
```

---

# 3. HTTP státuszkód

A státuszkód mutatja meg, hogy **mi történt a kérés feldolgozása során**.

A státuszkódok öt fő csoportba sorolhatók:

```text
1xx → információ
2xx → siker
3xx → átirányítás
4xx → kliensoldali hiba
5xx → szerveroldali hiba
```

---

## 2xx – sikeres kérés

### `200 OK`

A kérés sikeresen végrehajtódott.

```http
HTTP/1.1 200 OK
```

Például egy `GET /books` kérés esetén a szerver visszaküldheti a könyvek listáját.

### `201 Created`

Új erőforrás sikeresen létrejött.

Tipikusan `POST` kérés után használjuk.

```http
HTTP/1.1 201 Created
```

### `204 No Content`

A kérés sikeres volt, de nincs visszaküldendő tartalom.

```http
HTTP/1.1 204 No Content
```

---

# 4. 3xx – átirányítás

A `3xx` státuszkódok valamilyen további lépést vagy átirányítást jeleznek.

### `301 Moved Permanently`

Az erőforrás véglegesen másik címre került.

### `302 Found`

Ideiglenes átirányítás.

Például:

```text
Régi URL
   ↓
302
   ↓
Új URL
```

A böngésző ennek megfelelően új kérést indíthat.

---

# 5. 4xx – kliensoldali hiba

Ezek általában azt jelentik, hogy **a kliens által küldött kérés problémás**.

### `400 Bad Request`

A kérés hibás.

```http
HTTP/1.1 400 Bad Request
```

Például hibás JSON-adatot küldünk.

### `401 Unauthorized`

Hitelesítés szükséges.

Például a kliens nem küldött megfelelő hitelesítési adatot.

### `403 Forbidden`

A szerver megértette a kérést, de megtagadja a hozzáférést.

### `404 Not Found`

A kért erőforrás nem található.

```http
HTTP/1.1 404 Not Found
```

Például:

```text
GET /books/9999
```

de a 9999-es könyv nem létezik.

---

# 6. 5xx – szerveroldali hiba

Az `5xx` státuszkódok általában azt jelzik, hogy **a szerver oldalon történt probléma**.

### `500 Internal Server Error`

Általános szerverhiba.

```http
HTTP/1.1 500 Internal Server Error
```

### `503 Service Unavailable`

A szolgáltatás átmenetileg nem érhető el.

Például:

```text
Szerver túlterhelt
       ↓
503 Service Unavailable
```

---

# 7. HTTP válasz fejlécek

A státuszsor után **HTTP headerek** következnek.

Például:

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 125
Cache-Control: max-age=3600
```

A headerek különböző információkat tartalmaznak a válaszról.

---

## `Content-Type`

Megadja, hogy milyen típusú adatot tartalmaz a válasz.

Például:

```http
Content-Type: text/html
```

HTML esetén.

Vagy:

```http
Content-Type: application/json
```

JSON esetén.

Más példák:

```http
Content-Type: text/plain
Content-Type: image/png
Content-Type: application/pdf
```

---

## `Content-Length`

A válasz törzsének méretét adhatja meg byte-ban.

```http
Content-Length: 1250
```

---

## `Location`

Gyakran átirányításoknál használjuk.

```http
HTTP/1.1 301 Moved Permanently
Location: https://example.com/new-page
```

A kliens ebből megtudhatja az új URL-t.

---

## `Set-Cookie`

A szerver sütit állíthat be:

```http
Set-Cookie: sessionId=abc123
```

A böngésző ezt a sütit későbbi kéréseknél megfelelő szabályok szerint visszaküldheti.

---

# 8. HTTP response body

A válasznak lehet **body-ja**, vagyis törzse.

Például HTML:

```http
HTTP/1.1 200 OK
Content-Type: text/html

<!DOCTYPE html>
<html>
    <body>
        <h1>Hello!</h1>
    </body>
</html>
```

A body itt:

```html
<!DOCTYPE html>
<html>
    <body>
        <h1>Hello!</h1>
    </body>
</html>
```

---

# 9. JSON válasz

Backendek és REST API-k esetében nagyon gyakori a JSON válasz.

Például:

```http
HTTP/1.1 200 OK
Content-Type: application/json

{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

A kliens ezt az adatot feldolgozhatja.

---

# 10. HTTP kérés és válasz együtt

Tegyük fel, hogy a kliens ezt küldi:

```http
GET /api/books/15 HTTP/1.1
Host: example.com
Accept: application/json
```

A szerver pedig ezt válaszolja:

```http
HTTP/1.1 200 OK
Content-Type: application/json

{
    "id": 15,
    "title": "Egri csillagok"
}
```

A folyamat:

```text
┌──────────────┐
│    Kliens    │
└──────┬───────┘
       │
       │ GET /api/books/15
       ▼
┌──────────────┐
│   Szerver    │
└──────┬───────┘
       │
       │ 200 OK + JSON
       ▼
┌──────────────┐
│    Kliens    │
└──────────────┘
```

---

# 11. HTTP válasz Express.js-ben

Mivel korábban foglalkoztunk az Express.js-szel, itt jól látható a kapcsolat.

Egy Express route:

```javascript
app.get('/books', (req, res) => {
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
```

A:

```javascript
res.json(...)
```

egy HTTP választ küld a kliensnek.

A válasz lényegében:

```text
HTTP státuszkód
      +
HTTP headerek
      +
JSON body
```

---

# 12. Státuszkód beállítása Expressben

Expressben a státuszkódot is megadhatjuk:

```javascript
app.post('/books', (req, res) => {
    res.status(201).json({
        message: 'A könyv létrejött.',
    });
});
```

A kliens például ezt kapja:

```http
HTTP/1.1 201 Created
Content-Type: application/json

{
    "message": "A könyv létrejött."
}
```

---

# 13. Hiba küldése Expressben

Például:

```javascript
app.get('/books/:id', (req, res) => {
    const book = null;

    if (!book) {
        return res.status(404).json({
            message: 'A könyv nem található.',
        });
    }
});
```

A kliens:

```text
404 Not Found
```

választ kap.

Ez nagyon gyakori REST API-k esetén.

---

# 14. HTTP válasz böngésző esetén

Ha a böngészőbe beírod:

```text
https://example.com
```

a böngésző HTTP-kérést küld a szervernek.

A szerver például:

```text
200 OK
```

választ ad HTML-tartalommal.

A böngésző ezután feldolgozza a HTML-t, majd további HTTP-kéréseket küldhet például:

```text
GET /style.css
GET /script.js
GET /images/logo.png
```

Tehát egyetlen weboldal megjelenítése során **sok HTTP kérés és válasz** történhet.

---

# 15. HTTP válasz HTTPS esetén

HTTPS használatakor a HTTP válasz is TLS-védelemmel továbbítódik:

```text
Szerver
   │
   │ HTTP válasz
   ▼
  TLS
   │
   │ titkosított adat
   ▼
Internet
   │
   ▼
  TLS
   │
   ▼
Kliens
```

Tehát a TLS a HTTP válaszokat is védi, nem csak a HTTP kéréseket.

---

# 16. A HTTP válasz legfontosabb részei

Érdemes ezt a szerkezetet megjegyezni:

```text
HTTP RESPONSE
│
├── Status line
│   ├── HTTP verzió
│   ├── státuszkód
│   └── státusz szövege
│
├── Headers
│
├── Üres sor
│
└── Body
```

Például:

```http
HTTP/1.1 200 OK
Content-Type: application/json

{
    "id": 10,
    "name": "Péter"
}
```

---

# Összefoglalás

A **HTTP válasz** a szerver által a kliensnek küldött üzenet, amely megmondja, hogy **mi történt a HTTP-kéréssel**, és szükség esetén adatokat is visszaküld.

A legfontosabb részei:

```text
             HTTP RESPONSE
                   │
       ┌───────────┴───────────┐
       │                       │
 Status line                Headers
       │                       │
   200 OK              Content-Type: ...
       │                       │
       └───────────┬───────────┘
                   │
                 Body
                   │
              JSON / HTML
```

A HTTP kommunikáció lényege tehát:

```text
KLIENS                         SZERVER
  │                               │
  │────── HTTP REQUEST ──────────►│
  │                               │
  │◄───── HTTP RESPONSE ─────────│
  │                               │
```

**Röviden:**

> **A HTTP kérés a kliens üzenete a szerver felé, a HTTP válasz pedig a szerver üzenete a kliens felé. A HTTP válasz legfontosabb elemei a státuszkód, a headerek és – ha szükséges – a válasz törzse (body).**
