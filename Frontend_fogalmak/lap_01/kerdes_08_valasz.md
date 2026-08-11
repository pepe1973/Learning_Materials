# Mit értünk `kliensoldali navigáció` alatt?

A **kliensoldali navigáció (client-side navigation)** a modern frontend alkalmazásokban azt jelenti, hogy a felhasználó egyik oldalról vagy nézetről a másikra történő navigációját **a böngészőben futó JavaScript alkalmazás kezeli**, és általában **nem történik teljes oldalújratöltés**.

Egyszerűen:

> **Kliensoldali navigációnál a frontend router a böngészőben váltja ki a megfelelő oldalt vagy nézetet, miközben az alkalmazás nem töltődik újra teljes egészében.**

---

# 1. Hagyományos navigáció

Hagyományos weboldal esetén, ha például a felhasználó a:

```text
/books
```

címre kattint, a böngésző HTTP-kérést küld a szervernek:

```text
Böngésző
   │
   │ GET /books
   ▼
Szerver
   │
   │ HTML
   ▼
Böngésző
```

A böngésző betölti az új HTML-dokumentumot.

Ez **szerveroldali navigációként** is felfogható.

---

# 2. Kliensoldali navigáció

Egy SPA-ban másképpen történik:

```text
Böngésző
   │
   ▼
Frontend alkalmazás
   │
   ▼
Router
   │
   ▼
BooksPage
```

Nem feltétlenül kérünk új HTML-dokumentumot a szervertől.

A JavaScript alkalmazás:

1. érzékeli a navigációt,
2. módosítja az URL-t,
3. kiválasztja a megfelelő oldalt,
4. frissíti a szükséges UI-elemeket.

---

# 3. Egyszerű példa

Tegyük fel, hogy egy webáruházban vagyunk:

```text
/products
```

és rákattintunk:

```text
Kosár
```

A cél:

```text
/cart
```

Kliensoldali navigációnál:

```text
/products
     │
     │ kattintás
     ▼
   Router
     │
     ▼
 /cart
     │
     ▼
CartPage
```

A teljes oldal nem feltétlenül töltődik újra.

---

# 4. Mi történik a háttérben?

Egyszerűsítve:

```text
1. Felhasználó kattint
        ↓
2. Frontend érzékeli
        ↓
3. Router feldolgozza az URL-t
        ↓
4. URL frissül
        ↓
5. Megjelenik az új Page
        ↓
6. Szükség esetén API-kérés indul
```

Például:

```text
/products
    │
    │ kattintás
    ▼
/products/25
    │
    ▼
ProductDetailsPage
    │
    │ GET /api/products/25
    ▼
Backend
```

---

# 5. Nem ugyanaz, mint az API-kérés

Fontos megkülönböztetni a két dolgot.

A kliensoldali navigáció:

```text
/products
   ↓
/cart
```

az alkalmazás **nézeteinek navigációját** jelenti.

Az API-kérés pedig például:

```text
GET /api/products
```

az adatok lekérését jelenti.

A kettő természetesen együtt is működhet:

```text
Felhasználó
    │
    │ /products/25
    ▼
Router
    │
    ▼
ProductDetailsPage
    │
    │ GET /api/products/25
    ▼
Backend
    │
    ▼
Adatbázis
```

---

# 6. Kliensoldali navigáció Reactben

React alkalmazásban gyakran használunk routing könyvtárat, például a React Router-t.

Például:

```jsx
<Link to="/books">Könyvek</Link>
```

A linkre kattintva a router kezelheti a navigációt.

A route:

```jsx
<Route
    path="/books"
    element={<BooksPage />}
/>
```

azt mondja:

```text
/books
   ↓
BooksPage
```

---

# 7. Programozott kliensoldali navigáció

A navigáció nem feltétlenül kattintás eredménye.

Például sikeres bejelentkezés után:

```text
LoginPage
    │
    │ sikeres login
    ▼
/profile
```

A program utasíthatja a routert a navigációra:

```javascript
navigate('/profile');
```

Ez **programozott navigáció**.

---

# 8. URL és History API

A kliensoldali navigáció egyik fontos technikai alapja a böngésző **History API-ja**.

Például:

```javascript
history.pushState({}, '', '/books');
```

Ez megváltoztatja az URL-t:

```text
/
↓
/books
```

anélkül, hogy a böngésző teljesen új HTML-dokumentumot töltene be.

A frontend router ezután megjelenítheti a megfelelő oldalt.

---

# 9. A böngésző Vissza gombja

A kliensoldali navigációnak kezelnie kell a böngésző:

- Vissza
- Előre

gombjait is.

Például:

```text
/
 ↓
/books
 ↓
/books/25
 ↓
/cart
```

Ha a felhasználó megnyomja a Vissza gombot:

```text
/cart
   ↓
/books/25
```

A routernek érzékelnie kell a változást, és meg kell jelenítenie a megfelelő oldalt.

Ebben fontos szerepe van a:

```javascript
popstate;
```

eseménynek.

---

# 10. Kliensoldali vs. hagyományos navigáció

| Hagyományos navigáció          | Kliensoldali navigáció              |
| ------------------------------ | ----------------------------------- |
| Új HTTP-kérés az oldalért      | Általában nincs új HTML-oldalkérés  |
| Új HTML-dokumentum tölthető be | A meglévő frontend alkalmazás marad |
| Teljes oldal újratöltődhet     | Általában nincs teljes újratöltés   |
| Szerver adja az új oldalt      | Frontend router választ nézetet     |
| Lassabbnak érződhet            | Gyakran gyorsabb                    |
| Egyszerűbb modell              | Összetettebb frontend szükséges     |

---

# 11. Miért előnyös?

A kliensoldali navigáció egyik legfontosabb előnye a **folyamatosabb felhasználói élmény**.

Például egy SPA-ban:

```text
Header
Navigation
Sidebar
     │
     ▼
   változik
   csak a
 Content
```

Nem feltétlenül kell újratölteni:

- a fejlécet,
- a navigációt,
- a láblécet,
- az egész HTML-dokumentumot.

Csak a szükséges tartalom változik.

---

# 12. Egy webshop példája

Képzeljük el:

```text
┌─────────────────────────────────┐
│             HEADER              │
├─────────────────────────────────┤
│             NAV                 │
├─────────────────────────────────┤
│                                 │
│          PRODUCTS PAGE          │
│                                 │
├─────────────────────────────────┤
│             FOOTER              │
└─────────────────────────────────┘
```

A felhasználó kiválaszt egy terméket:

```text
/products
     │
     │ kattintás
     ▼
/products/25
```

Kliensoldali navigáció esetén:

```text
┌─────────────────────────────────┐
│             HEADER              │
├─────────────────────────────────┤
│             NAV                 │
├─────────────────────────────────┤
│                                 │
│       PRODUCT DETAILS PAGE      │
│                                 │
├─────────────────────────────────┤
│             FOOTER              │
└─────────────────────────────────┘
```

A közös layout változatlan maradhat, csak a központi tartalom változik.

---

# 13. Kliensoldali navigáció és routing kapcsolata

A két fogalom nagyon szorosan összetartozik.

```text
Kliensoldali navigáció
          │
          ▼
       Router
          │
          ▼
       URL változás
          │
          ▼
   megfelelő Page
          │
          ▼
     UI frissítése
```

A **routing** azt határozza meg, hogy:

> `/books` → `BooksPage`

A **kliensoldali navigáció** pedig azt teszi lehetővé, hogy a felhasználó a `/books` oldalra úgy jusson el, hogy a frontend alkalmazás kezelje a navigációt, teljes oldalbetöltés nélkül.

---

# 14. Kliensoldali navigáció és layout

A korábban megismert **layout** is jól látható ebben a folyamatban:

```text
                Router
                  │
                  ▼
             ShopLayout
                  │
       ┌──────────┼──────────┐
       ▼          ▼          ▼
    Header       Page       Footer
                  │
             ┌────┴────┐
             ▼         ▼
        BooksPage   CartPage
```

Navigációkor:

```text
BooksPage
    │
    │ kliensoldali navigáció
    ▼
CartPage
```

miközben:

```text
Header
Footer
ShopLayout
```

akár végig változatlan maradhat.

---

# 15. Fontos korlát

A kliensoldali navigáció **nem azt jelenti, hogy egyáltalán nincs hálózati kommunikáció**.

Például:

```text
/products
    │
    ▼
ProductPage
    │
    │ API-kérés
    ▼
GET /api/products/25
```

A navigáció maga lehet kliensoldali, miközben az oldal adataihoz továbbra is szükség van backend/API-kérésre.

---

# Összefoglalás

A **kliensoldali navigáció** során a böngészőben futó frontend alkalmazás kezeli az egyik oldalról a másikra történő navigációt, és **általában nem tölti újra az egész weboldalt**.

A folyamat:

```text
Felhasználó kattint
       │
       ▼
Frontend Router
       │
       ├── URL módosítása
       │
       ├── megfelelő Page kiválasztása
       │
       └── UI frissítése
```

A legfontosabb különbség:

> **Hagyományos navigációnál a böngésző új dokumentumot kér a szervertől, kliensoldali navigációnál pedig a már betöltött frontend alkalmazás kezeli az URL- és nézetváltást.**

Ez a modern **SPA-k** egyik alapvető működési mechanizmusa.
