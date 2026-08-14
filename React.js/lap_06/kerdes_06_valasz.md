# Mire használható a `useRef()` Hook?

A **`useRef()`** egy React Hook, amely segítségével egy olyan értéket tudunk tárolni, amely **megmarad a renderelések között, de az érték megváltoztatása önmagában nem okoz újrarenderelést**.

A `useRef()` két leggyakoribb felhasználási területe:

1. **DOM-elemek közvetlen elérése**
2. **olyan értékek tárolása, amelyek változhatnak, de változásuk miatt nem szeretnénk újrarenderelést**

---

# 1. A `useRef()` alapvető használata

Először importáljuk:

```jsx
import { useRef } from 'react';
```

Majd:

```jsx
const ref = useRef(érték);
```

Például:

```jsx
const countRef = useRef(0);
```

A `useRef()` által visszaadott objektum ilyen:

```jsx
{
    current: 0;
}
```

Az értéket a `.current` tulajdonságban tárolja:

```jsx
countRef.current = 10;
```

Az érték kiolvasása:

```jsx
console.log(countRef.current);
```

---

# 2. `useRef()` és `useState()` közötti különbség

Ez az egyik legfontosabb dolog.

### `useState()`

```jsx
const [count, setCount] = useState(0);
```

Ha módosítjuk:

```jsx
setCount(10);
```

akkor a komponens **újrarenderelődik**.

### `useRef()`

```jsx
const countRef = useRef(0);
```

Ha módosítjuk:

```jsx
countRef.current = 10;
```

akkor **nem történik újrarenderelés**.

Tehát:

```text
useState
   ↓
érték változik
   ↓
új render
```

míg:

```text
useRef
   ↓
.current változik
   ↓
nincs új render
```

---

# 3. DOM-elem elérése

A `useRef()` egyik legfontosabb felhasználása a DOM-elemek elérése.

Például:

```jsx
function App() {
    const inputRef = useRef(null);

    return <input ref={inputRef} />;
}
```

A React az `inputRef.current` értékébe helyezi az `<input>` DOM-elem referenciáját.

Ezután például fókuszt helyezhetünk rá:

```jsx
inputRef.current.focus();
```

---

# 4. Teljes példa – input fókuszálása

```jsx
import { useRef } from 'react';

function App() {
    const inputRef = useRef(null);

    function handleClick() {
        inputRef.current.focus();
    }

    return (
        <>
            <input ref={inputRef} />

            <button onClick={handleClick}>Fókusz</button>
        </>
    );
}
```

A folyamat:

```text
useRef()
   ↓
inputRef
   ↓
<input ref={inputRef}>
   ↓
inputRef.current
   ↓
DOM input elem
```

A gomb megnyomásakor:

```jsx
inputRef.current.focus();
```

a kurzor az input mezőbe kerül.

---

# 5. Mi kerül a `.current` értékébe?

Kezdetben:

```jsx
const inputRef = useRef(null);
```

ezért:

```text
inputRef.current
       ↓
      null
```

Miután a React hozzárendelte a referenciát:

```text
inputRef.current
       ↓
<input> DOM elem
```

Ezért tudjuk meghívni:

```jsx
inputRef.current.focus();
```

---

# 6. `useRef()` érték tárolására

Nem csak DOM-elemekhez használható.

Például:

```jsx
const valueRef = useRef(0);
```

Majd:

```jsx
valueRef.current++;
```

vagy:

```jsx
valueRef.current = 100;
```

Az érték a renderelések között megmarad.

---

# 7. Mi történik újrarendereléskor?

Tegyük fel:

```jsx
const numberRef = useRef(0);
```

majd:

```jsx
numberRef.current = 10;
```

Ezután a komponens újrarenderelődik valamilyen más okból.

A `numberRef.current` továbbra is:

```text
10
```

marad.

Ez fontos különbség például egy egyszerű lokális változóhoz képest.

---

# 8. `useRef()` és lokális változó

Nézzük ezt:

```jsx
function App() {
    let value = 0;

    function handleClick() {
        value++;
        console.log(value);
    }

    // ...
}
```

Egy új rendereléskor a komponensfüggvény újra lefut, ezért a:

```jsx
let value = 0;
```

újra létrejön.

Ezzel szemben:

```jsx
const valueRef = useRef(0);
```

esetén a React ugyanazt a ref objektumot tartja meg a renderelések között.

```text
lokális változó
     ↓
render
     ↓
újra létrejön

useRef()
     ↓
render
     ↓
érték megmarad
```

---

# 9. Korábbi érték megőrzése

A `useRef()` segítségével például megőrizhetjük egy state előző értékét.

```jsx
function App() {
    const [count, setCount] = useState(0);
    const previousCount = useRef();

    useEffect(() => {
        previousCount.current = count;
    }, [count]);

    return (
        <div>
            <p>Aktuális: {count}</p>
            <p>Előző: {previousCount.current}</p>

            <button onClick={() => setCount(count + 1)}>Növelés</button>
        </div>
    );
}
```

Itt a:

```jsx
previousCount.current;
```

megőrizheti az előző `count` értéket.

---

# 10. Időzítő azonosítójának tárolása

A `useRef()` hasznos lehet egy időzítő azonosítójának megőrzésére is:

```jsx
function Timer() {
    const timerRef = useRef(null);

    function startTimer() {
        timerRef.current = setInterval(() => {
            console.log('Tick');
        }, 1000);
    }

    function stopTimer() {
        clearInterval(timerRef.current);
    }

    return (
        <>
            <button onClick={startTimer}>Indítás</button>

            <button onClick={stopTimer}>Leállítás</button>
        </>
    );
}
```

A `timerRef.current` tartalmazza az időzítő azonosítóját.

Mivel ennek megváltozása nem befolyásolja a UI-t, a `useRef()` megfelelő választás.

---

# 11. `useRef()` és `useEffect()` együtt

A két Hookot gyakran együtt használjuk.

Például egy input automatikus fókuszálása:

```jsx
function App() {
    const inputRef = useRef(null);

    useEffect(() => {
        inputRef.current.focus();
    }, []);

    return <input ref={inputRef} />;
}
```

A folyamat:

```text
komponens renderelése
        ↓
<input> létrejön
        ↓
inputRef.current
        ↓
useEffect()
        ↓
focus()
```

---

# 12. `useRef()` nem csak DOM-hoz használható

Fontos, hogy ne úgy tanuljuk meg, hogy:

> „A `useRef()` DOM-elemek elérésére való.”

Ez csak az egyik felhasználása.

A pontosabb megfogalmazás:

> **A `useRef()` egy renderelések között megmaradó, módosítható értéket biztosít, amelynek módosítása nem indít új renderelést.**

A DOM-kezelés ennek egy gyakori alkalmazása.

---

# 13. Mikor használjunk `useState()`-et és mikor `useRef()`-et?

Hasznos szabály:

### `useState()`

Ha az érték változása **a felületet is meg kell, hogy változtassa**.

```jsx
const [count, setCount] = useState(0);
```

Például:

```text
count = 5
    ↓
UI-ban is 5 jelenjen meg
```

### `useRef()`

Ha az értéket meg akarjuk őrizni, de **nem szeretnénk, hogy a változása újrarenderelje a komponenst**.

```jsx
const countRef = useRef(0);
```

Például:

```text
timer azonosító
DOM elem
előző érték
interval azonosító
```

---

# 14. Egy egyszerű összehasonlítás

| Tulajdonság                        | `useState()` | `useRef()` |
| ---------------------------------- | ------------ | ---------- |
| Értéket tárol                      | ✅           | ✅         |
| Érték megmarad renderelések között | ✅           | ✅         |
| `.current` használata              | ❌           | ✅         |
| Változás újrarenderelést okoz      | ✅           | ❌         |
| DOM elem tárolható                 | ⚠️           | ✅         |
| Időzítő azonosító tárolható        | ✅           | ✅         |
| UI megjelenítéséhez ideális        | ✅           | ❌         |

---

# 15. Tipikus hiba

Nem érdemes a `useRef()`-et olyan értékhez használni, amelynek változását meg kell jeleníteni.

Például:

```jsx
const countRef = useRef(0);

function increase() {
    countRef.current++;
}
```

Ha ezt megjelenítjük:

```jsx
<p>{countRef.current}</p>
```

akkor a gomb megnyomása után nem feltétlenül fog frissülni a képernyő, mert a ref módosítása **nem indít renderelést**.

Erre inkább:

```jsx
const [count, setCount] = useState(0);
```

való.

---

# 16. A `useRef()` működésének lényege

```text
                useRef(0)
                   │
                   ▼
             ┌──────────┐
             │ current  │
             │    0     │
             └──────────┘
                   │
                   │ módosítás
                   ▼
             ┌──────────┐
             │ current  │
             │    5     │
             └──────────┘
                   │
                   ▼
             nincs új render
```

Ez a legfontosabb különbség a `useState()`-hez képest.

---

# Összefoglalás

A `useRef()` legfontosabb felhasználásai:

1. **DOM-elemek elérése**
2. **Inputok fókuszálása**
3. **Renderelések között megmaradó értékek tárolása**
4. **Előző értékek megőrzése**
5. **Időzítők azonosítóinak tárolása**
6. **Olyan változó adatok tárolása, amelyek módosulása nem igényel újrarenderelést**

A legfontosabb szintaxis:

```jsx
const myRef = useRef(initialValue);
```

Az érték elérése:

```jsx
myRef.current;
```

Módosítása:

```jsx
myRef.current = newValue;
```

És a legfontosabb szabály:

> **A `useRef()` értékének módosítása nem okoz újrarenderelést, míg a `useState()` állapotának módosítása igen.**

---

# Gyakorló feladatok – megoldás nélkül

### 1. Input fókuszálása

Készíts egy komponenst, amelyben van egy input mező és egy gomb. A gomb megnyomására a `useRef()` segítségével kerüljön a fókusz az input mezőre.

---

### 2. Automatikus fókusz

Készíts egy komponenst, amelynek input mezője a komponens megjelenése után automatikusan fókuszt kap.

Használd együtt:

```text
useRef()
useEffect()
```

---

### 3. Szöveg kijelölése

Készíts egy input mezőt és egy gombot. A gomb megnyomására a teljes inputban található szöveg legyen kijelölve.

---

### 4. Korábbi érték tárolása

Készíts egy számlálót `useState()` segítségével.

A `useRef()` segítségével tárold el az előző számlálóértéket, és jelenítsd meg:

```text
Aktuális érték: ...
Előző érték: ...
```

---

### 5. Renderelések számlálása

Készíts egy komponenst, amelyben egy `useRef()` segítségével megszámolod, hogy hányszor renderelődött a komponens.

A számlálás módosítása ne okozzon újabb renderelést.

---

### 6. `setInterval()` kezelése

Készíts egy komponenst, amelynek van:

- Indítás
- Leállítás

gombja.

Az `setInterval()` azonosítóját `useRef()` segítségével tárold.

A Leállítás gomb szüntesse meg az időzítőt.

---

### 7. Input értékének kiolvasása

Készíts egy input mezőt és egy gombot.

A gomb megnyomásakor a `useRef()` segítségével olvasd ki az input aktuális értékét, majd írd ki a konzolra.

---

### 8. Több input kezelése

Készíts egy egyszerű űrlapot három input mezővel:

```text
Név
Email
Telefon
```

Mindhárom DOM-elemhez használj külön `useRef()`-et.

Egy gomb megnyomásakor írd ki a három mező értékét a konzolra.

---

### 9. `useState()` vagy `useRef()`?

Készíts egy komponenst, amelyben két értéket tárolsz:

- egy olyan értéket, amelynek változásakor frissülnie kell a képernyőnek;
- egy olyan értéket, amelynek változása nem igényel újrarenderelést.

Döntsd el, melyikhez használod a `useState()`-et és melyikhez a `useRef()`-et.

---

### 10. Stopper

Készíts egy egyszerű stoppert.

Legyen három gomb:

```text
Indítás
Leállítás
Nullázás
```

A stopper másodpercenként növekedjen.

A futó `setInterval()` azonosítóját `useRef()` segítségével tárold, és a komponens eltávolításakor cleanup segítségével szüntesd meg az időzítőt.
