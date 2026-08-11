# Mit értünk `központi állapotkezelés` alatt?

A **központi állapotkezelés (centralized state management)** azt jelenti, hogy egy frontend alkalmazásban a több komponens által használt fontosabb állapotokat **egy központi, közösen elérhető helyen kezeljük**.

Egyszerűen:

> **A központi állapotkezelés során a megosztott állapotot nem külön-külön komponensekben tároljuk, hanem egy közös állapotkezelő rendszerben, ahonnan a szükséges komponensek elérhetik és módosíthatják azt.**

Ez különösen nagyobb frontend alkalmazásokban válik hasznossá.

---

# 1. Miért van szükség központi állapotkezelésre?

Egy kisebb alkalmazásban elegendő lehet a lokális state:

```text id="a8v1y6"
Component
   │
   └── saját state
```

Nagyobb alkalmazásban azonban ugyanazt az adatot sok komponens használhatja.

Például egy webáruházban:

```text id="p8m3s2"
                    App
                     │
       ┌─────────────┼─────────────┐
       ▼             ▼             ▼
    Header        Products      Checkout
       │             │             │
       └─────────────┼─────────────┘
                     │
                     ▼
                  CART
```

A kosár állapotára több helyen is szükség van.

Ilyenkor célszerű lehet egy közös állapotkezelőt használni.

---

# 2. Mi az a központi állapot?

Képzeljük el, hogy van egy közös `store`:

```text id="x7e4p2"
┌─────────────────────────────┐
│          STORE              │
│                             │
│ user                        │
│ cart                        │
│ theme                       │
│ notifications               │
└─────────────────────────────┘
```

Az alkalmazás különböző komponensei ebből olvashatnak:

```text id="n0w6e5"
                STORE
                  │
       ┌──────────┼──────────┐
       ▼          ▼          ▼
    Header     Products    Checkout
```

Ha a store-ban megváltozik az adat, az érintett komponensek értesítést kaphatnak a változásról.

---

# 3. Központi állapotkezelés működése

Egy leegyszerűsített folyamat:

```text id="7f9n2k"
        Komponens
            │
            │ művelet
            ▼
      Állapotkezelő
            │
            ▼
      Központi state
            │
            │ változás
            ▼
    Érintett komponensek
            │
            ▼
       Új UI
```

Például a felhasználó megnyomja:

```text id="g4w2m8"
[ Kosárba ]
```

A folyamat:

```text id="x3y6k1"
Gomb
 ↓
addToCart()
 ↓
Store
 ↓
cart módosul
 ↓
Header frissül
 ↓
Cart frissül
```

---

# 4. A központi state nem feltétlenül egyetlen változó

A központi állapot általában több részből állhat.

Például:

```javascript id="8w3h5k"
{
    user: {
        name: "Péter",
        loggedIn: true
    },

    cart: [
        {
            id: 1,
            name: "C# könyv",
            quantity: 2
        }
    ],

    theme: "dark",

    language: "hu"
}
```

Ezt az alkalmazás központi állapotának nevezhetjük.

---

# 5. Központi állapotkezelés és lokális állapot

Nem azt jelenti, hogy **minden állapotot központilag kell kezelni**.

Egy alkalmazásban lehet egyszerre:

```text id="e1w9q3"
              Alkalmazás
                  │
        ┌─────────┴─────────┐
        │                   │
        ▼                   ▼
  Központi state        Lokális state
        │                   │
    ┌───┼───┐           ┌───┼───┐
    ▼   ▼   ▼           ▼   ▼   ▼
   user cart theme     modal search input
```

### Központi state

Például:

```text id="6x6v0n"
user
cart
theme
```

### Lokális state

Például:

```text id="r7d2k4"
modalOpen
searchText
isMenuOpen
```

ha ezeket csak egy adott komponens használja.

---

# 6. Mi a probléma a prop drillinggel?

Központi állapotkezelés nélkül előfordulhat, hogy egy adatot sok komponensen keresztül kell továbbadni.

Például:

```text id="c5n2f8"
App
 │
 │ user
 ▼
Layout
 │
 │ user
 ▼
Main
 │
 │ user
 ▼
Profile
```

A `Layout` és a `Main` lehet, hogy nem is használja a `user` adatot.

Csak továbbadja:

```text id="r3z6s1"
App
 ↓
Layout
 ↓
Main
 ↓
Profile
```

Ezt nevezzük **prop drillingnek**.

Központi állapotkezeléssel:

```text id="q4w8n7"
             Store
              │
              │ user
              ▼
           Profile
```

A `Profile` közvetlenül hozzáférhet a számára szükséges állapothoz.

---

# 7. Központi állapotkezelés Reactben

A Reactnek több lehetősége is van.

### Context API

A React beépített lehetősége:

```text id="v4s8p3"
Context
   │
   ├── Header
   ├── Profile
   └── Settings
```

Kisebb és közepes alkalmazásoknál bizonyos esetekben elegendő lehet.

---

# 8. Külső state management könyvtárak

Nagyobb vagy összetettebb alkalmazásoknál különböző állapotkezelő könyvtárakat is használhatunk.

React esetén például:

- **Redux**
- **Zustand**
- **MobX**
- **Jotai**

Ezek különböző megközelítéseket alkalmaznak, de közös céljuk a megosztott állapot kezelése.

---

# 9. Redux szemlélete

A Redux egyik fontos alapelve, hogy az alkalmazás állapotát egy központi **store** tartalmazza.

Egyszerűsítve:

```text id="c7p2q4"
              Store
                │
                │ state
                ▼
           Components
                │
                │ action
                ▼
             Reducer
                │
                ▼
              Store
```

Például:

```text id="q8n1w4"
Component
    │
    │ dispatch(action)
    ▼
  Reducer
    │
    │ új state
    ▼
  Store
    │
    ▼
Components
```

A Redux esetében az állapot módosítása meghatározott módon történik, ami nagy alkalmazásoknál megkönnyítheti az állapotváltozások követését.

---

# 10. Példa: kosár kezelése

Legyen a központi állapot:

```javascript id="y1q5p7"
{
    cart: [];
}
```

A felhasználó rákattint:

```text id="3n7k2m"
[ Kosárba ]
```

A komponens valamilyen műveletet indít:

```text id="m8x4r1"
addToCart(book)
```

A központi állapot megváltozik:

```text id="f4y9q2"
cart = [
    {
        id: 1,
        name: "C# könyv"
    }
]
```

Ezután az érintett komponensek megkaphatják az új állapotot:

```text id="z6c3k8"
             Store
               │
        ┌──────┼──────┐
        ▼      ▼      ▼
      Header  Cart  Checkout
```

A `Header` például megjelenítheti:

```text id="w8m2p5"
Kosár (1)
```

A `Cart`:

```text id="j5v7n1"
C# könyv
```

A `Checkout` pedig kiszámíthatja a végösszeget.

---

# 11. A központi állapotkezelés és az egyirányú adatfolyam

A két fogalom szorosan összefügg.

A központi állapotkezelésnél is gyakran egyirányú adatfolyamot alkalmazunk:

```text id="k9x3m7"
             STORE
               │
               │ state
               ▼
          COMPONENT
               │
               │ action
               ▼
          STATE UPDATE
               │
               ▼
             STORE
```

Tehát:

**State → komponens → művelet → state módosítása → új state → komponensek**

Ez jól követhetővé teszi az alkalmazás működését.

---

# 12. Központi állapotkezelés előnyei

### 1. Közös adatok kezelése

Több komponens ugyanazt az adatot használhatja.

### 2. Kevesebb prop drilling

Nem kell feltétlenül sok komponensen keresztül továbbadni az adatot.

### 3. Átláthatóbb állapotkezelés

A fontos közös állapot egy meghatározott helyen található.

### 4. Könnyebb hibakeresés

Könnyebb követni:

```text id="4q7n2x"
Mi volt az állapot?
        ↓
Mi változtatta meg?
        ↓
Mi lett az új állapot?
```

### 5. Komplex alkalmazások kezelése

Nagyobb alkalmazásoknál különösen hasznos lehet.

---

# 13. Hátrányai is vannak

A központi állapotkezelést nem érdemes automatikusan minden projektnél alkalmazni.

Hátrányok lehetnek:

- nagyobb komplexitás,
- több kód,
- több fogalom megtanulása,
- helytelen használat esetén nehezebben követhető alkalmazás,
- felesleges lehet egyszerű alkalmazásoknál.

Ezért nem jó megközelítés az, hogy:

> „Minden state legyen globális.”

Inkább:

> **Csak azt az állapotot érdemes központilag kezelni, amelyet valóban több, egymástól független komponensnek kell megosztania.**

---

# 14. Mikor indokolt?

Jó jelölt lehet központi state-re:

```text id="m5q2x7"
Bejelentkezett felhasználó
        ↓
Header
Profile
Admin
Checkout
```

vagy:

```text id="r8k4v1"
Kosár
  ↓
Header
Products
Cart
Checkout
```

vagy:

```text id="z3n6p9"
Téma
  ↓
Header
Layout
Components
```

---

# 15. Központi állapotkezelés és backend

Fontos, hogy a **frontend központi state-je nem azonos az adatbázissal**.

Például:

```text id="v2k8m5"
Frontend
   │
   └── Global State
          │
          │ API kérés
          ▼
       Backend
          │
          ▼
      Adatbázis
```

A frontend state például tartalmazhatja a kosár aktuális állapotát, míg a backend és az adatbázis a tartósan tárolt adatokat kezeli.

---

# 16. A három állapotkezelési szint

Az eddig tanult fogalmakat érdemes egymás mellé tenni:

```text id="j8q4w2"
1. Lokális állapot
       ↓
egy komponenshez tartozik

2. Megosztott állapot
       ↓
több közeli komponens használja

3. Központi / globális állapot
       ↓
az alkalmazás több, akár távoli
része használja
```

Például egy webshopban:

```text id="k3v7x9"
Lokális:
    isMenuOpen

Megosztott:
    selectedCategory

Központi:
    currentUser
    cart
    theme
```

---

# Összefoglalás

A **központi állapotkezelés** során az alkalmazás több komponense által használt fontos állapotokat **egy központi state-ben vagy state management rendszerben kezeljük**.

Egyszerűsítve:

```text id="e6r2w8"
                 KÖZPONTI STATE
                /      |       \
               /       |        \
              ▼        ▼         ▼
           Header   Products   Checkout
```

A komponensek:

- **olvashatják** a központi állapotot,
- **reagálhatnak** annak változására,
- meghatározott műveleteken keresztül **kezdeményezhetik a módosítását**.

A legfontosabb különbség:

> **Lokális állapot:** egy komponens saját állapota.

> **Globális állapot:** több, akár távoli komponens által használt állapot.

> **Központi állapotkezelés:** az ilyen megosztott állapotok kezelésének szervezett, közös mechanizmusa.

Vagyis a **globális állapot maga az adat**, míg a **központi állapotkezelés az a módszer/rendszer, amellyel ezt a közös állapotot kezeljük**.
