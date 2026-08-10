# Mi az `API` és mi a feladata?

Az **API (Application Programming Interface)** egy olyan **szabályozott programozási felület**, amelyen keresztül különböző programok, alkalmazások vagy rendszerek kommunikálhatnak egymással.

Egyszerűen:

> **Az API egy meghatározott módot biztosít arra, hogy egy program szolgáltatásokat vagy adatokat kérjen egy másik programtól.**

Webfejlesztésben az API legtöbbször egy **backend által biztosított HTTP-alapú felületet** jelent.

---

# 1. Miért van szükség API-ra?

Tegyük fel, hogy van egy könyvesbolt webalkalmazásunk.

A felhasználó a böngészőben szeretné látni a könyveket:

```text
┌─────────────────┐
│    Böngésző     │
│    Frontend     │
└────────┬────────┘
         │
         │ API-kérés
         ▼
┌─────────────────┐
│     Backend     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│    Adatbázis    │
└─────────────────┘
```

A frontendnek nem kell közvetlenül hozzáférnie az adatbázishoz.

Ehelyett a backend biztosít egy API-t:

```text
GET /api/books
```

A frontend ezt meghívja, a backend pedig visszaadja a könyvek adatait.

---

# 2. Az API tulajdonképpen egy szerződés

Az API meghatározza, hogy:

- milyen címen érhető el egy szolgáltatás,
- milyen HTTP-metódust kell használni,
- milyen adatokat lehet küldeni,
- milyen adatokat kapunk vissza,
- milyen formátumban érkezik a válasz,
- milyen hibák fordulhatnak elő.

Például:

```text
GET /api/books
```

jelentése:

> Add vissza a könyvek listáját.

Egy másik:

```text
GET /api/books/15
```

jelentése:

> Add vissza a 15-ös azonosítójú könyvet.

---

# 3. API endpoint

Az API egyik legfontosabb fogalma az **endpoint**.

Az endpoint egy olyan konkrét API-végpont, amelyen keresztül egy meghatározott művelet érhető el.

Például:

```text
GET    /api/books
GET    /api/books/15
POST   /api/books
PUT    /api/books/15
PATCH  /api/books/15
DELETE /api/books/15
```

Ezek különböző API-végpontok/műveletek.

---

# 4. API és HTTP

Webes API esetén az API általában a **HTTP protokollt** használja.

Például:

```http
GET /api/books HTTP/1.1
Host: example.com
```

A szerver válasza:

```http
HTTP/1.1 200 OK
Content-Type: application/json
```

majd:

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

# 5. REST API

A webfejlesztésben nagyon gyakori az úgynevezett **REST API**.

A REST szemlélet szerint az erőforrásokat URL-ekkel, a műveleteket pedig HTTP-metódusokkal kezeljük.

Például egy könyv erőforrás:

```text
/api/books
```

### Összes könyv lekérése

```http
GET /api/books
```

### Egy könyv lekérése

```http
GET /api/books/15
```

### Új könyv létrehozása

```http
POST /api/books
```

### Könyv módosítása

```http
PUT /api/books/15
```

### Könyv részleges módosítása

```http
PATCH /api/books/15
```

### Könyv törlése

```http
DELETE /api/books/15
```

Ez jól szemlélteti az API és a HTTP-metódusok kapcsolatát.

---

# 6. API-kérés és API-válasz

Egy API kommunikáció két alapvető része:

```text
API Request
     ↓
   Backend
     ↓
API Response
```

Például a kliens elküldi:

```http
GET /api/books/15
```

A backend válaszol:

```http
HTTP/1.1 200 OK
Content-Type: application/json
```

```json
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

---

# 7. API használata JavaScriptből

Frontendről egy API-t például a `fetch()` segítségével használhatunk:

```javascript
const response = await fetch('https://example.com/api/books');

const books = await response.json();

console.log(books);
```

A folyamat:

```text
JavaScript
    │
    │ fetch()
    ▼
HTTP kérés
    │
    ▼
Backend API
    │
    ▼
Adatbázis
    │
    ▼
Backend API
    │
    ▼
JSON válasz
    │
    ▼
JavaScript
```

---

# 8. POST kérés adatok küldésére

Az API nemcsak adatokat szolgáltathat, hanem adatokat is fogadhat.

Például új könyv létrehozása:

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

A backend megkapja:

```json
{
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

majd elmentheti az adatbázisba.

---

# 9. Az API elrejti a backend belső működését

Ez az API egyik fontos előnye.

A frontendnek nem kell tudnia, hogy a backend:

- MySQL-t használ,
- PostgreSQL-t használ,
- MongoDB-t használ,
- SQLite-ot használ,
- milyen programozási nyelven készült,
- milyen üzleti logikát alkalmaz.

A frontend csak az API-val kommunikál:

```text
┌─────────────┐
│  Frontend   │
└──────┬──────┘
       │
       │ API
       ▼
┌─────────────┐
│   Backend   │
├─────────────┤
│ Business    │
│ Logic       │
├─────────────┤
│ Repository  │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Database   │
└─────────────┘
```

Ezáltal az API egyfajta **absztrakciós réteg** is.

---

# 10. API és adatbázis nem ugyanaz

Ezt érdemes különösen megjegyezni.

Az **adatbázis** az adatok tárolására szolgál:

```text
MySQL
PostgreSQL
MongoDB
SQLite
```

Az **API** pedig hozzáférési felületet biztosíthat ezekhez az adatokhoz:

```text
GET /api/books
POST /api/books
DELETE /api/books/15
```

Tehát:

```text
Frontend
   │
   ▼
 API
   │
   ▼
Backend
   │
   ▼
Adatbázis
```

A frontend általában **nem közvetlenül az adatbázissal kommunikál**.

---

# 11. API-k más területeken is léteznek

Az API nem kizárólag webes API-t jelent.

Például egy programozási nyelv vagy könyvtár is rendelkezhet API-val.

C# esetén például a `.NET API` számos osztályt és metódust biztosít:

```csharp
string text = "Hello";

int length = text.Length;
```

A `string` típus által biztosított tulajdonságok és metódusok is tekinthetők az adott programozási felület részének.

---

# 12. Külső API-k

Egy alkalmazás más vállalatok vagy szolgáltatások API-jait is használhatja.

Például:

```text
Saját alkalmazás
      │
      ├────► Fizetési API
      │
      ├────► Térkép API
      │
      ├────► Időjárás API
      │
      └────► E-mail API
```

Ilyenkor nem nekünk kell az adott szolgáltatás teljes működését megvalósítani.

Az API-n keresztül használjuk a szolgáltatást.

---

# 13. API és backend kapcsolata

Fontos különbség:

> **A backend nem azonos az API-val.**

A backend egy teljes szerveroldali alkalmazás lehet:

```text
Backend
│
├── API
├── Business Logic
├── Authentication
├── Validation
├── Database Access
├── Logging
└── Error Handling
```

Az API ennek csak egy része: **a külvilág számára biztosított programozási felület**.

---

# 14. Egyszerű teljes példa

Tegyük fel, hogy egy könyvesbolt backendünk van.

A kliens:

```http
GET /api/books
```

A backend:

```text
Route
  ↓
Controller
  ↓
Service
  ↓
Repository
  ↓
Database
```

Az adatbázisból megkapja az adatokat.

A backend pedig:

```http
HTTP/1.1 200 OK
Content-Type: application/json
```

választ küld:

```json
[
    {
        "id": 1,
        "title": "Egri csillagok",
        "price": 4500
    },
    {
        "id": 2,
        "title": "A Pál utcai fiúk",
        "price": 3500
    }
]
```

A frontend ezután feldolgozza és megjeleníti az adatokat.

---

# Összefoglalás

Az **API (Application Programming Interface)** egy meghatározott programozási felület, amelyen keresztül egy program vagy rendszer szolgáltatásokat és adatokat használhat egy másik programtól.

Webes környezetben:

```text
┌─────────────┐
│   Frontend  │
└──────┬──────┘
       │
       │ HTTP / HTTPS
       ▼
┌─────────────┐
│ API         │
│             │
│ /api/books  │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│   Backend   │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Adatbázis  │
└─────────────┘
```

**A legfontosabb fogalmak:**

- **API** → programok közötti kommunikációs felület
- **Endpoint** → egy konkrét API-végpont
- **HTTP metódus** → meghatározza a művelet jellegét
- **Request** → kliens által küldött kérés
- **Response** → szerver által küldött válasz
- **JSON** → gyakori adatcsere-formátum
- **REST API** → HTTP-alapú, erőforrásokra épülő API-megközelítés

**Röviden:** az API egy **közvetítő és szerződés a különböző szoftverek között**, amely meghatározza, hogyan kérhetnek és adhatnak át egymásnak adatokat vagy szolgáltatásokat.
