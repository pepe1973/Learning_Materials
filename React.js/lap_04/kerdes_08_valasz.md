# Milyen `eseménykezelő` (`event handler`) függvények léteznek `React.js` esetén?

A Reactben nincs néhány előre megírt `handleClick()`, `handleChange()` stb. függvény, hanem **mi hozzuk létre az eseménykezelő függvényeket**.

A React által biztosított eseményekhez azonban különböző **event propok** tartoznak, például `onClick`, `onChange`, `onSubmit`.

---

## 1. Egér- és kattintási események

### `onClick`

Elemre kattintás:

```jsx
function Button() {
    function handleClick() {
        console.log('Kattintás');
    }

    return <button onClick={handleClick}>Kattints!</button>;
}
```

### `onDoubleClick`

Dupla kattintás:

```jsx
<div onDoubleClick={handleDoubleClick}>Dupla kattintás</div>
```

### `onMouseEnter`

Az egér belép az elem területére:

```jsx
<div onMouseEnter={handleMouseEnter}>Egér fölém került</div>
```

### `onMouseLeave`

Az egér elhagyja az elemet:

```jsx
<div onMouseLeave={handleMouseLeave}>Egér elhagyta</div>
```

---

# 2. Űrlapok eseményei

### `onChange`

Input, checkbox, select stb. értékének változása:

```jsx
function Form() {
    function handleChange(event) {
        console.log(event.target.value);
    }

    return <input onChange={handleChange} />;
}
```

### `onSubmit`

Űrlap elküldése:

```jsx
function Form() {
    function handleSubmit(event) {
        event.preventDefault();
        console.log('Űrlap elküldve');
    }

    return (
        <form onSubmit={handleSubmit}>
            <button type="submit">Küldés</button>
        </form>
    );
}
```

### `onFocus`

Amikor egy elem fókuszba kerül:

```jsx
<input onFocus={handleFocus} />
```

### `onBlur`

Amikor az elem elveszíti a fókuszt:

```jsx
<input onBlur={handleBlur} />
```

---

# 3. Billentyűzet eseményei

### `onKeyDown`

Billentyű lenyomásakor:

```jsx
function handleKeyDown(event) {
    console.log(event.key);
}

<input onKeyDown={handleKeyDown} />;
```

Például az `event.key` értéke lehet:

```text
Enter
Escape
a
ArrowUp
```

### `onKeyUp`

Billentyű felengedésekor:

```jsx
<input onKeyUp={handleKeyUp} />
```

---

# 4. Egérmozgatással kapcsolatos események

Néhány további esemény:

```jsx
onMouseMove;
onMouseDown;
onMouseUp;
onMouseEnter;
onMouseLeave;
onMouseOver;
onMouseOut;
```

Például:

```jsx
<div onMouseMove={handleMouseMove}>Mozgasd fölötte az egeret!</div>
```

---

# 5. Vágólap eseményei

Reactben a vágólap műveleteire is reagálhatunk:

```jsx
onCopy;
onCut;
onPaste;
```

Például:

```jsx
<input onPaste={handlePaste} />
```

---

# 6. Drag & Drop események

Húzásos műveleteknél például:

```jsx
onDrag;
onDragStart;
onDragEnd;
onDragEnter;
onDragLeave;
onDragOver;
onDrop;
```

Például:

```jsx
<div
    onDragOver={handleDragOver}
    onDrop={handleDrop}
>
    Dobd ide!
</div>
```

---

# 7. Touch események

Érintőképernyős eszközöknél:

```jsx
onTouchStart;
onTouchMove;
onTouchEnd;
onTouchCancel;
```

Például:

```jsx
<div onTouchStart={handleTouchStart}>Érintsd meg!</div>
```

---

# 8. Ablak- és erőforrás-események

Bizonyos események például:

```jsx
onLoad;
onError;
```

Egy kép betöltése:

```jsx
<img
    src="/images/book.png"
    onLoad={handleLoad}
    onError={handleError}
/>
```

---

# 9. Nem az eseménykezelő neve a lényeg

Fontos különbséget tenni:

```jsx
<button onClick={handleClick}>
```

Itt:

- `onClick` → **React event prop**
- `handleClick` → **általunk létrehozott event handler függvény**

Tehát a `handleClick` nem egy React által előre definiált függvény.

Mi írjuk meg:

```jsx
function handleClick() {
    console.log('Kattintottak!');
}
```

---

# 10. Az event objektum használata

Az eseménykezelő automatikusan megkaphatja az esemény objektumot:

```jsx
function handleClick(event) {
    console.log(event);
}
```

Input esetén például:

```jsx
function handleChange(event) {
    console.log(event.target.value);
}
```

A folyamat:

```text
onChange
   │
   ▼
handleChange(event)
   │
   ▼
event.target.value
   │
   ▼
beírt érték
```

---

# 11. Event handler és state együtt

A Reactben nagyon gyakori ez a minta:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    function handleClick() {
        setCount((prev) => prev + 1);
    }

    return <button onClick={handleClick}>{count}</button>;
}
```

Itt:

```text
onClick
   ↓
handleClick()
   ↓
setCount()
   ↓
state változik
   ↓
új render
```

---

## A legfontosabb React események

Kezdőként elsősorban ezeket érdemes megtanulni:

| Event prop      | Mikor következik be?  |
| --------------- | --------------------- |
| `onClick`       | Kattintás             |
| `onChange`      | Érték változása       |
| `onSubmit`      | Űrlap elküldése       |
| `onFocus`       | Fókuszba kerülés      |
| `onBlur`        | Fókusz elvesztése     |
| `onKeyDown`     | Billentyű lenyomása   |
| `onKeyUp`       | Billentyű felengedése |
| `onMouseEnter`  | Egér belépése         |
| `onMouseLeave`  | Egér kilépése         |
| `onMouseMove`   | Egér mozgatása        |
| `onDoubleClick` | Dupla kattintás       |
| `onPaste`       | Beillesztés           |
| `onCopy`        | Másolás               |
| `onDrop`        | Elem elengedése       |

### A legfontosabb összefüggés

```jsx
<button onClick={handleClick}>
```

```text
onClick
   │
   │ esemény bekövetkezik
   ▼
handleClick()
   │
   ▼
state módosítása
   │
   ▼
React újrarenderelés
   │
   ▼
frissített felület
```

**Tehát az `onClick`, `onChange`, `onSubmit` stb. eseménykezelő propok, míg a `handleClick()`, `handleChange()`, `handleSubmit()` az általunk megírt eseménykezelő függvények.**
