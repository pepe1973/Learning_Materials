# Mi a `hook` `React.js` esetén?

A **Hook** a Reactben egy speciális JavaScript függvény, amely lehetővé teszi, hogy a funkcionális komponensekben **React-funkciókat használjunk**.

Ilyen React-funkció például:

- state kezelése,
- mellékhatások kezelése,
- context használata,
- DOM-elemek elérése,
- saját logika újrafelhasználása.

A Hookok neve **`use` előtaggal kezdődik**.

Például:

```jsx
useState();
useEffect();
useContext();
useRef();
```

---

## 1. Miért volt szükség Hookokra?

A React korábbi változataiban a **state és bizonyos életciklus-funkciók elsősorban class komponensekhez** kapcsolódtak.

Például egy régebbi class komponens:

```jsx
class Counter extends React.Component {
    state = {
        count: 0,
    };

    render() {
        return <button>{this.state.count}</button>;
    }
}
```

A Hookok megjelenésével ugyanezt funkcionális komponenssel is meg tudjuk oldani:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Ez egyszerűbb és könnyebben újrafelhasználható megoldást tesz lehetővé.

---

# 2. A Hookok legfontosabb típusai

A React több beépített Hookot biztosít.

### `useState()`

Állapot kezelésére:

```jsx
const [count, setCount] = useState(0);
```

---

### `useEffect()`

Mellékhatások kezelésére:

```jsx
useEffect(() => {
    console.log('A komponens betöltődött.');
}, []);
```

Például:

- API-kérés,
- időzítő,
- eseményfigyelő,
- külső rendszerrel való kapcsolat.

---

### `useContext()`

Contextből történő adatok kiolvasására:

```jsx
const user = useContext(UserContext);
```

---

### `useRef()`

Érték megőrzésére renderelés nélkül, illetve DOM-elem elérésére:

```jsx
const inputRef = useRef(null);
```

---

### `useMemo()`

Egy számítás eredményének memoizálására:

```jsx
const result = useMemo(() => {
    return calculateSomething(data);
}, [data]);
```

---

### `useCallback()`

Függvények memoizálására:

```jsx
const handleClick = useCallback(() => {
    console.log('Kattintás');
}, []);
```

---

# 3. Saját Hookok

A React egyik nagyon fontos lehetősége, hogy **saját Hookot is létrehozhatunk**.

Például:

```jsx
function useCounter() {
    const [count, setCount] = useState(0);

    function increment() {
        setCount(count + 1);
    }

    return {
        count,
        increment,
    };
}
```

Ezt egy komponensben:

```jsx
function App() {
    const { count, increment } = useCounter();

    return <button onClick={increment}>{count}</button>;
}
```

A saját Hook segítségével a **komponensek között újra felhasználható logikát** tudunk megosztani.

---

# 4. Hook és komponens közötti különbség

A kettő nem ugyanaz.

### Komponens

A komponens elsősorban **UI-t állít elő**:

```jsx
function Welcome() {
    return <h1>Hello!</h1>;
}
```

### Hook

A Hook elsősorban **logikát biztosít**:

```jsx
const [count, setCount] = useState(0);
```

Egyszerűen:

```text
Komponens
   ↓
UI

Hook
   ↓
React-logika / állapot / mellékhatás
```

---

# 5. A Hookok használatának szabályai

A Hookokra néhány fontos szabály vonatkozik.

### 1. Hookot csak a komponens vagy másik Hook legfelső szintjén hívjunk

❌ Nem helyes:

```jsx
if (loggedIn) {
    const [user, setUser] = useState(null);
}
```

✅ Helyes:

```jsx
const [user, setUser] = useState(null);

if (loggedIn) {
    // ...
}
```

---

### 2. Ne hívjuk Hookot ciklusból

❌:

```jsx
for (let i = 0; i < 5; i++) {
    useState(0);
}
```

---

### 3. Ne hívjuk Hookot eseménykezelőből

❌:

```jsx
function handleClick() {
    useState(0);
}
```

---

### 4. Saját Hook neve `use`-zal kezdődjön

Például:

```jsx
useCounter();
useFetch();
useForm();
useAuth();
```

---

# 6. Miért fontosak a Hookok?

A Hookok lehetővé teszik, hogy a React alkalmazásban a **logikát könnyebben elkülönítsük és újra felhasználjuk**.

Például ugyanazt a számlálólogikát több komponens is használhatja:

```text
             useCounter()
                 │
        ┌────────┼────────┐
        ▼        ▼        ▼
     Counter1 Counter2 Counter3
```

Így nem kell ugyanazt a logikát minden komponensben újra megírni.

---

## Összefoglalva

> **A Hook egy speciális React-függvény, amely lehetővé teszi, hogy funkcionális komponensekben React-funkciókat, például state-et, mellékhatásokat, contextet vagy referenciákat használjunk.**

A legfontosabb Hookok, amelyeket érdemes először megtanulni:

```text
useState()
    ↓
állapotkezelés

useEffect()
    ↓
mellékhatások

useContext()
    ↓
Context használata

useRef()
    ↓
referenciák / DOM

useMemo()
    ↓
számítások memoizálása

useCallback()
    ↓
függvények memoizálása
```

A React tanulásában a **`useState()` és a `useEffect()`** megértése különösen fontos, mert ezekre számos későbbi React-minta épül.
