# Hogyan használjuk a `ternáris operátort` `React.js` esetén? (A végén feladatokkal!)

A **ternáris operátor** a JavaScript egyik feltételes kifejezése, amelyet Reactben nagyon gyakran használunk **feltételes renderelésre**.

Alakja:

```jsx
feltétel ? igaz_ág : hamis_ág;
```

Jelentése:

> Ha a feltétel igaz, az első kifejezés legyen az eredmény, egyébként a második.

Reactben ez különösen hasznos, mert a JSX-ben közvetlenül használható.

---

## 1. Egyszerű példa

```jsx
function App() {
    const isLoggedIn = true;

    return (
        <div>
            {isLoggedIn ? (
                <h1>Üdvözöllek!</h1>
            ) : (
                <h1>Kérlek, jelentkezz be!</h1>
            )}
        </div>
    );
}
```

Ha:

```jsx
isLoggedIn = true;
```

akkor:

```text
Üdvözöllek!
```

jelenik meg.

Ha:

```jsx
isLoggedIn = false;
```

akkor:

```text
Kérlek, jelentkezz be!
```

---

# 2. Egyszerű szöveg megjelenítése

Nem csak JSX elemeket adhatunk vissza.

```jsx
function App() {
    const age = 20;

    return <p>{age >= 18 ? 'Felnőtt' : 'Kiskorú'}</p>;
}
```

A ternáris operátor eredménye ebben az esetben egy szöveg.

---

# 3. Gomb megjelenítése feltétel alapján

```jsx
function App() {
    const isLoggedIn = true;

    return (
        <div>
            {isLoggedIn ? (
                <button>Kijelentkezés</button>
            ) : (
                <button>Bejelentkezés</button>
            )}
        </div>
    );
}
```

Itt a feltételtől függően másik gomb jelenik meg.

---

# 4. State-tel együtt

A ternáris operátor különösen hasznos state esetén.

```jsx
import { useState } from 'react';

function App() {
    const [isLoggedIn, setIsLoggedIn] = useState(false);

    return (
        <div>
            {isLoggedIn ? (
                <h2>Be vagy jelentkezve.</h2>
            ) : (
                <h2>Nem vagy bejelentkezve.</h2>
            )}

            <button onClick={() => setIsLoggedIn(!isLoggedIn)}>
                Állapot váltása
            </button>
        </div>
    );
}
```

A gomb megnyomásával változik a state, emiatt a React újrarendereli a komponenst, és a ternáris operátor másik ágát jeleníti meg.

---

# 5. `if` helyett ternáris operátor

A következő két megoldás hasonló eredményt ad.

### `if` használatával

```jsx
function App() {
    const isLoggedIn = true;

    if (isLoggedIn) {
        return <h1>Üdvözöllek!</h1>;
    }

    return <h1>Jelentkezz be!</h1>;
}
```

### Ternáris operátorral

```jsx
function App() {
    const isLoggedIn = true;

    return <h1>{isLoggedIn ? 'Üdvözöllek!' : 'Jelentkezz be!'}</h1>;
}
```

A ternáris megoldás különösen kényelmes, ha **két lehetőség közül kell választani JSX-ben**.

---

# 6. `&&` vagy ternáris operátor?

Fontos különbség van közöttük.

A `&&` akkor hasznos, ha valamit **vagy megjelenítünk, vagy nem**:

```jsx
{
    isLoggedIn && <button>Kijelentkezés</button>;
}
```

A ternáris operátor pedig akkor, ha **két lehetőség közül választunk**:

```jsx
{
    isLoggedIn ? (
        <button>Kijelentkezés</button>
    ) : (
        <button>Bejelentkezés</button>
    );
}
```

Tehát:

```text
&&
│
└── igaz → megjelenít
    hamis → semmit

? :
│
├── igaz → A
└── hamis → B
```

---

# 7. Több feltétel

Ternáris operátort egymásba is ágyazhatunk.

Például:

```jsx
function App() {
    const age = 25;

    return <p>{age < 13 ? 'Gyermek' : age < 18 ? 'Tinédzser' : 'Felnőtt'}</p>;
}
```

Az eredmény:

```text
Felnőtt
```

Ez azonban hamar nehezen olvashatóvá válhat.

Ha sok feltétel van, célszerűbb lehet `if`-et, `switch`-et vagy külön függvényt használni.

---

# 8. Ternáris operátor osztálynévnél

Nem csak elemek megjelenítésére használható.

Például:

```jsx
function Button() {
    const isActive = true;

    return <button className={isActive ? 'active' : 'inactive'}>Gomb</button>;
}
```

Ha `isActive` igaz:

```html
class="active"
```

ha hamis:

```html
class="inactive"
```

---

# 9. Ternáris operátor attribútumnál

Más JSX attribútumoknál is használható.

```jsx
<input disabled={isLoggedIn ? false : true} />
```

Ez azonban egyszerűsíthető:

```jsx
<input disabled={!isLoggedIn} />
```

Ezért nem érdemes feleslegesen ternáris operátort használni.

---

# 10. Loading állapot kezelése

Nagyon gyakori React alkalmazásokban:

```jsx
function Users() {
    const [loading, setLoading] = useState(true);

    return (
        <div>
            {loading ? <p>Betöltés...</p> : <p>Felhasználók betöltve.</p>}
        </div>
    );
}
```

Ez különösen hasznos API-hívásoknál.

---

# 11. Hiba vagy tartalom megjelenítése

Például:

```jsx
function Result() {
    const error = false;

    return (
        <div>
            {error ? (
                <p>Hiba történt!</p>
            ) : (
                <p>Az adatok sikeresen betöltődtek.</p>
            )}
        </div>
    );
}
```

---

# 12. Ternáris operátor listák esetén

A ternáris operátor `map()` használatakor is gyakran előkerül.

```jsx
const books = [
    { id: 1, title: 'Django', available: true },
    { id: 2, title: 'React', available: false },
];

function Books() {
    return (
        <ul>
            {books.map((book) => (
                <li key={book.id}>
                    {book.title} -
                    {book.available ? ' Elérhető' : ' Nem elérhető'}
                </li>
            ))}
        </ul>
    );
}
```

Eredmény:

```text
Django - Elérhető
React - Nem elérhető
```

---

# 13. Ternáris operátor formoknál

Az űrlapoknál is használható.

Például egy sikeres elküldés után más tartalmat jeleníthetünk meg:

```jsx
function Form() {
    const [submitted, setSubmitted] = useState(false);

    return (
        <div>
            {submitted ? (
                <p>Az űrlap sikeresen elküldve!</p>
            ) : (
                <form>
                    <input />
                    <button type="submit">Küldés</button>
                </form>
            )}
        </div>
    );
}
```

---

# 14. Zárójelek használata

Ha több JSX elemet szeretnénk visszaadni egy ágból, érdemes zárójeleket használni:

```jsx
{
    isLoggedIn ? (
        <div>
            <h2>Üdvözöllek!</h2>
            <button>Kijelentkezés</button>
        </div>
    ) : (
        <div>
            <h2>Nem vagy bejelentkezve.</h2>
            <button>Bejelentkezés</button>
        </div>
    );
}
```

A zárójelek nem a ternáris operátor sajátosságai, hanem a JSX több soros formázását teszik áttekinthetőbbé.

---

# 15. A legfontosabb szintaxis

Érdemes ezt az egy mintát nagyon jól megtanulni:

```jsx
{
    feltétel ? (
        // ha igaz
        <Komponens />
    ) : (
        // ha hamis
        <MásikKomponens />
    );
}
```

Például:

```jsx
{
    isLoggedIn ? <Dashboard /> : <Login />;
}
```

Ez azt jelenti:

> Ha a felhasználó be van jelentkezve, jelenítsd meg a `Dashboard` komponenst, egyébként pedig a `Login` komponenst.

---

# Összefoglalás

A ternáris operátor:

```jsx
feltétel ? igaz : hamis;
```

Reactben elsősorban **feltételes renderelésre** használjuk.

### Két lehetőség közötti választás:

```jsx
{
    isLoggedIn ? <Dashboard /> : <Login />;
}
```

### Szöveg választása:

```jsx
{
    isAdmin ? 'Admin' : 'Felhasználó';
}
```

### CSS-osztály választása:

```jsx
className={active ? "active" : "inactive"}
```

### Listában:

```jsx
{
    book.available ? 'Elérhető' : 'Nem elérhető';
}
```

A legfontosabb szabály:

> **Ha két lehetséges megjelenítés közül kell választani, a ternáris operátor általában jó választás. Ha csak egy elem feltételes megjelenítéséről van szó, gyakran egyszerűbb a `&&` operátor.**

---

# Gyakorló feladatok – megoldás nélkül

Az alábbi feladatoknál **ne használj `if` utasítást a JSX-ben**. Ahol feltételes megjelenítés szükséges, gyakorold a ternáris operátor használatát.

### 1. Bejelentkezési állapot

Hozz létre egy `isLoggedIn` state-et. Ha az értéke `true`, jelenjen meg:

```text
Üdvözöllek!
```

ellenkező esetben:

```text
Kérlek, jelentkezz be!
```

---

### 2. Életkor alapján

Legyen egy `age` változó. Ternáris operátor segítségével jelenítsd meg:

- 18 év felett: `Felnőtt`
- egyébként: `Kiskorú`

---

### 3. Aktív állapot

Legyen egy `isActive` boolean state. Jelenítsd meg:

- `Aktív`
- `Inaktív`

Az állapotot egy gombbal lehessen megváltoztatni.

---

### 4. Bejelentkezés/kijelentkezés gomb

Készíts olyan komponenst, amely:

- bejelentkezett állapotban `Kijelentkezés`
- kijelentkezett állapotban `Bejelentkezés`

feliratú gombot jelenít meg.

---

### 5. Loading állapot

Legyen egy `loading` state.

Ha `true`:

```text
Betöltés...
```

Ha `false`:

```text
Az adatok betöltődtek.
```

---

### 6. Hibaállapot

Legyen egy `hasError` boolean változó.

Ha igaz:

```text
Hiba történt!
```

Ha hamis:

```text
Minden rendben.
```

jelenjen meg.

---

### 7. Könyv elérhetősége

Készíts egy `book` objektumot:

```jsx
{
    title: "React",
    available: true
}
```

Jelenítsd meg a könyv címét és azt, hogy:

```text
Elérhető
```

vagy:

```text
Nem elérhető
```

---

### 8. Felhasználói szerepkör

Legyen:

```jsx
const role = 'admin';
```

Jelenítsd meg ternáris operátor segítségével:

- `Adminisztrátor`
- `Felhasználó`

---

### 9. Páros vagy páratlan

Legyen egy `number` változó.

Ha a szám páros:

```text
Páros
```

egyébként:

```text
Páratlan
```

jelenjen meg.

---

### 10. CSS osztály kiválasztása

Legyen egy `isActive` state.

A gomb:

```text
active
```

osztályt kapjon, ha aktív, és:

```text
inactive
```

osztályt, ha nem aktív.

---

### 11. Pontszám alapján

Legyen egy `score` változó.

Jelenítsd meg:

- legalább 50 pont → `Sikeres`
- 50 pont alatt → `Sikertelen`

---

### 12. Checkbox állapot

Készíts egy checkboxot és egy `accepted` state-et.

Ha be van jelölve:

```text
Elfogadtad a feltételeket.
```

Ha nincs:

```text
Még nem fogadtad el.
```

jelenjen meg.

---

### 13. Radio button és ternáris operátor

Készíts három radio buttont:

```text
Férfi
Nő
Egyéb
```

A kiválasztott érték alapján jelenítsd meg:

```text
Kiválasztott nem: ...
```

---

### 14. Adminisztrációs felület

Legyen egy `isAdmin` state.

Ha `true`, jelenjen meg:

```text
Adminisztrációs felület
```

és egy `Felhasználók kezelése` gomb.

Ha `false`, jelenjen meg:

```text
Nincs hozzáférésed.
```

---

### 15. Termék készlete

Legyen:

```jsx
const stock = 5;
```

Jelenítsd meg:

- ha `stock > 0` → `Raktáron`
- egyébként → `Elfogyott`

---

### 16. Jelszó hosszának ellenőrzése

Legyen egy password state.

Jelenítsd meg:

- legalább 8 karakter → `A jelszó megfelelő.`
- 8 karakternél rövidebb → `A jelszó túl rövid.`

---

### 17. Űrlap elküldési állapota

Legyen egy `submitted` state.

Ha `false`, jelenjen meg egy egyszerű űrlap.

Ha `true`, az űrlap helyett jelenjen meg:

```text
Köszönjük! Az űrlapot elküldtük.
```

---

### 18. Háromféle felhasználói állapot

Legyen:

```jsx
const status = 'loading';
```

A három lehetséges érték:

```text
loading
success
error
```

Többszörösen egymásba ágyazott ternáris operátorral jelenítsd meg:

- `loading` → `Betöltés...`
- `success` → `Sikeres betöltés!`
- `error` → `Hiba történt!`

---

### 19. Könyvek listája

Hozz létre egy tömböt több könyvvel. Minden könyv rendelkezzen:

```jsx
{
    title: "...",
    available: true
}
```

A `map()` segítségével jelenítsd meg a könyveket, és minden könyv mellett ternáris operátorral:

```text
Elérhető
```

vagy:

```text
Nem elérhető
```

---

### 20. Mini React alkalmazás

Készíts egy egyszerű React alkalmazást, amelyben:

- van egy név input,
- van egy életkor input,
- van egy checkbox az ÁSZF elfogadásához,
- van egy `Küldés` gomb,
- elküldés után egy `submitted` state változik.

A beküldés után ternáris operátor segítségével jelenítsd meg:

**Ha minden megfelelő:**

```text
Köszönjük, Péter! Az űrlapot elküldtük.
```

**Ha nincs elfogadva az ÁSZF:**

```text
Az ÁSZF elfogadása kötelező.
```

**Ha a név üres:**

```text
A név megadása kötelező.
```

A feladat célja, hogy az eddig tanult **state + input + checkbox + eseménykezelés + validáció + ternáris operátor** ismereteket együtt alkalmazd.
