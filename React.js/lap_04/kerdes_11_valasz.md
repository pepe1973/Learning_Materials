# Hogyan tudjuk kezelni a `radio button` és a `textarea` input mezőket `React.js` esetén?

A `radio button` és a `textarea` kezelése nagyon hasonló a hagyományos szöveges `input` kezeléséhez. A legfontosabb különbség az, hogy a radio gombnál a **`checked`**, a `textarea` esetén pedig a **`value`** tulajdonságot használjuk.

---

# 1. `textarea` kezelése

A Reactben a `<textarea>` értékét ugyanúgy state-ben tárolhatjuk, mint egy szöveges inputét.

```jsx
import { useState } from 'react';

function Form() {
    const [message, setMessage] = useState('');

    function handleChange(event) {
        setMessage(event.target.value);
    }

    return (
        <textarea
            value={message}
            onChange={handleChange}
        />
    );
}
```

A működés:

```text
Felhasználó gépel
       ↓
   onChange
       ↓
event.target.value
       ↓
  setMessage()
       ↓
message state
       ↓
új render
```

---

## 2. `textarea` alapértelmezett értéke

Kezdeti értéket a state-ben adhatunk meg:

```jsx
const [message, setMessage] = useState('Kezdeti szöveg');
```

Ezután:

```jsx
<textarea
    value={message}
    onChange={(event) => setMessage(event.target.value)}
/>
```

A mező kezdetben ezt tartalmazza:

```text
Kezdeti szöveg
```

---

# 3. `textarea` és HTML különbsége

HTML-ben gyakran ezt látjuk:

```html
<textarea>
    Kezdeti szöveg
</textarea>
```

Reactben controlled `textarea` esetén inkább:

```jsx
<textarea
    value={message}
    onChange={handleChange}
/>
```

használatos.

Tehát Reactben a `value` attribútumon keresztül kapcsoljuk össze a mezőt a state-tel.

---

# 4. Radio button kezelése

Tegyük fel, hogy a felhasználónak egy lehetőséget kell kiválasztania:

```text
Milyen színt választasz?

○ Piros
○ Zöld
○ Kék
```

Ehhez egyetlen state változót használhatunk:

```jsx
const [color, setColor] = useState('');
```

A radio gombok:

```jsx
<input
    type="radio"
    name="color"
    value="red"
    checked={color === "red"}
    onChange={handleChange}
/>

<input
    type="radio"
    name="color"
    value="green"
    checked={color === "green"}
    onChange={handleChange}
/>

<input
    type="radio"
    name="color"
    value="blue"
    checked={color === "blue"}
    onChange={handleChange}
/>
```

Az eseménykezelő:

```jsx
function handleChange(event) {
    setColor(event.target.value);
}
```

---

# 5. Miért használjuk a `checked` tulajdonságot?

A radio button esetében nem ezt használjuk:

```jsx
value = { color };
```

hanem:

```jsx
checked={color === "red"}
```

Például:

```jsx
checked={color === "red"}
```

akkor lesz `true`, ha:

```text
color = "red"
```

Ezért a React tudja, hogy melyik radio gomb legyen kijelölve.

```text
color = "red"

○ Piros   → checked = true
○ Zöld    → checked = false
○ Kék     → checked = false
```

---

# 6. A `name` szerepe

A radio buttonoknál fontos, hogy az összetartozó gombok azonos `name` értéket kapjanak:

```jsx
name = 'color';
```

Például:

```jsx
<input type="radio" name="color" value="red" />
<input type="radio" name="color" value="green" />
<input type="radio" name="color" value="blue" />
```

Ez jelzi, hogy ezek **egy radio csoportba tartoznak**, tehát egyszerre csak egy lehet kiválasztva.

---

# 7. Teljes radio button példa

```jsx
import { useState } from 'react';

function ColorForm() {
    const [color, setColor] = useState('');

    function handleChange(event) {
        setColor(event.target.value);
    }

    return (
        <div>
            <p>Válassz színt:</p>

            <label>
                <input
                    type="radio"
                    name="color"
                    value="red"
                    checked={color === 'red'}
                    onChange={handleChange}
                />
                Piros
            </label>

            <label>
                <input
                    type="radio"
                    name="color"
                    value="green"
                    checked={color === 'green'}
                    onChange={handleChange}
                />
                Zöld
            </label>

            <label>
                <input
                    type="radio"
                    name="color"
                    value="blue"
                    checked={color === 'blue'}
                    onChange={handleChange}
                />
                Kék
            </label>

            <p>Kiválasztott szín: {color}</p>
        </div>
    );
}
```

Ha a felhasználó a **Zöld** lehetőséget választja:

```text
color = "green"
```

és:

```text
Kiválasztott szín: green
```

jelenik meg.

---

# 8. Radio button és `textarea` egyetlen űrlapban

A kettőt természetesen együtt is használhatjuk.

```jsx
import { useState } from 'react';

function FeedbackForm() {
    const [rating, setRating] = useState('');
    const [message, setMessage] = useState('');

    function handleSubmit(event) {
        event.preventDefault();

        console.log({
            rating,
            message,
        });
    }

    return (
        <form onSubmit={handleSubmit}>
            <h3>Értékelés</h3>

            <label>
                <input
                    type="radio"
                    name="rating"
                    value="1"
                    checked={rating === '1'}
                    onChange={(event) => setRating(event.target.value)}
                />
                1 csillag
            </label>

            <label>
                <input
                    type="radio"
                    name="rating"
                    value="2"
                    checked={rating === '2'}
                    onChange={(event) => setRating(event.target.value)}
                />
                2 csillag
            </label>

            <label>
                <input
                    type="radio"
                    name="rating"
                    value="3"
                    checked={rating === '3'}
                    onChange={(event) => setRating(event.target.value)}
                />
                3 csillag
            </label>

            <textarea
                value={message}
                onChange={(event) => setMessage(event.target.value)}
                placeholder="Írd le a véleményed!"
            />

            <button type="submit">Küldés</button>
        </form>
    );
}
```

Az állapot:

```text
FeedbackForm
    │
    ├── rating
    │
    └── message
```

---

# 9. Közös `handleChange()` használata

Több mezőnél érdemes lehet egyetlen eseménykezelőt használni.

Például:

```jsx
const [form, setForm] = useState({
    rating: '',
    message: '',
});
```

Radio:

```jsx
<input
    type="radio"
    name="rating"
    value="1"
    checked={form.rating === '1'}
    onChange={handleChange}
/>
```

`textarea`:

```jsx
<textarea
    name="message"
    value={form.message}
    onChange={handleChange}
/>
```

Közös handler:

```jsx
function handleChange(event) {
    const { name, value } = event.target;

    setForm((previous) => ({
        ...previous,
        [name]: value,
    }));
}
```

Ez azért működik, mert mindkét elem rendelkezik:

```jsx
name;
value;
```

tulajdonsággal.

---

## Összefoglalás

### `textarea`

A szöveges tartalmat a `value` segítségével kezeljük:

```jsx
<textarea
    value={message}
    onChange={(event) => setMessage(event.target.value)}
/>
```

### Radio button

A kiválasztott állapotot a `checked` segítségével kezeljük:

```jsx
<input
    type="radio"
    name="color"
    value="red"
    checked={color === 'red'}
    onChange={(event) => setColor(event.target.value)}
/>
```

A legfontosabb különbség:

| Mező                | State összekapcsolása | Új érték kiolvasása    |
| ------------------- | --------------------- | ---------------------- |
| `input type="text"` | `value`               | `event.target.value`   |
| `textarea`          | `value`               | `event.target.value`   |
| `radio`             | `checked`             | `event.target.value`   |
| `checkbox`          | `checked`             | `event.target.checked` |

> **Tehát a `textarea` lényegében ugyanúgy kezelhető, mint egy szöveges `input`, míg a radio buttonnál a `checked` határozza meg, hogy az adott lehetőség ki van-e választva.**
