# Mit értünk `komponensalapú fejlesztés` alatt?

A **komponensalapú fejlesztés (Component-Based Development)** olyan programozási megközelítés, amelyben az alkalmazás felületét és működését **önálló, újrafelhasználható komponensekből** építjük fel.

A komponens egy jól körülhatárolható feladattal rendelkező egység, amely általában tartalmazza:

- a megjelenítését,
- a hozzá tartozó adatokat,
- a működését,
- és gyakran a saját stílusát is.

---

## Egyszerű példa

Egy webáruház oldalát például nem egyetlen hatalmas HTML-fájlként készítjük el:

```text
Webáruház
```

hanem kisebb komponensekre bontjuk:

```text
App
│
├── Header
│   ├── Logo
│   └── Navigation
│
├── ProductList
│   ├── ProductCard
│   ├── ProductCard
│   └── ProductCard
│
├── ShoppingCart
│
└── Footer
```

A `ProductCard` például egyetlen termék megjelenítéséért felelős.

---

## Miért hasznos?

### 1. Újrafelhasználhatóság

Egy komponenst több helyen is használhatunk.

```text
ProductCard
    ↓
Terméklista
    ↓
Ajánlott termékek
    ↓
Keresési eredmények
```

Nem kell ugyanazt a HTML- és JavaScript-logikát többször megírni.

---

### 2. Feladatok elkülönítése

Egy komponens lehetőleg **egy jól meghatározható feladatért felelős**.

Például:

```text
Header       → fejléc
Navigation   → navigáció
ProductCard  → egy termék
LoginForm    → bejelentkezési űrlap
Footer       → lábléc
```

Ez megkönnyíti a program megértését és karbantartását.

---

### 3. Komponensek egymásba építhetők

A komponensek hierarchiát alkothatnak:

```text
App
 │
 ├── Header
 │    └── Navigation
 │
 ├── Main
 │    └── ProductList
 │         ├── ProductCard
 │         ├── ProductCard
 │         └── ProductCard
 │
 └── Footer
```

A nagy alkalmazást így fokozatosan kisebb egységekre bonthatjuk.

---

### 4. Adatok átadása

A komponensek között adatokat is továbbíthatunk.

Például egy `ProductList` átadja az adott termék adatait a `ProductCard` komponensnek:

```text
ProductList
     │
     │ product
     ▼
ProductCard
```

Reactben ezt például **props** segítségével oldjuk meg:

```jsx
<ProductCard
    name="JavaScript könyv"
    price={5990}
/>
```

Vue-ban erre a **props**, Angularban pedig az **input** mechanizmus használható.

---

## Komponens ≠ egyszerű HTML-elem

Fontos különbség:

```html
<button>Mentés</button>
```

egy HTML elem.

Ezzel szemben például:

```text
SaveButton
```

egy alkalmazásszintű komponens lehet, amely tartalmazhat:

- HTML-t,
- CSS-t,
- JavaScriptet,
- állapotot,
- eseménykezelést,
- üzleti logikát.

---

## Komponensalapú fejlesztés Reactben

Reactben a komponens tipikusan egy JavaScript-függvény:

```jsx
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

Felhasználása:

```jsx
function App() {
    return (
        <div>
            <Welcome />
            <Welcome />
        </div>
    );
}
```

A `Welcome` komponens így **újrafelhasználható**.

---

## A komponens felépítésének modellje

Egyszerűsítve:

```text
          ┌───────────────────┐
          │    Komponens      │
          │                   │
Adatok ──►│  Megjelenítés     │
          │                   │
          │  Logika           │
          │                   │
          │  Eseménykezelés   │
          └─────────┬─────────┘
                    │
                    ▼
              Felhasználói
                 felület
```

A modern frontend frameworkökben – **React, Vue és Angular** – ez az alapvető fejlesztési szemlélet.

### Röviden

> **A komponensalapú fejlesztés során az alkalmazást kisebb, önálló, újrafelhasználható és jól elkülönített komponensekből építjük fel.**

A legfontosabb előnyei: **újrafelhasználhatóság, átláthatóság, karbantarthatóság, tesztelhetőség és a nagy alkalmazások kezelhető részekre bontása.**
