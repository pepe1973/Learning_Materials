# Mit értünk `React-funkció` alatt?

A **React-funkció** alatt általában olyan **beépített vagy általunk létrehozott JavaScript-függvényt** értünk, amely a React valamelyik lehetőségét használja vagy a React működéséhez kapcsolódik.

Fontos azonban: a **„React-funkció” nem egy szigorúan definiált hivatalos React-kategória**. Pontosabb különbséget tenni a React **API-i, Hookjai, komponensei és segédfüggvényei** között.

---

## 1. React Hookok

A legismertebb React-funkciók a **Hookok**.

Például:

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Itt a:

```jsx
useState(0);
```

egy React által biztosított Hook.

A `useState()` segítségével a komponens **állapotot** tud kezelni.

További gyakori Hookok:

```jsx
useEffect();
useContext();
useRef();
useMemo();
useCallback();
```

---

# 2. `useEffect()`

A `useEffect()` segítségével mellékhatásokat kezelhetünk.

```jsx
useEffect(() => {
    document.title = 'React alkalmazás';
}, []);
```

Például használható:

- API-kéréshez,
- időzítőhöz,
- eseményfigyelőhöz,
- külső rendszerrel való kommunikációhoz.

---

# 3. `useContext()`

A `useContext()` segítségével egy Context értékét tudjuk elérni.

```jsx
const user = useContext(UserContext);
```

Például egy alkalmazásban a bejelentkezett felhasználó adatai több komponens számára is elérhetővé tehetők.

---

# 4. `useRef()`

A `useRef()` segítségével például egy DOM-elemet érhetünk el.

```jsx
const inputRef = useRef(null);
```

Majd:

```jsx
<input ref={inputRef} />
```

Egy gomb megnyomásakor:

```jsx
inputRef.current.focus();
```

Így közvetlenül az input mezőre helyezhetjük a fókuszt.

---

# 5. React komponens mint függvény

A funkcionális React-komponens szintén JavaScript-függvény.

```jsx
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

A függvény:

```jsx
Welcome();
```

egy JSX-elemet ad vissza.

Reactben azonban a komponenst általában így használjuk:

```jsx
<Welcome />
```

A React gondoskodik a komponens meghívásáról és a visszaadott JSX feldolgozásáról.

---

# 6. Saját függvények a komponensen belül

Egy React komponens természetesen tartalmazhat hagyományos JavaScript-függvényeket is.

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    function increase() {
        setCount(count + 1);
    }

    return <button onClick={increase}>{count}</button>;
}
```

Itt az:

```jsx
increase();
```

**nem React-funkció**, hanem egy általunk létrehozott JavaScript-függvény.

Viszont React-eseménykezelőként használjuk:

```jsx
onClick = { increase };
```

---

# 7. React által biztosított egyéb API-k

A React nemcsak Hookokat biztosít.

Például a React elem létrehozásához használható:

```jsx
React.createElement();
```

Például:

```jsx
const element = React.createElement('h1', null, 'Hello React!');
```

JSX esetén ezt általában nem kell közvetlenül használnunk:

```jsx
const element = <h1>Hello React!</h1>;
```

A JSX feldolgozása során a megfelelő React-mechanizmusok kerülnek alkalmazásra.

---

# 8. React DOM-funkciók

A React mellett a `react-dom` csomag is biztosít API-kat.

Például egy alkalmazás indításakor:

```jsx
import { createRoot } from 'react-dom/client';

const root = createRoot(document.getElementById('root'));

root.render(<App />);
```

Itt:

```jsx
createRoot();
```

a React DOM API egyik fontos függvénye.

A:

```jsx
root.render();
```

pedig arra szolgál, hogy a React-komponenst a DOM-ba rendereljük.

---

# 9. Saját Hook is React-funkció?

Igen, bizonyos értelemben.

Például:

```jsx
function useCounter() {
    const [count, setCount] = useState(0);

    function increase() {
        setCount(count + 1);
    }

    return {
        count,
        increase,
    };
}
```

Ez egy **saját Hook**.

Használata:

```jsx
function App() {
    const { count, increase } = useCounter();

    return <button onClick={increase}>{count}</button>;
}
```

A `useCounter()` azért Hook, mert a nevében szerepel a `use`, és React Hookot (`useState`) használ.

---

# 10. Összefoglaló

A „React-funkció” kifejezést érdemes több részre bontani:

| Példa             | Mi?               | Feladata                                |
| ----------------- | ----------------- | --------------------------------------- |
| `useState()`      | React Hook        | State kezelése                          |
| `useEffect()`     | React Hook        | Mellékhatások kezelése                  |
| `useContext()`    | React Hook        | Context használata                      |
| `useRef()`        | React Hook        | Referencia kezelése                     |
| `createElement()` | React API         | React elem létrehozása                  |
| `createRoot()`    | React DOM API     | React alkalmazás gyökerének létrehozása |
| `root.render()`   | React DOM API     | Komponens renderelése                   |
| `useCounter()`    | Saját Hook        | Újrafelhasználható logika               |
| `increase()`      | Saját JS-függvény | Tetszőleges alkalmazáslogika            |

### A legfontosabb különbség

```text
JavaScript-függvény
        │
        ├── React Hook
        │      ├── useState()
        │      ├── useEffect()
        │      └── useRef()
        │
        ├── React API-függvény
        │      └── createElement()
        │
        ├── React DOM API
        │      └── createRoot()
        │
        └── saját függvény
               └── increase()
```

Tehát amikor azt mondjuk, hogy **„React-funkció”**, akkor általában a React által biztosított olyan függvényekre gondolunk, amelyekkel a React valamely képességét használjuk. A **Hookok ezeknek egy különösen fontos csoportját alkotják**.
