# Hogyan tudunk `JavaScript` tartalmat beszúrni `JSX` kódba?

A JSX egyik legfontosabb tulajdonsága, hogy **JavaScript-kifejezéseket tudunk beilleszteni a JSX-be**.

Ehhez **kapcsos zárójeleket `{}`** használunk.

Az alapforma:

```jsx
{
    JavaScript - kifejezés;
}
```

## 1. Változó értékének megjelenítése

```jsx
function App() {
    const name = 'Péter';

    return <h1>Hello, {name}!</h1>;
}
```

A böngészőben:

```text
Hello, Péter!
```

A `{name}` helyére a React a `name` változó értékét helyezi.

---

## 2. Kifejezés használata

Nem csak változót, hanem JavaScript-kifejezést is használhatunk:

```jsx
function App() {
    const a = 10;
    const b = 20;

    return <p>Az eredmény: {a + b}</p>;
}
```

Eredmény:

```text
Az eredmény: 30
```

Például függvényt is meghívhatunk:

```jsx
<p>{name.toUpperCase()}</p>
```

---

## 3. Feltételes megjelenítés

Ternáris operátorral:

```jsx
function App() {
    const isLoggedIn = true;

    return (
        <div>
            {isLoggedIn ? <p>Be vagy jelentkezve.</p> : <p>Jelentkezz be!</p>}
        </div>
    );
}
```

Vagy `&&` operátorral:

```jsx
{
    isLoggedIn && <p>Üdvözöllek!</p>;
}
```

Ha `isLoggedIn` értéke `true`, megjelenik a `<p>` elem.

---

## 4. Tömb elemeinek megjelenítése

A `map()` segítségével egy JavaScript-tömbből JSX elemeket készíthetünk:

```jsx
function App() {
    const books = ['JavaScript', 'React', 'Node.js'];

    return (
        <ul>
            {books.map((book) => (
                <li key={book}>{book}</li>
            ))}
        </ul>
    );
}
```

Itt két helyen is használunk JavaScriptet:

```jsx
{books.map(...)}
```

és:

```jsx
{
    book;
}
```

---

## 5. JavaScript használata attribútumban

A JavaScript nemcsak a JSX tartalmába, hanem attribútumok értékeként is beilleszthető.

```jsx
function App() {
    const imageUrl = '/images/book.jpg';
    const title = 'Könyv';

    return (
        <img
            src={imageUrl}
            alt={title}
        />
    );
}
```

Itt:

```jsx
src = { imageUrl };
```

és:

```jsx
alt = { title };
```

JavaScript-változó értékét használja.

---

## 6. Dinamikus `className`

```jsx
function Button({ active }) {
    return <button className={active ? 'active' : 'inactive'}>Mentés</button>;
}
```

A `className` értéke itt JavaScript-kifejezés:

```jsx
{
    active ? 'active' : 'inactive';
}
```

---

## 7. JavaScript objektum használata `style` esetén

```jsx
function App() {
    const titleStyle = {
        color: 'blue',
        fontSize: '30px',
    };

    return <h1 style={titleStyle}>Könyvesbolt</h1>;
}
```

Itt:

```jsx
style = { titleStyle };
```

egy JavaScript-objektumot adunk át.

---

# Fontos: kifejezés és utasítás

A `{}` között **JavaScript-kifejezést** használhatunk.

Ez működik:

```jsx
<p>{name}</p>
```

```jsx
<p>{2 + 3}</p>
```

```jsx
<p>{name.toUpperCase()}</p>
```

```jsx
<p>{isLoggedIn ? 'Belépve' : 'Kilépve'}</p>
```

Viszont egy `if` utasítást közvetlenül nem írhatunk így:

```jsx
{
    /* Hibás */
}
{
    if (isLoggedIn) {
        return 'Belépve';
    }
}
```

Helyette például ternáris operátort használunk:

```jsx
{
    isLoggedIn ? 'Belépve' : 'Kilépve';
}
```

---

# Egy összetettebb példa

```jsx
function App() {
    const name = 'Péter';
    const age = 25;
    const isLoggedIn = true;

    const books = ['JavaScript', 'React', 'Node.js'];

    return (
        <div>
            <h1>Hello, {name}!</h1>

            <p>Életkor: {age}</p>

            <p>Jövőre: {age + 1}</p>

            {isLoggedIn && <p>Be vagy jelentkezve.</p>}

            <h2>Könyvek:</h2>

            <ul>
                {books.map((book) => (
                    <li key={book}>{book}</li>
                ))}
            </ul>
        </div>
    );
}
```

Ebben látható a JSX és a JavaScript legfontosabb kapcsolata:

```text
JSX
 │
 ├── HTML-szerű elemek
 │
 └── { JavaScript-kifejezések }
             │
             ├── változók
             ├── számítások
             ├── függvényhívások
             ├── feltételek
             └── tömbök feldolgozása
```

### Lényeg

> **JSX-ben a JavaScript-kifejezéseket `{}` kapcsos zárójelek közé írva tudjuk beilleszteni.**

Például:

```jsx
<h1>{name}</h1>
```

A `{}` tehát a JSX és a JavaScript közötti **legfontosabb kapcsolatot** biztosítja.
