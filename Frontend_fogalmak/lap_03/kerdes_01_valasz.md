# Mit értünk `lokális állapot` alatt?

A **lokális állapot (local state)** a frontend alkalmazásokban egy olyan adat, amely **egy adott komponenshez tartozik**, és amelynek megváltozása általában csak az adott komponenst, illetve annak alkomponenseit érinti.

Egyszerűen:

> **A lokális állapot egy komponens saját, belső adata, amelyet a komponens kezel és amelynek változása hatással lehet a megjelenésére.**

A fogalom különösen fontos **React**, **Vue** és más komponensalapú frontend rendszerek esetén.

---

# 1. Mit jelent az, hogy „állapot”?

Az **állapot (state)** az alkalmazásnak vagy egy komponensnek azokat az aktuális adatait jelenti, amelyek idővel megváltozhatnak.

Például egy számláló értéke:

```text
0
```

majd:

```text
1
```

majd:

```text
2
```

A `2` az aktuális állapot.

Más példák:

```text
bejelentkezve = true
```

```text
menüMegnyitva = false
```

```text
keresésiSzöveg = "C#"
```

```text
kiválasztottKönyv = 15
```

---

# 2. Mit jelent a „lokális”?

A **lokális** azt jelenti, hogy az állapot **egy adott komponenshez kötődik**.

Például:

```text
App
│
├── Header
│
├── Books
│   ├── BookList
│   └── BookFilter
│
└── Footer
```

Ha a `BookFilter` komponensben van egy lokális állapot:

```text
BookFilter
   │
   └── keresési szöveg
```

akkor ezt az állapotot alapvetően a `BookFilter` kezeli.

---

# 3. Egyszerű példa

Egy gombhoz tartozó állapot:

```text
┌──────────────────────┐
│                      │
│        0             │
│                      │
│       [+1]           │
│                      │
└──────────────────────┘
```

A `0` érték lehet a komponens lokális állapota.

Kattintás után:

```text
0 → 1
```

majd:

```text
1 → 2
```

Az állapot tehát változik:

```text
state = 0
   ↓
state = 1
   ↓
state = 2
```

---

# 4. Lokális állapot Reactben

Reactben a lokális állapot egyik legfontosabb eszköze a **`useState()` Hook**.

Például:

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    return (
        <div>
            <p>{count}</p>

            <button onClick={() => setCount(count + 1)}>+1</button>
        </div>
    );
}
```

Itt:

```javascript
const [count, setCount] = useState(0);
```

két fontos dolgot hoz létre:

```text
count
   ↓
aktuális állapot

setCount
   ↓
állapot módosítása
```

A kezdeti érték:

```text
0
```

---

# 5. Mi történik a `setCount()` meghívásakor?

Kezdetben:

```text
count = 0
```

A felhasználó rákattint:

```text
[+1]
```

Ez meghívja:

```javascript
setCount(count + 1);
```

Az állapot:

```text
0 → 1
```

A React ezután újrarendereli a szükséges részt:

```text
┌──────────┐
│    1     │
│          │
│   [+1]   │
└──────────┘
```

Újabb kattintás:

```text
1 → 2
```

---

# 6. A lokális állapot és a komponens kapcsolata

Egy komponensnek lehet saját állapota:

```text
Counter
   │
   └── count = 5
```

Egy másik komponensnek pedig teljesen más:

```text
Menu
   │
   └── opened = true
```

Így:

```text
App
│
├── Counter
│    └── count = 5
│
└── Menu
     └── opened = true
```

A két állapot egymástól független lehet.

---

# 7. Milyen adatok lehetnek lokális állapotok?

Nagyon sokféle adat.

### Űrlapmező értéke

```text
name = "Péter"
```

### Jelölőnégyzet állapota

```text
checked = true
```

### Menü állapota

```text
menuOpen = false
```

### Modal ablak

```text
modalOpen = true
```

### Keresési szöveg

```text
search = "C#"
```

### Kiválasztott elem

```text
selectedBook = 15
```

### Számláló

```text
count = 10
```

---

# 8. Lokális állapot és `props`

Nagyon fontos megkülönböztetni a **state** és a **props** fogalmát.

### Props

A szülő komponens adja át:

```text
Szülő
  │
  │ props
  ▼
Gyermek
```

### Lokális state

A gyermek komponens maga kezeli:

```text
Gyermek
  │
  └── saját state
```

Például:

```jsx
function Book({ title }) {
    const [favorite, setFavorite] = useState(false);

    return (
        <div>
            <h2>{title}</h2>

            <button onClick={() => setFavorite(!favorite)}>
                {favorite ? 'Kedvenc' : 'Kedvencnek jelöl'}
            </button>
        </div>
    );
}
```

Itt:

```javascript
title;
```

**prop**, míg:

```javascript
favorite;
```

**lokális state**.

---

# 9. Props és state

| Props                                          | Lokális state                      |
| ---------------------------------------------- | ---------------------------------- |
| Szülőtől érkezik                               | Komponens saját adata              |
| A gyermek alapvetően nem módosítja közvetlenül | A komponens módosíthatja           |
| Adatátadásra szolgál                           | Változó állapot kezelésére szolgál |
| Kívülről érkezik                               | Belső adat                         |
| `props`                                        | `useState()` például Reactben      |

Egyszerűen:

```text
             Szülő
               │
               │ props
               ▼
          ┌───────────┐
          │ Komponens │
          │           │
          │ local     │
          │ state     │
          └───────────┘
```

---

# 10. Miért fontos a lokális állapot?

A modern frontend alkalmazásokban a felhasználói felület gyakran **az állapot alapján változik**.

Például:

```text
isOpen = false
```

esetén:

```text
[ Menü ]
```

majd:

```text
isOpen = true
```

esetén:

```text
[ Menü ]
────────────
Kezdőlap
Könyvek
Kapcsolat
```

Az állapot tehát meghatározza a UI aktuális állapotát.

---

# 11. Lokális állapot és renderelés

Egy komponens működését egyszerűsítve így képzelhetjük el:

```text
       State
         │
         ▼
    Komponens
         │
         ▼
         UI
```

Ha az állapot megváltozik:

```text
State
 │
 │ változás
 ▼
Komponens
 │
 ▼
új renderelés
 │
 ▼
frissített UI
```

Például:

```text
count = 0
   │
   ▼
<p>0</p>
```

majd:

```text
count = 1
   │
   ▼
<p>1</p>
```

---

# 12. Lokális állapot vs. globális állapot

Ez egy nagyon fontos különbség.

### Lokális állapot

Csak egy komponensnek vagy egy kisebb komponensfának van rá szüksége.

```text
BookFilter
   └── searchText
```

### Globális állapot

Az alkalmazás több, egymástól távolabb lévő komponense számára is szükséges.

Például:

```text
             App
              │
      ┌───────┴───────┐
      ▼               ▼
   Header           Cart
      │               │
      └───────┬───────┘
              ▼
        kosár állapota
```

A kosár adatai több komponensnek is szükségesek lehetnek.

---

# 13. Mikor érdemes lokális state-et használni?

Jó választás, ha az adat:

- csak egy komponenshez tartozik,
- csak ott használatos,
- nem kell több, egymástól távoli komponensnek,
- a komponens működésével együtt változik.

Például:

```text
Modal
 └── isOpen
```

vagy:

```text
SearchBox
 └── searchText
```

vagy:

```text
Counter
 └── count
```

---

# 14. Példa egy könyves alkalmazásból

Tegyük fel:

```text
BooksPage
│
├── SearchBox
├── BookList
└── BookDetails
```

A `SearchBox` saját állapota lehet:

```text
searchText
```

A `BookDetails` saját állapota lehet:

```text
imageIndex
```

A `Modal` saját állapota:

```text
isOpen
```

Így:

```text
BooksPage
│
├── SearchBox
│    └── searchText
│
├── BookList
│
└── BookDetails
     └── imageIndex
```

Ezek **lokális állapotok**.

---

# 15. Mikor nem elegendő a lokális állapot?

Ha ugyanazt az adatot sok, egymástól távoli komponensnek kell használnia, akkor célszerű lehet magasabb szintre emelni az állapotot, vagy valamilyen közös/global state megoldást alkalmazni.

Például:

```text
Felhasználó bejelentkezési állapota
```

szükséges lehet:

```text
Header
Profile
Cart
Checkout
```

számára is.

Ilyenkor nem feltétlenül célszerű az adatot egyetlen komponensben lokálisan tárolni.

---

# 16. Az állapot „felemelése”

Reactben gyakori megoldás a **state lifting**, vagyis az állapot felemelése.

Kezdetben:

```text
Component A
└── saját state
```

Ha később `Component B`-nek is szüksége van rá:

```text
        Parent
       /      \
      ▼        ▼
Component A  Component B
```

az állapotot a közös szülőbe helyezhetjük:

```text
        Parent
        │
        └── state
          /     \
         ▼       ▼
        A         B
```

Így mindkét komponens hozzáférhet a szükséges adathoz.

---

# Összefoglalás

A **lokális állapot** egy komponenshez tartozó, **belső és változtatható adat**, amely a komponens működését és gyakran a megjelenését is meghatározza.

Például:

```text
Counter
   │
   └── count = 10
```

Reactben tipikusan:

```javascript
const [count, setCount] = useState(0);
```

A legfontosabb különbségek:

```text
Props
  ↓
kívülről kapott adat

Local State
  ↓
komponens saját, változtatható adata

Global State
  ↓
több komponens által megosztott állapot
```

A legfontosabb gondolat:

> **A lokális állapotot ott érdemes tartani, ahol arra szükség van. Ha egy adat csak egy komponens működéséhez kell, általában felesleges globális állapotot létrehozni belőle.**
