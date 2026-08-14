# Hogyan készíthetünk saját `Hookot`?

A Reactben **saját Hookot (Custom Hook)** akkor készítünk, amikor egy olyan **újrafelhasználható logikát** szeretnénk létrehozni, amelyet több komponensben is használhatunk.

> **A saját Hook egy `use` előtaggal kezdődő JavaScript függvény, amely React Hookokat használhat, és adatokat, állapotot vagy függvényeket adhat vissza a komponens számára.**

---

## 1. A legegyszerűbb saját Hook

Tegyük fel, hogy több komponensben is szükségünk van egy számlálóra.

Létrehozhatunk egy:

```jsx
useCounter();
```

Hookot:

```jsx
import { useState } from 'react';

function useCounter() {
    const [count, setCount] = useState(0);

    const increment = () => {
        setCount((prev) => prev + 1);
    };

    const decrement = () => {
        setCount((prev) => prev - 1);
    };

    return {
        count,
        increment,
        decrement,
    };
}
```

Használata:

```jsx
function Counter() {
    const { count, increment, decrement } = useCounter();

    return (
        <div>
            <p>Érték: {count}</p>

            <button onClick={decrement}>−</button>

            <button onClick={increment}>+</button>
        </div>
    );
}
```

A `Counter` komponensnek nem kell tudnia, hogyan működik a számláló belül. Csak használja a Hook által biztosított értékeket és függvényeket.

---

# 2. Mi történik a háttérben?

A saját Hook egy **JavaScript függvény**, amelybe a Reacthez kapcsolódó logikát szervezzük.

```text
Counter komponens
       │
       ▼
  useCounter()
       │
       ├── count
       ├── increment()
       └── decrement()
```

A komponens tehát egy magasabb szintű absztrakciót használ:

```jsx
const { count, increment, decrement } = useCounter();
```

ahelyett, hogy minden szükséges logikát közvetlenül a komponensben írnánk meg.

---

# 3. Miért kell `use` előtag?

A saját Hookok neve **`use` előtaggal kezdődik**.

Például:

```jsx
useCounter();
useForm();
useFetch();
useLocalStorage();
useWindowSize();
```

A definíció:

```jsx
function useCounter() {
    // ...
}
```

A `use` előtag azért is fontos, mert a React Hookokra vonatkozó szabályokat ellenőrző eszközök felismerik a Hookokat.

---

# 4. Saját Hook használhat más Hookokat

A Custom Hook egyik legfontosabb tulajdonsága, hogy más React Hookokat is használhat.

Például:

```jsx
function useCounter() {
    const [count, setCount] = useState(0);

    // ...
}
```

Használhatunk benne többek között:

```jsx
useState();
useEffect();
useMemo();
useCallback();
useRef();
```

Hookokat is.

Például:

```jsx
function useCounter() {
    const [count, setCount] = useState(0);

    useEffect(() => {
        console.log('Count:', count);
    }, [count]);

    return {
        count,
    };
}
```

---

# 5. Saját Hook `useEffect()`-tel

Készítsünk egy Hookot, amely figyeli a böngészőablak szélességét:

```jsx
import { useEffect, useState } from 'react';

function useWindowWidth() {
    const [width, setWidth] = useState(window.innerWidth);

    useEffect(() => {
        function handleResize() {
            setWidth(window.innerWidth);
        }

        window.addEventListener('resize', handleResize);

        return () => {
            window.removeEventListener('resize', handleResize);
        };
    }, []);

    return width;
}
```

Használata:

```jsx
function App() {
    const width = useWindowWidth();

    return <p>Ablak szélessége: {width}px</p>;
}
```

A komponensnek nem kell foglalkoznia az eseményfigyelő létrehozásával és eltávolításával.

Ezt a logikát a:

```jsx
useWindowWidth();
```

Hook tartalmazza.

---

# 6. Paramétereket is kaphat a saját Hook

A saját Hook ugyanúgy kaphat paramétereket, mint bármely JavaScript-függvény.

```jsx
function useCounter(initialValue = 0) {
    const [count, setCount] = useState(initialValue);

    const increment = () => {
        setCount((prev) => prev + 1);
    };

    const decrement = () => {
        setCount((prev) => prev - 1);
    };

    return {
        count,
        increment,
        decrement,
    };
}
```

Használata:

```jsx
function App() {
    const { count, increment, decrement } = useCounter(10);

    return (
        <div>
            <p>{count}</p>

            <button onClick={decrement}>−</button>

            <button onClick={increment}>+</button>
        </div>
    );
}
```

Ebben az esetben:

```text
useCounter(10)
      │
      ▼
kezdeti érték = 10
```

---

# 7. Egy Hookot több komponens is használhat

Például:

```jsx
function CounterA() {
    const { count, increment } = useCounter();

    return <button onClick={increment}>A: {count}</button>;
}
```

és:

```jsx
function CounterB() {
    const { count, increment } = useCounter();

    return <button onClick={increment}>B: {count}</button>;
}
```

Mindkét komponens használja ugyanazt a Hookot, de **nem ugyanazt a state-et**.

```text
CounterA
   │
   └── useCounter()
          └── saját count

CounterB
   │
   └── useCounter()
          └── saját count
```

Ha az `A` számlálót növeljük:

```text
CounterA → count = 1
CounterB → count = 0
```

Ez nagyon fontos:

> **A Custom Hook a logikát teszi újrafelhasználhatóvá, nem automatikusan a state-et osztja meg a komponensek között.**

---

# 8. Saját Hook és komponens közötti különbség

Egy React komponens általában **UI-t ad vissza**:

```jsx
function Button() {
    return <button>Kattintás</button>;
}
```

Egy Custom Hook viszont általában **adatot és logikát ad vissza**:

```jsx
function useCounter() {
    const [count, setCount] = useState(0);

    return {
        count,
        setCount,
    };
}
```

Egyszerűen:

```text
Komponens
    ↓
   UI

Custom Hook
    ↓
State + logika
```

---

# 9. Példa `useForm()` Hookra

Az űrlapkezelés sok komponensben hasonló lehet. Ezt kiemelhetjük saját Hookba:

```jsx
import { useState } from 'react';

function useForm(initialValues) {
    const [values, setValues] = useState(initialValues);

    function handleChange(event) {
        const { name, value } = event.target;

        setValues((prev) => ({
            ...prev,
            [name]: value,
        }));
    }

    return {
        values,
        handleChange,
    };
}
```

Használata:

```jsx
function LoginForm() {
    const { values, handleChange } = useForm({
        email: '',
        password: '',
    });

    return (
        <form>
            <input
                name="email"
                value={values.email}
                onChange={handleChange}
            />

            <input
                name="password"
                value={values.password}
                onChange={handleChange}
            />
        </form>
    );
}
```

A `LoginForm` így csak az űrlap megjelenítésével foglalkozik, a state kezelését pedig a `useForm()` végzi.

---

# 10. A saját Hook létrehozásának lépései

### 1. Keressük meg az ismétlődő logikát

Például:

```text
űrlapkezelés
API-adatok lekérése
ablakméret figyelése
számláló
localStorage kezelése
```

### 2. Emeljük ki egy `use...` nevű függvénybe

```jsx
function useForm() {
    // ...
}
```

### 3. Használjuk benne a szükséges Hookokat

```jsx
function useForm() {
    const [values, setValues] = useState({});

    // ...
}
```

### 4. Adjunk neki szükséges paramétereket

```jsx
function useForm(initialValues) {
    // ...
}
```

### 5. Adjuk vissza a szükséges adatokat és függvényeket

```jsx
return {
    values,
    handleChange,
};
```

### 6. Használjuk a komponensben

```jsx
const { values, handleChange } = useForm(initialValues);
```

---

# 11. A Hookok szabályai a saját Hookokra is érvényesek

Például nem hívhatunk Hookot feltételesen:

```jsx
// ❌ Helytelen
if (isLoggedIn) {
    useCounter();
}
```

Helyette:

```jsx
// ✓ Helyes
const counter = useCounter();

if (isLoggedIn) {
    // counter használata
}
```

A Hookokat **nem szabad feltételesen, ciklusban vagy tetszőleges beágyazott függvényben meghívni**.

A Hookok meghívásának sorrendje stabil kell, hogy maradjon.

---

# 12. Saját Hook fájlban

Nagyobb alkalmazásban a saját Hookokat általában külön fájlokba szervezzük.

Például:

```text
src/
├── components/
│   ├── Counter.jsx
│   └── LoginForm.jsx
│
├── hooks/
│   ├── useCounter.js
│   ├── useForm.js
│   └── useWindowWidth.js
│
└── App.jsx
```

A `useCounter.js` például:

```jsx
import { useState } from 'react';

export function useCounter(initialValue = 0) {
    const [count, setCount] = useState(initialValue);

    function increment() {
        setCount((prev) => prev + 1);
    }

    return {
        count,
        increment,
    };
}
```

Majd egy komponensben:

```jsx
import { useCounter } from './hooks/useCounter';

function App() {
    const { count, increment } = useCounter();

    return (
        <>
            <p>{count}</p>
            <button onClick={increment}>Növelés</button>
        </>
    );
}
```

---

# 13. Mikor érdemes saját Hookot készíteni?

Érdemes Custom Hookot készíteni, ha:

- ugyanaz a React-logika több komponensben ismétlődik,
- egy komponens túl sok logikát tartalmaz,
- az állapotkezelést szeretnénk elkülöníteni a megjelenítéstől,
- API-lekéréseket szeretnénk egységesen kezelni,
- űrlapkezelést szeretnénk újrafelhasználni,
- böngészőeseményeket szeretnénk kezelni,
- `localStorage` vagy más külső erőforrás kezelését szeretnénk absztrahálni.

---

## Összefoglalás

A Custom Hook tipikus felépítése:

```jsx
function useSomething(parameters) {
    const [state, setState] = useState(...);

    // saját logika

    return {
        state,
        // további adatok
        // függvények
    };
}
```

Használata:

```jsx
function MyComponent() {
    const {
        state,
        someFunction
    } = useSomething();

    return (
        // JSX
    );
}
```

A legfontosabb gondolat:

> **A Custom Hook segítségével az ismétlődő React-logikát újrafelhasználható egységbe szervezhetjük. Több komponens is használhatja ugyanazt a Hookot, miközben minden komponenspéldány saját állapottal rendelkezik.**

---

# Gyakorló feladatok – megoldás nélkül

## 1. feladat – `useCounter()` Hook

Készíts egy `useCounter()` saját Hookot, amely:

- `count` state-et tartalmaz,
- kezdeti értéke `0`,
- tartalmazzon `increment()` függvényt,
- tartalmazzon `decrement()` függvényt,
- adja vissza ezeket a komponens számára.

Készíts egy `Counter` komponenst, amely használja a Hookot.

---

## 2. feladat – Kezdeti érték átadása

Módosítsd az előző feladat `useCounter()` Hookját úgy, hogy paraméterként meg lehessen adni a kezdeti értéket.

Például:

```jsx
const counter = useCounter(10);
```

A számláló kezdeti értéke ebben az esetben `10` legyen.

---

## 3. feladat – `useToggle()` Hook

Készíts egy `useToggle()` saját Hookot, amely egy boolean state-et kezel.

Legyen:

- kezdeti értéke `false`,
- `toggle()` függvénye,
- `value` értéke.

Készíts egy komponenst, amely egy gomb megnyomására megjelenít vagy elrejt egy szöveget.

---

## 4. feladat – `useForm()` Hook

Készíts egy `useForm()` Hookot, amely egy űrlap mezőinek értékét kezeli.

Az űrlap tartalmazzon:

- `name`,
- `email`,
- `password`

mezőket.

A Hook kezelje az `onChange` eseményeket, és adja vissza az aktuális értékeket.

---

## 5. feladat – `useWindowWidth()` Hook

Készíts egy `useWindowWidth()` Hookot, amely:

- eltárolja a böngészőablak szélességét,
- `resize` eseményre frissíti az értéket,
- az eseményfigyelőt a komponens eltávolításakor megszünteti.

Készíts egy komponenst, amely megjeleníti az aktuális szélességet.

---

## 6. feladat – `useDocumentTitle()` Hook

Készíts egy `useDocumentTitle(title)` Hookot, amely a böngésző lapjának címét módosítja.

Például:

```jsx
useDocumentTitle('Könyvek');
```

hatására a böngésző fülének címe legyen:

```text
Könyvek
```

Használd hozzá a megfelelő React Hookot.

---

## 7. feladat – `useLocalStorage()` Hook

Készíts egy `useLocalStorage()` saját Hookot, amely egy state értékét a böngésző `localStorage` tárhelyében is megőrzi.

A Hook:

- kapja meg a kulcsot,
- kapja meg a kezdeti értéket,
- olvassa ki a korábban tárolt értéket,
- módosításkor frissítse a `localStorage` értékét.

---

## 8. feladat – `useFetch()` Hook

Készíts egy `useFetch(url)` Hookot, amely egy API-címről adatot kér le.

A Hook kezelje legalább az alábbi state-eket:

```text
data
loading
error
```

A Hook adja vissza mindhárom értéket a komponenst használó komponensnek.

---

## 9. feladat – `useCounter()` és `useCallback()`

Készíts egy `useCounter()` Hookot, amely:

- `count` state-et kezel,
- `increment()` függvényt tartalmaz,
- `decrement()` függvényt tartalmaz,
- a két függvényt `useCallback()` segítségével memoizálja.

Figyelj arra, hogy a state frissítésekor a **previous state** formát használd.

---

## 10. feladat – Összetett Custom Hook

Készíts egy `useShoppingCart()` Hookot egy egyszerű webáruház számára.

A Hook kezelje:

- a kosárban található termékeket,
- termék hozzáadását,
- termék eltávolítását,
- mennyiség növelését,
- mennyiség csökkentését,
- a kosárban található termékek számát,
- a kosár teljes értékét.

A módosító függvényeknél használj **previous state** formát, a szükséges függvényeket pedig `useCallback()` segítségével memoizáld.

A Hookot egy külön `ShoppingCart` komponensből használd.
