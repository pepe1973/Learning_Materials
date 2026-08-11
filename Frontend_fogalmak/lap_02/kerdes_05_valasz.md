# Mit értünk `layout` alatt `frontend` esetén?

A **layout** (elrendezés, oldalelrendezés) a frontendben azt határozza meg, hogy **az oldal különböző részei hogyan helyezkedjenek el egymáshoz képest, és milyen közös szerkezetet használjanak az oldalak**.

Egyszerűen:

> **A layout az alkalmazás oldalainak közös vizuális és szerkezeti váza.**

Egy webáruház esetén például a layout tartalmazhatja:

```text
┌─────────────────────────────────────┐
│              HEADER                 │
├─────────────────────────────────────┤
│            NAVIGATION               │
├─────────────────────────────────────┤
│                                     │
│             CONTENT                 │
│                                     │
├─────────────────────────────────────┤
│              FOOTER                 │
└─────────────────────────────────────┘
```

A középső **Content** rész változhat oldalanként, míg a fejléc, navigáció és lábléc állandó maradhat.

---

# 1. Layout és oldal kapcsolata

Fontos különbséget tenni:

- **Layout** → az oldal közös váza
- **Page** → az adott oldal konkrét tartalma
- **Component** → az oldal kisebb építőeleme

Például:

```text
             Layout
                │
       ┌────────┼────────┐
       │        │        │
    Header     Main    Footer
                │
                ▼
             Page
```

A `Main` területbe kerülhet például:

```text
HomePage
ProductsPage
CartPage
LoginPage
```

---

# 2. Egy egyszerű példa

Tegyük fel, hogy van egy webáruházunk.

Minden oldalon szeretnénk:

```text
Header
Navigation
Footer
```

De az oldalak tartalma különböző:

```text
HomePage
ProductsPage
CartPage
ProfilePage
```

Ahelyett, hogy minden oldalon újra létrehoznánk:

```text
Header
Navigation
Footer
```

készíthetünk egy közös layoutot.

```text
ShopLayout
│
├── Header
├── Navigation
│
├── Content
│     └── aktuális Page
│
└── Footer
```

---

# 3. Layout például Reactben

Reactben egy egyszerű layout komponens például:

```jsx
function ShopLayout({ children }) {
    return (
        <>
            <Header />
            <Navigation />

            <main>{children}</main>

            <Footer />
        </>
    );
}
```

Ezután egy oldal:

```jsx
function ProductsPage() {
    return (
        <ShopLayout>
            <h1>Termékek</h1>
            <ProductList />
        </ShopLayout>
    );
}
```

Egy másik oldal:

```jsx
function CartPage() {
    return (
        <ShopLayout>
            <h1>Kosár</h1>
            <ShoppingCart />
        </ShopLayout>
    );
}
```

A layout ugyanaz marad, csak a `children` tartalma változik.

---

# 4. A layout szerepe

A layout egyik legfontosabb feladata a **közös elemek biztosítása**.

Például:

```text
ShopLayout
│
├── Header              ← közös
├── Navigation          ← közös
│
├── Page tartalma       ← változó
│
└── Footer              ← közös
```

Így nem kell minden oldalon külön megírni a közös részeket.

---

# 5. Layout és CSS

A layout másik fontos jelentése az **elemek térbeli elrendezése**.

Például:

```html
<div class="container">
    <aside>Szűrők</aside>

    <main>Termékek</main>
</div>
```

CSS-sel meghatározhatjuk:

```css
.container {
    display: flex;
    gap: 20px;
}

aside {
    width: 250px;
}

main {
    flex: 1;
}
```

Az eredmény:

```text
┌────────────┬─────────────────────────┐
│            │                         │
│   ASIDE    │          MAIN           │
│            │                         │
│  Szűrők    │       Termékek          │
│            │                         │
└────────────┴─────────────────────────┘
```

Itt a **CSS layout** az elemek térbeli elrendezését jelenti.

---

# 6. CSS layout

A CSS-ben a layout kialakítására elsősorban két fontos technológiát használunk:

### Flexbox

Egydimenziós elrendezésekhez különösen hasznos.

```css
.container {
    display: flex;
}
```

Például:

```text
┌────────┐ ┌────────┐ ┌────────┐
│ Card 1 │ │ Card 2 │ │ Card 3 │
└────────┘ └────────┘ └────────┘
```

### CSS Grid

Kétdimenziós elrendezésekhez különösen hasznos.

```css
.container {
    display: grid;
    grid-template-columns: 200px 1fr;
}
```

Például:

```text
┌────────────┬──────────────────────┐
│            │                      │
│   SIDEBAR  │        CONTENT       │
│            │                      │
│            │                      │
└────────────┴──────────────────────┘
```

---

# 7. Layout és reszponzivitás

A layoutnak gyakran alkalmazkodnia kell különböző képernyőméretekhez.

Asztali gépen:

```text
┌────────────┬──────────────────────┐
│  SIDEBAR   │       CONTENT        │
└────────────┴──────────────────────┘
```

Mobiltelefonon:

```text
┌──────────────────────┐
│       CONTENT        │
├──────────────────────┤
│       SIDEBAR        │
└──────────────────────┘
```

Ezt **reszponzív layoutnak** nevezzük.

CSS media query segítségével például:

```css
.container {
    display: flex;
}

@media (max-width: 768px) {
    .container {
        flex-direction: column;
    }
}
```

---

# 8. Többféle layout egy alkalmazásban

Egy nagyobb frontend alkalmazásnak nem feltétlenül csak egy layoutja van.

Például:

```text
PublicLayout
│
├── Header
├── Navigation
├── Content
└── Footer
```

és:

```text
AdminLayout
│
├── AdminHeader
├── Sidebar
├── AdminContent
└── AdminFooter
```

Az alkalmazás így például:

```text
Publikus oldal
    ↓
PublicLayout

Admin felület
    ↓
AdminLayout
```

struktúrát használhat.

---

# 9. Layout és routing

A layout és a routing szorosan összekapcsolódhat.

Például:

```text
                    Router
                       │
          ┌────────────┴────────────┐
          │                         │
     PublicLayout              AdminLayout
          │                         │
     ┌────┼────┐               ┌────┼────┐
     │    │    │               │    │    │
    Home Books Login          Users Products Orders
```

Így az egyes URL-ekhez külön oldalak tartozhatnak, miközben ugyanazt a layoutot használják.

---

# 10. Layout és komponensek

A layout maga is lehet egy komponens.

Például:

```text
App
│
├── ShopLayout
│   ├── Header
│   ├── Navigation
│   ├── Page
│   └── Footer
│
└── AdminLayout
    ├── AdminHeader
    ├── Sidebar
    ├── Page
    └── Footer
```

Tehát a fogalmak kapcsolata:

```text
Application
    │
    └── Layout
          │
          ├── Components
          │
          └── Page
                │
                └── Components
```

---

# 11. Layout vs. Page vs. Component vs. Module

Ezeket érdemes együtt látni:

| Fogalom       | Jelentése                                 |
| ------------- | ----------------------------------------- |
| **Module**    | A kód szervezési egysége                  |
| **Component** | A UI újrahasznosítható építőeleme         |
| **Page**      | Egy teljes frontend-nézet                 |
| **Layout**    | Az oldalak közös szerkezeti/vizuális váza |

Egy webshop példája:

```text
Application
│
├── Layout
│   │
│   ├── Header
│   ├── Navigation
│   │
│   └── Page
│       │
│       ├── ProductList
│       │   ├── ProductCard
│       │   ├── ProductCard
│       │   └── ProductCard
│       │
│       └── Filter
│
└── Footer
```

A tényleges JavaScript-fájlok pedig lehetnek modulok:

```text
src/
├── layouts/
│   └── ShopLayout.js
├── pages/
│   └── ProductsPage.js
├── components/
│   └── ProductCard.js
└── services/
    └── api.js
```

---

# 12. A layout kétféle jelentése

Frontend esetén a **layout** szót két, egymással összefüggő értelemben is használjuk.

### 1. Alkalmazásszintű layout

Az oldalak közös váza:

```text
Header
Navigation
Content
Footer
```

### 2. CSS layout

Az elemek térbeli elrendezése:

```text
Flexbox
Grid
Positioning
```

Ezért a kifejezés jelentését mindig a környezet alapján kell értelmezni.

---

# Összefoglalás

A **layout** frontend esetén elsősorban az alkalmazás **közös oldalstruktúráját és az elemek elrendezését** jelenti.

Például:

```text
┌─────────────────────────────┐
│           Header            │
├─────────────────────────────┤
│         Navigation          │
├──────────────┬──────────────┤
│   Sidebar    │              │
│              │    Page      │
│              │              │
├──────────────┴──────────────┤
│           Footer            │
└─────────────────────────────┘
```

A legfontosabb összefüggés:

> **A layout az oldal váza, a page az adott oldal tartalma, a komponensek pedig az oldal és a layout kisebb építőelemei. A CSS pedig meghatározza ezen elemek konkrét vizuális elrendezését.**
