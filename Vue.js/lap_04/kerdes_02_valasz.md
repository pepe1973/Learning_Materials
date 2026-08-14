# Mit értünk `lokális állapot` alatt?

A **lokális állapot (local state)** olyan state, amelyet **egy adott komponens kezel és használ**. Az állapot elsősorban annak a komponensnek a működéséhez kapcsolódik.

Reactben a lokális állapot leggyakrabban a `useState()` Hook segítségével valósul meg.

---

## 1. Egyszerű példa

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    return (
        <div>
            <p>Érték: {count}</p>

            <button onClick={() => setCount(count + 1)}>Növelés</button>
        </div>
    );
}
```

A:

```jsx
const [count, setCount] = useState(0);
```

a `Counter` komponens **lokális állapota**.

A `count` értéke elsősorban a `Counter` komponenshez tartozik.

---

## 2. Miért „lokális”?

Azért, mert az állapotot maga a komponens kezeli:

```text
Counter
│
├── count
└── setCount()
```

Más komponensek nem férnek hozzá automatikusan ehhez az állapothoz.

Például:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    // count csak ebben a komponensben érhető el
}
```

Egy másik komponens:

```jsx
function Header() {
    // Itt nincs közvetlen hozzáférés a Counter count state-jéhez.
}
```

---

# 3. Több komponensnek lehet saját lokális state-je

Például:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Ha kétszer használjuk:

```jsx
function App() {
    return (
        <>
            <Counter />
            <Counter />
        </>
    );
}
```

akkor **két külön state** jön létre:

```text
App
│
├── Counter
│     └── count = 0
│
└── Counter
      └── count = 0
```

Ha az első számlálót növeljük:

```text
App
│
├── Counter
│     └── count = 1
│
└── Counter
      └── count = 0
```

A két komponenspéldány állapota egymástól független.

---

# 4. Mire használható a lokális state?

Nagyon sok olyan adathoz, amely csak egy komponens működéséhez szükséges.

### Űrlapmező értéke

```jsx
const [name, setName] = useState('');
```

### Menü megnyitása

```jsx
const [isOpen, setIsOpen] = useState(false);
```

### Kiválasztott elem

```jsx
const [selected, setSelected] = useState(null);
```

### Számláló

```jsx
const [count, setCount] = useState(0);
```

### Betöltési állapot

```jsx
const [loading, setLoading] = useState(false);
```

---

# 5. Lokális state és props

Fontos különbség:

```text
Props:
Szülő ─────────────► Gyermek

Lokális state:
          Komponens
              │
              ▼
          saját state
```

Például:

```jsx
function BookCard({ title }) {
    const [favorite, setFavorite] = useState(false);

    return (
        <article>
            <h2>{title}</h2>

            <button onClick={() => setFavorite(!favorite)}>
                {favorite ? '★' : '☆'}
            </button>
        </article>
    );
}
```

Itt:

```jsx
title;
```

**prop**, míg:

```jsx
favorite;
```

**lokális state**.

---

# 6. Mikor érdemes lokális state-et használni?

Általában akkor, ha az adat:

- csak egy komponens működéséhez szükséges,
- nem kell több, egymástól távoli komponensnek,
- például egy gomb, űrlap vagy panel aktuális állapotát írja le.

Például egy lenyíló menü esetén:

```jsx
function Menu() {
    const [open, setOpen] = useState(false);

    return (
        <div>
            <button onClick={() => setOpen(!open)}>Menü</button>

            {open && <nav>...</nav>}
        </div>
    );
}
```

Az `open` állapotnak nincs szüksége arra, hogy globális legyen. Csak a `Menu` komponens használja.

---

# 7. Lokális és globális állapot

Egyszerűen:

| Lokális state                 | Globális state                           |
| ----------------------------- | ---------------------------------------- |
| Egy komponenshez kötődik      | Több komponens számára elérhető          |
| `useState()` gyakori megoldás | Context, Zustand, Redux stb. használható |
| Egyszerűbb kezelni            | Összetettebb lehet                       |
| Pl. menü nyitottsága          | Pl. bejelentkezett felhasználó adatai    |

Például:

```text
                Alkalmazás
                    │
          ┌─────────┴─────────┐
          │                   │
      globális state      lokális state
          │                   │
          ▼                   ▼
   több komponens         egy komponens
```

---

## Lényeg

> **A lokális állapot egy komponens saját, belső állapota, amelyet az adott komponens kezel, és amelynek változása befolyásolhatja annak megjelenését vagy működését.**

Tipikus példa:

```jsx
const [isOpen, setIsOpen] = useState(false);
```

Ha az `isOpen` csak egy menü működéséhez szükséges, akkor **lokális state-ként** érdemes kezelni.
