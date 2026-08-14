# Mi a különbség a `HTML` és a `JSX` között?

# A HTML és a JSX közötti különbség

A **HTML** és a **JSX** első látásra nagyon hasonlít egymásra, de nem ugyanazt jelentik.

- **HTML** → a weboldal szerkezetének leírására szolgáló jelölőnyelv.
- **JSX** → a JavaScript szintaxisának Reactben használt kiterjesztése, amellyel a felhasználói felületet írjuk le.

---

## 1. HTML

A HTML önálló jelölőnyelv:

```html
<div class="container">
    <h1>Hello!</h1>
    <p>Ez egy weboldal.</p>
</div>
```

A böngésző közvetlenül képes feldolgozni a HTML-t, és létrehozza belőle a **DOM-ot**.

```text
HTML
 ↓
Böngésző
 ↓
DOM
 ↓
Megjelenítés
```

---

# 2. JSX

A JSX JavaScript kód részeként jelenik meg:

```jsx
function App() {
    return (
        <div className="container">
            <h1>Hello!</h1>
            <p>Ez egy React alkalmazás.</p>
        </div>
    );
}
```

A JSX-et a fejlesztési/build folyamat során JavaScriptre alakítjuk.

```text
JSX
 ↓
JSX transzformáció
 ↓
JavaScript
 ↓
React
 ↓
DOM
```

---

# 3. `class` és `className`

HTML:

```html
<div class="container"></div>
```

JSX:

```jsx
<div className="container">
```

JSX-ben tehát általában **`className`** használatos a HTML `class` helyett.

---

# 4. `for` és `htmlFor`

HTML:

```html
<label for="name">Név:</label>
```

JSX:

```jsx
<label htmlFor="name">Név:</label>
```

---

# 5. Eseménykezelés

HTML-ben:

```html
<button onclick="handleClick()">Kattints!</button>
```

JSX-ben:

```jsx
<button onClick={handleClick}>Kattints!</button>
```

A JSX-ben az eseménykezelő **JavaScript-kifejezésként** jelenik meg.

---

# 6. JavaScript használata

HTML-ben a JavaScriptet külön `<script>` elemmel vagy külső fájllal használjuk.

JSX-ben közvetlenül JavaScript-kifejezéseket írhatunk `{}` között:

```jsx
const name = 'Péter';

return <h1>Hello, {name}!</h1>;
```

Eredmény:

```text
Hello, Péter!
```

---

# 7. Attribútumok dinamikus értékei

HTML:

```html
<img
    src="book.jpg"
    alt="Könyv"
/>
```

JSX-ben:

```jsx
<img
    src={imageUrl}
    alt={title}
/>
```

Az `imageUrl` és a `title` JavaScript-változók.

---

# 8. Önzáró elemek

HTML-ben bizonyos elemeknél a záró tag elhagyható:

```html
<img src="book.jpg" />
```

JSX-ben az elemet le kell zárni:

```jsx
<img src="book.jpg" />
```

Ugyanez például:

```jsx
<input type="text" />
<br />
<hr />
```

---

# 9. Több gyökérelem

JSX-ben egy komponensnek egy gyökér JSX-elemet kell visszaadnia.

Ez hibás:

```jsx
return (
    <h1>Cím</h1>
    <p>Szöveg</p>
);
```

Helyette:

```jsx
return (
    <div>
        <h1>Cím</h1>
        <p>Szöveg</p>
    </div>
);
```

vagy Fragmenttel:

```jsx
return (
    <>
        <h1>Cím</h1>
        <p>Szöveg</p>
    </>
);
```

---

# 10. JSX-ben React komponenseket is használhatunk

HTML-ben:

```html
<header></header>
```

JSX-ben saját React komponenseket is használhatunk:

```jsx
<Header />
<BookList />
<Footer />
```

Például:

```jsx
function Header() {
    return <header>Webáruház</header>;
}

function App() {
    return (
        <div>
            <Header />
            <h1>Könyvek</h1>
        </div>
    );
}
```

A `<Header />` tehát nem HTML elem, hanem **React komponens**.

---

# 11. Feltételes megjelenítés

HTML önmagában nem tartalmaz JavaScripthez hasonló feltételes logikát.

JSX-ben viszont:

```jsx
{
    isLoggedIn ? <p>Be vagy jelentkezve.</p> : <p>Jelentkezz be!</p>;
}
```

Ez a React egyik fontos előnye: a felhasználói felületet a JavaScript állapotai alapján tudjuk felépíteni.

---

# 12. Összehasonlítás

| HTML                                               | JSX                                   |
| -------------------------------------------------- | ------------------------------------- |
| Jelölőnyelv                                        | JavaScript-szintaxis kiterjesztése    |
| Önállóan használható                               | React alkalmazásokban használatos     |
| Böngésző közvetlenül feldolgozza                   | Először JavaScriptre transzformálják  |
| `class`                                            | `className`                           |
| `for`                                              | `htmlFor`                             |
| `onclick`                                          | `onClick`                             |
| `<img>`                                            | `<img />`                             |
| Nem tartalmaz közvetlenül JavaScript-kifejezéseket | `{}` között JavaScript használható    |
| HTML elemek                                        | HTML-szerű elemek + React komponensek |

---

# A legfontosabb különbség

A következő két kód hasonlónak tűnik:

**HTML:**

```html
<h1>Hello!</h1>
```

**JSX:**

```jsx
<h1>Hello!</h1>
```

A szintaxis ugyanaznak látszik, de a környezet más.

HTML esetén:

```text
HTML
 ↓
Böngésző
 ↓
DOM
```

JSX esetén:

```text
JSX
 ↓
JavaScript
 ↓
React
 ↓
DOM
```

### Röviden

> **A HTML egy jelölőnyelv, amely a webdokumentum szerkezetét írja le, míg a JSX a JavaScript Reactben használt szintaxis-kiterjesztése, amely HTML-szerű szintaxissal teszi lehetővé a felhasználói felület deklaratív leírását.**

Ezért érdemes úgy tekinteni a JSX-re, mint **„HTML-szerű szintaxis JavaScriptben”**, nem pedig úgy, mint a HTML egy új változatára.
