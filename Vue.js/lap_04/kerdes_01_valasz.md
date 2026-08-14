# Mit értünk `állapot` (`state`) alatt?

A Reactben a **state (állapot)** egy komponenshez tartozó **változtatható adat**, amelynek megváltozása hatással lehet a komponens megjelenésére.

Egyszerűen:

> **A state a komponens aktuális állapota, amelyet a React nyomon követ, és változásakor újrarendereli a szükséges felületet.**

---

## 1. Egyszerű példa

Egy számláló állapota lehet például:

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

Itt:

```jsx
const [count, setCount] = useState(0);
```

két dolgot hoz létre:

- `count` → az aktuális állapotérték
- `setCount` → az állapot módosítására szolgáló függvény

A kezdeti érték:

```text
count = 0
```

---

# 2. Mi történik állapotváltozáskor?

Amikor a felhasználó megnyomja a gombot:

```jsx
setCount(count + 1);
```

akkor az állapot megváltozik:

```text
0
↓
1
↓
2
↓
3
```

A React érzékeli az állapot változását, és újrarendereli a komponenst.

```text
setCount()
   │
   ▼
state megváltozik
   │
   ▼
React újrarenderel
   │
   ▼
új UI
```

Ezért jelenik meg mindig az aktuális érték:

```jsx
<p>Érték: {count}</p>
```

---

# 3. Miért van szükség state-re?

Képzeljünk el egy gombot, amelyre kattintva meg kell változtatni a felületet.

Például:

```text
Kattintás előtt:

[ Megmutat ]

Kattintás után:

A titkos információ
[ Elrejt ]
```

Ehhez a komponensnek meg kell jegyeznie, hogy az információ jelenleg látható-e.

Erre használhatunk state-et:

```jsx
const [visible, setVisible] = useState(false);
```

Majd:

```jsx
function Message() {
    const [visible, setVisible] = useState(false);

    return (
        <div>
            <button onClick={() => setVisible(!visible)}>
                {visible ? 'Elrejt' : 'Megmutat'}
            </button>

            {visible && <p>Titkos információ</p>}
        </div>
    );
}
```

---

# 4. A state nem csak szám lehet

State-ként különböző JavaScript-értékeket használhatunk.

### Szöveg

```jsx
const [name, setName] = useState('');
```

### Szám

```jsx
const [count, setCount] = useState(0);
```

### Boolean

```jsx
const [visible, setVisible] = useState(false);
```

### Tömb

```jsx
const [books, setBooks] = useState([]);
```

### Objektum

```jsx
const [user, setUser] = useState({
    name: 'Péter',
    age: 30,
});
```

---

# 5. State és props közötti különbség

Ez az egyik legfontosabb React-fogalompár.

| Props                               | State                           |
| ----------------------------------- | ------------------------------- |
| A szülőtől érkezik                  | A komponens saját állapota      |
| A komponens bemeneti adata          | Belső, változtatható adat       |
| A gyermek közvetlenül nem módosítja | Setter segítségével módosítható |
| `props` vagy destructuring          | `useState()`                    |
| Szülő → gyermek adatátadás          | Komponens belső működése        |

Például:

```text
             Szülő
               │
               │ props
               ▼
          Gyermekkomponens
               │
               │
             state
```

---

# 6. State módosítása

A state-et **nem szabad közvetlenül módosítani**.

❌ Helytelen:

```jsx
count = count + 1;
```

Helyesen:

```jsx
setCount(count + 1);
```

Objektumnál például:

❌

```jsx
user.name = 'Anna';
```

Helyesen:

```jsx
setUser({
    ...user,
    name: 'Anna',
});
```

A Reactnek az állapot módosítását a state setterén keresztül kell jelezni.

---

# 7. A state és az újrarenderelés kapcsolata

Ez nagyon fontos:

```text
State
  │
  │ megváltozik
  ▼
React érzékeli
  │
  ▼
Komponens újrarenderelése
  │
  ▼
UI frissítése
```

Például:

```jsx
const [count, setCount] = useState(0);
```

majd:

```jsx
setCount(10);
```

A React újrarendereli a komponenst, és ahol:

```jsx
{
    count;
}
```

szerepel, ott már `10` lesz az aktuális érték.

---

# 8. A state megmarad az újrarenderelések között

Ez is fontos különbség egy egyszerű JavaScript-változóhoz képest.

```jsx
function Counter() {
    let count = 0;

    // ...
}
```

Egy ilyen változó nem alkalmas React state kezelésére.

Ezzel szemben:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    // ...
}
```

a React **megőrzi a state értékét az újrarenderelések között**.

---

# 9. State „feljebb helyezése”

Előfordulhat, hogy két gyermekkomponensnek ugyanazt az állapotot kell használnia.

Ilyenkor az állapotot gyakran a közös szülőkomponensbe helyezzük.

```text
        App
         │
      state
         │
    ┌────┴────┐
    ▼         ▼
Child A    Child B
```

Ezt **state liftingnek**, magyarul az állapot **feljebb helyezésének** nevezzük.

---

## Összefoglalás

A Reactben a **state**:

- egy komponenshez tartozó állapotadat,
- változhat az alkalmazás futása közben,
- a React megőrzi az értékét az újrarenderelések között,
- változását a state setterével jelezzük,
- változásakor a React újrarenderelheti a komponenst.

A legfontosabb React-minta:

```jsx
const [state, setState] = useState(kezdetiÉrték);
```

ahol:

```text
state     → aktuális érték
setState  → módosító függvény
```

> **A state tehát a React komponens dinamikus, belső állapota, amelynek változását a React követi, és amely alapján a felhasználói felület frissülhet.**
