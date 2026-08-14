# Hogyan történik az `űrlapok` és `input mezők` kezelése `React.js` esetén?

# Űrlapok és input mezők kezelése Reactben

Reactben az űrlapok kezelésének egyik legfontosabb alapelve, hogy az input mezők értékét gyakran **state-ben tároljuk**, és az inputot a state-tel összekapcsoljuk.

Ezt **controlled componentnek**, azaz **vezérelt komponensnek** nevezzük.

A tipikus folyamat:

```text
Felhasználó gépel
      ↓
   onChange
      ↓
event.target.value
      ↓
   setState()
      ↓
   state változik
      ↓
újrarenderelés
      ↓
input frissítése
```

---

# 1. Egyszerű input kezelése

```jsx
import { useState } from 'react';

function Form() {
    const [name, setName] = useState('');

    function handleChange(event) {
        setName(event.target.value);
    }

    return (
        <input
            value={name}
            onChange={handleChange}
        />
    );
}
```

Itt három fontos dolog történik:

```jsx
value = { name };
```

Az input aktuális értékét a `name` state határozza meg.

```jsx
onChange = { handleChange };
```

A felhasználó gépelésekor meghívódik a `handleChange()`.

```jsx
setName(event.target.value);
```

Az új érték bekerül a state-be.

---

# 2. Mi az a controlled component?

Vezérelt komponens esetén:

> **Az input értékének forrása a React state.**

Például:

```jsx
const [name, setName] = useState('');
```

és:

```jsx
<input
    value={name}
    onChange={(event) => setName(event.target.value)}
/>
```

A kapcsolat:

```text
          React state
              │
              │ value
              ▼
            input
              │
              │ onChange
              ▼
       event.target.value
              │
              ▼
          setName()
              │
              └──────► state
```

Ez tulajdonképpen egy **egyirányú adatfolyam**.

---

# 3. Űrlap kezelése `onSubmit` segítségével

Több mező esetén általában az egész `<form>`-hoz rendelünk eseménykezelőt.

```jsx
import { useState } from 'react';

function LoginForm() {
    const [name, setName] = useState('');
    const [email, setEmail] = useState('');

    function handleSubmit(event) {
        event.preventDefault();

        console.log(name);
        console.log(email);
    }

    return (
        <form onSubmit={handleSubmit}>
            <input
                value={name}
                onChange={(event) => setName(event.target.value)}
            />

            <input
                value={email}
                onChange={(event) => setEmail(event.target.value)}
            />

            <button type="submit">Küldés</button>
        </form>
    );
}
```

---

# 4. Miért kell a `preventDefault()`?

A böngésző egy HTML űrlap elküldésekor alapértelmezett műveletet hajt végre.

React alkalmazásban gyakran mi szeretnénk feldolgozni az adatokat.

Ezért:

```jsx
event.preventDefault();
```

megakadályozza a böngésző alapértelmezett űrlapkezelését.

Így mi dönthetjük el, hogy mi történjen:

```jsx
function handleSubmit(event) {
    event.preventDefault();

    // adatok feldolgozása
}
```

---

# 5. Több input kezelése egy state objektummal

Nem feltétlenül kell minden inputhoz külön state.

Például:

```jsx
const [form, setForm] = useState({
    name: '',
    email: '',
    password: '',
});
```

A mezők:

```jsx
<input
    name="name"
    value={form.name}
    onChange={handleChange}
/>

<input
    name="email"
    value={form.email}
    onChange={handleChange}
/>

<input
    name="password"
    type="password"
    value={form.password}
    onChange={handleChange}
/>
```

Egyetlen `handleChange()` kezelheti őket:

```jsx
function handleChange(event) {
    const { name, value } = event.target;

    setForm((previousForm) => ({
        ...previousForm,
        [name]: value,
    }));
}
```

Itt különösen fontos:

```jsx
[name]: value
```

Ez dinamikusan kiválasztja az objektum megfelelő tulajdonságát.

---

# 6. Checkbox kezelése

A checkboxnál nem a `value`, hanem általában a `checked` tulajdonságot használjuk.

```jsx
const [accepted, setAccepted] = useState(false);
```

```jsx
<input
    type="checkbox"
    checked={accepted}
    onChange={(event) => setAccepted(event.target.checked)}
/>
```

Itt:

```jsx
event.target.checked;
```

értéke:

```text
true
```

vagy:

```text
false
```

---

# 7. Select kezelése

```jsx
const [category, setCategory] = useState('');
```

```jsx
<select
    value={category}
    onChange={(event) => setCategory(event.target.value)}
>
    <option value="">Válassz!</option>
    <option value="book">Könyv</option>
    <option value="movie">Film</option>
</select>
```

A kiválasztott érték:

```jsx
event.target.value;
```

segítségével érhető el.

---

# 8. Többféle input egy formban

Egy tipikus űrlap:

```jsx
function RegisterForm() {
    const [form, setForm] = useState({
        name: '',
        email: '',
        password: '',
        accepted: false,
    });

    function handleChange(event) {
        const { name, value, type, checked } = event.target;

        setForm((previous) => ({
            ...previous,
            [name]: type === 'checkbox' ? checked : value,
        }));
    }

    function handleSubmit(event) {
        event.preventDefault();

        console.log(form);
    }

    return (
        <form onSubmit={handleSubmit}>
            <input
                name="name"
                value={form.name}
                onChange={handleChange}
            />

            <input
                name="email"
                type="email"
                value={form.email}
                onChange={handleChange}
            />

            <input
                name="password"
                type="password"
                value={form.password}
                onChange={handleChange}
            />

            <label>
                <input
                    name="accepted"
                    type="checkbox"
                    checked={form.accepted}
                    onChange={handleChange}
                />
                Elfogadom a feltételeket
            </label>

            <button type="submit">Regisztráció</button>
        </form>
    );
}
```

---

# 9. Input validálása

A React state segítségével az adatokat már beírás közben vagy elküldéskor ellenőrizhetjük.

Például:

```jsx
function handleSubmit(event) {
    event.preventDefault();

    if (form.name.trim() === '') {
        console.log('A név megadása kötelező!');
        return;
    }

    if (form.email.trim() === '') {
        console.log('Az e-mail megadása kötelező!');
        return;
    }

    console.log('Űrlap megfelelő.');
}
```

Komolyabb alkalmazásokban természetesen külön validációs megoldásokat is használhatunk.

---

# 10. `onChange` és `onSubmit` szerepe

Érdemes megjegyezni:

### `onChange`

Az **egyes mezők változását** kezeli:

```jsx
onChange = { handleChange };
```

### `onSubmit`

Az **egész űrlap elküldését** kezeli:

```jsx
<form onSubmit={handleSubmit}>
```

Tehát:

```text
Input
  │
  │ onChange
  ▼
state frissítése
  │
  │
  ▼
Form
  │
  │ onSubmit
  ▼
adatok feldolgozása
```

---

# 11. Mi történik az adatok elküldésekor?

Egy React alkalmazásban gyakori, hogy az űrlap adatait egy backend API-nak küldjük el.

Például:

```jsx
async function handleSubmit(event) {
    event.preventDefault();

    const response = await fetch('/api/users', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
        },
        body: JSON.stringify(form),
    });

    const data = await response.json();

    console.log(data);
}
```

A folyamat:

```text
Felhasználó kitölti az űrlapot
            ↓
       React state
            ↓
        onSubmit
            ↓
       fetch()
            ↓
        Backend API
            ↓
        Adatbázis
```

---

# 12. Controlled és uncontrolled komponens

Reactben két fő megközelítést különböztetünk meg.

| Controlled                    | Uncontrolled                        |
| ----------------------------- | ----------------------------------- |
| Az értéket React state kezeli | Az értéket főként a DOM kezeli      |
| `value` / `checked`           | `defaultValue` / `defaultChecked`   |
| `onChange` gyakori            | `ref` használható                   |
| Nagyobb kontroll              | Egyszerűbb lehet bizonyos esetekben |

Controlled példa:

```jsx
<input
    value={name}
    onChange={(event) => setName(event.target.value)}
/>
```

Uncontrolled példa:

```jsx
<input defaultValue="Péter" />
```

A Reactben a **controlled megoldás nagyon gyakori**, különösen akkor, ha az input értékére az alkalmazás működése közben szükség van.

---

## Összefoglalás

Reactben az űrlapok kezelésének legfontosabb elemei:

1. **State** – tárolja a mezők aktuális értékét.
2. **`value` / `checked`** – összekapcsolja az inputot a state-tel.
3. **`onChange`** – érzékeli a mező változását.
4. **`setState()`** – frissíti az állapotot.
5. **`onSubmit`** – kezeli az űrlap elküldését.
6. **`event.preventDefault()`** – megakadályozza az alapértelmezett böngészőműveletet.
7. **Validáció** – ellenőrzi a bevitt adatokat.
8. **`fetch()`** – szükség esetén elküldi az adatokat a backendnek.

A legfontosabb minta:

```jsx
const [name, setName] = useState('');

<input
    value={name}
    onChange={(event) => setName(event.target.value)}
/>;
```

> **A Reactben az űrlapkezelés lényege, hogy az inputok értékét state-ben tartjuk, az `onChange` eseménnyel frissítjük, majd az `onSubmit` esemény során feldolgozzuk vagy elküldjük az adatokat.**
