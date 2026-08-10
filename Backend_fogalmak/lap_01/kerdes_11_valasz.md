# Milyen `MIME-típusok` vannak?

A **MIME-típus** (_Multipurpose Internet Mail Extensions type_) egy szabványos megnevezés, amely azt határozza meg, hogy egy továbbított adat **milyen típusú tartalom**.

A MIME-típussal nagyon gyakran a HTTP kommunikációban találkozunk, elsősorban a `Content-Type` fejléc értékeként.

Például:

```http
Content-Type: application/json
```

Ez azt jelenti, hogy a HTTP üzenet törzse JSON formátumú adatot tartalmaz.

---

# 1. A MIME-típus felépítése

A MIME-típus általános formája:

```text
típus/altípus
```

Például:

```text
text/html
application/json
image/png
audio/mpeg
video/mp4
```

A `/` előtti rész a **főkategória**, az utána lévő pedig a **konkrét altípus**.

Például:

```text
application/json
     │       │
     │       └── altípus
     │
     └── főkategória
```

---

# 2. A legfontosabb MIME-típus kategóriák

A leggyakrabban használt főkategóriák:

```text
text
image
audio
video
application
multipart
font
model
message
```

A webfejlesztésben elsősorban a `text`, `image`, `audio`, `video` és `application` kategóriákkal találkozol.

---

# 3. `text/*` – szöveges tartalmak

A `text` kategória szöveges dokumentumokat jelöl.

### HTML

```text
text/html
```

Például:

```http
Content-Type: text/html
```

```html
<!DOCTYPE html>
<html>
    <body>
        <h1>Hello!</h1>
    </body>
</html>
```

---

### CSS

```text
text/css
```

```http
Content-Type: text/css
```

---

### Egyszerű szöveg

```text
text/plain
```

Például:

```http
Content-Type: text/plain

Hello World!
```

---

### CSV

Gyakran:

```text
text/csv
```

---

### JavaScript

A modern weben a szabványos MIME-típus:

```text
text/javascript
```

Például:

```http
Content-Type: text/javascript
```

---

# 4. `application/*`

Az `application` kategória nagyon sokféle gépi feldolgozásra szánt adatot tartalmaz.

Ez a webfejlesztésben különösen fontos kategória.

---

## JSON

```text
application/json
```

REST API-k esetén rendkívül gyakori.

```http
Content-Type: application/json
```

Például:

```json
{
    "id": 10,
    "name": "Péter"
}
```

---

## XML

```text
application/xml
```

---

## PDF

```text
application/pdf
```

---

## JavaScript modul

A JavaScript fájloknál ma a `text/javascript` az általánosan használt MIME-típus.

```text
text/javascript
```

---

## ZIP

```text
application/zip
```

---

## GZIP

```text
application/gzip
```

---

## WebAssembly

```text
application/wasm
```

---

## JSON API-problémák

API-k esetén gyakran látod:

```http
Content-Type: application/json
```

és:

```http
Accept: application/json
```

A kettő jelentése:

```text
Content-Type
     ↓
Ezt küldöm neked JSON formátumban.

Accept
     ↓
JSON választ szeretnék kapni.
```

---

# 5. `image/*` – képek

A képek MIME-típusai az `image` kategóriába tartoznak.

## JPEG

```text
image/jpeg
```

## PNG

```text
image/png
```

## GIF

```text
image/gif
```

## SVG

```text
image/svg+xml
```

## WebP

```text
image/webp
```

## AVIF

```text
image/avif
```

Például egy PNG kép HTTP válaszában:

```http
Content-Type: image/png
```

---

# 6. `audio/*` – hangfájlok

### MP3

```text
audio/mpeg
```

### WAV

```text
audio/wav
```

### OGG

```text
audio/ogg
```

### WebM audio

```text
audio/webm
```

Például:

```http
Content-Type: audio/mpeg
```

---

# 7. `video/*` – videók

### MP4

```text
video/mp4
```

### WebM

```text
video/webm
```

### OGG / OGV

```text
video/ogg
```

Például:

```http
Content-Type: video/mp4
```

---

# 8. `font/*` – betűtípusok

Webfejlesztés során betűtípusoknál is találkozhatunk MIME-típusokkal.

### WOFF

```text
font/woff
```

### WOFF2

```text
font/woff2
```

A modern weben a WOFF2 különösen gyakori.

---

# 9. `multipart/*`

A `multipart` akkor különösen fontos, amikor **több különböző típusú adatot szeretnénk egy HTTP body-ban továbbítani**.

Legismertebb példája:

```text
multipart/form-data
```

Ez HTML űrlapoknál és **fájlfeltöltésnél** nagyon fontos.

Például egy felhasználó egyszerre küld:

```text
név
email
profilkép
```

A kérés:

```http
Content-Type: multipart/form-data; boundary=----WebKitFormBoundary...
```

Ilyenkor a body több részre van felosztva.

---

# 10. `application/x-www-form-urlencoded`

HTML űrlapoknál szintén gyakori:

```text
application/x-www-form-urlencoded
```

Például:

```http
Content-Type: application/x-www-form-urlencoded
```

A küldött adatok:

```text
name=Péter&age=30
```

formában jelenhetnek meg.

---

# 11. `application/octet-stream`

Ez egy általános bináris adattípus:

```text
application/octet-stream
```

Azt jelenti lényegében:

> Itt egy általános bináris adat található.

Például egy olyan fájlnál lehet használni, amelynek pontos MIME-típusa nem ismert.

---

# 12. MIME-típusok HTML-ben

A MIME-típusokkal HTML-ben is találkozhatsz.

Például:

```html
<script
    type="text/javascript"
    src="app.js"
></script>
```

Vagy:

```html
<link
    rel="stylesheet"
    type="text/css"
    href="style.css"
/>
```

A modern HTML-ben azonban a `type` attribútum ezeknél általában elhagyható.

Például elegendő:

```html
<script src="app.js"></script>
```

és:

```html
<link
    rel="stylesheet"
    href="style.css"
/>
```

---

# 13. MIME-típus HTTP válaszban

Tegyük fel, hogy a böngésző egy HTML oldalt kér:

```http
GET /index.html HTTP/1.1
Host: example.com
```

A szerver válasza:

```http
HTTP/1.1 200 OK
Content-Type: text/html

<!DOCTYPE html>
<html>
...
</html>
```

A böngésző a:

```text
Content-Type: text/html
```

alapján tudja, hogy HTML-dokumentumot kapott.

---

# 14. MIME-típus JSON API esetén

Egy REST API például:

```http
GET /api/books HTTP/1.1
Accept: application/json
```

A szerver válasza:

```http
HTTP/1.1 200 OK
Content-Type: application/json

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

A:

```text
application/json
```

jelzi, hogy a body JSON.

---

# 15. MIME-típus fájlküldésnél

Tegyük fel, hogy a szerver egy PDF-fájlt küld:

```http
HTTP/1.1 200 OK
Content-Type: application/pdf
Content-Disposition: attachment; filename="konyv.pdf"
```

A:

```text
application/pdf
```

a fájl tartalomtípusát jelöli.

A:

```text
Content-Disposition
```

pedig azt is jelezheti a böngészőnek, hogy a fájlt letöltésként kezelje.

---

# 16. MIME-típus és fájlkiterjesztés

Fontos, hogy a MIME-típus **nem ugyanaz**, mint a fájlkiterjesztés.

Például:

```text
index.html
```

fájlkiterjesztése:

```text
.html
```

MIME-típusa:

```text
text/html
```

Vagy:

```text
kep.png
```

esetén:

```text
.png
```

→

```text
image/png
```

Tehát:

```text
Fájlkiterjesztés       MIME-típus

.html             →    text/html
.css              →    text/css
.json             →    application/json
.pdf              →    application/pdf
.png              →    image/png
.jpg              →    image/jpeg
.mp3              →    audio/mpeg
.mp4              →    video/mp4
.zip              →    application/zip
```

---

# 17. Paraméterek a MIME-típus után

A MIME-típus után további paramétereket is megadhatunk.

Például:

```http
Content-Type: text/html; charset=UTF-8
```

Itt:

```text
text/html
    ↓
MIME-típus

charset=UTF-8
    ↓
paraméter
```

JSON esetén gyakran egyszerűen:

```http
Content-Type: application/json
```

A karakterkódolás kezelése a JSON esetében külön szabályok szerint történik, ezért nem szükséges minden JSON válaszhoz `charset=UTF-8` paramétert hozzáadni.

---

# 18. MIME-típusok és a böngésző

A MIME-típus segít a böngészőnek eldönteni, **hogyan kezelje a kapott adatot**.

Például:

```text
text/html
    ↓
HTML-ként értelmezi

image/png
    ↓
képként kezeli

application/json
    ↓
JSON-adatként kezeli

application/pdf
    ↓
PDF-dokumentumként kezeli

audio/mpeg
    ↓
hanganyagként kezeli

video/mp4
    ↓
videóként kezeli
```

---

# 19. Mi történik hibás MIME-típus esetén?

A szervernek lehetőleg a tartalomnak megfelelő `Content-Type` értéket kell küldenie.

Például ha egy JavaScript fájlt küld:

```http
Content-Type: text/html
```

miközben valójában JavaScriptet tartalmaz, az problémákat okozhat.

A böngészők biztonsági okokból bizonyos esetekben szigorúan ellenőrzik a MIME-típusokat.

Ehhez kapcsolódik például:

```http
X-Content-Type-Options: nosniff
```

Ez megakadályozza, hogy a böngésző bizonyos esetekben megpróbálja "kitalálni" a tartalom típusát.

---

# 20. A legfontosabb MIME-típusok

Érdemes első körben ezeket megtanulni:

| MIME-típus                 | Tartalom               |
| -------------------------- | ---------------------- |
| `text/html`                | HTML                   |
| `text/css`                 | CSS                    |
| `text/plain`               | Egyszerű szöveg        |
| `text/javascript`          | JavaScript             |
| `text/csv`                 | CSV                    |
| `application/json`         | JSON                   |
| `application/xml`          | XML                    |
| `application/pdf`          | PDF                    |
| `application/zip`          | ZIP                    |
| `application/octet-stream` | Általános bináris adat |
| `application/wasm`         | WebAssembly            |
| `image/jpeg`               | JPEG kép               |
| `image/png`                | PNG kép                |
| `image/gif`                | GIF kép                |
| `image/svg+xml`            | SVG                    |
| `image/webp`               | WebP kép               |
| `image/avif`               | AVIF kép               |
| `audio/mpeg`               | MP3                    |
| `audio/wav`                | WAV                    |
| `audio/ogg`                | OGG hang               |
| `video/mp4`                | MP4 videó              |
| `video/webm`               | WebM videó             |
| `font/woff2`               | WOFF2 betűtípus        |
| `multipart/form-data`      | Űrlap / fájlfeltöltés  |

---

## A legfontosabb összefüggés

Az előző témáinkhoz kapcsolódva:

```text
HTTP kérés
     │
     ├── Headers
     │      │
     │      ├── Accept: application/json
     │      └── Content-Type: application/json
     │
     └── Body
            │
            └── JSON adat
```

A válaszban:

```text
HTTP válasz
     │
     ├── Status: 200 OK
     │
     ├── Content-Type: application/json
     │
     └── Body
            │
            └── JSON adat
```

**Röviden:**

> A **MIME-típus** megmondja, hogy egy adat milyen tartalomtípusú. HTTP esetén leggyakrabban a `Content-Type` fejlécben találkozunk vele, például `text/html`, `application/json`, `image/png` vagy `application/pdf` értékként.

A webfejlesztés szempontjából a **`Content-Type` + MIME-típus** páros különösen fontos, mert ez köti össze a HTTP-kommunikációt a ténylegesen továbbított tartalom formátumával.
