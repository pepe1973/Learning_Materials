# Milyen `HTTP státuszkódok` vannak?

A **HTTP státuszkód** a szerver HTTP-válaszának része, és azt jelzi, hogy **mi történt a kliens által küldött HTTP-kéréssel**.

Például:

```http
HTTP/1.1 200 OK
```

Ebben:

```text
200
↓
státuszkód

OK
↓
szöveges jelentés
```

A státuszkódok **három számjegyből** állnak, és az első számjegy alapján öt nagy csoportba sorolhatók:

| Tartomány | Jelentés           |
| --------- | ------------------ |
| `1xx`     | Információs válasz |
| `2xx`     | Sikeres kérés      |
| `3xx`     | Átirányítás        |
| `4xx`     | Kliensoldali hiba  |
| `5xx`     | Szerveroldali hiba |

---

# 1. `1xx` – Információs státuszkódok

Az `1xx` kódok **ideiglenes, információs válaszokat** jelentenek.

A legfontosabbak:

### `100 Continue`

A szerver jelzi, hogy a kliens folytathatja a kérés küldését.

```http
HTTP/1.1 100 Continue
```

Nagyobb request body-k esetén lehet jelentősége.

---

### `101 Switching Protocols`

A kliens és a szerver protokollt szeretne váltani.

```http
HTTP/1.1 101 Switching Protocols
```

Például WebSocket-kapcsolat létrehozásakor találkozhatunk vele.

---

### `103 Early Hints`

A szerver előzetes információkat küldhet a kliensnek bizonyos erőforrások előkészítéséhez.

```http
HTTP/1.1 103 Early Hints
```

A gyakorlatban ritkábban találkozunk vele.

---

# 2. `2xx` – Sikeres válaszok

A `2xx` azt jelenti, hogy a kérés **sikeresen feldolgozásra került**.

Backend-fejlesztésnél ezek különösen fontosak.

---

## `200 OK`

A leggyakrabban használt sikeres státuszkód.

Jelentése:

> A kérés sikeresen végrehajtódott.

Például:

```http
GET /api/books

HTTP/1.1 200 OK
```

A válasz tartalmazhatja:

```json
[
    {
        "id": 1,
        "title": "Egri csillagok"
    },
    {
        "id": 2,
        "title": "A Pál utcai fiúk"
    }
]
```

---

## `201 Created`

Új erőforrás sikeresen létrejött.

Leggyakrabban `POST` után találkozunk vele.

```http
POST /api/books

HTTP/1.1 201 Created
```

Például egy új könyv létrehozása után.

Gyakran a `Location` fejléc is szerepel:

```http
HTTP/1.1 201 Created
Location: /api/books/25
```

Ez azt mondja:

> Létrejött az új erőforrás, amely a `/api/books/25` címen érhető el.

---

## `202 Accepted`

A szerver **elfogadta a kérést feldolgozásra**, de a feldolgozás még nem feltétlenül fejeződött be.

```http
HTTP/1.1 202 Accepted
```

Például egy hosszabb ideig tartó háttérfolyamat elindításakor lehet hasznos.

---

## `204 No Content`

A kérés sikeres volt, de a szervernek **nincs visszaküldendő tartalma**.

Például egy sikeres törlés:

```http
DELETE /api/books/25

HTTP/1.1 204 No Content
```

Ez REST API-k esetén nagyon gyakori.

---

# 3. `3xx` – Átirányítások

A `3xx` státuszkódok azt jelzik, hogy a kliensnek valamilyen módon **további műveletet kell végrehajtania**, például egy másik URL-re kell mennie.

---

## `301 Moved Permanently`

Az erőforrás **véglegesen másik URL-re került**.

```http
HTTP/1.1 301 Moved Permanently
Location: https://example.com/uj-oldal
```

A böngésző az új címre kerülhet.

---

## `302 Found`

Az erőforrás ideiglenesen másik helyen érhető el.

```http
HTTP/1.1 302 Found
Location: /login
```

Gyakran használják például bejelentkezési átirányításoknál.

---

## `303 See Other`

A kliens egy másik URL-en találhatja meg a választ.

```http
HTTP/1.1 303 See Other
Location: /books/25
```

---

## `304 Not Modified`

Ez különösen fontos **cache-elésnél**.

Azt jelenti:

> Az erőforrás nem változott, ezért a kliens használhatja a saját gyorsítótárában lévő példányt.

```http
HTTP/1.1 304 Not Modified
```

Ilyenkor a szerver általában nem küldi el újra az erőforrás teljes tartalmát.

---

## `307 Temporary Redirect`

Ideiglenes átirányítás.

A `302`-höz hasonló, de a HTTP metódus megőrzése egyértelműbben definiált.

```http
HTTP/1.1 307 Temporary Redirect
Location: /new-location
```

---

## `308 Permanent Redirect`

Végleges átirányítás, a HTTP metódus megőrzésével.

```http
HTTP/1.1 308 Permanent Redirect
Location: /new-location
```

---

# 4. `4xx` – Kliensoldali hibák

A `4xx` státuszkódok általában azt jelentik, hogy **a kliens által küldött kérés hibás vagy nem engedélyezett**.

Ez nem feltétlenül azt jelenti, hogy fizikailag a kliensben van a hiba. Inkább azt, hogy a szerver nem tudja vagy nem akarja a kérést az adott formában teljesíteni.

---

# `400 Bad Request`

A kérés hibás.

```http
HTTP/1.1 400 Bad Request
```

Például hibás JSON:

```json
{
    "name": "Péter"
```

Hiányzik a lezáró `}`.

API esetén használható akkor is, ha például kötelező adat hiányzik vagy hibás formátumú adat érkezik.

---

# `401 Unauthorized`

A kliens **nem megfelelően hitelesített**.

```http
HTTP/1.1 401 Unauthorized
```

Például hiányzik vagy érvénytelen a token:

```http
Authorization: Bearer ...
```

Fontos:

> A `401` elsősorban **hitelesítési (authentication)** problémát jelent.

---

# `403 Forbidden`

A szerver megértette a kérést, de **nem engedélyezi annak végrehajtását**.

```http
HTTP/1.1 403 Forbidden
```

Tipikus eset:

```text
Felhasználó → be van jelentkezve
                  ↓
             jogosultság?
                  ↓
                 NEM
                  ↓
                403
```

Ez elsősorban **jogosultsági (authorization)** probléma.

### `401` vs. `403`

```text
401
↓
Ki vagy?
Nem vagy megfelelően hitelesítve.

403
↓
Tudom, ki vagy,
de nincs jogosultságod.
```

---

# `404 Not Found`

A kért erőforrás nem található.

```http
HTTP/1.1 404 Not Found
```

Például:

```http
GET /api/books/9999
```

ha nincs ilyen könyv.

Ez az egyik legismertebb HTTP státuszkód.

---

# `405 Method Not Allowed`

Az URL létezik, de az adott HTTP metódus **nem engedélyezett** rajta.

Például:

```http
DELETE /api/books
```

miközben az adott végpont csak:

```text
GET
POST
```

metódusokat támogat.

A szerver akár ezt is visszaküldheti:

```http
Allow: GET, POST
```

---

# `406 Not Acceptable`

A szerver nem tud olyan választ előállítani, amely megfelelne a kliens által megadott `Accept` feltételeknek.

Például:

```http
Accept: application/xml
```

miközben az API csak JSON-t tud biztosítani.

---

# `408 Request Timeout`

A szerver túl sokáig várt a kliens kérésére.

```http
HTTP/1.1 408 Request Timeout
```

---

# `409 Conflict`

A kérés konfliktust okoz az erőforrás aktuális állapotával.

```http
HTTP/1.1 409 Conflict
```

Például egy olyan felhasználónevet próbálunk létrehozni, amely már létezik:

```text
POST /users

username: peter

→ 409 Conflict
```

---

# `410 Gone`

Az erőforrás korábban létezett, de **véglegesen eltávolították**.

```http
HTTP/1.1 410 Gone
```

A `404`-hez hasonló, de a `410` kifejezetten azt fejezi ki, hogy az erőforrás ismert módon megszűnt.

---

# `413 Content Too Large`

A kliens által küldött tartalom túl nagy.

Régebbi rendszerekben találkozhatsz a `413 Payload Too Large` megnevezéssel is.

Például:

```text
10 MB-os maximális fájlméret

feltöltött fájl:
25 MB

→ 413
```

---

# `415 Unsupported Media Type`

A szerver nem támogatja a küldött tartalom formátumát.

Például:

```http
Content-Type: application/xml
```

miközben az API csak:

```text
application/json
```

adatot fogad el.

---

# `422 Unprocessable Content`

A kérés szintaktikailag értelmezhető, de az adatok **tartalmilag nem megfelelőek**.

Például:

```json
{
    "age": -15
}
```

A JSON helyes, de az életkor értéke érvénytelen.

Gyakori webes API-kban validációs hibák jelzésére.

---

# `429 Too Many Requests`

A kliens túl sok kérést küldött rövid idő alatt.

```http
HTTP/1.1 429 Too Many Requests
```

Például egy API:

```text
100 kérés / perc
```

limitet állít be, a kliens pedig ezt túllépi.

Gyakran **rate limiting** esetén használják.

---

# 5. `5xx` – Szerveroldali hibák

Az `5xx` státuszkódok általában azt jelentik, hogy **a szerver nem tudta sikeresen feldolgozni a megfelelőnek tekintett kérést**.

---

# `500 Internal Server Error`

Az egyik legismertebb szerveroldali hibakód.

```http
HTTP/1.1 500 Internal Server Error
```

Valamilyen nem kezelt hiba történhetett a szerveren.

Például:

```text
HTTP kérés
    ↓
Express / ASP.NET / Django
    ↓
hiba a programban
    ↓
500 Internal Server Error
```

---

# `501 Not Implemented`

A szerver nem támogatja a kérés teljesítéséhez szükséges funkcionalitást.

```http
HTTP/1.1 501 Not Implemented
```

---

# `502 Bad Gateway`

A szerver gatewayként vagy proxyként működik, és **hibás választ kapott egy másik szervertől**.

Például:

```text
Kliens
  ↓
Nginx
  ↓
Node.js
  ↓
adatbázis / másik szolgáltatás
```

Ha az Nginx nem kap megfelelő választ a mögötte lévő szervertől, előfordulhat:

```text
502 Bad Gateway
```

---

# `503 Service Unavailable`

A szolgáltatás jelenleg nem érhető el.

```http
HTTP/1.1 503 Service Unavailable
```

Például:

- szerver túlterhelt,
- karbantartás zajlik,
- egy szükséges szolgáltatás nem működik.

---

# `504 Gateway Timeout`

A gateway vagy proxy **túl sokáig várt egy háttérben lévő szerver válaszára**.

```http
HTTP/1.1 504 Gateway Timeout
```

Például:

```text
Böngésző
    ↓
Nginx
    ↓
API szerver
    ↓
külső szolgáltatás
    ↓
        ... túl lassú ...
    ↓
504
```

---

# A legfontosabb státuszkódok egy táblázatban

Backend-fejlesztéshez elsőként ezeket érdemes megtanulni:

|     Kód | Jelentés               | Tipikus használat                 |
| ------: | ---------------------- | --------------------------------- |
| **200** | OK                     | Sikeres GET                       |
| **201** | Created                | Sikeres létrehozás                |
| **202** | Accepted               | Feldolgozás elfogadva             |
| **204** | No Content             | Sikeres művelet válaszbody nélkül |
| **301** | Moved Permanently      | Végleges átirányítás              |
| **302** | Found                  | Ideiglenes átirányítás            |
| **304** | Not Modified           | Cache használható                 |
| **400** | Bad Request            | Hibás kérés                       |
| **401** | Unauthorized           | Hitelesítési probléma             |
| **403** | Forbidden              | Nincs jogosultság                 |
| **404** | Not Found              | Nem található                     |
| **405** | Method Not Allowed     | Nem támogatott HTTP metódus       |
| **409** | Conflict               | Állapotkonfliktus                 |
| **413** | Content Too Large      | Túl nagy kérés                    |
| **415** | Unsupported Media Type | Nem támogatott MIME-típus         |
| **422** | Unprocessable Content  | Tartalmilag hibás adat            |
| **429** | Too Many Requests      | Túl sok kérés                     |
| **500** | Internal Server Error  | Szerverhiba                       |
| **501** | Not Implemented        | Nem támogatott funkcionalitás     |
| **502** | Bad Gateway            | Hibás válasz egy háttérszervertől |
| **503** | Service Unavailable    | Szolgáltatás nem elérhető         |
| **504** | Gateway Timeout        | Háttérszerver válasza túl lassú   |

---

# HTTP státuszkódok és REST API

Egy REST API-nál például egy könyv létrehozása:

```http
POST /api/books
```

Siker esetén:

```http
201 Created
```

Ha hibás adat érkezik:

```http
400 Bad Request
```

Ha a felhasználó nincs hitelesítve:

```http
401 Unauthorized
```

Ha hitelesítve van, de nincs jogosultsága:

```http
403 Forbidden
```

Ha a könyv nem található:

```http
404 Not Found
```

Ha ugyanaz a könyv már létezik és konfliktus alakult ki:

```http
409 Conflict
```

Ha a szerverben történt probléma:

```http
500 Internal Server Error
```

---

# Egy nagyon fontos megjegyzés

A státuszkód **nem feltétlenül mondja meg pontosan a hiba okát**.

Például a:

```text
400 Bad Request
```

csak azt jelenti, hogy a kérés hibás. Az API gyakran részletesebb információt is küld JSON-ban:

```json
{
    "error": "ValidationError",
    "message": "A title mező kötelező."
}
```

Így a HTTP státuszkód jelzi a **hiba kategóriáját**, a response body pedig megadhatja a **részletes okot**.

---

## Amit érdemes megjegyezni

A HTTP státuszkódok öt nagy csoportja:

```text
1xx → Információ
2xx → Siker
3xx → Átirányítás
4xx → Klienshez kapcsolódó hiba
5xx → Szerverhez kapcsolódó hiba
```

A backend-fejlesztésben pedig különösen fontos ez a néhány:

```text
200 → OK
201 → Létrejött
204 → Sikeres, nincs tartalom

400 → Hibás kérés
401 → Nincs megfelelő hitelesítés
403 → Nincs jogosultság
404 → Nem található
409 → Konfliktus
422 → Hibás tartalmú adat
429 → Túl sok kérés

500 → Szerverhiba
502 → Hibás gateway-válasz
503 → Szolgáltatás nem elérhető
504 → Gateway timeout
```

Ez a státuszkód-rendszer szorosan kapcsolódik az előző témákhoz: egy HTTP **kérés** tartalmazhat metódust, URL-t és fejléceket, a HTTP **válasz** pedig státuszkódot, fejléceket és opcionálisan response body-t.
