# Milyen `HTTP fejlécek` vannak?

A **HTTP fejlécek (HTTP Headers)** olyan kulcs–érték párok, amelyek a HTTP kéréshez vagy válaszhoz kapcsolódó **kiegészítő információkat** tartalmaznak.

Például egy HTTP kérésben:

```http
GET /api/books HTTP/1.1
Host: localhost:3000
Accept: application/json
Authorization: Bearer abc123
```

Itt:

```text
Host: localhost:3000
Accept: application/json
Authorization: Bearer abc123
```

mind HTTP fejléc.

A fejlécek tehát **nem magát az adatot jelentik**, hanem információt adnak a kérésről vagy a válaszról.

---

# 1. A HTTP fejléc felépítése

Egy fejléc alapvetően:

```text
Név: érték
```

például:

```http
Content-Type: application/json
```

ahol:

```text
Content-Type
     ↓
fejléc neve

application/json
     ↓
fejléc értéke
```

Egy HTTP kérés:

```http
POST /api/books HTTP/1.1
Host: localhost:3000
Content-Type: application/json
Accept: application/json

{
    "title": "Egri csillagok"
}
```

A fejléc és a body között **üres sor** található.

---

# 2. Kérés- és válaszfejlécek

A HTTP fejléceket több szempontból is csoportosíthatjuk.

### Kérés fejlécei

A kliens küldi a szervernek:

```text
KLIENS
   │
   │ Headers
   ▼
SZERVER
```

Például:

```http
Accept: application/json
Authorization: Bearer token
User-Agent: Mozilla/5.0
```

### Válasz fejlécei

A szerver küldi a kliensnek:

```text
SZERVER
   │
   │ Headers
   ▼
KLIENS
```

Például:

```http
Content-Type: application/json
Content-Length: 125
Set-Cookie: sessionId=abc123
```

Vannak olyan fejlécek is, amelyek **kérésben és válaszban egyaránt** előfordulhatnak.

---

# 3. `Host`

A `Host` fejléc megadja, hogy melyik szerverhez, illetve hosthoz kapcsolódik a kérés.

```http
Host: example.com
```

Például:

```http
GET /books HTTP/1.1
Host: example.com
```

Fejlesztés közben gyakran:

```http
Host: localhost:3000
```

---

# 4. `Content-Type`

Az egyik legfontosabb fejléc.

Azt határozza meg, hogy a **body milyen formátumú**.

JSON esetén:

```http
Content-Type: application/json
```

HTML esetén:

```http
Content-Type: text/html
```

Egyszerű szöveg esetén:

```http
Content-Type: text/plain
```

PNG kép esetén:

```http
Content-Type: image/png
```

PDF esetén:

```http
Content-Type: application/pdf
```

Példa:

```http
POST /api/books HTTP/1.1
Content-Type: application/json

{
    "title": "Egri csillagok"
}
```

---

# 5. `Accept`

Az `Accept` azt jelzi, hogy a kliens **milyen formátumú választ szeretne kapni**.

Például:

```http
Accept: application/json
```

Ez azt jelenti:

> JSON formátumú választ szeretnék.

Más példa:

```http
Accept: text/html
```

vagy több formátum:

```http
Accept: application/json, text/plain
```

Fontos különbség:

```text
Content-Type
    ↓
A küldött adat formátuma

Accept
    ↓
A kívánt válasz formátuma
```

---

# 6. `Content-Length`

A body méretét adhatja meg byte-ban.

```http
Content-Length: 125
```

Például:

```http
POST /api/books HTTP/1.1
Content-Type: application/json
Content-Length: 58

{
    "title": "Egri csillagok"
}
```

A modern HTTP-kommunikációban azonban a body hosszának továbbítása nem kizárólag ezzel a fejléccel történhet.

---

# 7. `Authorization`

Hitelesítési információ továbbítására használható.

Például:

```http
Authorization: Bearer eyJhbGciOi...
```

A `Bearer` tokenek gyakoriak REST API-k esetén.

Például:

```text
Kliens
   │
   │ Authorization: Bearer token
   ▼
Szerver
```

A szerver ellenőrizheti a tokent, és eldöntheti, hogy a kliens jogosult-e az adott műveletre.

---

# 8. `User-Agent`

A kliensről ad információt.

Például:

```http
User-Agent: Mozilla/5.0
```

A böngészők általában részletesebb értéket küldenek.

A szerver ez alapján bizonyos esetekben meg tudja állapítani például, hogy milyen kliens küldte a kérést.

---

# 9. `Referer`

Megadhatja, hogy a kliens milyen oldalról érkezett.

Például:

```http
Referer: https://example.com/books
```

Ez bizonyos esetekben hasznos lehet statisztikák, navigációs információk vagy biztonsági ellenőrzések során.

**Megjegyzés:** a fejléc neve történelmi okból `Referer`, nem `Referrer`.

---

# 10. `Cookie`

A kliens sütiket küldhet a szervernek.

Például:

```http
Cookie: sessionId=abc123
```

A szerver ez alapján felismerheti például az adott munkamenetet.

Tipikus folyamat:

```text
Szerver
   │
   │ Set-Cookie
   ▼
Böngésző
   │
   │ Cookie
   ▼
Szerver
```

---

# 11. `Set-Cookie`

Ez tipikusan **válaszfejléc**, amellyel a szerver sütit állíthat be.

```http
HTTP/1.1 200 OK
Set-Cookie: sessionId=abc123
```

A böngésző ezt eltárolhatja, majd későbbi kéréseknél elküldheti:

```http
Cookie: sessionId=abc123
```

---

# 12. `Cache-Control`

A gyorsítótárazással kapcsolatos szabályokat határozhat meg.

Például:

```http
Cache-Control: no-cache
```

vagy:

```http
Cache-Control: max-age=3600
```

Az utóbbi leegyszerűsítve azt jelenti, hogy az erőforrás bizonyos feltételek mellett 3600 másodpercig gyorsítótárazható.

A cache-elés különösen fontos nagyobb webalkalmazások és API-k teljesítményénél.

---

# 13. `Location`

Leggyakrabban átirányításoknál találkozunk vele.

Például:

```http
HTTP/1.1 301 Moved Permanently
Location: https://example.com/new-page
```

A kliens ebből megtudhatja az új helyet.

---

# 14. `Access-Control-Allow-Origin`

Ez a **CORS** egyik fontos válaszfejléce.

Például:

```http
Access-Control-Allow-Origin: https://example.com
```

A szerver ezzel meghatározhatja, hogy mely originről érkező böngészős kérések férhetnek hozzá az erőforráshoz.

Gyakori példa fejlesztés során:

```http
Access-Control-Allow-Origin: *
```

A `*` minden origint jelent, de használata nem minden helyzetben megfelelő.

---

# 15. `Access-Control-Allow-Methods`

Szintén CORS esetén fontos.

Például:

```http
Access-Control-Allow-Methods: GET, POST, PUT, DELETE
```

Azt adja meg, hogy milyen HTTP metódusok engedélyezettek az adott CORS-kontextusban.

---

# 16. `Access-Control-Allow-Headers`

Megadhatja, hogy milyen HTTP fejléceket küldhet a kliens.

Például:

```http
Access-Control-Allow-Headers: Content-Type, Authorization
```

Ez különösen akkor érdekes, amikor például JSON-t és hitelesítési tokent küldünk.

---

# 17. Biztonsági fejlécek

A HTTP-ben több olyan fejléc is létezik, amely a webalkalmazás biztonságát segítheti.

### `Strict-Transport-Security`

A HTTPS használatának kikényszerítésére szolgálhat:

```http
Strict-Transport-Security: max-age=31536000
```

Gyakran HSTS-ként említik.

---

### `Content-Security-Policy`

A böngészőben futó tartalmak és erőforrások kezelését szabályozhatja.

Például:

```http
Content-Security-Policy: default-src 'self'
```

Ez egy fontos védekezési mechanizmus lehet bizonyos XSS-támadások ellen.

---

### `X-Content-Type-Options`

Például:

```http
X-Content-Type-Options: nosniff
```

Segít megakadályozni bizonyos MIME-típus-felismerési problémákat.

---

### `X-Frame-Options`

Szabályozhatja, hogy az oldal beágyazható-e `iframe` elembe.

Például:

```http
X-Frame-Options: DENY
```

---

# 18. `Origin`

Az `Origin` fejléc főleg a böngészők és a CORS szempontjából fontos.

Például:

```http
Origin: https://example.com
```

A szerver ebből megtudhatja, hogy milyen originből érkezik a böngészős kérés.

---

# 19. `If-Modified-Since`

Cache-elésnél használható.

A kliens jelezheti például:

```http
If-Modified-Since: Mon, 03 Aug 2026 10:00:00 GMT
```

A szerver eldöntheti, hogy az erőforrás megváltozott-e azóta.

Ha nem változott, például:

```http
HTTP/1.1 304 Not Modified
```

választ küldhet.

Ilyenkor nem szükséges újra elküldenie a teljes erőforrást.

---

# 20. `If-None-Match` és `ETag`

Szintén cache-eléshez kapcsolódnak.

A szerver küldhet:

```http
ETag: "abc123"
```

A kliens ezt később visszaküldheti:

```http
If-None-Match: "abc123"
```

Ha az erőforrás nem változott:

```http
HTTP/1.1 304 Not Modified
```

---

# 21. `Connection`

A HTTP-kapcsolat kezelésével kapcsolatos fejléc.

Például régebbi HTTP/1.1 kommunikációban találkozhatunk:

```http
Connection: keep-alive
```

Fontos azonban, hogy a HTTP/2 és HTTP/3 esetén több HTTP/1.1-es kapcsolatkezelési fejléc jelentése eltér vagy nem használható ugyanúgy.

---

# 22. Egy teljes HTTP kérés fejlécekkel

Nézzünk egy REST API-kérést:

```http
POST /api/books HTTP/1.1
Host: localhost:3000
Content-Type: application/json
Accept: application/json
Authorization: Bearer abc123
User-Agent: Mozilla/5.0
```

Body:

```json
{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

A fontosabb részek:

```text
POST
 ↓
HTTP metódus

/api/books
 ↓
erőforrás

Host
 ↓
célhost

Content-Type
 ↓
küldött adat formátuma

Accept
 ↓
elvárt válasz formátuma

Authorization
 ↓
hitelesítés

User-Agent
 ↓
kliensinformáció
```

---

# 23. Egy teljes HTTP válasz fejlécekkel

A szerver válasza lehet például:

```http
HTTP/1.1 201 Created
Content-Type: application/json
Content-Length: 72
Cache-Control: no-cache
Location: /api/books/25

{
    "id": 25,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

Itt:

```text
201 Created
    ↓
sikeres létrehozás

Content-Type
    ↓
JSON a body-ban

Content-Length
    ↓
body mérete

Cache-Control
    ↓
cache-elési szabály

Location
    ↓
az új erőforrás helye
```

---

# 24. HTTP fejlécek csoportosítása

A legfontosabb fejléceket így érdemes megtanulni:

### Általános / alapvető

```text
Host
Connection
Cache-Control
```

### Tartalommal kapcsolatos

```text
Content-Type
Content-Length
Content-Encoding
Content-Language
```

### Kliens → szerver

```text
Accept
Authorization
User-Agent
Cookie
Origin
Referer
```

### Szerver → kliens

```text
Set-Cookie
Location
ETag
Server
Retry-After
```

### CORS

```text
Access-Control-Allow-Origin
Access-Control-Allow-Methods
Access-Control-Allow-Headers
Access-Control-Allow-Credentials
```

### Biztonság

```text
Strict-Transport-Security
Content-Security-Policy
X-Content-Type-Options
X-Frame-Options
```

---

# 25. Amit backend-fejlesztőként érdemes elsőként megtanulni

Nem szükséges az összes HTTP fejlécet egyszerre megtanulni. Első körben ezek a legfontosabbak:

| Fejléc                        | Mire használjuk?              |
| ----------------------------- | ----------------------------- |
| `Host`                        | Célhost                       |
| `Content-Type`                | Küldött adat típusa           |
| `Accept`                      | Elvárt válasz típusa          |
| `Authorization`               | Hitelesítés                   |
| `Cookie`                      | Sütik küldése                 |
| `Set-Cookie`                  | Süti beállítása               |
| `User-Agent`                  | Kliens információi            |
| `Origin`                      | Kérés származási helye        |
| `Cache-Control`               | Cache szabályozása            |
| `Location`                    | Átirányítás / erőforrás helye |
| `ETag`                        | Erőforrás verzióazonosítása   |
| `Access-Control-Allow-Origin` | CORS engedélyezése            |

A legfontosabb különbség, amit érdemes megjegyezni:

```text
HTTP kérés
│
├── Method
├── URL / Path
├── Request Headers
└── Request Body
```

és:

```text
HTTP válasz
│
├── Status Code
├── Response Headers
└── Response Body
```

Vagyis a **HTTP fejlécek metaadatokat továbbítanak a kérésről vagy a válaszról**, míg a **body általában magát az alkalmazási adatot** tartalmazza.
