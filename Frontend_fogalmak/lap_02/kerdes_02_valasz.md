# Mit értünk `komponensek` alatt `frontend` esetén?

A **komponens (component)** a frontend alkalmazás egy **önálló, jól körülhatárolható része**, amely egy meghatározott feladatot vagy felületi elemet valósít meg.

Egyszerűen:

> **A komponens egy újrahasznosítható építőelem, amely a frontend egy részének megjelenítéséért és gyakran a működéséért is felel.**

A komponensalapú gondolkodás különösen fontos olyan technológiákban, mint a **React**, **Vue** és **Angular**.

---

# 1. Miért van szükség komponensekre?

Képzeljünk el egy webshopot.

Komponensek nélkül könnyen kialakulhatna egy hatalmas HTML- és JavaScript-kód:

```text
Webshop
│
└── egyetlen hatalmas fájl
     ├── fejléc
     ├── menü
     ├── termékek
     ├── kosár
     ├── bejelentkezés
     ├── lábléc
     └── ...
```

Egy nagyobb alkalmazásnál ez nehezen karbantartható.

Komponensekre bontva:

```text
Webshop
│
├── Header
├── Navigation
├── ProductList
│   ├── ProductCard
│   ├── ProductCard
│   └── ProductCard
├── ShoppingCart
├── LoginForm
└── Footer
```

Így minden komponensnek megvan a saját feladata.

---

# 2. A komponens egy építőelem

Egy frontend alkalmazást úgy is elképzelhetünk, mint egy épületet.

```text
              Alkalmazás
                  │
       ┌──────────┼──────────┐
       │          │          │
     Header     Content    Footer
                  │
          ┌───────┼───────┐
          │       │       │
       Card     Card     Card
```

Az egyes komponensekből épül fel az alkalmazás felhasználói felülete.

---

# 3. Egyszerű komponens

Egy komponens lehet például egy gomb:

```text
Button
```

vagy:

```text
Header
```

vagy:

```text
LoginForm
```

vagy:

```text
ProductCard
```

A lényeg, hogy a komponens egy **önállóan értelmezhető egység**.

---

# 4. Példa: ProductCard

Egy webshopban egy termék megjelenhet így:

```text
┌──────────────────────────┐
│        [Kép]             │
│                          │
│  JavaScript könyv        │
│  8 990 Ft                │
│                          │
│  [Kosárba]               │
└──────────────────────────┘
```

Ez lehet egy:

```text
ProductCard
```

komponens.

Ha tíz termékünk van, nem kell tízszer külön megírni ugyanazt a struktúrát:

```text
ProductCard
ProductCard
ProductCard
ProductCard
...
```

hanem ugyanazt a komponenst használhatjuk fel többször.

---

# 5. A komponens három fontos része

A modern komponenseknél gyakran három dolgot különböztetünk meg:

```text
              KOMPONENS
                  │
        ┌─────────┼─────────┐
        │         │         │
        ▼         ▼         ▼
       UI       State      Logic
   megjelenés   állapot   működés
```

### UI

Mit jelenítsen meg?

### State

Milyen aktuális adatokkal rendelkezik?

### Logic

Hogyan működjön?

Nem minden komponens tartalmaz feltétlenül mindhárom részt.

---

# 6. Komponens és HTML

Fontos különbség:

A HTML önmagában is tartalmaz elemeket:

```html
<button>Kosárba</button>
```

Egy komponens viszont egy **magasabb szintű absztrakció** lehet.

Például:

```text
AddToCartButton
```

amely mögött lehet:

```html
<button>Kosárba</button>
```

és JavaScript-logika is:

```javascript
cart.add(product);
```

Tehát a komponens nem egyszerűen egy HTML elem.

---

# 7. Komponensek egymásba ágyazása

A komponensek más komponenseket is tartalmazhatnak.

Például:

```text
App
│
├── Header
│   └── Navigation
│
├── Main
│   └── ProductList
│       ├── ProductCard
│       ├── ProductCard
│       └── ProductCard
│
└── Footer
```

Ez egy **komponenshierarchia**.

A legfelső komponens például:

```text
App
```

alatta pedig kisebb komponensek helyezkednek el.

---

# 8. Komponensek közötti adatátadás

A komponenseknek gyakran adatokat kell átadniuk egymásnak.

Például:

```text
ProductList
     │
     │ termék adatai
     ▼
ProductCard
```

A `ProductCard` megkaphatja például:

```text
név = "JavaScript"
ár = 8990
```

A komponens ezekből elkészíti a megjelenítést.

---

# 9. React példa

A komponens fogalma különösen jól látható Reactben.

Egy egyszerű React komponens:

```javascript
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

A `Welcome` egy komponens.

Használata:

```javascript
function App() {
    return (
        <div>
            <Welcome />
        </div>
    );
}
```

Itt:

```text
App
 │
 └── Welcome
```

A `Welcome` komponens az `App` komponens gyermekkomponense.

---

# 10. Paraméterek – props

A komponenseknek adatokat is adhatunk.

Reactben ezeket általában **propsnak** nevezzük.

Például:

```javascript
function ProductCard({ name, price }) {
    return (
        <div>
            <h2>{name}</h2>
            <p>{price} Ft</p>
        </div>
    );
}
```

Használat:

```javascript
<ProductCard
    name="JavaScript"
    price={8990}
/>
```

A komponens így újra felhasználható más termékkel:

```javascript
<ProductCard
    name="C#"
    price={7990}
/>
```

Ugyanaz a komponens, de más adatokat jelenít meg.

---

# 11. A komponensek újrahasznosíthatósága

Ez a komponensalapú fejlesztés egyik legfontosabb előnye.

Például van egy:

```text
Button
```

komponensünk.

Ezt használhatjuk:

```text
LoginButton
SaveButton
DeleteButton
AddToCartButton
```

különböző helyeken.

Vagy egy:

```text
ProductCard
```

komponenst:

```text
ProductCard #1
ProductCard #2
ProductCard #3
ProductCard #4
```

formában.

---

# 12. A komponens saját állapota

Egy komponensnek saját állapota is lehet.

Például egy számláló:

```text
┌────────────────────┐
│                    │
│        5           │
│                    │
│     [+] [-]        │
│                    │
└────────────────────┘
```

A komponens state-je:

```text
count = 5
```

A `+` gomb megnyomásakor:

```text
5 → 6
```

A komponens ennek megfelelően újrarenderelheti a felületet.

---

# 13. Komponensek és események

A komponensek eseményeket is kezelhetnek.

Például:

```text
ProductCard
     │
     └── AddToCartButton
              │
              │ click
              ▼
         kosár frissítése
```

Egy komponens tehát nem csak megjelenít valamit, hanem interaktív is lehet.

---

# 14. Komponensek és state

A komponensek és a state kapcsolata:

```text
       STATE
         │
         ▼
     COMPONENT
         │
         ▼
         UI
         │
         │ felhasználói esemény
         ▼
     COMPONENT
         │
         ▼
    STATE változik
         │
         ▼
         UI frissül
```

Ez a modern frontend egyik alapvető működési modellje.

---

# 15. Komponenshierarchia

Egy nagyobb alkalmazásban például:

```text
App
│
├── Header
│   ├── Logo
│   └── Navigation
│
├── Main
│   ├── ProductList
│   │   ├── ProductCard
│   │   │   └── AddToCartButton
│   │   ├── ProductCard
│   │   └── ProductCard
│   │
│   └── ShoppingCart
│
└── Footer
```

Ez már egy egész **komponensfa**.

---

# 16. A komponensfa és a DOM kapcsolata

A Reacthez hasonló technológiákban van egy komponensstruktúránk:

```text
App
│
├── Header
├── ProductList
│   ├── ProductCard
│   └── ProductCard
└── Footer
```

A böngészőben ebből végül egy DOM-struktúra jön létre:

```text
html
└── body
    └── div
        ├── header
        ├── main
        │   └── article
        │       └── ...
        └── footer
```

A komponens és a DOM tehát **nem ugyanaz**, de a komponensek eredményeként HTML/DOM elemek jelenhetnek meg.

---

# 17. Miért előnyös a komponensalapú architektúra?

### 1. Újrahasznosíthatóság

Egy komponenst többször felhasználhatunk.

### 2. Karbantarthatóság

Ha egy gomb működését módosítani kell, elég a gomb komponensét módosítani.

### 3. Átláthatóság

A nagy alkalmazás kisebb részekre bontható.

### 4. Tesztelhetőség

Az egyes komponensek külön is tesztelhetők.

### 5. Egyértelmű felelősség

Egy komponens lehetőleg egy jól meghatározott feladatért felel.

---

# 18. Milyen lehet egy jól megtervezett komponens?

Egy jó komponens általában:

- viszonylag kis méretű,
- egyértelmű feladatot lát el,
- újrahasznosítható,
- kevéssé függ más komponensektől,
- jól meghatározott adatokat kap,
- jól meghatározott eredményt ad.

Például:

```text
ProductCard
```

feladata lehet:

> Egy termék adatainak megjelenítése és a termékhez kapcsolódó felhasználói műveletek kezelése.

Nem feltétlenül jó ötlet, ha ugyanaz a komponens:

```text
ProductCard
   │
   ├── termék megjelenítése
   ├── adatbázis kezelése
   ├── felhasználó bejelentkeztetése
   ├── email küldése
   └── PDF készítése
```

mindent egyszerre végez.

---

# 19. Komponensalapú frontend architektúra

A korábbi frontend architektúrát így egészíthetjük ki:

```text
                    FRONTEND
                       │
             ┌─────────┴─────────┐
             │                   │
            UI              Application Logic
             │                   │
        Components          State / Services
             │                   │
             └─────────┬─────────┘
                       │
                       ▼
                      API
                       │
                       ▼
                    BACKEND
```

A komponensek tehát elsősorban a **frontend UI-szerkezetének felépítésében** játszanak fontos szerepet.

---

# Összefoglalás

A **komponens** egy frontend alkalmazás önálló, jól körülhatárolható, gyakran újrahasznosítható építőeleme.

Egy komponens:

```text
        KOMPONENS
            │
     ┌──────┼──────┐
     │      │      │
     ▼      ▼      ▼
    UI    State   Logic
     │      │      │
     └──────┼──────┘
            │
            ▼
      felhasználói felület
```

Példák komponensekre:

```text
Header
Navigation
Button
LoginForm
ProductCard
ProductList
ShoppingCart
Footer
```

A komponensek egymásba ágyazhatók, adatokat kaphatnak, eseményeket kezelhetnek és saját állapottal rendelkezhetnek.

**A komponensalapú fejlesztés legfontosabb gondolata:**

> **Egy nagy frontend alkalmazást kisebb, önálló és újrahasznosítható részekből építünk fel.**
