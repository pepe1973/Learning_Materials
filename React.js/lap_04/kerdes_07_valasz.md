# Mit értünk `esemény` (`event`) alatt `React.js` esetén?

A **React esemény (event)** egy olyan felhasználói vagy böngésző által kiváltott esemény, amelyre a React komponensünk **reagálni tud**.

Például:

- a felhasználó rákattint egy gombra,
- beír valamit egy mezőbe,
- elküld egy űrlapot,
- megváltoztat egy kiválasztott értéket,
- ráviszi az egeret egy elemre.

Egyszerűen:

> **Az event azt jelzi a React alkalmazásnak, hogy valamilyen esemény történt, és lehetővé teszi, hogy erre egy függvény végrehajtásával reagáljunk.**

---

## 1. A `onClick` esemény

A leggyakoribb példa a kattintás:

```jsx
function App() {
    function handleClick() {
        console.log('A gombra kattintottak!');
    }

    return <button onClick={handleClick}>Kattints!</button>;
}
```

Itt:

```jsx
onClick = { handleClick };
```

azt jelenti:

> Ha a felhasználó rákattint a gombra, hajtsd végre a `handleClick` függvényt.

---

# 2. Gyakori React események

| Esemény        | Jelentése                |
| -------------- | ------------------------ |
| `onClick`      | kattintás                |
| `onChange`     | érték megváltozása       |
| `onSubmit`     | űrlap elküldése          |
| `onFocus`      | elem fókuszba kerül      |
| `onBlur`       | elem elveszíti a fókuszt |
| `onMouseEnter` | egér belép az elem fölé  |
| `onMouseLeave` | egér elhagyja az elemet  |
| `onKeyDown`    | billentyű lenyomása      |
| `onKeyUp`      | billentyű felengedése    |

---

# 3. Event objektum

Az eseménykezelő függvény automatikusan megkaphatja az **event objektumot**.

```jsx
function App() {
    function handleClick(event) {
        console.log(event);
    }

    return <button onClick={handleClick}>Kattints!</button>;
}
```

Az `event` információkat tartalmaz az eseményről.

Például:

```jsx
function handleClick(event) {
    console.log(event.type);
}
```

eredménye:

```text
click
```

---

# 4. `event.target`

Az `event.target` megmutatja, hogy **melyik DOM-elem váltotta ki az eseményt**.

```jsx
function handleClick(event) {
    console.log(event.target);
}
```

Ha például egy gombra kattintunk:

```jsx
<button onClick={handleClick}>Mentés</button>
```

akkor az `event.target` erre a gombra fog hivatkozni.

---

# 5. Esemény és state együtt

A React alkalmazásokban az események gyakran **state módosítását váltják ki**.

Például:

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    function handleClick() {
        setCount((prev) => prev + 1);
    }

    return (
        <>
            <p>{count}</p>

            <button onClick={handleClick}>Növelés</button>
        </>
    );
}
```

A folyamat:

```text
Felhasználó kattint
       │
       ▼
    onClick
       │
       ▼
 handleClick()
       │
       ▼
 setCount()
       │
       ▼
 state változik
       │
       ▼
 új render
       │
       ▼
 friss UI
```

Ez egy nagyon fontos React-minta.

---

# 6. `onChange` – input kezelése

Például egy szövegmező:

```jsx
function Form() {
    const [name, setName] = useState('');

    function handleChange(event) {
        setName(event.target.value);
    }

    return (
        <input
            value={name}
            onChange={handleChange}
        />
    );
}
```

Ha a felhasználó beírja:

```text
Péter
```

akkor az `onChange` esemény minden változáskor meghívódik.

Az értéket innen kapjuk:

```jsx
event.target.value;
```

---

# 7. `onSubmit` – űrlap kezelése

```jsx
function Form() {
    function handleSubmit(event) {
        event.preventDefault();

        console.log('Űrlap elküldve');
    }

    return (
        <form onSubmit={handleSubmit}>
            <input />
            <button type="submit">Küldés</button>
        </form>
    );
}
```

Itt:

```jsx
event.preventDefault();
```

megakadályozza a böngésző alapértelmezett űrlapkezelését.

---

# 8. Fontos: Reactben `onClick`, nem `onclick`

HTML-ben:

```html
<button onclick="handleClick()"></button>
```

Reactben:

```jsx
<button onClick={handleClick}>
```

Reactben az eseménynevek általában **camelCase** formában szerepelnek:

```jsx
onClick;
onChange;
onSubmit;
onMouseEnter;
onKeyDown;
```

---

# 9. Függvény átadása, nem meghívása

Ez helyes:

```jsx
<button onClick={handleClick}>
```

Ez viszont más jelentésű:

```jsx
<button onClick={handleClick()}>
```

Az első esetben a függvényt **átadjuk** az eseménykezelőnek.

A második esetben a függvényt **azonnal meghívjuk** a renderelés során.

Ha paramétert szeretnénk átadni, használhatunk arrow functiont:

```jsx
<button onClick={() => handleDelete(5)}>Törlés</button>
```

---

# 10. Eseménykezelő függvények

Az eseményre reagáló függvényt gyakran **event handlernek**, magyarul eseménykezelőnek nevezzük.

Például:

```jsx
function handleClick() {
    console.log('Kattintás');
}
```

A névadásban gyakori a `handle` előtag:

```text
handleClick
handleChange
handleSubmit
handleDelete
handleLogin
```

---

## Összefoglalás

Reactben az események lehetővé teszik, hogy az alkalmazás **reagáljon a felhasználó tevékenységére**.

A tipikus folyamat:

```text
        Felhasználó
             │
             ▼
         esemény
       (pl. click)
             │
             ▼
      eseménykezelő
       handleClick()
             │
             ▼
        state változás
             │
             ▼
       újrarenderelés
             │
             ▼
          új UI
```

A legfontosabb példa:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    function handleClick() {
        setCount((prev) => prev + 1);
    }

    return <button onClick={handleClick}>{count}</button>;
}
```

> **A React event tehát egy bekövetkező esemény, például kattintás vagy billentyűleütés, amelyhez eseménykezelő függvényt rendelhetünk. Az eseménykezelő gyakran state-változást indít el, ami pedig új rendereléshez vezet.**
