# Mi a `state` és a `renderelés` kapcsolata?

A Reactben a **state és a renderelés szorosan összefügg**: amikor egy komponens state-je megváltozik, a React **újrarendereli a komponenst**, hogy a felhasználói felület az új állapotnak megfelelő legyen.

Egyszerűen:

> **State változás → új render → frissített UI**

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

Kezdetben:

```text
count = 0
```

A React rendereli:

```html
<p>Érték: 0</p>
```

A felhasználó megnyomja a gombot:

```jsx
setCount(1);
```

A state megváltozik:

```text
count: 0 → 1
```

A React újrarendereli a komponenst, és az eredmény:

```html
<p>Érték: 1</p>
```

---

# 2. Mi történik a háttérben?

A folyamat leegyszerűsítve:

```text
Felhasználói esemény
        │
        ▼
   setState()
        │
        ▼
  State megváltozik
        │
        ▼
 React új renderelést
   kezdeményez
        │
        ▼
Komponens újra lefut
        │
        ▼
 Új JSX eredmény
        │
        ▼
 React összehasonlítja
 a korábbi eredménnyel
        │
        ▼
 Szükséges DOM-frissítések
        │
        ▼
     Friss UI
```

---

# 3. Mit jelent az, hogy „újrarenderelés”?

Fontos, hogy a **renderelés nem azt jelenti, hogy a teljes HTML-oldalt újra létrehozza a böngésző**.

A komponens függvénye újra lefut:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    return <p>{count}</p>;
}
```

Ha `count` megváltozik, a React újraértékeli a komponenst, és létrehozza az új renderelési eredményt.

Például:

```text
Régi render:
<p>0</p>

Új render:
<p>1</p>
```

A React ezután meghatározza, hogy **milyen tényleges DOM-változtatás szükséges**.

---

# 4. A state nem közvetlenül a DOM-ot módosítja

Ez egy fontos különbség.

Nem ezt írjuk:

```javascript
document.querySelector('p').textContent = '1';
```

hanem:

```jsx
setCount(1);
```

A React feladata ezután:

```text
State
  ↓
Render
  ↓
React kiszámítja a változást
  ↓
DOM frissítése
```

Ez a React **deklaratív működésének** egyik alapja.

Mi azt mondjuk meg, hogy az adott state mellett **mit szeretnénk látni**, a DOM tényleges módosítását pedig a React kezeli.

---

# 5. Nem minden state-változás eredményez látványos DOM-változást

Például:

```jsx
function Example() {
    const [count, setCount] = useState(0);

    return (
        <div>
            <p>Állapotváltozás</p>

            <button onClick={() => setCount(count + 1)}>Növelés</button>
        </div>
    );
}
```

A `count` változik, ezért új render történik, de a megjelenő:

```html
<p>Állapotváltozás</p>
```

nem változik.

Tehát:

> **Az újrarenderelés és a DOM tényleges módosítása nem ugyanaz.**

A React újrarenderelheti a komponenst, majd megállapíthatja, hogy bizonyos DOM-elemekhez nem kell hozzányúlnia.

---

# 6. State → UI kapcsolat

A React egyik alapgondolata:

```text
UI = f(state)
```

Vagyis a felhasználói felületet tekinthetjük a state alapján előállított eredménynek.

Például:

```jsx
function Message() {
    const [loggedIn, setLoggedIn] = useState(false);

    return (
        <div>
            {loggedIn ? <p>Bejelentkezve</p> : <p>Nincs bejelentkezve</p>}
        </div>
    );
}
```

Ha:

```text
loggedIn = false
```

akkor:

```text
Nincs bejelentkezve
```

jelenik meg.

Ha:

```text
loggedIn = true
```

akkor:

```text
Bejelentkezve
```

jelenik meg.

A state tehát meghatározza, hogy **milyen UI-t kell megjeleníteni**.

---

# 7. State és renderelés egy ábrán

```text
          STATE
            │
            │ változás
            ▼
       setState()
            │
            ▼
      Új renderelés
            │
            ▼
      Új JSX eredmény
            │
            ▼
     React összehasonlítás
            │
            ▼
       DOM frissítés
            │
            ▼
       Felhasználói UI
```

---

## 8. Fontos megkülönböztetés

Három fogalmat érdemes különválasztani:

| Fogalom            | Jelentés                                                        |
| ------------------ | --------------------------------------------------------------- |
| **State változás** | Az állapot új értéket kap                                       |
| **Render**         | A komponens újra lefut, és új JSX-eredmény keletkezik           |
| **DOM-frissítés**  | A React a tényleges DOM-ban elvégzi a szükséges változtatásokat |

Tehát nem teljesen pontos azt mondani, hogy:

> „A state változásakor a teljes DOM újraépül.”

Pontosabban:

> **A state változása új renderelést válthat ki, amelynek eredményét a React összeveti a korábbi render eredményével, majd csak a szükséges DOM-változtatásokat hajtja végre.**

Ez kapcsolódik a **virtuális DOM** és a **reconciliation** fogalmához is.
