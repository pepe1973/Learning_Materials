# Mit értünk `funkcionális komponens` alatt?

A **funkcionális komponens** egy olyan React komponens, amelyet **JavaScript-függvényként** definiálunk, és amely a felhasználói felületet leíró **JSX-et ad vissza**.

A legegyszerűbb példa:

```jsx
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

A `Welcome` tehát egy funkcionális komponens.

---

## 1. Miért „funkcionális”?

Azért nevezzük funkcionális komponensnek, mert a komponens egy **függvény**:

```jsx
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

A függvény:

```text
bemenet → feldolgozás → JSX
```

Például:

```jsx
function Welcome({ name }) {
    return <h1>Hello, {name}!</h1>;
}
```

Használata:

```jsx
<Welcome name="Péter" />
```

A `name` az úgynevezett **prop**, amelyet a komponens bemenetként kap.

---

# 2. A funkcionális komponens alapfelépítése

Általános formája:

```jsx
function ComponentName(props) {
    // JavaScript kód

    return (
        // JSX
    );
}
```

Például:

```jsx
function BookCard({ title, price }) {
    return (
        <article>
            <h2>{title}</h2>
            <p>{price} Ft</p>
        </article>
    );
}
```

---

# 3. Props fogadása

A komponens adatokat kaphat a szülőkomponenstől:

```jsx
function BookCard({ title, price }) {
    return (
        <article>
            <h2>{title}</h2>
            <p>{price} Ft</p>
        </article>
    );
}
```

Használata:

```jsx
<BookCard
    title="JavaScript"
    price={5990}
/>
```

A React a propsokat átadja a `BookCard` függvénynek.

Egyszerűsítve:

```text
<BookCard title="JavaScript" price={5990} />
              │
              ▼
       BookCard(props)
              │
              ▼
       JSX előállítása
```

---

# 4. Állapot kezelése

A funkcionális komponensek **state-et is kezelhetnek** React Hookok segítségével.

Például:

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    return (
        <div>
            <p>Számláló: {count}</p>

            <button onClick={() => setCount(count + 1)}>Növelés</button>
        </div>
    );
}
```

A `useState()` segítségével a komponens saját állapotot kap.

---

# 5. Mellékhatások kezelése

A funkcionális komponensekben a `useEffect` Hookkal mellékhatásokat is kezelhetünk.

Például:

```jsx
import { useEffect } from 'react';

function App() {
    useEffect(() => {
        console.log('A komponens betöltődött.');
    }, []);

    return <h1>Hello React!</h1>;
}
```

A `useEffect` használható például:

- API-kérésekhez,
- eseményfigyelők létrehozásához,
- időzítőkhöz,
- külső erőforrások kezeléséhez.

---

# 6. A komponens újrarenderelése

Ha a komponens állapota megváltozik:

```jsx
setCount(count + 1);
```

akkor a React újra lefuttatja a komponens függvényét:

```text
state változik
     │
     ▼
React újrarenderelés
     │
     ▼
Counter() újra lefut
     │
     ▼
új JSX
     │
     ▼
React frissíti a DOM-ot
```

Fontos tehát, hogy a funkcionális komponens **nem egyszer fut le az alkalmazás teljes élettartama alatt**. A React szükség esetén újra meghívja.

---

# 7. Funkcionális és osztálykomponens

A React régebbi verzióiban kétféle komponens volt jellemző:

### Funkcionális komponens

```jsx
function Welcome() {
    return <h1>Hello!</h1>;
}
```

### Osztálykomponens

```jsx
class Welcome extends React.Component {
    render() {
        return <h1>Hello!</h1>;
    }
}
```

A modern React fejlesztésben a **funkcionális komponensek az ajánlott és általánosan használt megoldás**, a Hookok pedig lehetővé teszik számukra az állapot és más React-funkciók használatát.

---

# 8. Funkcionális komponensek egymásba építése

Például:

```jsx
function Header() {
    return <header>Webáruház</header>;
}

function Footer() {
    return <footer>© 2026</footer>;
}

function App() {
    return (
        <>
            <Header />

            <main>
                <h1>Könyvek</h1>
            </main>

            <Footer />
        </>
    );
}
```

Itt három funkcionális komponensünk van:

```text
App
├── Header
└── Footer
```

---

## Funkcionális komponens lényege

A funkcionális komponens tehát:

```text
        Props
          │
          ▼
┌─────────────────┐
│   Komponens     │
│   (függvény)    │
│                 │
│  JavaScript     │
│  + Hooks        │
└────────┬────────┘
         │
         ▼
        JSX
         │
         ▼
    React UI
```

> **A funkcionális komponens egy JavaScript-függvényként megvalósított React komponens, amely JSX-et ad vissza, és Hookok segítségével állapotot, mellékhatásokat és egyéb React-funkciókat is kezelhet.**

A modern React alkalmazásokban **szinte minden komponenssel funkcionális komponensként fogunk találkozni**.
