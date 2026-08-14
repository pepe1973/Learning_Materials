# Mit értünk `eseményobjektum` (`event object`) alatt `React.js` esetén?

A **eseményobjektum (event object)** egy JavaScript/React objektum, amely **információkat tartalmaz a bekövetkezett eseményről**.

Például egy kattintásnál az eseményobjektumból megtudhatjuk, hogy:

- milyen esemény történt,
- melyik elem váltotta ki,
- milyen billentyűt nyomtak meg,
- milyen érték van egy inputban,
- milyen egérpozícióról van szó,
- stb.

Egyszerűen:

> **Az event objektum az eseményhez kapcsolódó információkat tartalmazó objektum, amelyet a React az eseménykezelő függvénynek átad.**

---

## 1. Egyszerű példa

```jsx
function App() {
    function handleClick(event) {
        console.log(event);
    }

    return <button onClick={handleClick}>Kattints!</button>;
}
```

Amikor a felhasználó rákattint a gombra, a React meghívja:

```text
handleClick(event)
```

Az `event` változó tartalmazza az esemény adatait.

---

# 2. Az esemény típusa

Az egyik hasznos tulajdonság:

```jsx
function handleClick(event) {
    console.log(event.type);
}
```

Kattintás esetén:

```text
click
```

Például `onChange` esetén:

```text
change
```

---

# 3. `event.target`

Az egyik leggyakrabban használt tulajdonság a:

```jsx
event.target;
```

Ez arra az elemre hivatkozik, **amely kiváltotta az eseményt**.

Például:

```jsx
function handleClick(event) {
    console.log(event.target);
}

<button onClick={handleClick}>Mentés</button>;
```

A `target` ebben az esetben a `<button>` elem.

---

# 4. `event.target.value`

Ez különösen fontos űrlapoknál.

```jsx
function handleChange(event) {
    console.log(event.target.value);
}

<input onChange={handleChange} />;
```

Ha a felhasználó ezt írja be:

```text
Péter
```

akkor:

```jsx
event.target.value;
```

értéke:

```text
Péter
```

Ezért a Reactben az inputok kezelésénél gyakran látjuk:

```jsx
setName(event.target.value);
```

---

# 5. Példa state-tel

```jsx
import { useState } from 'react';

function Form() {
    const [name, setName] = useState('');

    function handleChange(event) {
        setName(event.target.value);
    }

    return (
        <div>
            <input
                value={name}
                onChange={handleChange}
            />

            <p>Név: {name}</p>
        </div>
    );
}
```

A folyamat:

```text
Felhasználó gépel
       │
       ▼
   onChange
       │
       ▼
handleChange(event)
       │
       ▼
event.target.value
       │
       ▼
   setName(...)
       │
       ▼
   state változik
       │
       ▼
 új renderelés
```

---

# 6. `event.currentTarget`

Van egy másik fontos tulajdonság:

```jsx
event.currentTarget;
```

A különbség:

- `event.target` → amelyik elem **kiváltotta** az eseményt
- `event.currentTarget` → amelyik elemhez az eseménykezelőt **hozzárendeltük**

Például:

```jsx
function handleClick(event) {
    console.log(event.target);
    console.log(event.currentTarget);
}

<button onClick={handleClick}>
    <span>Mentés</span>
</button>;
```

Ha közvetlenül a `span` elemre kattintunk:

```text
target
   ↓
<span>

currentTarget
   ↓
<button>
```

Ez egy fontos különbség eseménykezelésnél.

---

# 7. Billentyűzet esemény

Az event objektum billentyűzet-információkat is tartalmazhat.

```jsx
function handleKeyDown(event) {
    console.log(event.key);
}

<input onKeyDown={handleKeyDown} />;
```

Ha megnyomjuk az `Enter` billentyűt:

```text
event.key → "Enter"
```

Másik példa:

```jsx
function handleKeyDown(event) {
    if (event.key === 'Escape') {
        console.log('Escape megnyomva');
    }
}
```

---

# 8. `preventDefault()`

Az event objektumon keresztül az esemény **alapértelmezett böngészőviselkedését is megakadályozhatjuk**.

Például űrlapnál:

```jsx
function handleSubmit(event) {
    event.preventDefault();

    console.log('Űrlap feldolgozása');
}
```

Az:

```jsx
event.preventDefault();
```

megakadályozza az esemény alapértelmezett viselkedését.

---

# 9. `stopPropagation()`

Az eseményobjektum segítségével az esemény **továbbterjedését** is megakadályozhatjuk:

```jsx
event.stopPropagation();
```

Például egymásba ágyazott elemek esetén:

```jsx
<div onClick={handleParent}>
    <button onClick={handleButton}>Kattints</button>
</div>
```

A gombra kattintás normál esetben a szülő `div` eseménykezelőjét is elérheti.

A `stopPropagation()` ezt megakadályozhatja.

---

# 10. React SyntheticEvent

Reactben az eseménykezelők által kapott objektumot hagyományosan **SyntheticEventnek** nevezzük.

Például:

```jsx
function handleClick(event) {
    console.log(event);
}
```

Az `event` egy React által kezelt eseményobjektum.

A célja, hogy a React eseménykezelése **egységes módon működjön a különböző böngészőkben**.

A modern Reactben azonban nem szükséges a `SyntheticEvent` részleteit külön megtanulni ahhoz, hogy a hétköznapi eseménykezelést használjuk.

---

# 11. A legfontosabb tulajdonságok

Kezdőként ezeket érdemes megjegyezni:

| Tulajdonság/metódus       | Feladata                                   |
| ------------------------- | ------------------------------------------ |
| `event.type`              | Az esemény típusa                          |
| `event.target`            | Az eseményt kiváltó elem                   |
| `event.currentTarget`     | Az eseménykezelőhöz tartozó elem           |
| `event.target.value`      | Input aktuális értéke                      |
| `event.key`               | Lenyomott billentyű                        |
| `event.preventDefault()`  | Alapértelmezett viselkedés megakadályozása |
| `event.stopPropagation()` | Esemény továbbterjedésének megakadályozása |

---

## Összefoglaló példa

```jsx
function App() {
    function handleChange(event) {
        console.log('Típus:', event.type);
        console.log('Elem:', event.target);
        console.log('Érték:', event.target.value);
    }

    return <input onChange={handleChange} />;
}
```

A folyamat:

```text
            Felhasználó gépel
                    │
                    ▼
               onChange
                    │
                    ▼
          handleChange(event)
                    │
          ┌─────────┼─────────┐
          ▼         ▼         ▼
      event.type  target   target.value
          │         │         │
       "change"   input     "Péter"
```

> **Az eseményobjektum tehát az eseményhez tartozó információk gyűjteménye, amelyet a React az eseménykezelő függvénynek átad.** A gyakorlatban különösen az `event.target`, `event.target.value`, `event.key`, `preventDefault()` és `stopPropagation()` használata fontos.
