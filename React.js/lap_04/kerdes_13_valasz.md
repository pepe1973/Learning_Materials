# Hogyan tudunk űrlapokat `validálni` és `hibákat megjeleníteni` `React.js` esetén?

# Űrlapok validálása és hibák megjelenítése Reactben

A Reactben az **űrlapvalidáció** azt jelenti, hogy ellenőrizzük, a felhasználó által megadott adatok megfelelnek-e a követelményeknek.

Például:

- kötelező-e a név,
- megfelelő formátumú-e az e-mail-cím,
- elég hosszú-e a jelszó,
- megegyezik-e két mező értéke,
- ki lett-e választva egy radio button,
- legalább egy checkbox ki lett-e jelölve.

A hibákat általában **state-ben tároljuk**, majd JSX segítségével megjelenítjük.

---

# 1. Egyszerű validáció

Nézzünk egy egyszerű bejelentkezési űrlapot:

```jsx
import { useState } from 'react';

function LoginForm() {
    const [email, setEmail] = useState('');
    const [error, setError] = useState('');

    function handleSubmit(event) {
        event.preventDefault();

        if (email.trim() === '') {
            setError('Az e-mail-cím megadása kötelező!');
            return;
        }

        setError('');

        console.log('Űrlap elküldve');
    }

    return (
        <form onSubmit={handleSubmit}>
            <input
                type="email"
                value={email}
                onChange={(event) => setEmail(event.target.value)}
            />

            {error && <p>{error}</p>}

            <button type="submit">Bejelentkezés</button>
        </form>
    );
}
```

Ha a felhasználó üresen hagyja az e-mail mezőt, akkor:

```text
Az e-mail-cím megadása kötelező!
```

jelenik meg.

---

# 2. Hogyan működik?

A folyamat:

```text
Felhasználó kitölti az űrlapot
            ↓
        onSubmit
            ↓
     handleSubmit()
            ↓
        validáció
            ↓
      ┌─────┴─────┐
      ↓           ↓
    hibás        helyes
      ↓           ↓
 setError()    feldolgozás
      ↓
 hiba megjelenítése
```

A hiba state-ben van:

```jsx
const [error, setError] = useState('');
```

Hiba esetén:

```jsx
setError('Az e-mail-cím megadása kötelező!');
```

Sikeres validáció után pedig:

```jsx
setError('');
```

---

# 3. Több mező validálása

Komolyabb űrlapnál több hiba is lehet egyszerre.

Ilyenkor célszerű egy **errors objektumban** tárolni a hibákat:

```jsx
const [errors, setErrors] = useState({});
```

Például:

```jsx
{
    name: "A név megadása kötelező!",
    email: "Érvénytelen e-mail-cím!"
}
```

---

# 4. Teljes példa

```jsx
import { useState } from 'react';

function RegisterForm() {
    const [form, setForm] = useState({
        name: '',
        email: '',
        password: '',
    });

    const [errors, setErrors] = useState({});

    function handleChange(event) {
        const { name, value } = event.target;

        setForm((previous) => ({
            ...previous,
            [name]: value,
        }));
    }

    function validate() {
        const newErrors = {};

        if (form.name.trim() === '') {
            newErrors.name = 'A név megadása kötelező!';
        }

        if (form.email.trim() === '') {
            newErrors.email = 'Az e-mail-cím megadása kötelező!';
        }

        if (form.password.length < 8) {
            newErrors.password =
                'A jelszónak legalább 8 karakteresnek kell lennie!';
        }

        return newErrors;
    }

    function handleSubmit(event) {
        event.preventDefault();

        const newErrors = validate();

        setErrors(newErrors);

        if (Object.keys(newErrors).length > 0) {
            return;
        }

        console.log('Űrlap elküldhető!');
    }

    return (
        <form onSubmit={handleSubmit}>
            <input
                name="name"
                value={form.name}
                onChange={handleChange}
                placeholder="Név"
            />

            {errors.name && <p>{errors.name}</p>}

            <input
                name="email"
                type="email"
                value={form.email}
                onChange={handleChange}
                placeholder="E-mail"
            />

            {errors.email && <p>{errors.email}</p>}

            <input
                name="password"
                type="password"
                value={form.password}
                onChange={handleChange}
                placeholder="Jelszó"
            />

            {errors.password && <p>{errors.password}</p>}

            <button type="submit">Regisztráció</button>
        </form>
    );
}
```

---

# 5. Mi történik a `validate()` függvényben?

A függvény elkészít egy új hibákat tartalmazó objektumot:

```jsx
const newErrors = {};
```

Ezután ellenőrzi az adatokat.

Például:

```jsx
if (form.name.trim() === '') {
    newErrors.name = 'A név megadása kötelező!';
}
```

Ha nincs hiba:

```text
newErrors = {}
```

Ha például a név és a jelszó hibás:

```text
newErrors = {
    name: "A név megadása kötelező!",
    password: "A jelszónak legalább 8 karakteresnek kell lennie!"
}
```

---

# 6. Hogyan döntjük el, hogy van-e hiba?

Ezt használhatjuk:

```jsx
Object.keys(newErrors).length > 0;
```

Az:

```jsx
Object.keys(newErrors);
```

visszaadja az objektum kulcsait.

Például:

```jsx
const errors = {
    name: 'Kötelező!',
    email: 'Hibás!',
};
```

akkor:

```jsx
Object.keys(errors);
```

eredménye:

```text
["name", "email"]
```

A hossz:

```text
2
```

Tehát van hiba.

---

# 7. Hiba megjelenítése JSX-ben

A Reactben gyakran használunk feltételes renderelést:

```jsx
{
    errors.email && <p>{errors.email}</p>;
}
```

Ez azt jelenti:

> Ha létezik `errors.email`, akkor jelenítsük meg.

Ha nincs hiba:

```text
errors.email = undefined
```

akkor a `<p>` nem jelenik meg.

---

# 8. Hiba megjelenítése közvetlenül a mező mellett

Ez általában felhasználóbarátabb:

```jsx
<label>
    E-mail:
    <input
        name="email"
        value={form.email}
        onChange={handleChange}
    />
</label>;

{
    errors.email && <p>{errors.email}</p>;
}
```

Így a felhasználó pontosan látja, melyik mezővel van probléma.

---

# 9. Hibás mező vizuális jelölése

A hibás mezőnek CSS-osztályt is adhatunk:

```jsx
<input
    name="email"
    value={form.email}
    onChange={handleChange}
    className={errors.email ? 'error' : ''}
/>
```

CSS:

```css
.error {
    border: 1px solid red;
}
```

Így a hibás mező vizuálisan is kiemelhető.

---

# 10. HTML beépített validációja

A böngésző saját validációs lehetőségeit is használhatjuk:

```jsx
<input
    type="email"
    required
/>
```

vagy:

```jsx
<input
    type="password"
    required
    minLength={8}
/>
```

Például:

```jsx
<input
    type="email"
    required
/>
```

a böngésző számára azt jelenti:

> Az input kitöltése kötelező, és e-mail formátumot várunk.

Ez hasznos, de összetettebb alkalmazásoknál gyakran szükség van saját React-validációra is.

---

# 11. Validáció gépelés közben

Nem feltétlenül kell megvárni az űrlap elküldését.

Ellenőrizhetünk például minden változáskor:

```jsx
function handleChange(event) {
    const { name, value } = event.target;

    setForm((previous) => ({
        ...previous,
        [name]: value,
    }));

    if (name === 'password' && value.length < 8) {
        setErrors((previous) => ({
            ...previous,
            password: 'Legalább 8 karakter szükséges!',
        }));
    }
}
```

Ezt azonban érdemes körültekintően használni, mert ha minden billentyűleütésnél hibát jelenítünk meg, az zavaró lehet.

---

# 12. Validáció `onBlur` eseménnyel

Gyakori megoldás, hogy akkor validálunk, amikor a felhasználó elhagyja a mezőt.

```jsx
<input
    name="email"
    value={form.email}
    onChange={handleChange}
    onBlur={handleBlur}
/>
```

Például:

```jsx
function handleBlur(event) {
    const { name, value } = event.target;

    if (name === 'email' && value.trim() === '') {
        setErrors((previous) => ({
            ...previous,
            email: 'Az e-mail-cím kötelező!',
        }));
    }
}
```

Ez általában kellemesebb felhasználói élményt biztosít, mint a minden karakter után történő validáció.

---

# 13. Kliensoldali és szerveroldali validáció

Ez nagyon fontos:

**A frontend validáció önmagában nem elegendő.**

Például:

```text
React alkalmazás
       │
       │ kliensoldali validáció
       ↓
      API
       │
       │ szerveroldali validáció
       ↓
   adatbázis
```

A frontend ellenőrzése elsősorban a **felhasználói élményt** javítja.

A backendnek azonban **újra ellenőriznie kell az adatokat**, mert a kliensoldali ellenőrzés megkerülhető.

---

# 14. Nagyobb alkalmazásokban

Nagyobb React alkalmazásoknál a validáció kézi megírása sok kódot eredményezhet.

Ilyenkor használhatunk form-kezelő és validációs könyvtárakat, például:

- React Hook Form
- Formik
- Zod
- Yup

Ezek segítségével összetettebb űrlapok validációja egyszerűbbé és strukturáltabbá tehető.

---

# Összefoglalás

Reactben az űrlapvalidáció tipikus menete:

```text
          Űrlap
            │
            ▼
       input adatok
            │
            ▼
        React state
            │
            ▼
        validáció
            │
       ┌────┴────┐
       ▼         ▼
     hibás      helyes
       │         │
       ▼         ▼
    errors    feldolgozás
       │
       ▼
 hiba megjelenítése
```

A legfontosabb React-minta:

```jsx
const [errors, setErrors] = useState({});

function handleSubmit(event) {
    event.preventDefault();

    const newErrors = validate();

    setErrors(newErrors);

    if (Object.keys(newErrors).length > 0) {
        return;
    }

    // Az adatok feldolgozása
}
```

**Lényegében tehát a validáció eredményét is state-ben tároljuk, és a JSX feltételes renderelésével jelenítjük meg a megfelelő hibaüzeneteket.**
