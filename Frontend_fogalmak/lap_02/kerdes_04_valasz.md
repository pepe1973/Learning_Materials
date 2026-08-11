# Mit értünk `oldalak` alatt `frontend` esetén?

A frontendben az **oldal (page)** az alkalmazás egy **önálló, a felhasználó számára elérhető nézete**, amely általában egy adott feladathoz, funkcióhoz vagy URL-hez kapcsolódik.

Egyszerűen:

> **Az oldal a frontend egy olyan nagyobb egysége, amely egy konkrét képernyő vagy nézet teljes tartalmát és működését fogja össze.**

Egy webáruházban például ilyen oldalak lehetnek:

```text
Webáruház
│
├── Főoldal
├── Termékek
├── Termék részletei
├── Kosár
├── Bejelentkezés
├── Regisztráció
└── Profil
```

---

# 1. Oldal és komponens kapcsolata

Fontos megkülönböztetni az **oldalt** és a **komponenst**.

Egy oldal általában **több komponensből épül fel**.

Például a terméklista oldal:

```text
ProductsPage
│
├── Header
├── Navigation
├── SearchBox
├── Filter
├── ProductList
│   ├── ProductCard
│   ├── ProductCard
│   └── ProductCard
└── Footer
```

Tehát:

> **Az oldal egy nagyobb egység, a komponensek pedig az oldal kisebb építőelemei.**

---

# 2. Egy egyszerű oldal

Egy hagyományos HTML/JavaScript alkalmazásban egy oldal lehet például:

```html
<h1>Termékek</h1>

<div id="products">
    <!-- termékek -->
</div>
```

A JavaScript pedig betöltheti a termékeket:

```javascript
const response = await fetch('/api/products');

const products = await response.json();
```

Ebben az esetben a frontend oldal a backend API-tól kapott adatokat jeleníti meg.

---

# 3. Oldalak egy frontend alkalmazásban

Egy nagyobb alkalmazásban például:

```text
src/
│
├── pages/
│   ├── HomePage.js
│   ├── ProductsPage.js
│   ├── ProductDetailsPage.js
│   ├── CartPage.js
│   ├── LoginPage.js
│   └── ProfilePage.js
│
├── components/
│   ├── Header.js
│   ├── Footer.js
│   ├── ProductCard.js
│   └── Button.js
│
└── main.js
```

A `pages` mappa tehát az alkalmazás különböző oldalait tartalmazhatja.

---

# 4. Oldal és URL kapcsolata

Az oldalakhoz gyakran egy-egy URL tartozik.

Például:

```text
/                  → HomePage
/products          → ProductsPage
/products/25       → ProductDetailsPage
/cart              → CartPage
/login             → LoginPage
/profile            → ProfilePage
```

Ezt a kapcsolatot a **routing** valósítja meg.

```text
URL
 │
 ▼
Router
 │
 ├── /products
 │       ↓
 │   ProductsPage
 │
 ├── /cart
 │       ↓
 │   CartPage
 │
 └── /login
         ↓
     LoginPage
```

---

# 5. Mi az a routing?

A **routing** feladata annak meghatározása, hogy:

> **Egy adott URL esetén melyik oldal vagy nézet jelenjen meg.**

Például:

```text
/products
     │
     ▼
ProductsPage
```

Ha a felhasználó ezután a:

```text
/cart
```

URL-re navigál:

```text
/cart
  │
  ▼
CartPage
```

---

# 6. Hagyományos weboldal és modern frontend alkalmazás

Fontos különbség van a hagyományos és a modern frontend között.

### Hagyományos webalkalmazás

A felhasználó egy új URL-re navigál:

```text
Böngésző
   │
   │ GET /products
   ▼
Backend
   │
   ▼
HTML
   │
   ▼
Böngésző
```

A szerver új HTML-oldalt küld.

---

### Modern SPA

Egy **Single Page Application** esetén:

```text
Böngésző
   │
   ▼
Frontend alkalmazás
   │
   ▼
Router
   │
   ├── /products → ProductsPage
   ├── /cart     → CartPage
   └── /profile  → ProfilePage
```

Ilyenkor a kliensoldali alkalmazás kezeli a nézetek közötti váltást.

---

# 7. SPA – Single Page Application

A modern frontend fejlesztésben gyakran találkozunk az **SPA (Single Page Application)** fogalmával.

Ilyenkor a böngésző általában betölt egy alapalkalmazást:

```text
index.html
    │
    ▼
Frontend alkalmazás
```

Ezután a JavaScript alkalmazás kezeli a különböző nézeteket.

Például:

```text
index.html
    │
    ▼
    App
    │
    ├── HomePage
    ├── ProductsPage
    ├── CartPage
    └── ProfilePage
```

A felhasználó számára mégis úgy tűnik, mintha különböző oldalakon járna.

---

# 8. Az oldal és a komponens hierarchiája

Egy modern frontendben gyakran ilyen hierarchiát látunk:

```text
Application
│
├── Page
│   │
│   ├── Component
│   ├── Component
│   │
│   └── Component
│
├── Page
│   │
│   ├── Component
│   └── Component
│
└── Page
    │
    ├── Component
    └── Component
```

Például:

```text
ProductsPage
│
├── Header
├── SearchBox
├── FilterPanel
├── ProductList
│   ├── ProductCard
│   ├── ProductCard
│   └── ProductCard
└── Footer
```

---

# 9. Az oldal tartalmazhat state-et is

Egy oldalnak szüksége lehet állapotra.

Például a `ProductsPage` esetében:

```javascript
const state = {
    products: [],
    search: '',
    category: '',
    loading: false,
};
```

Az oldal ezek alapján tudja meghatározni, hogy mit jelenítsen meg.

Például:

```text
ProductsPage
│
├── products
├── search
├── category
└── loading
```

---

# 10. Az oldal és az API kapcsolata

Egy oldal gyakran API-kéréseket is indít.

Például:

```text
ProductsPage
      │
      │ GET /api/products
      ▼
   Backend
      │
      ▼
   Database
```

A válasz:

```json
[
    {
        "id": 1,
        "name": "JavaScript könyv"
    },
    {
        "id": 2,
        "name": "C# könyv"
    }
]
```

A frontend ezt feldolgozza, majd a komponensek segítségével megjeleníti.

---

# 11. Oldal vs. komponens

| Oldal                          | Komponens                                |
| ------------------------------ | ---------------------------------------- |
| Nagyobb egység                 | Kisebb egység                            |
| Egy teljes nézetet valósít meg | Egy felületi részt valósít meg           |
| Gyakran URL-hez kapcsolódik    | Általában nem közvetlenül URL-hez kötött |
| Több komponensből állhat       | Más komponensekből is állhat             |
| `ProductsPage`                 | `ProductCard`                            |
| `CartPage`                     | `CartItem`                               |
| `LoginPage`                    | `LoginForm`                              |

Egy nagyon fontos összefüggés:

```text
             ALKALMAZÁS
                 │
        ┌────────┼────────┐
        ▼        ▼        ▼
       PAGE     PAGE     PAGE
        │
   ┌────┼────┐
   ▼    ▼    ▼
COMP  COMP  COMP
```

---

# 12. Oldalak, komponensek és modulok

A három fogalmat együtt érdemes megjegyezni:

```text
                    FRONTEND
                       │
             ┌─────────┴─────────┐
             │                   │
          OLDALAK             MODULOK
             │                   │
             ▼                   ▼
       ┌────────────┐      kód szervezése
       │ Components │
       └────────────┘
             │
             ▼
       felhasználói
          felület
```

Másképpen:

- **Modul** → a kód szervezésének egysége.
- **Komponens** → a felhasználói felület építőeleme.
- **Oldal** → a felhasználó számára megjelenő nagyobb nézet, amely több komponensből állhat.

---

# 13. Példa egy könyves webáruházra

Tegyük fel, hogy készítünk egy könyves webáruházat.

Az alkalmazás oldalai:

```text
pages/
│
├── HomePage
├── BooksPage
├── BookDetailsPage
├── CartPage
├── LoginPage
└── ProfilePage
```

A közös komponensek:

```text
components/
│
├── Header
├── Navigation
├── Footer
├── BookCard
├── SearchBox
├── Button
└── Modal
```

Az API-kommunikáció:

```text
services/
└── api.js
```

A segédfüggvények:

```text
utils/
├── validation.js
└── formatting.js
```

Így egy jól elkülönített frontend struktúrát kapunk.

---

# Összefoglalás

A **frontendben az oldal (page)** egy alkalmazás **önálló, felhasználó által elérhető nézete**, amely általában egy adott URL-hez vagy funkcióhoz kapcsolódik.

Például:

```text
/                → HomePage
/books           → BooksPage
/books/12        → BookDetailsPage
/cart             → CartPage
/login            → LoginPage
```

Egy oldal általában több komponensből épül fel:

```text
BooksPage
│
├── Header
├── SearchBox
├── Filter
├── BookList
│   ├── BookCard
│   ├── BookCard
│   └── BookCard
└── Footer
```

**A lényeg:**

> **Az oldal egy nagyobb frontend-nézet, a komponens pedig ennek egy újrahasznosítható építőeleme. Az oldalak között a routing segítségével navigálunk.**
