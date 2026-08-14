# Mire használható a `useCallback()` Hook?

A React **`useCallback()` Hookja** arra használható, hogy egy **függvény referenciáját megőrizzük az újrarenderelések között**.

Egyszerűen:

> **A `useCallback()` segítségével a React megjegyzi a függvényt, és csak akkor hoz létre új függvényreferenciát, ha valamelyik megadott függőség megváltozik.**

Elsősorban **teljesítmény-optimalizálásra** használjuk.

---

## 1. Mi a probléma?

JavaScriptben minden rendereléskor új függvény jöhet létre.

```jsx
function App() {
    const handleClick = () => {
        console.log('Kattintás');
    };

    return <Button onClick={handleClick} />;
}
```

Ha az `App` újrarenderelődik, a:

```jsx
const handleClick = () => {
    console.log('Kattintás');
};
```

egy **új függvényreferenciát** eredményez.

Tehát leegyszerűsítve:

```text
1. render → handleClick → függvény A
2. render → handleClick → függvény B
3. render → handleClick → függvény C
```

Annak ellenére, hogy a függvény kódja ugyanaz.

---

# 2. A `useCallback()` megoldása

```jsx
const handleClick = useCallback(() => {
    console.log('Kattintás');
}, []);
```

A React megőrzi a függvény referenciáját.

```text
1. render → handleClick → függvény A
2. render → handleClick → függvény A
3. render → handleClick → függvény A
```

Amíg a `useCallback()` függőségei nem változnak.

---

# 3. Alapvető szintaxis

```jsx
const memoizedFunction = useCallback(() => {
    // függvény törzse
}, [dependencies]);
```

Például:

```jsx
const handleClick = useCallback(() => {
    console.log('Kattintás');
}, []);
```

A második paraméter a **dependency array**, vagyis a függőségek tömbje.

---

# 4. Függőségek használata

Tegyük fel, hogy a függvény használ egy state-et:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    const showCount = useCallback(() => {
        console.log(count);
    }, [count]);

    return <button onClick={showCount}>Érték</button>;
}
```

Itt:

```jsx
[count];
```

azt jelenti:

> Ha a `count` megváltozik, a `showCount` függvény új referenciát kap.

```text
count = 0
    ↓
showCount → A

count = 1
    ↓
showCount → B
```

Ha a `count` nem változik, a referencia megmarad.

---

# 5. Miért fontos a függvény referenciája?

A JavaScriptben két külön létrehozott, azonos tartalmú függvény sem tekinthető azonos referenciának:

```jsx
const a = () => console.log('Hello');
const b = () => console.log('Hello');

console.log(a === b);
```

Az eredmény:

```text
false
```

Ez Reactben akkor lehet fontos, ha egy függvényt **prop-ként adunk át egy gyermekkomponensnek**.

---

# 6. Kapcsolat a `React.memo()`-val

A `useCallback()` gyakran a `React.memo()` mellett hasznos.

Például:

```jsx
const Button = React.memo(function Button({ onClick }) {
    console.log('Button render');

    return <button onClick={onClick}>Kattints!</button>;
});
```

A szülő:

```jsx
function App() {
    const [count, setCount] = useState(0);

    const handleClick = useCallback(() => {
        console.log('Kattintás');
    }, []);

    return (
        <>
            <p>{count}</p>

            <button onClick={() => setCount(count + 1)}>Növelés</button>

            <Button onClick={handleClick} />
        </>
    );
}
```

Itt a `handleClick` referenciája nem változik minden rendereléskor.

Ez lehetővé teszi, hogy a `React.memo()` hatékonyabban elkerülje a `Button` felesleges újrarenderelését.

---

# 7. Mi történne `useCallback()` nélkül?

```jsx
function App() {
    const [count, setCount] = useState(0);

    const handleClick = () => {
        console.log('Kattintás');
    };

    return <Button onClick={handleClick} />;
}
```

Ha az `App` újrarenderelődik:

```text
App render
   ↓
új handleClick
   ↓
új függvényreferencia
   ↓
Button új propot kap
```

Ha a `Button` `React.memo()`-zott, ez azt eredményezheti, hogy a memoizálás ellenére újrarenderelődik.

---

# 8. `useCallback()` nem azt jelenti, hogy a függvény nem fut le újra

Ez egy fontos különbség.

A `useCallback()` **nem a függvény eredményét**, hanem magát a **függvény referenciáját** memoizálja.

```jsx
const handleClick = useCallback(() => {
    console.log('Hello');
}, []);
```

A `handleClick` meghívásakor:

```jsx
handleClick();
```

a függvény természetesen lefut.

Tehát:

```text
useCallback()
      │
      ▼
függvény referencia megőrzése
```

nem pedig:

```text
useCallback()
      │
      ▼
függvény eredményének megőrzése
```

Az utóbbihoz inkább a `useMemo()` kapcsolódik.

---

# 9. `useCallback()` és `useMemo()` különbsége

| `useCallback()`              | `useMemo()`                  |
| ---------------------------- | ---------------------------- |
| Függvényt memoizál           | Értéket memoizál             |
| Függvényreferenciát őriz meg | Kiszámított értéket őriz meg |
| `useCallback(fn, deps)`      | `useMemo(() => value, deps)` |

Például:

```jsx
const handleClick = useCallback(() => {
    console.log('Hello');
}, []);
```

vs.

```jsx
const result = useMemo(() => {
    return expensiveCalculation(data);
}, [data]);
```

Egyszerűen:

```text
useCallback → "Ezt a függvényt tartsd meg."
useMemo     → "Ezt a kiszámított értéket tartsd meg."
```

---

# 10. Mikor érdemes használni?

A `useCallback()` **nem szükséges minden függvényhez**.

Elsősorban akkor lehet hasznos, ha:

- egy függvényt `React.memo()`-zott gyermekkomponensnek adunk át,
- a függvény referenciájának stabilitása fontos,
- a függvény más Hook függőségeként szerepel,
- egy komplexebb komponensfában el akarjuk kerülni a szükségtelen rendereléseket.

Nem érdemes automatikusan minden függvényt `useCallback()`-ba tenni.

---

# 11. Egy összetettebb példa

```jsx
import { useCallback, useState } from 'react';

function App() {
    const [count, setCount] = useState(0);
    const [name, setName] = useState('');

    const handleClick = useCallback(() => {
        console.log('Gomb megnyomva');
    }, []);

    return (
        <div>
            <p>{count}</p>

            <button onClick={() => setCount(count + 1)}>Növelés</button>

            <input
                value={name}
                onChange={(event) => setName(event.target.value)}
            />

            <Button onClick={handleClick} />
        </div>
    );
}
```

Az `App` többféle state-változás miatt újrarenderelődhet:

```text
count változik
      │
      ▼
App render

name változik
      │
      ▼
App render
```

De:

```jsx
const handleClick = useCallback(() => {
    console.log('Gomb megnyomva');
}, []);
```

esetén a `handleClick` referenciája változatlan maradhat.

---

# 12. A dependency array szerepe

A függőségek határozzák meg, mikor kell új függvényreferenciát létrehozni.

```jsx
const handleClick = useCallback(() => {
    console.log(count);
}, [count]);
```

Itt a `count` változása új függvényreferenciát eredményez.

```text
count = 0
   ↓
függvény A

count = 1
   ↓
függvény B

count = 2
   ↓
függvény C
```

Ha viszont:

```jsx
const handleClick = useCallback(() => {
    console.log('Hello');
}, []);
```

akkor nincs függőség, ezért a referencia a komponens példányának életében stabil maradhat.

---

# Összefoglalás

A `useCallback()`:

```jsx
const functionName = useCallback(() => {
    // ...
}, [dependencies]);
```

egy **függvényreferenciát memoizáló React Hook**.

A legfontosabb kapcsolat:

```text
                 useCallback()
                      │
                      ▼
              stabil függvény-
                 referencia
                      │
                      ▼
                 propsként
                      │
                      ▼
            memoizált gyermek
                      │
                      ▼
       kevesebb szükségtelen render
```

> **A `useCallback()` fő célja nem a program működésének megváltoztatása, hanem a felesleges új függvényreferenciák létrehozásának elkerülése. Leggyakrabban `React.memo()`-zott gyermekkomponensek és más Hookok esetében lehet hasznos.**

---

# Gyakorló feladatok – megoldás nélkül

### 1. feladat – Egyszerű `useCallback()`

Készíts egy `Counter` komponenst, amely tartalmaz egy `count` state-et. Hozz létre egy `handleClick` függvényt `useCallback()` segítségével, amely kiírja a konzolra:

```text
A gomb megnyomva
```

---

### 2. feladat – Függőség használata

Készíts egy komponenst, amelyben van egy `count` state. Hozz létre `useCallback()` segítségével egy `showCount` függvényt, amely kiírja a konzolra az aktuális `count` értékét.

A `useCallback()` dependency array-jét is helyesen állítsd be.

---

### 3. feladat – `useCallback()` és props

Készíts egy `Button` gyermekkomponenst és egy `App` szülőkomponenst.

Az `App` adjon át egy `handleClick` függvényt a `Button` komponensnek propsként. A függvényt `useCallback()` segítségével hozd létre.

---

### 4. feladat – `useCallback()` és `React.memo()`

Készíts egy `Button` komponenst, amelyet `React.memo()` segítségével memoizálsz.

Az `App` komponensben legyen egy `count` state és egy `handleClick` függvény.

Vizsgáld meg, hogy a `useCallback()` használata hogyan befolyásolja a `Button` újrarenderelését.

---

### 5. feladat – Számláló

Készíts egy számlálót az alábbi funkciókkal:

- növelés,
- csökkentés,
- nullázás.

A három eseménykezelő függvényt `useCallback()` segítségével hozd létre.

---

### 6. feladat – Tömb kezelése

Hozz létre egy `items` state-et, amely kezdetben üres tömb.

Készíts `addItem` függvényt `useCallback()` segítségével, amely egy új elemet ad a tömbhöz.

A state frissítéséhez használd a **previous state** formát.

---

### 7. feladat – Objektum kezelése

Hozz létre egy `user` state-et az alábbi adatokkal:

```text
name
email
age
```

Készíts `updateName` függvényt `useCallback()` segítségével, amely megváltoztatja a felhasználó nevét.

Az objektum többi tulajdonságát őrizd meg.

---

### 8. feladat – `useCallback()` és keresés

Készíts egy könyvlistát tartalmazó komponenst.

Legyen egy `search` state, valamint egy `handleSearch` függvény.

A `handleSearch`:

- kapja meg a keresési szöveget,
- frissítse a `search` state-et,
- `useCallback()` segítségével legyen memoizálva.

---

### 9. feladat – `useCallback()` és dependency array

Készíts egy komponenst két state-tel:

```text
count
name
```

Készíts egy `handleClick` függvényt `useCallback()` segítségével, amely mindkét state értékét kiírja a konzolra.

Határozd meg helyesen a `useCallback()` dependency array-jét.

---

### 10. feladat – Összetett feladat

Készíts egy `App` komponenst, amelyben:

- van egy `count` state,
- van egy `name` state,
- van egy `items` tömb,
- van egy `CounterButton` gyermekkomponens,
- van egy `ItemList` gyermekkomponens,
- mindkét gyermek `React.memo()` segítségével legyen memoizálva,
- a szülőből a gyermekeknek átadott függvényeket `useCallback()` segítségével kezeld,
- a tömb módosításakor használd a previous state formát.

A cél annak bemutatása, hogy a **`useState()` + `useCallback()` + `React.memo()` + props** hogyan működik együtt egy React alkalmazásban.
