# Mit értünk `routing` alatt `frontend` esetén?

A **routing** (útvonalkezelés) a frontendben azt a folyamatot jelenti, amely meghatározza, hogy **egy adott URL-hez melyik oldal vagy nézet tartozik**, illetve hogyan történjen a navigáció az alkalmazás különböző részei között.

Egyszerűen:

> **A routing köti össze az URL-eket a frontend oldalaival vagy nézeteivel.**

Például egy könyves webáruházban:

```text
URL                    Frontend oldal
────────────────────────────────────────
/                      → HomePage
/books                 → BooksPage
/books/15              → BookDetailsPage
/cart                  → CartPage
/login                 → LoginPage
/profile               → ProfilePage
```

---

# 1. Miért van szükség routingra?

Egy egyszerű weboldalon akár egyetlen oldal is elegendő:

```text
/
```

Egy nagyobb alkalmazásban azonban több különböző nézetünk lehet:

```text
/
├── /books
├── /books/15
├── /cart
├── /login
└── /profile
```

A routing feladata annak eldöntése:

> **Ha a felhasználó ezt az URL-t nyitja meg, mit kell megjeleníteni?**

---

# 2. A routing alapvető működése

Egyszerűsítve:

```text
Felhasználó
     │
     │ /books
     ▼
  Router
     │
     ▼
 BooksPage
     │
     ├── Header
     ├── SearchBox
     ├── BookList
     └── Footer
```

Másik URL esetén:

```text
Felhasználó
     │
     │ /cart
     ▼
  Router
     │
     ▼
 CartPage
```

A router tehát az URL alapján kiválasztja a megfelelő oldalt vagy nézetet.

---

# 3. Route és routing

A két fogalmat érdemes megkülönböztetni.

### Route

Egy konkrét útvonal és a hozzá tartozó oldal/nézet.

Például:

```text
/books → BooksPage
```

Ez egy **route**.

### Routing

Az útvonalak kezelésének teljes mechanizmusa.

```text
/books      → BooksPage
/cart       → CartPage
/login      → LoginPage
/profile    → ProfilePage
```

Ez a **routing**.

---

# 4. Routing hagyományos webalkalmazásban

Hagyományos webalkalmazásnál a routingot gyakran a **backend** végzi.

Például:

```text
Böngésző
   │
   │ GET /books
   ▼
Backend Router
   │
   ▼
BooksController
   │
   ▼
HTML válasz
```

A szerver eldönti, hogy a `/books` URL-hez milyen HTML-t kell visszaadni.

---

# 5. Frontend routing

Modern frontend alkalmazásban viszont a routingot maga a **frontend alkalmazás** is kezelheti.

Például:

```text
Böngésző
   │
   ▼
Frontend alkalmazás
   │
   ▼
Frontend Router
   │
   ├── /books → BooksPage
   ├── /cart  → CartPage
   └── /login → LoginPage
```

Ez különösen gyakori **SPA (Single Page Application)** alkalmazásoknál.

---

# 6. Mi az SPA és mi köze a routinghoz?

Az **SPA (Single Page Application)** olyan webalkalmazás, amelyben a böngésző általában egyetlen alap HTML-dokumentumot tölt be, majd a JavaScript alkalmazás kezeli a különböző nézeteket.

Például:

```text
index.html
     │
     ▼
Frontend alkalmazás
     │
     ▼
   Router
     │
 ┌───┼─────────────┐
 ▼   ▼             ▼
Home Books         Cart
```

A felhasználó számára úgy tűnik, mintha különböző oldalakat látna:

```text
/shop
/shop/books
/shop/cart
```

miközben az alkalmazás kliensoldalon váltogatja a nézeteket.

---

# 7. Egyszerű routing példa

Egy router konfigurációja elméletileg például így nézhet ki:

```javascript
const routes = [
    {
        path: '/',
        component: HomePage,
    },
    {
        path: '/books',
        component: BooksPage,
    },
    {
        path: '/cart',
        component: CartPage,
    },
];
```

Ez azt jelenti:

```text
/       → HomePage
/books  → BooksPage
/cart   → CartPage
```

A konkrét szintaxis természetesen attól függ, milyen frontend technológiát használunk.

---

# 8. Routing Reactben

React önmagában **nem tartalmaz beépített routing rendszert**. Gyakran külön routing könyvtárat használunk, például a React Router megoldását.

Egy leegyszerűsített példa:

```jsx
<Routes>
    <Route
        path="/"
        element={<HomePage />}
    />
    <Route
        path="/books"
        element={<BooksPage />}
    />
    <Route
        path="/cart"
        element={<CartPage />}
    />
</Routes>
```

A jelentése:

```text
/       → HomePage
/books  → BooksPage
/cart   → CartPage
```

---

# 9. Navigáció

A routinghoz hozzátartozik a **navigáció** is.

Például:

```text
Home
Books
Cart
Login
```

A felhasználó a `Books` elemre kattint:

```text
/books
   │
   ▼
BooksPage
```

Egy modern SPA-ban nem feltétlenül kell az egész HTML-oldalt újratölteni.

---

# 10. Linkek és navigáció

Hagyományos HTML-ben:

```html
<a href="/books">Könyvek</a>
```

A böngésző ezt normál navigációként kezeli.

SPA-ban a routing könyvtár saját linkkomponense is használható, például Reactben:

```jsx
<Link to="/books">Könyvek</Link>
```

Ilyenkor a router kliensoldalon kezelheti a navigációt.

---

# 11. Route paraméterek

A routingban gyakran szükség van **dinamikus útvonalakra**.

Például:

```text
/books/15
/books/27
/books/103
```

Itt a `15`, `27` és `103` a könyv azonosítója.

A route lehet:

```text
/books/:id
```

A `:id` egy **route paraméter**.

```text
/books/15
       ↑
      id=15
```

A frontend ennek alapján lekérheti például:

```text
GET /api/books/15
```

---

# 12. Query paraméterek routing esetén

Az URL tartalmazhat **query paramétereket** is:

```text
/books?category=programming
```

vagy:

```text
/books?search=javascript&page=2
```

Itt:

```text
/books
```

az útvonal,

míg:

```text
search=javascript
page=2
```

query paraméterek.

Ezeket gyakran kereséshez, szűréshez, lapozáshoz használjuk.

---

# 13. Route paraméter és query paraméter

Fontos különbség:

### Route paraméter

```text
/books/15
```

A `15` egy konkrét erőforrást azonosíthat.

```text
/books/:id
```

### Query paraméter

```text
/books?category=programming
```

Szűrésre, keresésre, rendezésre stb. használható.

```text
/books?sort=price
```

---

# 14. Beágyazott route-ok

Nagyobb alkalmazásokban route-ok egymásba is ágyazhatók.

Például:

```text
/dashboard
    │
    ├── /dashboard/profile
    ├── /dashboard/orders
    └── /dashboard/settings
```

Ehhez gyakran egy közös layoutot használunk:

```text
DashboardLayout
│
├── Sidebar
│
└── Content
     │
     ├── ProfilePage
     ├── OrdersPage
     └── SettingsPage
```

Ez jól mutatja a **routing + layout + page + component** kapcsolatát.

---

# 15. Routing és layout kapcsolata

A korábban megismert fogalmak most összeállnak:

```text
                 Router
                   │
        ┌──────────┴──────────┐
        │                     │
    PublicLayout         AdminLayout
        │                     │
   ┌────┼────┐          ┌─────┼─────┐
   ▼    ▼    ▼          ▼     ▼     ▼
 Home Books Login      Users Orders Settings
```

Például:

```text
/books
   │
   ▼
ShopLayout
   │
   ▼
BooksPage
   │
   ├── SearchBox
   ├── Filter
   └── BookCard
```

---

# 16. 404 – nem létező útvonal

A routernek arra az esetre is fel kell készülnie, ha a felhasználó nem létező URL-t ír be:

```text
/books/999999
```

vagy:

```text
/valami-ami-nem-letezik
```

Ilyenkor megjeleníthetünk egy:

```text
404
Az oldal nem található.
```

oldalt.

Például:

```text
Router
│
├── /books  → BooksPage
├── /cart   → CartPage
├── /login  → LoginPage
└── *       → NotFoundPage
```

A `*` itt leegyszerűsítve azt jelenti, hogy minden nem kezelt útvonal a `NotFoundPage` oldalra kerül.

---

# 17. Védett útvonalak

Bizonyos oldalak csak bejelentkezett felhasználóknak érhetők el.

Például:

```text
/profile
/orders
/admin
```

A router előtt ellenőrizhetjük:

```text
Felhasználó
    │
    ▼
/profile
    │
    ▼
Be van jelentkezve?
   │          │
  IGEN       NEM
   │          │
   ▼          ▼
ProfilePage  LoginPage
```

Ezt **protected route-nak**, vagyis védett útvonalnak nevezzük.

Fontos, hogy ez önmagában **nem jelent valódi biztonsági védelmet**. A backendnek is ellenőriznie kell a jogosultságokat.

---

# 18. Programozott navigáció

Nem mindig egy linkre kattintással történik navigáció.

Egy program is navigálhat:

```text
Sikeres bejelentkezés
        │
        ▼
    /profile
```

Például egy login után:

```javascript
navigate('/profile');
```

Ezt **programozott navigációnak** nevezhetjük.

---

# 19. Routing és API route nem ugyanaz

Ez nagyon fontos!

Korábban találkoztunk a backend **route** fogalmával is.

### Backend route

```text
GET /api/books
```

A backendhez tartozik.

```text
Frontend
   │
   │ HTTP GET
   ▼
Backend route
   │
   ▼
Adatbázis
```

### Frontend route

```text
/books
```

A frontend routerhez tartozik:

```text
Böngésző URL
   │
   ▼
Frontend Router
   │
   ▼
BooksPage
```

A kettő együtt például:

```text
Browser
   │
   │ /books
   ▼
BooksPage
   │
   │ GET /api/books
   ▼
Backend API
   │
   ▼
Database
```

---

# 20. A routing helye a frontend architektúrában

A frontend architektúrát így képzelhetjük el:

```text
                    FRONTEND
                       │
                    Router
                       │
        ┌──────────────┼──────────────┐
        ▼              ▼              ▼
     HomePage      BooksPage       CartPage
        │              │              │
        ▼              ▼              ▼
   Components      Components     Components
        │              │              │
        └──────────────┼──────────────┘
                       ▼
                     State
                       │
                       ▼
                    API Layer
                       │
                       ▼
                    Backend
```

---

# Összefoglalás

A **routing** a frontendben az **URL-ek, oldalak és nézetek közötti kapcsolat kezelését** jelenti.

Például:

```text
/                  → HomePage
/books             → BooksPage
/books/15          → BookDetailsPage
/cart              → CartPage
/profile           → ProfilePage
```

A routing legfontosabb fogalmai:

| Fogalom             | Jelentése                                       |
| ------------------- | ----------------------------------------------- |
| **Route**           | Egy konkrét útvonal és a hozzá tartozó nézet    |
| **Router**          | Az útvonalakat kezelő rendszer                  |
| **Routing**         | Az útvonalkezelés teljes mechanizmusa           |
| **Navigation**      | A nézetek/URL-ek közötti navigálás              |
| **Route paraméter** | Dinamikus érték az útvonalban, pl. `/books/:id` |
| **Query paraméter** | URL-paraméter, pl. `?page=2`                    |
| **Nested route**    | Beágyazott útvonal                              |
| **Protected route** | Jogosultsághoz kötött útvonal                   |
| **404 route**       | Nem létező útvonal kezelése                     |

A legfontosabb összefüggés:

> **A router az URL alapján kiválasztja a megfelelő oldalt, az oldal komponensekből épül fel, a layout pedig biztosíthatja az oldalak közös szerkezetét.**
