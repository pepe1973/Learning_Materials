# Hogyan használjuk az `&&` és a `|| operátorokat` `React.js` esetén? (A végén feladatokkal!)

# A `&&` és `||` operátorok használata Reactben

A `&&` és `||` **JavaScript logikai operátorok**, tehát nem React-specifikusak. Reactben azonban nagyon gyakran használjuk őket **feltételes renderelésre**.

A legfontosabb különbség:

- `&&` → **akkor jelenítsünk meg valamit, ha egy feltétel igaz**
- `||` → **adjunk egy alapértelmezett értéket, ha az első érték hamis**

---

# 1. A `&&` operátor alapja

JavaScriptben:

```jsx
feltétel && érték;
```

Ha a feltétel igaz:

```text
true && érték
→ érték
```

Ha hamis:

```text
false && érték
→ false
```

Reactben a `false` nem jelenik meg a felületen, ezért ezt nagyon jól fel tudjuk használni feltételes renderelésre.

---

# 2. Egyszerű React példa

```jsx
function App() {
    const isLoggedIn = true;

    return <div>{isLoggedIn && <h1>Üdvözöllek!</h1>}</div>;
}
```

Ha:

```jsx
isLoggedIn = true;
```

akkor megjelenik:

```text
Üdvözöllek!
```

Ha:

```jsx
isLoggedIn = false;
```

akkor semmi nem jelenik meg.

---

# 3. Miért működik ez?

A JSX:

```jsx
{
    isLoggedIn && <h1>Üdvözöllek!</h1>;
}
```

lényegében ezt jelenti:

```text
Ha isLoggedIn igaz
       ↓
jelenítsd meg a <h1>-et

Ha isLoggedIn hamis
       ↓
ne jeleníts meg semmit
```

Ezért a `&&` kiváló olyan esetben, amikor:

> **Valamit vagy megjelenítünk, vagy nem jelenítünk meg.**

---

# 4. `&&` használata state-tel

```jsx
import { useState } from 'react';

function App() {
    const [isAdmin, setIsAdmin] = useState(false);

    return (
        <div>
            {isAdmin && <button>Adminisztráció</button>}

            <button onClick={() => setIsAdmin(!isAdmin)}>
                Állapot váltása
            </button>
        </div>
    );
}
```

Ha `isAdmin` igaz, megjelenik az adminisztrációs gomb.

---

# 5. Több feltétel `&&` segítségével

Több feltételt is összekapcsolhatunk:

```jsx
{
    isLoggedIn && isAdmin && <button>Adminisztráció</button>;
}
```

Ez csak akkor jelenik meg, ha:

```text
isLoggedIn = true
        ÉS
isAdmin = true
```

Tehát:

```text
true && true
→ megjelenik

true && false
→ nem jelenik meg

false && true
→ nem jelenik meg

false && false
→ nem jelenik meg
```

---

# 6. `&&` használata hibaüzenethez

Ez nagyon gyakori Reactben:

```jsx
{
    error && <p>{error}</p>;
}
```

Ha:

```jsx
error = '';
```

akkor nem jelenik meg semmi.

Ha:

```jsx
error = 'Hibás e-mail-cím!';
```

akkor:

```text
Hibás e-mail-cím!
```

jelenik meg.

---

# 7. `&&` használata loading állapotnál

```jsx
{
    loading && <p>Betöltés...</p>;
}
```

Ha:

```text
loading = true
```

akkor:

```text
Betöltés...
```

jelenik meg.

Ha:

```text
loading = false
```

akkor nem jelenik meg.

---

# 8. `&&` és tömbök

Például:

```jsx
{
    books.length > 0 && <p>Vannak könyvek.</p>;
}
```

Ha a tömb nem üres:

```text
books.length > 0
→ true
```

akkor megjelenik az üzenet.

Ha üres:

```text
books.length > 0
→ false
```

akkor nem jelenik meg.

---

# 9. A `||` operátor alapja

A `||` azt jelenti:

> **VAGY**

JavaScriptben:

```jsx
érték1 || érték2;
```

Ha az első érték truthy, akkor azt kapjuk vissza.

Ha az első érték falsy, akkor a második értéket.

Például:

```jsx
const name = '' || 'Ismeretlen';
```

eredménye:

```text
Ismeretlen
```

Mert az üres string falsy.

---

# 10. `||` használata Reactben alapértelmezett értékhez

Például:

```jsx
function User({ name }) {
    return <h2>Üdvözöllek, {name || 'Ismeretlen felhasználó'}!</h2>;
}
```

Ha:

```jsx
name = 'Péter';
```

akkor:

```text
Üdvözöllek, Péter!
```

Ha:

```jsx
name = '';
```

akkor:

```text
Üdvözöllek, Ismeretlen felhasználó!
```

---

# 11. `||` input értékénél

Például:

```jsx
const title = book.title || 'Nincs cím';
```

Majd:

```jsx
<h2>{title}</h2>
```

Ha a könyvnek nincs címe, akkor:

```text
Nincs cím
```

jelenik meg.

---

# 12. `||` és `&&` együtt

A két operátort együtt is használhatjuk.

```jsx
{
    isLoggedIn && <p>{name || 'Ismeretlen felhasználó'}</p>;
}
```

Ez azt jelenti:

1. Ha a felhasználó nincs bejelentkezve → semmi.
2. Ha be van jelentkezve → jelenítsük meg a nevét.
3. Ha nincs neve → használjuk az `"Ismeretlen felhasználó"` szöveget.

---

# 13. `&&` vagy `||`?

Fontos megkülönböztetni:

### `&&`

```jsx
{
    isAdmin && <AdminPanel />;
}
```

Jelentése:

> Ha admin, jelenítsd meg az `AdminPanel`-t.

### `||`

```jsx
{
    name || 'Ismeretlen';
}
```

Jelentése:

> Ha van `name`, használd azt, egyébként használd az `"Ismeretlen"` értéket.

---

# 14. `&&` vagy ternáris operátor?

Ez nagyon fontos az előző témához kapcsolódóan.

### `&&`

```jsx
{
    isLoggedIn && <Dashboard />;
}
```

Jelentése:

```text
igaz → Dashboard
hamis → semmi
```

### Ternáris:

```jsx
{
    isLoggedIn ? <Dashboard /> : <Login />;
}
```

Jelentése:

```text
igaz → Dashboard
hamis → Login
```

Tehát:

| Megoldás | Mire használjuk?               |     |                               |
| -------- | ------------------------------ | --- | ----------------------------- |
| `&&`     | Valamit megjelenítünk vagy nem |     |                               |
| `? :`    | Két lehetőség közül választunk |     |                               |
| `        |                                | `   | Alapértelmezett értéket adunk |

---

# 15. Fontos veszély: a `0`

A `&&` használatánál van egy gyakori probléma.

Például:

```jsx
{
    books.length && <p>Vannak könyvek.</p>;
}
```

Elsőre jónak tűnik, de ha:

```text
books.length = 0
```

akkor a React bizonyos esetekben a `0` értéket is megjeleníti.

Ezért jobb:

```jsx
{
    books.length > 0 && <p>Vannak könyvek.</p>;
}
```

Itt a feltétel ténylegesen boolean:

```text
0 > 0 → false
```

---

# 16. `||` és falsy értékek

A `||` nem csak az üres stringet tekinti hamisnak.

A JavaScriptben több **falsy** érték van, például:

```text
false
0
""
null
undefined
NaN
```

Ezért:

```jsx
const value = 0 || 100;
```

eredménye:

```text
100
```

Ez néha nem kívánatos.

Például ha a `0` valódi érték, akkor a `||` helyett gyakran jobb a **nullish coalescing operator (`??`)**:

```jsx
const value = 0 ?? 100;
```

eredménye:

```text
0
```

---

# 17. `||` és `??` különbsége

```jsx
const value = 0 || 100;
```

eredmény:

```text
100
```

Míg:

```jsx
const value = 0 ?? 100;
```

eredmény:

```text
0
```

A `??` csak akkor használja a második értéket, ha az első:

```text
null
```

vagy:

```text
undefined
```

Reactben ez különösen hasznos lehet API-ból érkező adatoknál.

---

# 18. Gyakorlati példa API-adatokkal

Tegyük fel:

```jsx
const user = {
    name: '',
    age: 0,
};
```

Megjelenítés:

```jsx
<h2>{user.name || 'Nincs név'}</h2>
```

Ez rendben van, mert az üres név helyett szeretnénk egy alapértelmezett szöveget.

Viszont:

```jsx
<p>{user.age || 'Nincs megadva'}</p>
```

esetén a `0` helyett `"Nincs megadva"` jelenik meg.

Ha a `0` érvényes érték:

```jsx
<p>{user.age ?? 'Nincs megadva'}</p>
```

jobb választás.

---

# 19. `&&`, `||` és `??` együtt

Egy React komponensben akár mindhárommal találkozhatunk:

```jsx
function User({ user }) {
    return (
        <div>
            {user && <h2>{user.name || 'Ismeretlen'}</h2>}

            <p>Életkor: {user?.age ?? 'Nincs megadva'}</p>
        </div>
    );
}
```

Itt:

- `&&` → csak akkor jelenítjük meg a nevet, ha van `user`
- `||` → ha nincs név, alapértelmezett szöveget használunk
- `??` → ha az életkor `null` vagy `undefined`, alapértelmezett szöveget használunk

---

# 20. Rövid összefoglaló

### `&&`

```jsx
{
    condition && <Component />;
}
```

**Ha igaz → megjelenik.
Ha hamis → nem jelenik meg.**

---

### `||`

```jsx
{
    value || 'Alapértelmezett érték';
}
```

**Ha az első érték truthy → azt használja.
Ha falsy → a másodikat.**

---

### `??`

```jsx
{
    value ?? 'Alapértelmezett érték';
}
```

**Csak `null` vagy `undefined` esetén használja a második értéket.**

---

### A három operátor összehasonlítása

```text
        Feltételes renderelés
                │
                ├── && → jelenítsd meg, ha igaz
                │
                ├── ? : → válassz két lehetőség közül
                │
                └── || → használj alapértelmezett értéket
```

---

# Gyakorló feladatok – megoldás nélkül

Az alábbi feladatok célja a **`&&`, `||` és `??` operátorok Reactben történő gyakorlása**. A feladatokat szándékosan megoldás nélkül adom meg.

### 1. Bejelentkezési üzenet

Készíts egy `isLoggedIn` state-et. Ha igaz, jelenjen meg:

```text
Üdvözöllek!
```

Használj `&&` operátort.

---

### 2. Adminisztrációs gomb

Legyen egy `isAdmin` boolean state. Az `Adminisztráció` gomb csak akkor jelenjen meg, ha a felhasználó adminisztrátor.

---

### 3. Hibaüzenet

Legyen:

```jsx
const [error, setError] = useState('');
```

Ha az `error` nem üres, jelenítsd meg az értékét egy `<p>` elemben.

---

### 4. Betöltési üzenet

Legyen egy `loading` state.

Ha `loading === true`, jelenjen meg:

```text
Betöltés...
```

A megoldáshoz használj `&&` operátort.

---

### 5. Könyvek száma

Legyen egy `books` tömb.

Ha legalább egy könyv van benne, jelenjen meg:

```text
Vannak könyvek.
```

Ügyelj arra, hogy üres tömb esetén ne jelenjen meg `0` a képernyőn.

---

### 6. Felhasználó neve

Legyen:

```jsx
const name = '';
```

Ha a név üres, jelenjen meg:

```text
Ismeretlen felhasználó
```

Használj `||` operátort.

---

### 7. Termék neve

Legyen egy `product` objektum:

```jsx
{
    name: "",
    price: 5000
}
```

Jelenítsd meg a termék nevét úgy, hogy hiányzó név esetén:

```text
Névtelen termék
```

jelenjen meg.

---

### 8. Több feltétel `&&` segítségével

Legyen:

```jsx
isLoggedIn;
isAdmin;
```

Csak akkor jelenjen meg:

```text
Adminisztrációs panel
```

ha **mindkettő igaz**.

---

### 9. Profil megjelenítése

Legyen egy `user` objektum.

Ha létezik a `user`, jelenítsd meg:

```text
Profil
```

Ha nincs `user`, ne jeleníts meg semmit.

Használj `&&` operátort.

---

### 10. Alapértelmezett e-mail-cím

Legyen:

```jsx
const email = '';
```

Jelenítsd meg az e-mail-címet, de ha nincs megadva, akkor:

```text
Nincs e-mail-cím
```

jelenjen meg.

---

### 11. Életkor és `||`

Legyen:

```jsx
const age = 0;
```

Vizsgáld meg, mi történik:

```jsx
age || 'Nincs megadva';
```

Ezután készíts olyan megoldást, amelyben a `0` valódi értékként jelenik meg.

---

### 12. Életkor és `??`

Használd a `??` operátort úgy, hogy:

- `null` esetén → `Nincs megadva`
- `undefined` esetén → `Nincs megadva`
- `0` esetén → `0`
- `18` esetén → `18`

jelenjen meg.

---

### 13. Bejelentkezett felhasználó neve

Készíts komponenst, amely csak akkor jeleníti meg:

```text
Felhasználó: Péter
```

ha van `user` objektum.

Ha van user, de nincs neve, használja:

```text
Felhasználó: Ismeretlen
```

szöveget.

---

### 14. Kosár

Legyen:

```jsx
const cart = [];
```

Ha van legalább egy termék a kosárban, jelenjen meg:

```text
A kosár tartalma
```

Ha üres, ne jelenjen meg semmi.

---

### 15. Értesítések

Legyen:

```jsx
const notifications = [];
```

Ha vannak értesítések, jelenjen meg:

```text
Új értesítések érkeztek!
```

Használj `&&` operátort.

---

### 16. Profil és admin funkció

Legyen:

```jsx
user;
isAdmin;
```

Az `Adminisztráció` gomb csak akkor jelenjen meg, ha:

- létezik a `user`,
- és `isAdmin` igaz.

Használj több `&&` operátort.

---

### 17. API-ból származó adatok

Készíts egy objektumot:

```jsx
const data = {
    title: '',
    description: null,
    count: 0,
};
```

Jelenítsd meg:

- `title` → hiány esetén `Nincs cím`
- `description` → `null` esetén `Nincs leírás`
- `count` → a `0` maradjon `0`

Használd megfelelően a `||` és `??` operátorokat.

---

### 18. Betöltés és hiba

Legyen:

```jsx
loading;
error;
```

Ha `loading` igaz, jelenjen meg:

```text
Betöltés...
```

Ha nincs betöltés, de van hiba:

```text
Hiba történt!
```

Ha egyik sem áll fenn, jelenjen meg:

```text
Sikeres betöltés!
```

Próbáld meg `&&` és `||` segítségével megoldani.

---

### 19. Több állapot egy komponensben

Készíts egy komponenst az alábbi state-ekkel:

```jsx
isLoggedIn;
isAdmin;
hasNotifications;
```

A következőket kezeld:

- ha nincs bejelentkezve → ne jelenjen meg admin gomb,
- ha admin → jelenjen meg az admin gomb,
- ha van értesítés → jelenjen meg az értesítési ikon.

Mindhárom feltételes megjelenítéshez használj `&&` operátort.

---

### 20. Mini React vezérlőpult

Készíts egy egyszerű vezérlőpultot a következő adatokkal:

```jsx
const user = {
    name: '',
    age: 0,
};

const isAdmin = true;
const notifications = [];
const error = '';
```

A feladat:

1. Jelenjen meg a felhasználó neve.
2. Hiányzó név esetén jelenjen meg az `Ismeretlen felhasználó`.
3. A `0` életkor maradjon `0`.
4. Admin esetén jelenjen meg az `Adminisztráció` gomb.
5. Értesítések esetén jelenjen meg az `Új értesítés!` üzenet.
6. Hiba esetén jelenjen meg a hibaüzenet.
7. A megfelelő helyeken használd a `&&`, `||` és `??` operátorokat.

**Cél:** a feladat végére tudd eldönteni, hogy egy adott helyzetben a `&&`, a `||`, a `??` vagy a ternáris `? :` operátor a megfelelő választás.
