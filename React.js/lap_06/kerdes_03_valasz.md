# Mit értünk `mellékhatás` (`side effect`) alatt?

A **mellékhatás (side effect)** olyan művelet, amely a komponens **renderelésén kívül** valamilyen hatást gyakorol a komponens környezetére, vagy egy külső rendszerrel kommunikál.

Egyszerűen:

> **Mellékhatásról akkor beszélünk, amikor a komponens nem csak kiszámítja és visszaadja a megjelenítendő UI-t, hanem valamilyen külső dolgot is megváltoztat, lekérdez vagy elindít.**

---

## 1. Egyszerű példa

Egy ilyen komponens:

```jsx
function App() {
    return <h1>Hello React!</h1>;
}
```

csak kiszámítja és visszaadja a megjelenítendő UI-t.

Ezzel szemben:

```jsx
function App() {
    document.title = 'Hello React!';

    return <h1>Hello React!</h1>;
}
```

már módosítja a böngészőablak címét.

A:

```jsx
document.title = 'Hello React!';
```

**mellékhatás**.

---

# 2. Miért nevezzük mellékhatásnak?

A komponens alapvető feladata:

```text
adatok
  ↓
komponens
  ↓
UI
```

Például:

```jsx
function Greeting({ name }) {
    return <h1>Hello {name}!</h1>;
}
```

Itt a komponens lényegében meghatározza:

```text
name → JSX
```

Mellékhatás esetén viszont:

```text
adatok
   ↓
komponens
   ├──→ UI
   │
   └──→ külső rendszer
```

Például:

```text
komponens
   │
   ├──→ DOM módosítása
   ├──→ API-kérés
   ├──→ időzítő
   ├──→ eseményfigyelő
   └──→ böngésző API
```

---

# 3. Tipikus mellékhatások Reactben

### API-kérés

```jsx
fetch('/api/books');
```

A komponens kapcsolatba lép egy külső rendszerrel.

---

### Időzítő

```jsx
setInterval(() => {
    console.log('Tick');
}, 1000);
```

A komponens létrehoz egy időzítőt.

---

### Eseményfigyelő

```jsx
window.addEventListener('resize', handleResize);
```

A komponens feliratkozik egy böngészőeseményre.

---

### Dokumentum címének módosítása

```jsx
document.title = 'Könyvek';
```

A komponens módosítja a böngésző környezetét.

---

### Külső szolgáltatás használata

Például:

```jsx
localStorage.setItem('name', 'Péter');
```

A komponens adatot ír a böngésző `localStorage`-ába.

---

# 4. A `useEffect()` kapcsolata a mellékhatásokkal

Reactben a mellékhatások kezelésére gyakran a **`useEffect()` Hookot** használjuk.

Például:

```jsx
import { useEffect } from 'react';

function App() {
    useEffect(() => {
        document.title = 'Könyvek';
    }, []);

    return <h1>Könyvek</h1>;
}
```

A folyamat:

```text
Komponens renderelése
        ↓
UI létrehozása
        ↓
DOM frissítése
        ↓
useEffect()
        ↓
mellékhatás
```

---

# 5. API-kérés `useEffect()` segítségével

```jsx
useEffect(() => {
    fetch('/api/books')
        .then((response) => response.json())
        .then((data) => {
            console.log(data);
        });
}, []);
```

Itt a `fetch()` a mellékhatás.

A `useEffect()` feladata pedig az, hogy a mellékhatás végrehajtását a komponens életciklusához kapcsolja.

---

# 6. Cleanup – a mellékhatás megszüntetése

Egy mellékhatás gyakran erőforrást is létrehoz.

Például:

```jsx
useEffect(() => {
    const timer = setInterval(() => {
        console.log('Tick');
    }, 1000);

    return () => {
        clearInterval(timer);
    };
}, []);
```

Itt:

```jsx
setInterval(...)
```

létrehoz egy időzítőt.

A cleanup:

```jsx
clearInterval(timer);
```

pedig megszünteti.

Ez azért fontos, hogy a komponens eltávolítása után ne maradjon feleslegesen futó időzítő.

---

# 7. Mi NEM feltétlenül mellékhatás?

Egy egyszerű számítás önmagában nem mellékhatás:

```jsx
const total = price * quantity;
```

Ugyanígy:

```jsx
const fullName = firstName + ' ' + lastName;
```

Ezek csak értékeket számítanak ki.

Ez:

```jsx
const books = items.filter((item) => item.available);
```

szintén nem feltétlenül mellékhatás.

A lényeg:

> **Nem minden művelet mellékhatás. A mellékhatás valamilyen külső állapotot, rendszert vagy erőforrást érint.**

---

# 8. Mellékhatás és state

Fontos különbség:

```jsx
const [count, setCount] = useState(0);
```

A state létrehozása önmagában nem olyan mellékhatás, amit nekünk `useEffect()`-be kellene helyezni.

Például ez helyes:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Nem kell:

```jsx
useEffect(() => {
    // state létrehozása
}, []);
```

---

# 9. A legfontosabb példák egy helyen

| Művelet                     | Mellékhatás? |
| --------------------------- | ------------ |
| `price * quantity`          | ❌           |
| `array.map(...)`            | ❌           |
| `array.filter(...)`         | ❌           |
| JSX visszaadása             | ❌           |
| `fetch()`                   | ✅           |
| `setInterval()`             | ✅           |
| `window.addEventListener()` | ✅           |
| `document.title = ...`      | ✅           |
| `localStorage.setItem()`    | ✅           |
| külső API használata        | ✅           |

---

## Összefoglalás

A **mellékhatás (side effect)** tehát olyan művelet, amely a komponens egyszerű UI-előállításán túl **kapcsolatba lép a komponensen kívüli világgal vagy megváltoztatja azt**.

Reactben tipikus mellékhatások:

```text
API-kérés
   ↓
időzítő
   ↓
eseményfigyelő
   ↓
DOM/böngésző API
   ↓
localStorage
   ↓
külső rendszer
```

Ezek kezelésére gyakran:

```jsx
useEffect(() => {
    // mellékhatás
}, []);
```

formát használunk.

**Röviden:** a renderelés azt mondja meg, **mit szeretnénk látni**, a mellékhatás pedig valamilyen **külső műveletet hajt végre a komponens működéséhez kapcsolódóan**.
