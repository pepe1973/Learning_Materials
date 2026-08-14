# Mi a `useState()` Hook?

A **`useState()`** a React egyik alapvető **Hookja**, amely lehetővé teszi, hogy egy funkcionális komponensben **állapotot (state-et) hozzunk létre és módosítsunk**.

Egyszerűen:

> **A `useState()` segítségével a komponens olyan adatot tud tárolni, amelynek megváltozását a React figyeli, és amely változáskor újrarenderelést válthat ki.**

---

## 1. Alapvető használata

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

A legfontosabb sor:

```jsx
const [count, setCount] = useState(0);
```

Ennek három része van:

```text
useState(0)
   │
   ├── 0 → kezdeti érték
   │
   └── visszaad egy tömböt
          │
          ├── count    → aktuális érték
          └── setCount → módosító függvény
```

---

# 2. Mi a kezdeti érték?

A `useState()` paramétere a **kezdeti állapotérték**.

Például:

```jsx
const [count, setCount] = useState(0);
```

Kezdetben:

```text
count = 0
```

Szöveg esetén:

```jsx
const [name, setName] = useState('');
```

Boolean esetén:

```jsx
const [isOpen, setIsOpen] = useState(false);
```

Tömb esetén:

```jsx
const [books, setBooks] = useState([]);
```

Objektum esetén:

```jsx
const [user, setUser] = useState({
    name: 'Péter',
    age: 30,
});
```

---

# 3. Hogyan módosítjuk a state-et?

A Reactben nem közvetlenül módosítjuk az állapotot.

❌ Nem így:

```jsx
count = count + 1;
```

Hanem a setter függvény segítségével:

```jsx
setCount(count + 1);
```

Például:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

---

# 4. Mi történik a setter meghívásakor?

Amikor meghívjuk:

```jsx
setCount(count + 1);
```

a folyamat leegyszerűsítve:

```text
setCount()
    │
    ▼
State új értéket kap
    │
    ▼
React újrarenderelést ütemez
    │
    ▼
A komponens újra lefut
    │
    ▼
Az UI frissül
```

Ha például:

```text
count = 0
```

akkor:

```jsx
setCount(1);
```

után a komponens már az új értékkel dolgozik.

---

# 5. Miért kell két változó?

A:

```jsx
const [count, setCount] = useState(0);
```

JavaScript **destructuringot** használ.

A `useState(0)` lényegében egy két elemű tömböt ad vissza:

```text
[
    aktuális érték,
    módosító függvény
]
```

Ezért:

```jsx
const [count, setCount] = useState(0);
```

ahol:

- `count` → aktuális állapot
- `setCount` → állapot módosítása

---

# 6. State objektummal

A `useState()` összetett adatokat is kezelhet.

```jsx
function User() {
    const [user, setUser] = useState({
        name: 'Péter',
        age: 30,
    });

    return (
        <div>
            <p>{user.name}</p>
            <p>{user.age}</p>
        </div>
    );
}
```

Ha csak a `name` értékét szeretnénk megváltoztatni:

```jsx
setUser({
    ...user,
    name: 'Anna',
});
```

A `...user` az objektum többi tulajdonságát megtartja.

---

# 7. State tömbbel

Például könyvek:

```jsx
function Books() {
    const [books, setBooks] = useState([]);

    return (
        <ul>
            {books.map((book) => (
                <li key={book.id}>{book.title}</li>
            ))}
        </ul>
    );
}
```

Új elem hozzáadása:

```jsx
setBooks([...books, newBook]);
```

Itt szintén nem közvetlenül módosítjuk a `books` tömböt, hanem új tömböt hozunk létre.

---

# 8. A setternek függvényt is adhatunk

Ez különösen akkor hasznos, amikor az új érték az előző állapottól függ.

Például:

```jsx
setCount((prevCount) => prevCount + 1);
```

A `prevCount` az előző state értéke.

Ez gyakran biztonságosabb, mint:

```jsx
setCount(count + 1);
```

különösen akkor, ha egymás után több state-frissítés történik.

---

# 9. Több `useState()` is lehet egy komponensben

```jsx
function Form() {
    const [name, setName] = useState('');
    const [email, setEmail] = useState('');
    const [age, setAge] = useState(0);

    // ...
}
```

Így a komponensnek három külön állapota van:

```text
Form
│
├── name
├── email
└── age
```

---

# 10. Fontos szabályok

A Hookoknak, így a `useState()`-nek is vannak fontos használati szabályai.

### Komponensben vagy saját Hookban használjuk

Például:

```jsx
function Counter() {
    const [count, setCount] = useState(0);
}
```

### Nem használjuk feltételesen

❌ Nem ajánlott:

```jsx
if (condition) {
    const [count, setCount] = useState(0);
}
```

A Hookokat a komponens **legfelső szintjén**, stabil sorrendben kell meghívni.

---

# `useState()` és lokális state

A `useState()` leggyakrabban **lokális állapot** kezelésére szolgál:

```text
Komponens
    │
    ▼
useState()
    │
    ▼
lokális state
```

Például egy menü:

```jsx
const [isOpen, setIsOpen] = useState(false);
```

vagy egy űrlap:

```jsx
const [name, setName] = useState('');
```

---

## Összefoglalás

A `useState()` alapmintája:

```jsx
const [state, setState] = useState(initialValue);
```

| Elem           | Jelentése                                 |
| -------------- | ----------------------------------------- |
| `useState()`   | State létrehozása                         |
| `initialValue` | Kezdeti érték                             |
| `state`        | Aktuális érték                            |
| `setState`     | Az állapot módosítására szolgáló függvény |

A teljes folyamat:

```text
useState(kezdetiÉrték)
        │
        ▼
   aktuális state
        │
        ▼
    setState()
        │
        ▼
state megváltozik
        │
        ▼
React újrarenderel
        │
        ▼
     friss UI
```

> **A `useState()` tehát az a React Hook, amellyel egy funkcionális komponensben állapotot hozhatunk létre és annak változását kezelhetjük.**
