# Hogyan tudjuk kezelni a több értékes `checkbox` input mezőket `React.js` esetén?

A **több kijelölt checkbox** kezelése fontos különbség a radio buttonhoz képest. Ilyenkor általában egy **tömbben tároljuk a kiválasztott értékeket**.

Tegyük fel, hogy a felhasználó több programozási nyelvet is kiválaszthat:

```text
☐ JavaScript
☐ Python
☐ C#
☐ Java
```

Itt egyszerre több checkbox is kijelölhető, ezért nem elegendő egyetlen `boolean` érték.

---

## 1. A kiválasztott értékek tömbben

```jsx
const [languages, setLanguages] = useState([]);
```

Kezdetben:

```text
languages = []
```

Ha a felhasználó kiválasztja a JavaScriptet:

```text
languages = ["JavaScript"]
```

Ha ezután a Pythont is:

```text
languages = ["JavaScript", "Python"]
```

---

# 2. Checkbox létrehozása

```jsx
<input
    type="checkbox"
    value="JavaScript"
/>
```

A checkbox értékét az `event.target.value` segítségével kapjuk meg.

Azt viszont, hogy **ki van-e jelölve**, az:

```jsx
event.target.checked;
```

adja meg.

---

# 3. Több checkbox kezelése

Egy teljes példa:

```jsx
import { useState } from 'react';

function Languages() {
    const [languages, setLanguages] = useState([]);

    function handleChange(event) {
        const { value, checked } = event.target;

        if (checked) {
            setLanguages((previous) => [...previous, value]);
        } else {
            setLanguages((previous) =>
                previous.filter((item) => item !== value),
            );
        }
    }

    return (
        <div>
            <label>
                <input
                    type="checkbox"
                    value="JavaScript"
                    checked={languages.includes('JavaScript')}
                    onChange={handleChange}
                />
                JavaScript
            </label>

            <label>
                <input
                    type="checkbox"
                    value="Python"
                    checked={languages.includes('Python')}
                    onChange={handleChange}
                />
                Python
            </label>

            <label>
                <input
                    type="checkbox"
                    value="C#"
                    checked={languages.includes('C#')}
                    onChange={handleChange}
                />
                C#
            </label>

            <p>Kiválasztva: {languages.join(', ')}</p>
        </div>
    );
}
```

---

# 4. Mi történik kijelöléskor?

Ha a felhasználó kijelöli a JavaScriptet:

```text
event.target.value
        ↓
   "JavaScript"

event.target.checked
        ↓
      true
```

Ezért:

```jsx
if (checked) {
    setLanguages((previous) => [...previous, value]);
}
```

A korábbi tömbhöz hozzáadjuk az új értéket.

Például:

```text
Régi:
["Python"]

Új:
["Python", "JavaScript"]
```

A `...previous` azért fontos, mert így **nem töröljük a korábban kiválasztott értékeket**.

---

# 5. Mi történik a kijelölés megszüntetésekor?

Ha a felhasználó leveszi a pipát a JavaScript mellől:

```text
checked = false
```

Ez az ág hajtódik végre:

```jsx
setLanguages((previous) => previous.filter((item) => item !== value));
```

Például:

```text
Régi:
["JavaScript", "Python", "C#"]

JavaScript eltávolítása:

["Python", "C#"]
```

A `filter()` egy új tömböt hoz létre, amelyből kimarad a megszüntetett érték.

---

# 6. Miért használjuk az `includes()` metódust?

A checkbox `checked` értékét a state alapján kell meghatározni:

```jsx
checked={languages.includes("JavaScript")}
```

Ha:

```text
languages = ["JavaScript", "Python"]
```

akkor:

```jsx
languages.includes('JavaScript');
```

eredménye:

```text
true
```

míg:

```jsx
languages.includes('C#');
```

eredménye:

```text
false
```

Így a React pontosan tudja, melyik checkbox legyen kijelölve.

---

# 7. A teljes működés

```text
              languages state
                    │
          ┌─────────┴─────────┐
          │                   │
          ▼                   ▼
    ["Python"]            checkboxok
                              │
                              │ checked
                              ▼
                         languages.includes()
                              │
                              ▼
                       kijelölt / nincs kijelölve
```

Amikor a felhasználó megváltoztat egy checkboxot:

```text
Checkbox
   │
   ▼
onChange
   │
   ▼
event.target
   │
   ├── value
   │
   └── checked
          │
          ▼
    setLanguages()
          │
          ▼
    state frissítése
          │
          ▼
     új renderelés
```

---

# 8. Több checkbox egy objektumban

Nagyobb űrlapoknál az összes formadatot egy state objektumban is tárolhatjuk:

```jsx
const [form, setForm] = useState({
    name: '',
    email: '',
    languages: [],
});
```

A checkbox kezelése:

```jsx
function handleLanguageChange(event) {
    const { value, checked } = event.target;

    setForm((previous) => ({
        ...previous,
        languages: checked
            ? [...previous.languages, value]
            : previous.languages.filter((item) => item !== value),
    }));
}
```

Ezután:

```jsx
<input
    type="checkbox"
    value="JavaScript"
    checked={form.languages.includes('JavaScript')}
    onChange={handleLanguageChange}
/>
```

---

# 9. Radio button, checkbox és textarea összehasonlítása

Így már jól látható a különbség:

| Mező                    | State típusa | Ellenőrzés   | Érték                  |
| ----------------------- | ------------ | ------------ | ---------------------- |
| `input text`            | string       | `value`      | `event.target.value`   |
| `textarea`              | string       | `value`      | `event.target.value`   |
| **radio**               | string       | `checked`    | `event.target.value`   |
| **checkbox – egyetlen** | boolean      | `checked`    | `event.target.checked` |
| **checkbox – több**     | tömb         | `includes()` | `event.target.value`   |

### Egyetlen checkbox

```jsx
const [accepted, setAccepted] = useState(false);

<input
    type="checkbox"
    checked={accepted}
    onChange={(event) => setAccepted(event.target.checked)}
/>;
```

State:

```text
true / false
```

### Több checkbox

```jsx
const [languages, setLanguages] = useState([]);
```

State:

```text
["JavaScript", "Python", "C#"]
```

---

## A legfontosabb minta több checkbox esetén

```jsx
function handleChange(event) {
    const { value, checked } = event.target;

    if (checked) {
        setValues((previous) => [...previous, value]);
    } else {
        setValues((previous) => previous.filter((item) => item !== value));
    }
}
```

**Lényeg:** ha egyszerre több checkbox értékét szeretnénk kezelni, akkor a kiválasztott értékeket általában **egy tömbben tároljuk**. Kijelöléskor hozzáadjuk az értéket a tömbhöz, a kijelölés megszüntetésekor pedig eltávolítjuk belőle.
