# Mit értünk `SPA` alatt?

Az **SPA (Single Page Application)**, magyarul **egyoldalas webalkalmazás**, olyan webalkalmazás, amelynek során a böngésző **egy kezdeti HTML-dokumentumot tölt be**, és az alkalmazás működése közben általában **nem töltődik újra teljes weboldal minden navigációnál**.

A további tartalmakat és az oldal állapotát főként **JavaScript segítségével, a DOM frissítésével** változtatja meg.

---

## Hagyományos weboldal vs. SPA

### Hagyományos, többoldalas alkalmazás

Például:

```text
Böngésző
   │
   ▼
/              → szerver
   │
   ▼
HTML oldal

Felhasználó rákattint:
"Termékek"
   │
   ▼
/products      → szerver
   │
   ▼
ÚJ HTML oldal
```

A navigáció során a böngésző új dokumentumot kér a szervertől.

---

### SPA

```text
Böngésző
   │
   ▼
/               → HTML + CSS + JavaScript
   │
   ▼
     React alkalmazás
   │
   ├── Kezdőlap
   ├── Termékek
   ├── Kosár
   └── Profil
```

Amikor a felhasználó például a **Termékek** oldalra navigál, az alkalmazás JavaScript segítségével módosítja a megjelenített felületet.

Nem feltétlenül történik teljes oldalbetöltés.

---

# Hogyan működik egy SPA?

Egyszerűsítve:

```text
1. Böngésző
      │
      ▼
2. HTML + CSS + JavaScript betöltése
      │
      ▼
3. JavaScript alkalmazás elindul
      │
      ▼
4. Felhasználói interakció
      │
      ▼
5. Frontend állapot változik
      │
      ▼
6. UI frissül
```

Ha adatokra van szükség, a frontend általában API-n keresztül kommunikál a backenddel:

```text
┌──────────────┐
│   Böngésző   │
│              │
│    React     │
└──────┬───────┘
       │
       │ HTTP / API
       ▼
┌──────────────┐
│   Backend    │
└──────┬───────┘
       │
       ▼
┌──────────────┐
│  Adatbázis   │
└──────────────┘
```

---

# SPA és React

A React **különösen alkalmas SPA-k készítésére**, de fontos:

> **A React önmagában nem SPA framework.**

A React elsősorban UI-könyvtár. Egy React SPA-ban például a routingot egy külön könyvtárral, például a React Routerrel valósíthatjuk meg.

Egy alkalmazás:

```text
React SPA
│
├── /                 → Kezdőlap
├── /books            → Könyvek
├── /books/123        → Könyv részletei
├── /cart             → Kosár
└── /login            → Bejelentkezés
```

A navigáció során az alkalmazás lecseréli a megjelenített komponenseket.

---

# SPA és kliensoldali routing

SPA esetén fontos fogalom a **client-side routing**.

Például:

```text
/books
   ↓
BooksPage komponens

/books/123
   ↓
BookDetails komponens

/cart
   ↓
CartPage komponens
```

A böngésző URL-je változik, de nem feltétlenül töltődik újra az egész HTML-dokumentum.

---

# Előnyei

### 1. Gyors navigáció

A teljes oldal újratöltése nélkül lehet egyik nézetről a másikra váltani.

### 2. Folyamatos felhasználói élmény

Az alkalmazás inkább egy asztali vagy mobilalkalmazáshoz hasonlóan működhet.

### 3. Komponensalapú felépítés

React, Vue vagy Angular segítségével jól felbontható kisebb komponensekre.

### 4. API-központú működés

A frontend és backend jól elkülöníthető:

```text
Frontend
   ↕
REST API
   ↕
Backend
   ↕
Database
```

---

# Hátrányai

### 1. JavaScript-függőség

Az alkalmazás működéséhez jelentős mennyiségű JavaScript tölthető be.

### 2. Kezdeti betöltés

Nagy alkalmazásoknál a kezdeti JavaScript-csomag jelentős lehet.

### 3. SEO

A hagyományos SPA-k SEO-kezelése bizonyos esetekben nehezebb lehet, mint a szerveroldalon előállított HTML-é.

Ezért használhatnak például **SSR-t vagy SSG-t** is.

### 4. Böngészőoldali routing

A szervernek megfelelően kell kezelnie az SPA útvonalait. Például egy közvetlenül megnyitott:

```text
/products/123
```

URL-nek is vissza kell tudnia szolgálni az alkalmazás belépési HTML-jét.

---

# SPA, SSR és SSG kapcsolata

Fontos, hogy ezek nem teljesen ugyanazt a kérdést válaszolják meg.

**SPA** azt írja le, hogy az alkalmazás hogyan működik és navigál a kliensoldalon.

**CSR** azt írja le, hogy a HTML tartalom előállítása alapvetően a kliensoldalon történik.

**SSR** esetén a szerver állítja elő az oldal HTML-jét.

**SSG** esetén az oldalak HTML-je előre elkészül.

Ezért például egy modern alkalmazás lehet:

```text
React + SPA + CSR
```

vagy egy megfelelő framework segítségével:

```text
React + SSR
```

és akár ugyanazon alkalmazáson belül különböző renderelési stratégiák is használhatók.

---

## Röviden

> **Az SPA (Single Page Application) olyan webalkalmazás, amely egyetlen kezdeti dokumentumra épül, és a navigáció, valamint a tartalom frissítésének jelentős részét kliensoldalon, JavaScript segítségével végzi, teljes oldalújratöltés nélkül.**

A fogalom szorosan kapcsolódik az általad korábban tanult **kliensoldali navigációhoz, routinghoz, dinamikus oldalakhoz, CSR-hez, komponensekhez és Reacthez**.
