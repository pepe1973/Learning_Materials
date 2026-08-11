# Mit értünk `kliens–szerver modell` alatt?

A **kliens–szerver modell** egy olyan hálózati kommunikációs modell, amelyben két fő szereplő van:

- **kliens (client):** szolgáltatást vagy adatot kér,
- **szerver (server):** a kérést fogadja, feldolgozza, majd választ küld.

A legegyszerűbb formában:

```text
┌──────────────┐
│    KLIENS    │
│              │
│ Böngésző     │
│ Mobilapp     │
│ Asztali app  │
└──────┬───────┘
       │
       │ kérés
       ▼
┌──────────────┐
│   SZERVER    │
│              │
│ Backend      │
│ API          │
│ Adatbázis    │
└──────┬───────┘
       │
       │ válasz
       ▼
┌──────────────┐
│    KLIENS    │
└──────────────┘
```

## 1. Mit csinál a kliens?

A **kliens** az a program vagy eszköz, amely igénybe szeretne venni egy szolgáltatást.

Például:

- webböngésző,
- mobilalkalmazás,
- asztali alkalmazás,
- másik szerver,
- JavaScript alkalmazás.

Amikor például beírod:

```text
https://example.com/books
```

a böngésző HTTP-kérést küld a szervernek.

Egyszerűsítve:

```http
GET /books HTTP/1.1
Host: example.com
```

---

## 2. Mit csinál a szerver?

A **szerver** fogadja a kliens kérését, feldolgozza azt, majd választ küld.

Például:

```text
Kliens
   │
   │ GET /books
   ▼
Szerver
   │
   ├── feldolgozza a kérést
   ├── lekérdezi az adatbázist
   └── összeállítja a választ
   │
   ▼
Kliens
```

A válasz például:

```http
HTTP/1.1 200 OK
Content-Type: application/json
```

és:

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

# 3. A kliens és a szerver feladatai

A két oldal feladata általában eltérő.

| Kliens                          | Szerver                   |
| ------------------------------- | ------------------------- |
| Kérést küld                     | Kérést fogad              |
| Felhasználói felületet biztosít | Üzleti logikát hajt végre |
| Felhasználói adatokat gyűjt     | Adatokat dolgoz fel       |
| Megjeleníti a választ           | Adatbázist kezelhet       |
| HTTP-kéréseket indít            | HTTP-válaszokat küld      |

Például egy könyvesbolt webalkalmazásnál:

```text
Böngésző
   │
   │ GET /api/books
   ▼
Backend
   │
   │ SELECT ...
   ▼
Adatbázis
   │
   │ könyvek
   ▼
Backend
   │
   │ JSON
   ▼
Böngésző
```

---

# 4. A kliens–szerver kommunikáció lépései

Egy tipikus webalkalmazásban:

### 1. A kliens kérést küld

```http
GET /api/books HTTP/1.1
```

### 2. A szerver fogadja

A backend például egy Node.js, Django vagy ASP.NET alkalmazás lehet.

### 3. A szerver feldolgozza

Például:

```text
GET /api/books
        ↓
útvonal felismerése
        ↓
adatbázis lekérdezése
        ↓
eredmény feldolgozása
```

### 4. A szerver választ küld

```http
HTTP/1.1 200 OK
Content-Type: application/json
```

### 5. A kliens feldolgozza a választ

Például JavaScript segítségével megjeleníti a könyveket.

---

# 5. A szerver nem feltétlenül csak egy gép

A „szerver” kifejezés nem feltétlenül egyetlen fizikai számítógépet jelent.

Egy összetettebb rendszerben például:

```text
              KLIENS
                 │
                 ▼
            Web Server
                 │
                 ▼
            API Server
                 │
          ┌──────┴──────┐
          ▼             ▼
      Adatbázis     Külső API
```

Tehát egy kliens kérése több különböző szolgáltatáson is keresztülmehet.

---

# 6. Kliens és szerver ugyanazon a gépen

Fejlesztés közben gyakran mindkettő ugyanazon a számítógépen fut.

Például:

```text
Böngésző
   │
   │ http://localhost:3000
   ▼
Node.js / Express szerver
```

Ilyenkor a kliens és a szerver fizikailag ugyanazon a gépen van, mégis **külön szerepet töltenek be**.

A `localhost` a saját számítógépedet jelenti.

---

# 7. A kliens–szerver modell és a HTTP

A weben a kliens és a szerver közötti kommunikáció egyik legfontosabb protokollja a **HTTP**.

A folyamat:

```text
KLIENS
   │
   │ HTTP request
   ▼
SZERVER
   │
   │ HTTP response
   ▼
KLIENS
```

A HTTP-kérés tartalmazhat például:

```text
HTTP metódus
URL
HTTP fejlécek
request body
```

A HTTP-válasz pedig:

```text
státuszkód
HTTP fejlécek
response body
```

---

# 8. Kliens–szerver modell egy REST API esetén

A korábbi backend témákhoz kapcsolódva egy REST API tipikusan így működik:

```text
React / HTML / JavaScript
          │
          │ HTTP
          ▼
     Express.js
          │
          │
          ▼
       MongoDB
```

Például:

```http
GET /api/books
```

A szerver lekérdezi az adatbázist:

```text
MongoDB
   ↓
könyvek
```

majd JSON formátumban válaszol:

```json
[
    {
        "id": 1,
        "title": "Egri csillagok"
    }
]
```

---

# 9. A kliens–szerver modell előnyei

### Központosított adatok

Az adatokat a szerver kezelheti, így több kliens ugyanazokat az adatokat érheti el.

```text
         ┌── Böngésző
         │
Szerver ─┼── Mobilapp
         │
         └── Asztali alkalmazás
```

### Több kliens használhatja ugyanazt a szolgáltatást

Ugyanaz az API kiszolgálhat:

- webalkalmazást,
- mobilalkalmazást,
- asztali alkalmazást,
- más backend szolgáltatást.

### Könnyebb központilag kezelni az adatokat

Például egy könyv adatainak módosítását a szerver és az adatbázis kezeli, nem minden kliens külön-külön.

---

# 10. Hátrányok

A modellnek vannak hátrányai is.

### Szerverfüggőség

Ha a szerver nem működik:

```text
Kliens
   │
   │ kérés
   ▼
❌ Szerver
```

akkor a kliens nem tudja igénybe venni a szerver által biztosított szolgáltatást.

### Hálózati kapcsolat szükséges

A kliensnek kommunikálnia kell a szerverrel, ezért a hálózat minősége is befolyásolhatja az alkalmazás működését.

### A szerver túlterhelődhet

Ha túl sok kliens küld egyszerre kéréseket:

```text
Kliens ─┐
Kliens ─┤
Kliens ─┤
Kliens ─┼──► Szerver
Kliens ─┤
Kliens ─┘
```

akkor a szerver teljesítménye elégtelenné válhat.

---

# 11. Fontos fogalom: kérés–válasz modell

A webes kliens–szerver kommunikációt gyakran **request–response modellnek** is nevezzük.

```text
        REQUEST
Kliens ───────────► Szerver
       ◄───────────
        RESPONSE
```

Például:

```text
GET /api/books
        ↓
     SERVER
        ↓
200 OK
[
    {...},
    {...}
]
```

A kliens általában **nem közvetlenül az adatbázishoz kapcsolódik**, hanem a szerveren keresztül éri el az adatokat.

Ez egy nagyon fontos architekturális elv:

```text
❌ Nem ideális:

Böngésző ─────────► Adatbázis


✅ Tipikus:

Böngésző ──► Backend ──► Adatbázis
```

A backend így ellenőrizheti például:

- a jogosultságokat,
- a bemeneti adatokat,
- az üzleti szabályokat,
- a hitelesítést,
- az adatbázis-műveleteket.

---

## Összefoglalás

A **kliens–szerver modell** olyan kommunikációs modell, amelyben a **kliens szolgáltatást vagy adatot kér a szervertől**, a **szerver pedig feldolgozza a kérést és választ küld**.

A webfejlesztésben a legtipikusabb felépítés:

```text
┌────────────┐
│   KLIENS   │
│            │
│ Böngésző   │
│ React      │
│ Mobilapp   │
└─────┬──────┘
      │
      │ HTTP request
      ▼
┌────────────┐
│  BACKEND   │
│            │
│ Node.js    │
│ Express    │
│ Django     │
│ ASP.NET    │
└─────┬──────┘
      │
      │ adatbázis-lekérdezés
      ▼
┌────────────┐
│ ADATBÁZIS  │
│            │
│ MongoDB    │
│ MySQL      │
│ SQLite     │
└────────────┘
```

**A lényeg:** a kliens elsősorban a felhasználóval és a megjelenítéssel foglalkozik, a szerver pedig az adatok és az üzleti logika kezelését végzi. A kettő között jellemzően HTTP/HTTPS segítségével történik a kommunikáció.
