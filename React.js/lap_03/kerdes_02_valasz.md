# Milyen a `JSX szintaxisa`?

A **JSX szintaxisa** a JavaScript és a HTML/XML-szerű szintaxis keveréke. Segítségével a React komponensekben **deklaratívan írhatjuk le a felhasználói felületet**.

Egy egyszerű példa:

```jsx
function App() {
    return (
        <div>
            <h1>Hello React!</h1>
            <p>Ez egy JSX elem.</p>
        </div>
    );
}
```

A JSX első látásra HTML-nek tűnik, de **JavaScript kód része**.

---

## 1. JSX elem

A legegyszerűbb JSX elem:

```jsx
<h1>Hello!</h1>
```

Attribútummal:

```jsx
<h1 className="title">Hello!</h1>
```

A JSX elem általános formája:

```text
<elemnév attribútum="érték">
    tartalom
</elemnév>
```

---

## 2. JSX és JavaScript összekapcsolása

A JavaScript-kifejezéseket **kapcsos zárójelek `{}` között** helyezhetjük el.

```jsx
const name = 'Péter';

function App() {
    return <h1>Hello, {name}!</h1>;
}
```

Eredmény:

```text
Hello, Péter!
```

Használhatunk számítást is:

```jsx
<p>{10 + 20}</p>
```

Eredménye:

```text
30
```

---

## 3. JavaScript változó használata attribútumban

```jsx
const imageUrl = '/images/book.jpg';

<img
    src={imageUrl}
    alt="Könyv"
/>;
```

Itt:

```jsx
src = { imageUrl };
```

az `imageUrl` JavaScript-változó értékét használja.

---

## 4. String attribútum

Szöveges értéket közvetlenül is megadhatunk:

```jsx
<input
    type="text"
    placeholder="Név"
/>
```

vagy JavaScript-kifejezésként:

```jsx
<input
    type="text"
    placeholder={'Név'}
/>
```

A két megoldás ebben az esetben ugyanazt eredményezi.

---

# 5. `className` a `class` helyett

HTML-ben:

```html
<div class="container"></div>
```

JSX-ben:

```jsx
<div className="container">
```

A `class` helyett általában **`className`** használatos.

Például:

```jsx
function App() {
    return (
        <div className="container">
            <h1 className="title">Könyvesbolt</h1>
        </div>
    );
}
```

---

# 6. `style` használata

JSX-ben az inline `style` értéke **JavaScript objektum**.

```jsx
<h1 style={{ color: 'red', fontSize: '30px' }}>Cím</h1>
```

Figyeljük meg a két kapcsos zárójelet:

```jsx
style={{ color: "red" }}
```

Az első `{}` azt jelenti, hogy JavaScript-kifejezést adunk meg.

A második `{}` maga a JavaScript objektum.

---

# 7. Önzáró elemek

A JSX-ben az önmagukban álló elemeket le kell zárni:

```jsx
<img src="/book.jpg" />
```

```jsx
<input type="text" />
```

```jsx
<br />
```

Tehát nem:

```jsx
<img src="/book.jpg">
```

hanem:

```jsx
<img src="/book.jpg" />
```

---

# 8. Több JSX elem

Egy komponensnek egyetlen **gyökérelembe** kell rendeznie a visszaadott elemeket.

Ez például hibás:

```jsx
return (
    <h1>Cím</h1>
    <p>Szöveg</p>
);
```

Használhatunk `div`-et:

```jsx
return (
    <div>
        <h1>Cím</h1>
        <p>Szöveg</p>
    </div>
);
```

Vagy Fragmentet:

```jsx
return (
    <>
        <h1>Cím</h1>
        <p>Szöveg</p>
    </>
);
```

A `<>...</>` egy **React Fragment** rövid szintaxisa.

---

# 9. JSX-ben JavaScript kifejezések

Például:

```jsx
const age = 25;

function App() {
    return (
        <div>
            <p>Életkor: {age}</p>
            <p>Jövőre: {age + 1}</p>
        </div>
    );
}
```

Fontos, hogy `{}` között **kifejezést** írunk, nem tetszőleges JavaScript utasítást.

Ez például nem megfelelő:

```jsx
{if (age > 18) ...}
```

Helyette használhatunk ternáris operátort:

```jsx
{
    age >= 18 ? 'Felnőtt' : 'Kiskorú';
}
```

---

# 10. Feltételes megjelenítés

### Ternáris operátor

```jsx
const isLoggedIn = true;

return <div>{isLoggedIn ? <p>Üdvözöllek!</p> : <p>Jelentkezz be!</p>}</div>;
```

### `&&` operátor

```jsx
{
    isLoggedIn && <p>Üdvözöllek!</p>;
}
```

Ha `isLoggedIn` igaz, megjelenik a `<p>`.

---

# 11. Tömbök és `map()`

A JSX-ben JavaScript tömbökből is készíthetünk elemeket:

```jsx
const books = ['JavaScript', 'React', 'Node.js'];

return (
    <ul>
        {books.map((book) => (
            <li key={book}>{book}</li>
        ))}
    </ul>
);
```

Eredmény:

```text
• JavaScript
• React
• Node.js
```

A `key` azért fontos, hogy a React az egyes elemeket megfelelően azonosítani tudja.

---

# 12. React komponens használata

A saját komponenseket nagy kezdőbetűvel írjuk:

```jsx
function Header() {
    return <header>Webáruház</header>;
}

function App() {
    return (
        <div>
            <Header />
            <main>
                <h1>Termékek</h1>
            </main>
        </div>
    );
}
```

Itt:

```jsx
<Header />
```

nem HTML elem, hanem egy **React komponens**.

---

# 13. Props átadása

A komponenseknek adatokat adhatunk át attribútumszerű szintaxissal:

```jsx
<BookCard
    title="JavaScript"
    price={5990}
/>
```

A komponens:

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

Itt a `title` és a `price` **props**.

---

# 14. Eseménykezelés

A JSX-ben eseménykezelőket is megadhatunk:

```jsx
function App() {
    function handleClick() {
        alert('Megnyomtad a gombot!');
    }

    return <button onClick={handleClick}>Kattints!</button>;
}
```

Figyeljük meg:

```jsx
onClick = { handleClick };
```

nem pedig:

```jsx
onclick = 'handleClick()';
```

A Reactben az eseménykezelés JavaScript-alapú.

---

# 15. JSX komment

JSX-ben a kommentek JavaScript-blokkon belül írhatók:

```jsx
return (
    <div>
        {/* Ez egy JSX komment */}
        <h1>Hello!</h1>
    </div>
);
```

A HTML-es:

```html
<!-- komment -->
```

forma JSX-ben nem használható.

---

# 16. HTML és JSX legfontosabb különbségei

| HTML                                   | JSX                                     |
| -------------------------------------- | --------------------------------------- |
| `class`                                | `className`                             |
| `for`                                  | `htmlFor`                               |
| `onclick`                              | `onClick`                               |
| `onchange`                             | `onChange`                              |
| `<img>`                                | `<img />`                               |
| `<input>`                              | `<input />`                             |
| `style="color: red"`                   | `style={{ color: "red" }}`              |
| JavaScript nincs közvetlenül beágyazva | `{}` között JavaScript-kifejezés írható |

---

# Egy összetettebb JSX példa

```jsx
function App() {
    const name = 'Péter';
    const books = ['JavaScript', 'React', 'Node.js'];
    const isLoggedIn = true;

    return (
        <div className="container">
            <h1>Hello, {name}!</h1>

            {isLoggedIn && <p>Be vagy jelentkezve.</p>}

            <h2>Könyvek</h2>

            <ul>
                {books.map((book) => (
                    <li key={book}>{book}</li>
                ))}
            </ul>

            <button onClick={() => alert('Kattintás!')}>Kattints!</button>
        </div>
    );
}
```

Ebben egyszerre látható:

- HTML-szerű elemek,
- JavaScript-változó,
- JavaScript-kifejezés,
- feltételes megjelenítés,
- tömb feldolgozása,
- `key`,
- eseménykezelés,
- `className`,
- React komponens logikája.

## Röviden

A JSX alapvető mintája:

```jsx
<Elem attribútum={érték}>{JavaScriptKifejezés}</Elem>
```

A legfontosabb szabály pedig:

> **A JSX HTML-szerű szintaxist biztosít a JavaScriptben, miközben `{}` segítségével JavaScript-kifejezéseket, attribútumokkal pedig adatokat és viselkedést kapcsolhatunk a React elemeihez.**
