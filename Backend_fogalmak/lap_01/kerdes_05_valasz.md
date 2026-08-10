# Mit értünk `HTTP` és `HTTPS` protokoll alatt?

A **HTTP** és a **HTTPS** olyan **alkalmazási rétegbeli protokollok**, amelyeket elsősorban webes kommunikációra használunk.

Segítségükkel a **kliens** – például egy webböngésző – és a **webszerver** kommunikálhat egymással.

Egyszerűsítve:

```text
Böngésző
    ↓
HTTP / HTTPS
    ↓
TCP / QUIC
    ↓
IP
    ↓
Hálózat
```

A legfontosabb különbség:

> **A HTTP önmagában nem titkosítja a kommunikációt, míg a HTTPS a HTTP-t TLS-sel védett kapcsolaton keresztül használja.**

---

# 1. Mit jelent a HTTP?

A **HTTP** (_HyperText Transfer Protocol_) egy olyan protokoll, amely meghatározza, hogyan kommunikáljon egymással egy **kliens és egy webszerver**.

Például amikor egy böngésző lekér egy weboldalt:

```text
Böngésző
   │
   │ HTTP kérés
   ▼
Webszerver
   │
   │ HTTP válasz
   ▼
Böngésző
```

A kommunikációban a kliens kérdez, a szerver pedig válaszol.

---

# 2. HTTP kérés

Egy HTTP-kérés több információt tartalmaz.

Például:

```http
GET /index.html HTTP/1.1
Host: example.com
```

A fontosabb részek:

```text
GET
 ↓
HTTP metódus

/index.html
 ↓
kért erőforrás

HTTP/1.1
 ↓
HTTP verzió

Host: example.com
 ↓
célállomás
```

---

# 3. HTTP válasz

A szerver válaszolhat például:

```http
HTTP/1.1 200 OK
Content-Type: text/html

<html>
    <body>
        <h1>Hello!</h1>
    </body>
</html>
```

A válaszban található például:

```text
200 OK
   ↓
HTTP státuszkód

Content-Type
   ↓
a válasz tartalma

<html>...
   ↓
maga az adat
```

---

# 4. HTTP metódusok

A HTTP egyik fontos része a **metódusok** használata.

A legfontosabbak:

| Metódus   | Tipikus szerep                                   |
| --------- | ------------------------------------------------ |
| `GET`     | Adatok lekérése                                  |
| `POST`    | Új adat létrehozása / küldése                    |
| `PUT`     | Erőforrás teljes módosítása                      |
| `PATCH`   | Erőforrás részleges módosítása                   |
| `DELETE`  | Erőforrás törlése                                |
| `HEAD`    | Csak a válasz fejléceinek lekérése               |
| `OPTIONS` | Támogatott kommunikációs lehetőségek lekérdezése |

Például egy REST API esetén:

```text
GET     /books
POST    /books
GET     /books/15
PUT     /books/15
PATCH   /books/15
DELETE  /books/15
```

Ez különösen fontos a backend-fejlesztésben.

---

# 5. HTTP státuszkódok

A szerver a válaszban egy **státuszkódot** is küld.

A legfontosabb kategóriák:

```text
1xx → információ
2xx → siker
3xx → átirányítás
4xx → kliensoldali hiba
5xx → szerveroldali hiba
```

Néhány gyakori példa:

|   Kód | Jelentés                   |
| ----: | -------------------------- |
| `200` | OK, sikeres kérés          |
| `201` | Létrehozva                 |
| `204` | Nincs tartalom             |
| `301` | Végleges átirányítás       |
| `302` | Ideiglenes átirányítás     |
| `400` | Hibás kérés                |
| `401` | Hitelesítés szükséges      |
| `403` | Tiltott hozzáférés         |
| `404` | Nem található              |
| `500` | Belső szerverhiba          |
| `503` | Szolgáltatás nem érhető el |

---

# 6. HTTP fejlécek

A HTTP-kérés és válasz úgynevezett **headereket**, vagyis fejléceket is tartalmazhat.

Például:

```http
GET /books HTTP/1.1
Host: example.com
Accept: application/json
Authorization: Bearer ...
```

A válaszban:

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 1250
```

A fejlécek különböző metaadatokat hordoznak a kommunikációról és a tartalomról.

---

# 7. HTTP body

A HTTP-kérésnek és válasznak lehet **törzse** (_body_) is.

Például egy API-nak JSON-adatot küldhetünk:

```http
POST /books HTTP/1.1
Content-Type: application/json

{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

Itt:

```text
POST
 ↓
metódus

/books
 ↓
URL útvonal

Content-Type
 ↓
fejléc

JSON
 ↓
body
```

---

# 8. Mi a HTTPS?

A **HTTPS** jelentése:

**HTTP Secure**

A HTTPS lényegében a HTTP **TLS-sel védett változata**.

Egyszerűsítve:

```text
HTTP
  ↓
TLS védelem
  ↓
TCP
  ↓
IP
```

A modern HTTP/3 esetén:

```text
HTTP/3
   ↓
QUIC + TLS
   ↓
UDP
   ↓
IP
```

---

# 9. Miért van szükség HTTPS-re?

A HTTPS három nagyon fontos tulajdonságot biztosít:

### 1. Titkosítás

A kommunikáció tartalma titkosított.

Például ha elküldöd:

```text
felhasznalo = Peter
jelszo = ...
```

az adatokat a hálózaton nem egyszerű HTTP-szövegként továbbítják.

### 2. Hitelesítés

A TLS-tanúsítvány segítségével a kliens ellenőrizheti, hogy valóban a megfelelő szerverhez kapcsolódik-e.

### 3. Integritás

A kommunikáció során észlelhetővé válhat, ha az adatokat illetéktelenül módosították.

---

# 10. HTTP és HTTPS összehasonlítása

| Tulajdonság    | HTTP                                       | HTTPS                |
| -------------- | ------------------------------------------ | -------------------- |
| Titkosított    | ❌                                         | ✅                   |
| TLS használata | ❌                                         | ✅                   |
| Adatok védelme | Korlátozott                                | Jelentősen jobb      |
| Tanúsítvány    | Nem szükséges                              | Általában szükséges  |
| Tipikus port   | `80`                                       | `443`                |
| Weboldalaknál  | Ma már kevésbé ajánlott érzékeny adatokhoz | Általánosan használt |

---

# 11. HTTP portja

A HTTP hagyományos alapértelmezett portja:

```text
80
```

Például:

```text
http://example.com
```

egyszerűsítve ezt jelenti:

```text
example.com:80
```

---

# 12. HTTPS portja

A HTTPS hagyományos alapértelmezett portja:

```text
443
```

Ez:

```text
https://example.com
```

esetén leegyszerűsítve:

```text
example.com:443
```

Ha explicit módon írjuk:

```text
https://example.com:443
```

ugyanarra az alapértelmezett HTTPS portra hivatkozunk.

---

# 13. Mi történik egy HTTPS-kapcsolatnál?

Nagyon leegyszerűsítve:

```text
Böngésző
    │
    │ 1. Kapcsolat
    ▼
Szerver
    │
    │ 2. TLS-kézfogás
    ▼
Tanúsítvány ellenőrzése
    │
    ▼
Titkosított kapcsolat
    │
    ▼
HTTP kommunikáció
```

A TLS-kézfogás során a felek többek között létrehozzák a biztonságos kommunikációhoz szükséges kriptográfiai állapotot.

---

# 14. HTTPS esetén is HTTP kommunikál

Fontos megérteni, hogy a HTTPS **nem egy teljesen más alkalmazási protokoll**.

Inkább így gondolj rá:

```text
HTTP
 +
TLS
 =
HTTPS
```

A HTTP továbbra is meghatározza például:

```text
GET
POST
PUT
DELETE
200
404
Content-Type
Cookie
```

A TLS pedig a kommunikáció védelmét biztosítja.

---

# 15. HTTP verziók

A HTTP-nek több fontos változata van.

### HTTP/1.0

A korai webes kommunikáció egyik fontos változata.

### HTTP/1.1

Nagyon elterjedt változat, amely többek között a tartós TCP-kapcsolatokat is támogatja.

```text
HTTP/1.1
   ↓
TCP
   ↓
IP
```

### HTTP/2

Hatékonyabb kommunikációt tesz lehetővé, többek között bináris keretezéssel és multiplexeléssel.

```text
HTTP/2
   ↓
TLS
   ↓
TCP
```

### HTTP/3

A modernebb HTTP-változat.

```text
HTTP/3
   ↓
QUIC
   ↓
UDP
   ↓
IP
```

A HTTP/3 egyik fontos különbsége, hogy **nem TCP-t, hanem QUIC-et használ**, amely UDP felett működik.

---

# 16. HTTP és URL

Egy webcím például:

```text
https://example.com:443/books?id=10
```

részekre bontható:

```text
https
  ↓
protokoll / séma

example.com
  ↓
domainnév

443
  ↓
port

/books
  ↓
útvonal

?id=10
  ↓
query paraméter
```

A böngésző először a domainnevet DNS segítségével IP-címre oldhatja fel, majd a megfelelő hálózati kapcsolatot hozza létre.

---

# 17. HTTP a backend-fejlesztésben

A HTTP különösen fontos, amikor webes backendeket készítünk.

Például egy Express.js alkalmazás:

```javascript
app.get('/books', (req, res) => {
    res.json([
        { id: 1, title: 'Egri csillagok' },
        { id: 2, title: 'A Pál utcai fiúk' },
    ]);
});
```

Ha egy kliens:

```text
GET /books
```

kérést küld, az Express.js meghívja a megfelelő route-ot, majd JSON-választ küld.

A folyamat:

```text
Böngésző / frontend
        │
        │ GET /books
        ▼
      HTTP
        │
        ▼
   Express.js
        │
        ▼
    Backend
        │
        ▼
  JSON válasz
```

---

# 18. HTTP és REST API

A REST API-k gyakran HTTP-re épülnek.

Például egy könyves alkalmazás esetén:

```text
GET    /api/books
POST   /api/books
GET    /api/books/5
PUT    /api/books/5
PATCH  /api/books/5
DELETE /api/books/5
```

Itt a HTTP metódusok és státuszkódok segítségével írjuk le az API kommunikációját.

---

# 19. Fontos különbség: HTTP nem ugyanaz, mint HTML

Ezt érdemes megjegyezni.

**HTML:**

> A weboldal tartalmának és szerkezetének leíró nyelve.

**HTTP:**

> A kliens és a szerver közötti webes kommunikáció protokollja.

Például:

```text
HTTP
 ↓
"Add ide nekem ezt az oldalt!"

HTML
 ↓
"Így nézzen ki az oldal szerkezete."
```

---

# 20. HTTP, DNS, IP, TCP és port együtt

Az eddig tárgyalt fogalmak most összeállnak egy folyamatba.

Ha megnyitod:

```text
https://example.com
```

leegyszerűsítve:

```text
1. Domainnév
       │
       ▼
2. DNS
       │
       ▼
3. IP-cím
       │
       ▼
4. 443-as port
       │
       ▼
5. TCP + TLS
       │
       ▼
6. HTTPS
       │
       ▼
7. Webszerver
```

HTTP/3 esetén a transport rész más:

```text
1. Domainnév
       ↓
2. DNS
       ↓
3. IP-cím
       ↓
4. 443-as port
       ↓
5. QUIC + TLS
       ↓
6. HTTP/3
       ↓
7. Webszerver
```

---

# Összefoglalás

A **HTTP** egy alkalmazási rétegbeli protokoll, amely meghatározza, hogyan kommunikáljanak egymással a webes kliensek és szerverek.

A **HTTPS** a HTTP biztonságos használata **TLS-védelemmel**.

```text
HTTP
│
├── GET
├── POST
├── PUT
├── PATCH
├── DELETE
├── HTTP státuszkódok
├── HTTP headerek
└── HTTP body
```

A HTTPS pedig:

```text
HTTP
 +
TLS
 ↓
HTTPS
```

A legfontosabb különbség:

> **HTTP esetén a kommunikáció önmagában nem titkosított, HTTPS esetén a HTTP-forgalom TLS-sel védett.**

És a teljes kép:

```text
Domainnév
    ↓
   DNS
    ↓
 IP-cím
    ↓
  Port
    ↓
TCP / QUIC
    ↓
   TLS
    ↓
HTTP / HTTPS
    ↓
Webalkalmazás
```

Ez az alapvető hálózati folyamat, amellyel a böngésző és egy webalkalmazás kommunikál egymással.
