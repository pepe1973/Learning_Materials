# Mit értünk `dinamikus oldalak` alatt `frontend` esetén?

A **dinamikus oldal** olyan frontend oldal, amelynek **tartalma vagy megjelenése futás közben, adatok és felhasználói műveletek alapján változik**.

Egyszerűen:

> **A dinamikus oldal nem mindig ugyanazt a tartalmat jeleníti meg, hanem a rendelkezésre álló adatok, az URL, a felhasználói állapot vagy a felhasználó műveletei alapján változik.**

---

## 1. Statikus és dinamikus oldal

### Statikus oldal

Egy statikus oldal tartalma alapvetően előre meghatározott:

```html
<h1>Üdvözöljük a könyvesboltban!</h1>
<p>Tekintse meg kínálatunkat!</p>
```

Ha minden felhasználó ugyanazt az oldalt kapja, akkor ez statikus tartalom.

### Dinamikus oldal

A tartalom például egy API-ból érkezik:

```text
Frontend
   │
   │ GET /api/books
   ▼
Backend
   │
   ▼
Adatbázis
   │
   ▼
Könyvek adatai
```

A frontend ezekből az adatokból építi fel az oldalt.

---

# 2. Egyszerű példa

Legyen egy könyves webáruház.

Az oldal kezdetben:

```text
Könyvek betöltése...
```

Az API válasza:

```json
[
    {
        "id": 1,
        "title": "C# programozás"
    },
    {
        "id": 2,
        "title": "JavaScript"
    }
]
```

A frontend ezután:

```text
Könyvek

C# programozás
JavaScript
```

oldalt jelenít meg.

Ha az adatbázisban új könyv jelenik meg, a frontend már azt is megjelenítheti.

---

# 3. A dinamikus oldal tartalma több forrásból származhat

A tartalom változhat például:

### API-adatok alapján

```text
GET /api/products
```

### URL alapján

```text
/products/15
```

### Query paraméter alapján

```text
/products?category=books
```

### Felhasználói állapot alapján

```text
Bejelentkezve → Profil
Nincs bejelentkezve → Bejelentkezés
```

### Felhasználói művelet alapján

```text
Kattintás
   ↓
Menü megnyitása
```

---

# 4. Dinamikus oldal és route paraméter

Korábban megismertük a route paramétereket.

Például:

```text
/books/15
```

Itt a `15` a könyv azonosítója.

A frontend ebből tudhatja, hogy melyik könyv részleteit kell megjelenítenie:

```text
/books/15
     │
     ▼
BookDetailsPage
     │
     │ id = 15
     ▼
GET /api/books/15
     │
     ▼
Könyv adatai
```

Ha az URL:

```text
/books/25
```

akkor ugyanaz az oldalstruktúra már egy másik könyvet jelenít meg.

Tehát:

```text
/books/15 → C# programozás
/books/25 → JavaScript
/books/42 → Python
```

Ez egy tipikus dinamikus oldal.

---

# 5. Egy oldal többféle tartalmat jeleníthet meg

Például egy termékoldalon:

```text
┌──────────────────────────────┐
│ JavaScript könyv             │
│                              │
│ Ár: 12 990 Ft                │
│ Készleten: igen              │
│                              │
│ [Kosárba]                    │
└──────────────────────────────┘
```

Az adatok az API-ból érkezhetnek:

```json
{
    "id": 15,
    "name": "JavaScript könyv",
    "price": 12990,
    "available": true
}
```

A frontend ezek alapján készíti el a felületet.

---

# 6. Dinamikus lista

Nagyon gyakori dinamikus oldal a listaoldal.

Például:

```text
BooksPage
   │
   ▼
GET /api/books
   │
   ▼
┌──────────────────┐
│ C# programozás   │
│ JavaScript       │
│ Python           │
│ Django           │
└──────────────────┘
```

Ha az API 100 könyvet ad vissza, 100 könyv jelenhet meg.

Ha csak 10-et, akkor 10.

A frontend tehát nem feltétlenül tartalmazza előre a könyvek HTML-kódját.

---

# 7. Dinamikus keresés

A felhasználó beírja:

```text
javascript
```

A frontend például ezt küldi:

```text
GET /api/books?search=javascript
```

A válasz alapján az oldal frissül:

```text
Keresési eredmények:

JavaScript alapok
Modern JavaScript
JavaScript haladóknak
```

Ha a keresést megváltoztatjuk:

```text
python
```

akkor más tartalom jelenik meg.

---

# 8. Dinamikus szűrés

Például:

```text
Kategória:

☐ C#
☑ JavaScript
☐ Python
```

A kiválasztás után:

```text
/books?category=javascript
```

Az oldal csak a JavaScripthez tartozó könyveket jeleníti meg.

---

# 9. Dinamikus felhasználói felület

Nemcsak az adatok változhatnak.

Az oldal **felhasználói műveletekre is reagálhat**.

Például:

```text
[Menü]
```

kattintás után:

```text
┌─────────────┐
│ Főoldal     │
│ Könyvek     │
│ Kosár       │
│ Profil      │
└─────────────┘
```

Ez is dinamikus viselkedés.

---

# 10. Dinamikus állapot

A frontendnek lehet saját **state-je**.

Például:

```javascript
let count = 0;
```

A felhasználó rákattint:

```text
[+]
```

és:

```text
count = 1
```

majd:

```text
count = 2
```

A megjelenített oldal ennek megfelelően változik:

```text
Kosár: 0
```

→

```text
Kosár: 1
```

→

```text
Kosár: 2
```

---

# 11. Dinamikus oldal és backend

A dinamikus frontend oldal gyakran a backenddel együttműködve működik.

```text
        Frontend
           │
           │ HTTP request
           ▼
        Backend
           │
           ▼
       Adatbázis
           │
           ▼
        Adatok
           │
           ▼
        Frontend
           │
           ▼
      Dinamikus UI
```

Például egy termékoldal esetében:

```text
/products/15
      │
      ▼
ProductDetailsPage
      │
      │ GET /api/products/15
      ▼
    Backend
      │
      ▼
  Database
```

---

# 12. Dinamikus oldal SPA esetén

SPA-nál gyakran ugyanaz a frontend komponens kezeli az URL-eket:

```text
/books/15
/books/25
/books/42
```

A router például:

```text
/books/:id
```

útvonalhoz rendeli:

```text
BookDetailsPage
```

Ezután az oldal a `:id` alapján lekéri a megfelelő adatokat.

```text
/books/15
    ↓
id = 15
    ↓
BookDetailsPage
    ↓
GET /api/books/15
```

Így nem kell külön HTML-oldalt létrehozni minden egyes könyvhöz.

---

# 13. Dinamikus oldal és kliensoldali navigáció

A két korábbi fogalom együtt is megjelenik:

```text
Felhasználó
    │
    │ kattintás
    ▼
/books/25
    │
    ▼
Frontend Router
    │
    ▼
BookDetailsPage
    │
    │ API-kérés
    ▼
Backend
    │
    ▼
Könyv adatai
    │
    ▼
Dinamikus megjelenítés
```

A navigáció kliensoldali lehet, miközben az oldal tartalma dinamikusan érkezik az API-ból.

---

# 14. Loading állapot

Dinamikus oldalnál számolni kell azzal, hogy az adatok nem azonnal érkeznek meg.

Ezért megjelenhet:

```text
Könyv betöltése...
```

majd:

```text
JavaScript programozás
12 990 Ft
Készleten
```

A folyamat:

```text
Betöltés
   ↓
Loading
   ↓
API-kérés
   ↓
Adat megérkezett
   ↓
Tartalom megjelenítése
```

---

# 15. Hibaállapot

Az API-kérés sikertelen is lehet.

Ilyenkor:

```text
Könyv betöltése...
       ↓
   API-hiba
       ↓
Nem sikerült betölteni a könyvet.
```

Egy jól elkészített dinamikus oldal általában kezeli:

- loading állapotot,
- sikeres állapotot,
- üres állapotot,
- hibás állapotot.

---

# 16. Dinamikus oldal és komponensek

Egy modern frontendben az oldal gyakran több komponensből épül fel:

```text
ProductPage
│
├── Header
├── ProductImage
├── ProductInfo
├── Price
├── AddToCartButton
├── Reviews
└── Footer
```

Ezek közül több a kapott adatok alapján változhat.

Például:

```text
ProductInfo
    │
    ├── name
    ├── price
    ├── description
    └── availability
```

---

# 17. Statikus és dinamikus oldal összehasonlítása

| Statikus oldal                      | Dinamikus oldal               |
| ----------------------------------- | ----------------------------- |
| Előre meghatározott tartalom        | Futás közben változó tartalom |
| Minden felhasználónak hasonló lehet | Felhasználónként eltérhet     |
| Nem feltétlenül használ API-t       | Gyakran használ API-t         |
| Egyszerűbb                          | Összetettebb                  |
| Kevésbé interaktív                  | Interaktív lehet              |
| Például bemutatkozó oldal           | Például webshop               |

---

# 18. Fontos: a dinamikus oldal nem feltétlenül jelent dinamikus HTML-generálást a szerveren

A „dinamikus oldal” kifejezés többféle technológiára vonatkozhat.

### Szerveroldali dinamikus oldal

```text
Browser
   │
   ▼
Server
   │
   ├── adatok
   └── template
         │
         ▼
       HTML
```

### Kliensoldali dinamikus oldal

```text
Browser
   │
   ▼
Frontend
   │
   ▼
API
   │
   ▼
Adatok
   │
   ▼
Dinamikus UI
```

Tehát a dinamizmus létrejöhet **szerveroldalon vagy kliensoldalon** is.

---

# 19. Egy webshop teljes példája

Egy modern könyves webáruházban:

```text
                    Webshop
                       │
             ┌─────────┴─────────┐
             │                   │
         Frontend              Backend
             │                   │
          Router                API
             │                   │
          Page                  Database
             │
        Components
             │
             ▼
       Dinamikus UI
```

A felhasználó megnyitja:

```text
/books/25?tab=reviews
```

A frontend:

1. felismeri az útvonalat,
2. kinyeri a `25` azonosítót,
3. felismeri a `tab=reviews` query paramétert,
4. betölti a könyv adatait,
5. megjeleníti a könyvet,
6. megjeleníti az értékeléseket,
7. reagál a felhasználói műveletekre.

---

# Összefoglalás

A **dinamikus frontend oldal** olyan oldal, amelynek tartalma vagy viselkedése **futás közben változik**.

A változás történhet például:

```text
              Dinamikus oldal
                    │
      ┌─────────────┼─────────────┐
      ▼             ▼             ▼
   API-adat       URL          State
      │             │             │
      ▼             ▼             ▼
   termékek       /books/25    kosár
      │             │             │
      └─────────────┼─────────────┘
                    ▼
               Dinamikus UI
```

A legfontosabb gondolat:

> **A dinamikus oldal nem egy előre rögzített tartalmat jelenít meg, hanem az aktuális adatok, URL-paraméterek, felhasználói állapot és interakciók alapján állítja elő vagy módosítja a megjelenést.**

Egy modern frontendben tehát a **routing, URL-kezelés, kliensoldali navigáció, state, komponensek és API-kommunikáció** együtt teszik lehetővé a dinamikus oldalak kialakítását.
