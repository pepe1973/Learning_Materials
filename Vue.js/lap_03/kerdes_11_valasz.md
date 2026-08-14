# Mi a kapcsolat a `szülő`- és `gyermekkomponensek` között?

Reactben a **szülőkomponens (parent)** olyan komponens, amely egy másik komponenst a saját JSX-ébe beágyaz. A beágyazott komponens a **gyermekkomponens (child)**.

Például:

```jsx
function App() {
    return (
        <div>
            <Header />
            <BookList />
        </div>
    );
}
```

Itt:

```text
App
├── Header
└── BookList
```

Az `App` a szülő, a `Header` és `BookList` pedig gyermekkomponensek.

---

## 1. A szülő adatot adhat a gyermeknek

A legfontosabb kapcsolat a **props** használata.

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

A szülő:

```jsx
function BookList() {
    return (
        <BookCard
            title="JavaScript"
            price={5990}
        />
    );
}
```

Az adatfolyam:

```text
BookList
   │
   │ props
   ▼
BookCard
```

A szülő tehát **adatot adhat át** a gyermeknek.

---

# 2. A props alapvetően egyirányú adatfolyamot jelent

Reactben az adat alapértelmezés szerint:

```text
Szülő
  │
  │ props
  ▼
Gyermek
```

irányban halad.

Például:

```jsx
<BookCard title="React" />
```

A `BookCard` megkapja a `title` értékét.

A gyermekkomponens a kapott propot **nem módosítja közvetlenül**.

---

# 3. A gyermek jelezhet a szülőnek

Ez elsőre úgy tűnhet, mintha az adat visszafelé is áramlana.

A megoldás általában az, hogy a szülő egy **függvényt ad át propként**.

```jsx
function App() {
    function handleClick() {
        console.log('A gyermek gombjára kattintottak.');
    }

    return <Button onClick={handleClick} />;
}
```

A gyermek:

```jsx
function Button({ onClick }) {
    return <button onClick={onClick}>Kattints!</button>;
}
```

A folyamat:

```text
Szülő
 │
 │ onClick függvény
 ▼
Gyermek
 │
 │ meghívja a függvényt
 ▼
Szülőben történik a művelet
```

Tehát a gyermek **nem közvetlenül módosítja a szülő állapotát**, hanem meghív egy, a szülőtől kapott függvényt.

---

# 4. A szülő állapotát a gyermek is használhatja

Például:

```jsx
import { useState } from 'react';

function App() {
    const [count, setCount] = useState(0);

    return (
        <div>
            <p>Érték: {count}</p>

            <Button onClick={() => setCount(count + 1)} />
        </div>
    );
}
```

A gyermek:

```jsx
function Button({ onClick }) {
    return <button onClick={onClick}>Növelés</button>;
}
```

Az állapot a szülőben található:

```text
App
│
├── count
│
└── Button
      │
      └── onClick()
             │
             ▼
          setCount()
```

---

# 5. A `children` prop

A szülő tartalmat is átadhat a gyermeknek:

```jsx
function Card({ children }) {
    return <div className="card">{children}</div>;
}
```

Használat:

```jsx
<Card>
    <h2>JavaScript</h2>
    <p>Programozási nyelv.</p>
</Card>
```

Itt a `Card` gyermekei a:

```jsx
<h2>JavaScript</h2>
<p>Programozási nyelv.</p>
```

elemek.

---

# 6. A gyermek nem ismeri automatikusan a szülőt

A gyermekkomponens:

```jsx
function BookCard() {
    return <h2>JavaScript</h2>;
}
```

nem fér hozzá automatikusan az `App` komponens változóihoz.

Ha adatot szeretnénk átadni:

```jsx
<BookCard title="JavaScript" />
```

akkor azt **propsként** kell továbbítani.

---

# 7. Több szint esetén

Nagyobb alkalmazásban a kapcsolat több szinten keresztül is működhet:

```text
App
 │
 ▼
BookPage
 │
 ▼
BookList
 │
 ▼
BookCard
```

Ha az `App`-tól egy adatot egészen a `BookCard`-ig kell eljuttatni, akkor az adat több komponensen keresztül is továbbadható:

```text
App
 │ props
 ▼
BookPage
 │ props
 ▼
BookList
 │ props
 ▼
BookCard
```

Ezt **prop drillingnak** nevezzük.

Nagyobb alkalmazásokban ennek elkerülésére például **Context API-t vagy központi állapotkezelést** használhatunk.

---

# Összefoglalás

A szülő- és gyermekkomponensek között a legfontosabb kapcsolatok:

| Kapcsolat                       | Megoldás                                     |
| ------------------------------- | -------------------------------------------- |
| Szülő → gyermek adat            | `props`                                      |
| Szülő → gyermek függvény        | `props`                                      |
| Gyermek → szülő jelzés          | Szülőtől kapott callback meghívása           |
| Szülő → gyermek tartalom        | `children`                                   |
| Közös állapot                   | Állapot feljebb helyezése (lifting state up) |
| Sok komponensen keresztüli adat | Context / központi állapotkezelés            |

A legfontosabb elv:

```text
          Szülő
            │
       props / callback
            │
            ▼
        Gyermek
```

> **A Reactben a szülőkomponens elsősorban propsokon keresztül ad adatot és viselkedést a gyermekkomponensnek, míg a gyermek callback függvények meghívásával tud jelezni a szülőnek. Ez biztosítja a React egyirányú adatfolyamának alapját.**
