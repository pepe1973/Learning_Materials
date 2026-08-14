# Hogyan tudunk `kommenteket` elhelyezni `JSX kódban`?

A JSX-ben kétféle helyzetet kell megkülönböztetni:

1. **JavaScript kód kommentelése**
2. **JSX elemek közötti kommentelés**

## 1. Komment JSX-en belül

Ha a kommentet közvetlenül a JSX kódba szeretnénk írni, akkor a JavaScript komment szintaxisát kell használnunk, kapcsos zárójelek között:

```jsx
function App() {
    return (
        <div>
            {/* Ez egy JSX komment */}
            <h1>Hello React!</h1>
        </div>
    );
}
```

A komment **nem jelenik meg a böngészőben**.

---

## 2. Több soros JSX-komment

Ugyanígy több sorban is írhatunk kommentet:

```jsx
function App() {
    return (
        <div>
            {/*
                Ez egy több soros komment.
                Több sort is tartalmazhat.
            */}

            <h1>Hello React!</h1>
        </div>
    );
}
```

---

## 3. JavaScript-komment JSX-en kívül

A JSX-en kívüli JavaScript kódban használhatjuk a hagyományos JavaScript kommenteket.

### Egysoros:

```jsx
function App() {
    // Ez egy JavaScript komment

    return <h1>Hello React!</h1>;
}
```

### Több soros:

```jsx
function App() {
    /*
        Ez egy
        több soros
        JavaScript komment.
    */

    return <h1>Hello React!</h1>;
}
```

---

## 4. Miért nem használható a HTML-komment?

HTML-ben:

```html
<!-- Ez egy HTML komment -->
```

JSX-ben viszont ez **nem használható közvetlenül**:

```jsx
// Hibás JSX
<!-- Ez egy komment -->
```

Helyette:

```jsx
{
    /* Ez egy JSX komment */
}
```

---

## Összefoglalás

| Hely                  | Komment szintaxisa |
| --------------------- | ------------------ |
| JavaScript kód        | `// komment`       |
| Több soros JavaScript | `/* komment */`    |
| JSX                   | `{/* komment */}`  |
| HTML                  | `<!-- komment -->` |

A legfontosabb szabály:

```jsx
{
    /* JSX komment */
}
```

> **JSX-ben a kommenteket JavaScript-kommentként, kapcsos zárójelek között kell megadni.**
