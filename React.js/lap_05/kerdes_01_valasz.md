# Létezik-e az `if` utasítás `React.js` esetén?

Igen, **az `if` utasítás természetesen használható Reactben**, hiszen a React JavaScriptre épül. Az `if` nem React-specifikus, hanem a JavaScript része.

A fontos kérdés az, hogy **hol** szeretnénk használni.

## 1. `if` a komponensben

Teljesen szabályos:

```jsx
function App() {
    const isLoggedIn = true;

    if (isLoggedIn) {
        return <h1>Üdvözöllek!</h1>;
    }

    return <h1>Kérlek, jelentkezz be!</h1>;
}
```

Itt az `if` azt határozza meg, hogy a komponens **milyen JSX-et adjon vissza**.

---

## 2. `if` egy eseménykezelőben

Szintén használhatjuk:

```jsx
function Form() {
    function handleSubmit(event) {
        event.preventDefault();

        if (name === '') {
            console.log('A név kötelező!');
            return;
        }

        console.log('Űrlap elküldve');
    }

    return (
        <form onSubmit={handleSubmit}>
            <button type="submit">Küldés</button>
        </form>
    );
}
```

---

## 3. `if` használata validációnál

Az előző témához kapcsolódva ez nagyon gyakori:

```jsx
function validate() {
    const errors = {};

    if (form.name.trim() === '') {
        errors.name = 'A név megadása kötelező!';
    }

    if (form.email.trim() === '') {
        errors.email = 'Az e-mail megadása kötelező!';
    }

    return errors;
}
```

---

## 4. Közvetlenül JSX-ben viszont nem használható

Ez **nem helyes**:

```jsx
return <div>if (isLoggedIn) {<p>Bejelentkezve</p>}</div>;
```

Ennek az az oka, hogy az `if` **utasítás**, míg a JSX-en belül kifejezést várunk.

Ilyenkor például az úgynevezett **ternáris operátort** használhatjuk:

```jsx
return (
    <div>{isLoggedIn ? <p>Bejelentkezve</p> : <p>Nincs bejelentkezve</p>}</div>
);
```

Vagy ha csak akkor akarunk megjeleníteni valamit, ha egy feltétel igaz:

```jsx
return <div>{isLoggedIn && <p>Bejelentkezve</p>}</div>;
```

---

## 5. `if` és JSX feltételes renderelés

Érdemes ezt a három lehetőséget megkülönböztetni:

| Megoldás | Mikor használjuk?                             |
| -------- | --------------------------------------------- |
| `if`     | JavaScript kódban, összetettebb feltételekhez |
| `? :`    | Két lehetséges JSX közötti választáshoz       |
| `&&`     | Egy JSX elem feltételes megjelenítéséhez      |

Például:

```jsx
// if
if (isLoggedIn) {
    return <Dashboard />;
}
```

```jsx
// ternáris operátor
{
    isLoggedIn ? <Dashboard /> : <Login />;
}
```

```jsx
// && operátor
{
    isLoggedIn && <LogoutButton />;
}
```

### Lényeg

> **Az `if` ugyanúgy használható Reactben, mint bármely JavaScript programban. A különlegesség csak az, hogy JSX-en belül közvetlenül nem írhatunk `if` utasítást; ott általában `? :` vagy `&&` segítségével végzünk feltételes renderelést.**
