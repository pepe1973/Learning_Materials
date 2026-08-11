# Mi a `szerver` (`backend`) feladata?

A **szerver**, illetve webalkalmazások esetén a **backend** az alkalmazásnak az a része, amely a **kliens kéréseit fogadja és feldolgozza**, végrehajtja az alkalmazás üzleti logikáját, kezeli az adatokat, majd választ küld a kliensnek.

Egyszerűen:

```text
┌──────────────┐
│    KLIENS    │
│   FRONTEND   │
│              │
│ HTML         │
│ CSS          │
│ JavaScript   │
└──────┬───────┘
       │
       │ HTTP / HTTPS
       ▼
┌──────────────┐
│   SZERVER    │
│   BACKEND    │
│              │
│ Üzleti logika│
│ API          │
│ Hitelesítés  │
│ Adatkezelés  │
└──────┬───────┘
       │
       ▼
┌──────────────┐
│  ADATBÁZIS   │
└──────────────┘
```

## 1. HTTP-kérések fogadása

A backend egyik legfontosabb feladata a kliens által küldött HTTP-kérések fogadása.

Például:

```http
GET /api/books
```

A backend megvizsgálja:

- milyen URL-re érkezett a kérés,
- milyen HTTP metódust használ,
- milyen fejléceket tartalmaz,
- milyen adatokat küldött a kliens.

---

## 2. HTTP-válasz küldése

A kérés feldolgozása után a backend választ küld.

Például:

```http
HTTP/1.1 200 OK
Content-Type: application/json
```

A válasz törzse lehet:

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

# 3. API-k biztosítása

A backend gyakran **API-t (Application Programming Interface)** biztosít a frontend számára.

Például egy könyvesbolt API-ja:

```text
GET     /api/books
GET     /api/books/5
POST    /api/books
PUT     /api/books/5
PATCH   /api/books/5
DELETE  /api/books/5
```

A frontend ezeket az API-végpontokat használja az adatok lekérésére és módosítására.

---

# 4. Üzleti logika végrehajtása

A backend egyik legfontosabb feladata az **üzleti szabályok végrehajtása**.

Például egy webáruházban:

```text
rendelés
   ↓
van elegendő készlet?
   ↓
igen
   ↓
ár kiszámítása
   ↓
kedvezmény alkalmazása
   ↓
szállítási díj kiszámítása
   ↓
rendelés mentése
```

Ezeket a szabályokat nem célszerű kizárólag a frontendben kezelni, mert a kliensoldali kód módosítható és nem tekinthető megbízható biztonsági határnak.

---

# 5. Adatbázis kezelése

A backend gyakran kapcsolatot tart egy adatbázissal.

Például:

```text
Frontend
   │
   │ GET /api/books
   ▼
Backend
   │
   │ lekérdezés
   ▼
Adatbázis
   │
   │ könyvek
   ▼
Backend
   │
   │ JSON
   ▼
Frontend
```

Adatbázis lehet például:

- SQLite
- MySQL
- PostgreSQL
- MongoDB
- SQL Server

A backend végzi például:

- adatok lekérdezését,
- beszúrását,
- módosítását,
- törlését.

---

# 6. Adatok validálása

A backendnek **mindig ellenőriznie kell a kliens által küldött adatokat**.

Például a kliens ezt küldi:

```json
{
    "name": "Péter",
    "age": -20
}
```

A backend ellenőrizheti:

```text
age >= 0 ?
```

Ha nem:

```http
HTTP/1.1 400 Bad Request
```

vagy az alkalmazás validációs szabályaitól függően:

```http
HTTP/1.1 422 Unprocessable Content
```

---

# 7. Hitelesítés

A backend végzi a felhasználók **hitelesítésének (authentication)** szerveroldali részét.

Például:

```text
Felhasználó
    │
    │ email + jelszó
    ▼
Frontend
    │
    │ POST /api/login
    ▼
Backend
    │
    ├── felhasználó keresése
    ├── jelszó ellenőrzése
    └── hitelesítés
```

Sikeres hitelesítés után például session vagy token segítségével tartható fenn a bejelentkezett állapot.

---

# 8. Jogosultságok kezelése

A **jogosultság (authorization)** ellenőrzése szintén backend-feladat.

Például:

```text
Felhasználó
    ↓
be van jelentkezve?
    ↓
igen
    ↓
adminisztrátor?
    ↓
nem
    ↓
403 Forbidden
```

Például csak adminisztrátor törölhet könyvet:

```http
DELETE /api/books/15
```

Ha nincs megfelelő jogosultsága:

```http
403 Forbidden
```

---

# 9. Biztonság

A backend fontos biztonsági feladatokat is ellát.

Például:

- hitelesítés,
- jogosultság-ellenőrzés,
- bemeneti adatok ellenőrzése,
- SQL injection elleni védelem,
- érzékeny adatok védelme,
- megfelelő HTTP-fejlécek használata,
- rate limiting,
- hibák megfelelő kezelése.

A kliensnek **nem szabad megbízni**.

Például hiába tiltjuk le frontendben:

```text
[Admin funkció]
```

egy támadó közvetlenül is küldhet HTTP-kérést:

```http
DELETE /api/users/5
```

Ezért a backendnek önállóan kell ellenőriznie a jogosultságot.

---

# 10. Fájlfeltöltés kezelése

A backend kezelheti a kliens által feltöltött fájlokat.

Például:

```text
Frontend
   │
   │ profilkép
   ▼
Backend
   │
   ├── fájl ellenőrzése
   ├── méret ellenőrzése
   ├── típus ellenőrzése
   └── tárolás
```

A HTTP-kérés ilyenkor gyakran:

```http
Content-Type: multipart/form-data
```

formátumú.

---

# 11. Külső szolgáltatások használata

A backend más szerverekkel vagy szolgáltatásokkal is kommunikálhat.

Például:

```text
Frontend
    │
    ▼
Backend
    │
    ├── Adatbázis
    │
    ├── Fizetési szolgáltató
    │
    ├── E-mail szolgáltató
    │
    └── Külső API
```

A frontendnek nem feltétlenül kell közvetlenül kapcsolatba lépnie ezekkel.

---

# 12. Hibakezelés

A backendnek megfelelően kell kezelnie a hibákat.

Például ha egy könyv nem létezik:

```http
HTTP/1.1 404 Not Found
```

Ha szerveroldali probléma történik:

```http
HTTP/1.1 500 Internal Server Error
```

Egy API akár részletes JSON-választ is küldhet:

```json
{
    "error": "BookNotFound",
    "message": "A könyv nem található."
}
```

---

# 13. Adatok átalakítása

A backend gyakran különböző formátumok között alakítja az adatokat.

Például az adatbázisban:

```text
Book
 ├── Id
 ├── Title
 ├── AuthorId
 └── Price
```

A frontendnek pedig:

```json
{
    "id": 10,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza",
    "price": 3990
}
```

A backend összeállíthatja a frontend számára megfelelő választ.

---

# 14. Naplózás

A szerver naplózhatja például:

```text
2026-08-04 13:20 GET /api/books 200
2026-08-04 13:21 POST /api/books 201
2026-08-04 13:22 GET /api/books/999 404
2026-08-04 13:23 DELETE /api/books/5 403
```

A naplózás fontos:

- hibakereséshez,
- biztonsági ellenőrzéshez,
- teljesítményelemzéshez,
- rendszerfelügyelethez.

---

# 15. Backend technológiák

A backend sokféle programozási nyelven és keretrendszerrel készülhet.

Például:

| Nyelv      | Technológia              |
| ---------- | ------------------------ |
| JavaScript | Node.js + Express        |
| TypeScript | Node.js + Express/NestJS |
| Python     | Django                   |
| Python     | Flask                    |
| C#         | ASP.NET Core             |
| Java       | Spring                   |
| PHP        | Laravel                  |

A korábbi témáidhoz kapcsolódva például:

```text
C# + ASP.NET Core
        ↓
      Backend
        ↓
      API
        ↓
    Adatbázis
```

vagy:

```text
JavaScript + Node.js + Express
        ↓
      Backend
        ↓
      API
        ↓
    MongoDB
```

---

# 16. Frontend és backend együtt

Egy teljes webalkalmazás például így épülhet fel:

```text
┌───────────────────────────┐
│          FRONTEND         │
│                           │
│ HTML / CSS / JavaScript   │
│ React                     │
└─────────────┬─────────────┘
              │
              │ HTTP / HTTPS
              ▼
┌───────────────────────────┐
│          BACKEND          │
│                           │
│ API                       │
│ Üzleti logika             │
│ Validáció                 │
│ Hitelesítés               │
│ Jogosultságok             │
└─────────────┬─────────────┘
              │
              │
              ▼
┌───────────────────────────┐
│        ADATBÁZIS          │
│                           │
│ PostgreSQL / MySQL /      │
│ MongoDB / SQLite          │
└───────────────────────────┘
```

## Összefoglalva

A **backend legfontosabb feladatai**:

1. **HTTP-kérések fogadása**
2. **API-k biztosítása**
3. **Üzleti logika végrehajtása**
4. **Adatbázis kezelése**
5. **Adatok validálása**
6. **Hitelesítés kezelése**
7. **Jogosultságok ellenőrzése**
8. **Biztonsági feladatok ellátása**
9. **Fájlok kezelése**
10. **Külső szolgáltatásokkal való kommunikáció**
11. **Hibakezelés**
12. **HTTP-válaszok előállítása**

A legfontosabb különbség tehát:

```text
FRONTEND
   ↓
Amit a felhasználó lát és használ.

BACKEND
   ↓
Ami a háttérben feldolgozza a kéréseket,
kezeli az adatokat és végrehajtja az
alkalmazás üzleti szabályait.
```

A kliens és a backend között pedig jellemzően **HTTP/HTTPS alapú request–response kommunikáció** zajlik.
