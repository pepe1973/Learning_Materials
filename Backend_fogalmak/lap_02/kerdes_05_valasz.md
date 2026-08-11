# Mi az `adatbázis` feladata?

Az **adatbázis** feladata, hogy az alkalmazás számára szükséges adatokat **szervezetten, tartósan és megbízhatóan tárolja, kezelje és visszakereshetővé tegye**.

A kliens–szerver modellben általában így helyezkedik el:

```text
┌──────────────┐
│    KLIENS    │
│   FRONTEND   │
└──────┬───────┘
       │
       │ HTTP / HTTPS
       ▼
┌──────────────┐
│   BACKEND    │
│    SZERVER   │
└──────┬───────┘
       │
       │ adatbázis-műveletek
       ▼
┌──────────────┐
│  ADATBÁZIS   │
└──────────────┘
```

A fontos alapelv:

> **A frontend általában nem közvetlenül az adatbázissal kommunikál, hanem a backend közvetítésével.**

---

# 1. Adatok tartós tárolása

Az adatbázis egyik legfontosabb feladata az adatok **perzisztens tárolása**.

Például egy könyvesbolt esetén:

```text
Könyv
├── azonosító
├── cím
├── szerző
├── ár
└── készlet
```

Ha az alkalmazást bezárjuk, az adatoknak továbbra is meg kell maradniuk.

```text
Alkalmazás fut
     ↓
Adatok mentése
     ↓
Adatbázis
     ↓
Alkalmazás leáll
     ↓
Adatok továbbra is megmaradnak
```

---

# 2. Adatok lekérdezése

Az alkalmazásnak gyakran szüksége van korábban elmentett adatokra.

Például:

```text
GET /api/books
```

A backend lekérdezi az adatbázist:

```text
Backend
   │
   │ "Add vissza a könyveket!"
   ▼
Adatbázis
   │
   │ könyvek
   ▼
Backend
```

A backend ezután elküldi az adatokat a frontendnek.

---

# 3. Új adatok létrehozása

Az adatbázis új adatok tárolására is szolgál.

Például egy új könyv:

```json
{
    "title": "Egri csillagok",
    "price": 3990
}
```

A folyamat:

```text
Frontend
   ↓
POST /api/books
   ↓
Backend
   ↓
Adatbázis
   ↓
Új könyv létrehozása
```

---

# 4. Adatok módosítása

Az adatbázisban meglévő adatokat is módosíthatunk.

Például egy könyv ára:

```text
3990 Ft
```

helyett:

```text
4490 Ft
```

A folyamat:

```text
Frontend
   ↓
PATCH /api/books/10
   ↓
Backend
   ↓
Adatbázis
   ↓
Ár módosítása
```

---

# 5. Adatok törlése

Az adatbázisból adatokat törölhetünk is.

Például:

```http
DELETE /api/books/10
```

A backend elvégzi a megfelelő adatbázis-műveletet.

Ez az úgynevezett **CRUD** műveletek egyike.

---

# 6. CRUD műveletek

Az adatbázis-kezelés egyik alapfogalma a **CRUD**:

| CRUD           | Jelentés   | Példa                   |
| -------------- | ---------- | ----------------------- |
| **C – Create** | Létrehozás | új könyv                |
| **R – Read**   | Lekérdezés | könyvek megjelenítése   |
| **U – Update** | Módosítás  | könyv árának módosítása |
| **D – Delete** | Törlés     | könyv törlése           |

Ez nagyon szorosan kapcsolódik a REST API-khoz:

```text
POST    → Create
GET     → Read
PUT/PATCH → Update
DELETE  → Delete
```

---

# 7. Az adatok rendszerezése

Az adatbázis nem egyszerűen egy nagy szövegfájl.

Az adatokat valamilyen **strukturált rendszerben** tárolja.

Relációs adatbázis esetén például:

```text
BOOKS
┌────┬──────────────────────┬───────┐
│ ID │ TITLE                │ PRICE │
├────┼──────────────────────┼───────┤
│ 1  │ Egri csillagok       │ 3990  │
│ 2  │ A Pál utcai fiúk     │ 2990  │
│ 3  │ Légy jó mindhalálig  │ 3490  │
└────┴──────────────────────┴───────┘
```

---

# 8. Kapcsolatok kezelése

Az adatbázisok képesek az adatok közötti kapcsolatokat is kezelni.

Például:

```text
SZERZŐ
   │
   │ 1:N
   ▼
KÖNYV
```

Egy szerzőnek több könyve lehet.

Például:

```text
Gárdonyi Géza
    │
    ├── Egri csillagok
    ├── Isten rabjai
    └── A láthatatlan ember
```

Relációs adatbázisban ezt külön táblák segítségével kezelhetjük.

---

# 9. Adatok gyors keresése

Nagy mennyiségű adat esetén fontos, hogy az adatokat gyorsan megtaláljuk.

Például több millió könyv között:

```text
Keresd meg:
ID = 125487
```

Az adatbázis megfelelő **indexek** használatával ezt nagyon gyorsan megteheti.

Az indexek hasonló szerepet töltenek be, mint egy könyv végén a tárgymutató:

```text
Név → oldalszám
```

Így nem kell minden adatot egyenként végignézni.

---

# 10. Adatok integritásának biztosítása

Az adatbázis képes bizonyos szabályokat kikényszeríteni.

Például:

```text
id → egyedi legyen
email → ne legyen üres
ár → ne legyen negatív
```

Relációs adatbázisban például használhatunk:

- `PRIMARY KEY`
- `FOREIGN KEY`
- `UNIQUE`
- `NOT NULL`
- `CHECK`

megszorításokat.

---

# 11. Tranzakciók kezelése

Az adatbázisok egyik nagyon fontos képessége a **tranzakciók kezelése**.

Tegyük fel, hogy egy banki átutalás során:

```text
Péter számlája
100 000 Ft
      ↓
- 10 000 Ft
      ↓
90 000 Ft

Anna számlája
50 000 Ft
      ↓
+ 10 000 Ft
      ↓
60 000 Ft
```

Nem lenne jó, ha az egyik művelet sikerülne, a másik pedig nem.

A tranzakció lehetővé teszi, hogy a műveletek **egy egységként** legyenek kezelve:

```text
BEGIN
   ↓
Péter -10 000
   ↓
Anna +10 000
   ↓
COMMIT
```

Hiba esetén:

```text
ROLLBACK
```

és az adatbázis visszaállhat a korábbi állapotba.

---

# 12. Több felhasználó egyidejű kezelése

Egy adatbázist egyszerre sok felhasználó is használhat.

Például:

```text
Felhasználó 1 ─┐
Felhasználó 2 ─┤
Felhasználó 3 ─┼──► Adatbázis
Felhasználó 4 ─┤
Felhasználó 5 ─┘
```

Az adatbázis-kezelő rendszer feladata többek között az egyidejű hozzáférések megfelelő kezelése.

---

# 13. Biztonság

Az adatbázisoknál fontos az adatok védelme.

Megadható például:

- ki férhet hozzá az adatbázishoz,
- milyen adatokat olvashat,
- milyen adatokat módosíthat,
- milyen adatokat törölhet.

Például:

```text
Admin
 ├── olvasás
 ├── módosítás
 └── törlés

Felhasználó
 └── saját adatok olvasása/módosítása
```

A webalkalmazásban azonban a jogosultsági szabályok jelentős részét a backend is kezeli.

---

# 14. Különböző típusú adatbázisok

Az adatbázisoknak több nagy típusa van.

### Relációs adatbázisok

Az adatokat jellemzően **táblákban** tárolják.

Például:

- MySQL
- PostgreSQL
- SQLite
- Microsoft SQL Server
- Oracle Database

Sok esetben SQL nyelvet használunk.

Például:

```sql
SELECT *
FROM books;
```

---

### NoSQL adatbázisok

Nem feltétlenül táblás, relációs szerkezetet használnak.

Például a MongoDB dokumentumokat tárol:

```json
{
    "_id": 1,
    "title": "Egri csillagok",
    "price": 3990
}
```

A korábbi Node.js/Express témáidhoz kapcsolódva a **MongoDB** egy ilyen NoSQL adatbázis.

---

# 15. Az adatbázis nem ugyanaz, mint az adatbázis-kezelő rendszer

Fontos különbség.

### Adatbázis

Maguk az adatok:

```text
Books
Users
Orders
Products
```

### Adatbázis-kezelő rendszer (DBMS)

Az a szoftver, amely az adatbázis kezelését végzi.

Például:

```text
MySQL
PostgreSQL
MongoDB
SQLite
SQL Server
```

Egyszerűen:

```text
DBMS
  ↓
kezeli
  ↓
ADATBÁZIS
  ↓
tárolja
  ↓
ADATOK
```

---

# 16. Hol helyezkedik el az adatbázis a webalkalmazásban?

Egy tipikus webalkalmazás:

```text
┌─────────────────┐
│    FRONTEND     │
│                 │
│ HTML/CSS/JS     │
│ React           │
└────────┬────────┘
         │
         │ HTTP / HTTPS
         ▼
┌─────────────────┐
│     BACKEND     │
│                 │
│ Node.js         │
│ Express         │
│ Django          │
│ ASP.NET Core    │
└────────┬────────┘
         │
         │ SQL / driver / ORM
         ▼
┌─────────────────┐
│    ADATBÁZIS    │
│                 │
│ MySQL           │
│ PostgreSQL      │
│ MongoDB         │
│ SQLite          │
└─────────────────┘
```

A backend tehát **közvetítő szerepet tölt be** a frontend és az adatbázis között.

---

# 17. Példa egy könyvesbolt alkalmazásra

Tegyük fel, hogy a felhasználó megnyitja:

```text
Könyvek
```

A frontend küld:

```http
GET /api/books
```

A backend:

```text
GET /api/books
       ↓
Backend
       ↓
Adatbázis lekérdezése
       ↓
Könyvek
```

Az adatbázis visszaadja:

```text
1 | Egri csillagok      | 3990
2 | A Pál utcai fiúk    | 2990
3 | Légy jó mindhalálig | 3490
```

A backend ezt JSON-ná alakíthatja:

```json
[
    {
        "id": 1,
        "title": "Egri csillagok",
        "price": 3990
    },
    {
        "id": 2,
        "title": "A Pál utcai fiúk",
        "price": 2990
    }
]
```

majd elküldi a frontendnek.

---

# 18. Az adatbázis legfontosabb feladatai

Összefoglalva az adatbázis:

- **tárolja** az adatokat,
- **lekérdezi** az adatokat,
- **módosítja** az adatokat,
- **törli** az adatokat,
- **rendszerezi** az adatokat,
- **kapcsolatokat** kezel az adatok között,
- **gyors keresést** biztosít,
- **integritási szabályokat** alkalmazhat,
- **tranzakciókat** kezel,
- **egyidejű hozzáféréseket** kezel,
- és megfelelő környezetben **biztonságos hozzáférést** biztosít.

A teljes kliens–szerver architektúrában tehát:

```text
        FELHASZNÁLÓ
             │
             ▼
        ┌─────────┐
        │ FRONTEND│
        └────┬────┘
             │
        HTTP/HTTPS
             │
             ▼
        ┌─────────┐
        │ BACKEND │
        └────┬────┘
             │
       adatbázis-művelet
             │
             ▼
        ┌─────────┐
        │ADATBÁZIS│
        └─────────┘
```

**Röviden:** a frontend a felhasználóval kommunikál, a backend feldolgozza a kéréseket és az üzleti logikát, az **adatbázis pedig tartósan tárolja és kezeli az alkalmazás adatait**.
