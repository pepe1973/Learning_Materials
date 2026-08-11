# Mit értünk `globális állapot` alatt?

A **globális állapot (global state)** a frontend alkalmazás olyan adata, amelyet **az alkalmazás több, egymástól távolabb lévő komponense is használhat vagy módosíthat**.

Egyszerűen:

> **A globális állapot olyan közösen elérhető alkalmazásállapot, amelyet nem egyetlen komponens sajátjaként kezelünk, hanem több komponens számára biztosítunk.**

A fogalom különösen fontos olyan komponensalapú frontend rendszereknél, mint a React.

---

# 1. Miért van szükség globális állapotra?

Tegyük fel, hogy egy webáruházunk van:

```text
App
│
├── Header
│    └── Kosár
│
├── Products
│    └── ProductList
│
└── Checkout
     └── Kosár tartalma
```

A kosár adataira több helyen is szükségünk van:

```text
Header
   │
   └── hány termék van a kosárban?

Product
   │
   └── termék hozzáadása a kosárhoz

Checkout
   │
   └── kosár tartalma
```

Nem lenne célszerű minden komponensben külön kosárállapotot létrehozni.

Ehelyett létrehozhatunk egy közös állapotot:

```text
             Global State
                  │
          ┌───────┼───────┐
          ▼       ▼       ▼
       Header  Product  Checkout
```

---

# 2. Lokális és globális állapot

Az előző témához kapcsolódva:

### Lokális állapot

Egy komponens saját állapota:

```text
SearchBox
   │
   └── searchText
```

### Globális állapot

Több komponens által használható állapot:

```text
             Global State
                  │
       ┌──────────┼──────────┐
       ▼          ▼          ▼
     Header     Product    Checkout
```

---

# 3. Milyen adatok lehetnek globális állapotok?

Például:

### Bejelentkezett felhasználó

```text
currentUser
```

### Kosár

```text
cart
```

### Kiválasztott nyelv

```text
language = "hu"
```

### Téma

```text
theme = "dark"
```

### Értesítések

```text
notifications
```

### Jogosultságok

```text
permissions
```

### Alkalmazás beállításai

```text
settings
```

---

# 4. Egyszerű példa

Tegyük fel, hogy a felhasználó bejelentkezett:

```text
currentUser = {
    name: "Péter",
    role: "admin"
}
```

Ezt több komponens is használhatja:

```text
              currentUser
                   │
       ┌───────────┼───────────┐
       ▼           ▼           ▼
    Header       Profile      Admin
       │           │           │
    "Péter"      "Péter"    Admin menü
```

A `Header` megjelenítheti a nevet, a `Profile` a teljes felhasználói adatokat, az `Admin` pedig a jogosultságot.

---

# 5. Mi a probléma, ha nincs közös állapot?

Tegyük fel:

```text
App
│
├── Header
│
├── Products
│
└── Checkout
```

A kosárállapot csak a `Products` komponensben található:

```text
Products
   │
   └── cart
```

De a `Header`-nek is szüksége van rá:

```text
Header → cart
```

A `Checkout`-nak is:

```text
Checkout → cart
```

Ilyenkor az adatot több komponensen keresztül kell továbbadni:

```text
App
 │
 ▼
Products
 │
 ▼
...
 │
 ▼
Checkout
```

Ez nagy alkalmazásokban nehezen kezelhetővé válhat.

---

# 6. Prop drilling

Ezt a problémát gyakran **prop drillingnek** nevezzük.

Például:

```text
App
 │
 │ user
 ▼
Layout
 │
 │ user
 ▼
Header
 │
 │ user
 ▼
UserMenu
```

A `Layout` lehet, hogy valójában nem használja a `user` adatot, csak továbbadja.

```jsx
<Layout user={user} />
```

majd:

```jsx
<Header user={user} />
```

majd:

```jsx
<UserMenu user={user} />
```

Ez nagy komponensfánál kényelmetlenné válhat.

---

# 7. Globális állapot segítségével

Globális állapot használatakor:

```text
             Global State
             ┌───────────┐
             │   user    │
             └───────────┘
                │  │  │
                ▼  ▼  ▼
             Header
             Profile
             UserMenu
```

A komponensek közvetlenül hozzáférhetnek a közös állapothoz.

Így nincs szükség arra, hogy minden köztes komponensen keresztül továbbadjuk.

---

# 8. Globális állapot Reactben

React önmagában is tartalmaz eszközt közös állapot kezelésére: a **Context API-t**.

Egyszerű példa:

```jsx
import { createContext, useContext, useState } from 'react';

const UserContext = createContext();

function App() {
    const [user, setUser] = useState({
        name: 'Péter',
    });

    return (
        <UserContext.Provider value={{ user, setUser }}>
            <Header />
            <Profile />
        </UserContext.Provider>
    );
}
```

A `Header` például hozzáférhet:

```jsx
function Header() {
    const { user } = useContext(UserContext);

    return <h1>{user.name}</h1>;
}
```

Itt a `user` közös állapotként elérhető a megfelelő komponensfa számára.

---

# 9. Fontos: a „globális” nem feltétlenül jelent teljesen globálist

A frontendben a „globális állapot” kifejezés nem feltétlenül azt jelenti, hogy **az alkalmazás minden egyes része közvetlenül hozzáférhet**.

Lehet egy adott komponensfa közös állapota:

```text
App
│
├── Header
│
├── UserArea
│    │
│    ├── Profile
│    └── Settings
│
└── Products
```

A `UserArea` alatt lehet egy közös állapot:

```text
UserArea
   │
   └── UserContext
       ├── Profile
       └── Settings
```

Ez inkább **megosztott állapot**, mintsem az egész alkalmazás minden része számára elérhető állapot.

---

# 10. Globális state management

Nagyobb alkalmazásoknál különböző **state management** megoldásokat használhatunk.

React környezetben például:

- Context API
- Redux
- Zustand
- MobX
- Jotai

Ezek különböző módokon teszik lehetővé a közös állapot kezelését.

A cél általában:

```text
               State
                 │
       ┌─────────┼─────────┐
       ▼         ▼         ▼
    Component Component Component
```

---

# 11. Globális állapot módosítása

A globális állapotot nem célszerű úgy kezelni, hogy bármelyik komponens kontroll nélkül átírhassa.

Gyakran van egy meghatározott módosítási mechanizmus:

```text
Component
    │
    │ action
    ▼
State management
    │
    │ state változás
    ▼
Global State
    │
    ▼
Komponensek újrarenderelése
```

Például kosár esetén:

```text
"Kosárba" gomb
      │
      ▼
addToCart()
      │
      ▼
cart state
      │
      ├── Header frissül
      └── Checkout frissül
```

---

# 12. Példa: webshop kosár

Kezdetben:

```text
cart = []
```

A felhasználó hozzáad egy könyvet:

```text
cart = [
    {
        id: 1,
        title: "C# programozás",
        quantity: 1
    }
]
```

Ezután több komponens is reagálhat:

```text
                 cart
                  │
       ┌──────────┼──────────┐
       ▼          ▼          ▼
    Header      CartPage   Checkout
       │          │          │
     "1 db"    könyv lista   összeg
```

Egyetlen állapotváltozás több komponens megjelenését is befolyásolhatja.

---

# 13. Lokális state → globális state

Nem kell minden adatot rögtön globálissá tenni.

Például:

```text
Modal
 └── isOpen
```

maradhat lokális állapot.

Viszont:

```text
currentUser
cart
theme
language
```

lehetnek megosztott vagy globális állapotok.

Egy jó alapelv:

> **Az állapotot érdemes a lehető legalacsonyabb komponensszinten tartani, ahol még minden szükséges komponens hozzáfér.**

---

# 14. Mikor érdemes globális állapotot használni?

Ha egy adatot:

- sok komponens használ,
- egymástól távoli komponensek használnak,
- több komponens módosíthat,
- gyakran kell szinkronban tartani,

akkor érdemes lehet közös/globális állapotban gondolkodni.

Például:

```text
user
cart
theme
language
notifications
```

---

# 15. Mikor ne használjunk globális állapotot?

Nem érdemes minden apró adatot globálissá tenni.

Például egy keresőmező:

```text
SearchBox
   │
   └── searchText
```

ha csak a `SearchBox` használja, teljesen megfelelő lokális state-ként.

Ugyanígy:

```text
Modal
   │
   └── isOpen
```

feleslegesen lenne globális állapot, ha csak egyetlen komponensnek van rá szüksége.

---

# 16. A lokális és globális állapot kapcsolata

Egy alkalmazásban természetesen mindkettő jelen lehet:

```text
                  App
                   │
          ┌────────┴────────┐
          │                 │
    Global State        Components
          │                 │
    ┌─────┼─────┐      ┌────┴────┐
    ▼     ▼     ▼      ▼         ▼
   user  cart  theme  local     local
                     state      state
```

Ez a gyakorlatban nagyon gyakori felépítés.

---

# Összefoglalás

A **globális állapot** az alkalmazás több komponense által **közösen használt és szükség esetén módosított állapot**.

Például:

```text
Global State
│
├── user
├── cart
├── theme
├── language
└── notifications
```

A komponensek ezt felhasználhatják:

```text
             Global State
                  │
       ┌──────────┼──────────┐
       ▼          ▼          ▼
     Header     Products   Checkout
```

A legfontosabb különbség:

> **Lokális állapot:** egy komponenshez vagy kisebb komponensrészhez tartozik.

> **Globális állapot:** több, akár egymástól távoli komponens számára közösen elérhető.

És fontos alapelv:

> **Nem minden állapotnak kell globálisnak lennie. A lokális állapotot általában ott érdemes tartani, ahol használják; csak a valóban megosztott adatokat érdemes magasabb szintre emelni vagy globális state managementbe helyezni.**
