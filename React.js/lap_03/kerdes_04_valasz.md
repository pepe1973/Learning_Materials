# Hogyan tudunk stílust adni `JSX elemeknek`?

Reactben a JSX elemek stílusozására több lehetőségünk van. A leggyakrabban használt megoldások:

1. **külső CSS fájllal**
2. **inline `style` attribútummal**
3. **feltételesen alkalmazott CSS osztályokkal**
4. **CSS Module használatával**
5. nagyobb projektekben különböző CSS-in-JS megoldásokkal

A React + Vite tanulásakor elsősorban az első hárommal érdemes megismerkedni.

---

# 1. Külső CSS fájl használata

Ez a hagyományos és egyik leggyakrabban használt megoldás.

### `App.jsx`

```jsx
import './App.css';

function App() {
    return (
        <div className="container">
            <h1 className="title">Hello React!</h1>
            <p className="text">Ez egy React alkalmazás.</p>
        </div>
    );
}

export default App;
```

### `App.css`

```css
.container {
    padding: 20px;
}

.title {
    color: blue;
    font-size: 32px;
}

.text {
    color: gray;
}
```

A JSX-ben:

```jsx
className = 'title';
```

a CSS-ben pedig:

```css
.title { ... }
```

kapcsolódik össze.

> JSX-ben a HTML `class` attribútuma helyett **`className`** használatos.

---

# 2. Inline stílus a `style` attribútummal

Közvetlenül a JSX elemnek is adhatunk stílust:

```jsx
function App() {
    return <h1 style={{ color: 'blue', fontSize: '32px' }}>Hello React!</h1>;
}
```

Itt fontos a két kapcsos zárójel:

```jsx
style={{ color: "blue", fontSize: "32px" }}
```

Az első `{}` azt jelenti, hogy JavaScript-kifejezést adunk meg.

A második `{}` pedig maga a JavaScript objektum:

```javascript
{
    color: "blue",
    fontSize: "32px"
}
```

---

# 3. Stílus JavaScript objektummal

Az objektumot külön változóba is tehetjük:

```jsx
function App() {
    const titleStyle = {
        color: 'blue',
        fontSize: '32px',
        backgroundColor: 'lightgray',
    };

    return <h1 style={titleStyle}>Hello React!</h1>;
}
```

Ez különösen akkor lehet hasznos, ha a stílust dinamikusan szeretnénk módosítani.

---

# 4. CSS tulajdonságok elnevezése

Inline JSX stílusnál a CSS tulajdonságokat **camelCase** formában kell írni.

CSS:

```css
background-color: red;
font-size: 20px;
margin-top: 10px;
```

JSX:

```jsx
style={{
    backgroundColor: "red",
    fontSize: "20px",
    marginTop: "10px"
}}
```

Tehát:

```text
background-color
       ↓
backgroundColor
```

```text
font-size
    ↓
fontSize
```

---

# 5. Számértékek használata

Bizonyos CSS értékeknél számot is használhatunk:

```jsx
<div style={{ width: 200, height: 100 }}>Tartalom</div>
```

A React ezt alapértelmezésben pixelként kezeli:

```text
width: 200px
height: 100px
```

Ha más mértékegységet szeretnénk:

```jsx
<div style={{ width: '50%' }}>Tartalom</div>
```

vagy:

```jsx
<div style={{ width: '20rem' }}>Tartalom</div>
```

---

# 6. Feltételes CSS osztály

Gyakran szeretnénk, hogy egy elem másképpen nézzen ki bizonyos állapotokban.

Például:

```jsx
function Button({ active }) {
    return <button className={active ? 'active' : 'inactive'}>Gomb</button>;
}
```

CSS:

```css
.active {
    background-color: green;
}

.inactive {
    background-color: gray;
}
```

Itt a `className` értéke JavaScript-kifejezés:

```jsx
className={active ? "active" : "inactive"}
```

---

# 7. Több CSS osztály dinamikusan

Például:

```jsx
const active = true;

<div className={`box ${active ? 'active' : ''}`}>Tartalom</div>;
```

Ha `active` igaz:

```html
<div class="box active"></div>
```

---

# 8. CSS Module

Nagyobb React alkalmazásokban használhatunk **CSS Module**-okat is.

Például:

```text
src/
├── Button.jsx
└── Button.module.css
```

### `Button.module.css`

```css
.button {
    background-color: blue;
    color: white;
    padding: 10px;
}
```

### `Button.jsx`

```jsx
import styles from './Button.module.css';

function Button() {
    return <button className={styles.button}>Mentés</button>;
}

export default Button;
```

A CSS Module egyik előnye, hogy a CSS osztálynevek **lokális hatókörűek**, így kisebb az esélye annak, hogy különböző komponensek CSS osztályai összeakadnak.

---

# Melyiket mikor használjuk?

| Megoldás               | Mikor célszerű?                       |
| ---------------------- | ------------------------------------- |
| `className` + CSS      | Általános komponens- és oldalstílusok |
| `style={{...}}`        | Egyszerű vagy dinamikus inline stílus |
| Feltételes `className` | Állapottól függő megjelenés           |
| CSS Module             | Komponensek elkülönített stílusai     |
| CSS-in-JS              | Speciálisabb, nagyobb projektek       |

---

## Egy egyszerű React példa

```jsx
import './App.css';

function App() {
    const isActive = true;

    return (
        <div className="container">
            <h1 className="title">Könyvesbolt</h1>

            <p className={isActive ? 'active' : 'inactive'}>Elérhető</p>

            <button
                style={{
                    padding: '10px 20px',
                    fontSize: '16px',
                }}
            >
                Vásárlás
            </button>
        </div>
    );
}

export default App;
```

Itt egyszerre használjuk:

```text
className
   ↓
külső CSS
```

```text
className={...}
   ↓
feltételes CSS
```

és:

```text
style={{...}}
   ↓
inline CSS
```

### Lényeg

A Reactben a legfontosabb alapelv:

> **Az általános megjelenést célszerű CSS osztályokkal (`className`) kezelni, míg az egyedi vagy dinamikusan változó stílusokhoz használhatjuk a `style` attribútumot.**
