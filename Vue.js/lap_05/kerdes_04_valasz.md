# Mit értünk `feltételes komponens megjelenítés` alatt `React.js` esetén?

# Feltételes komponensmegjelenítés Reactben

A **feltételes komponensmegjelenítés** (conditional rendering) azt jelenti, hogy a React alkalmazás **egy adott feltétel teljesülésétől függően jelenít meg vagy rejt el egy komponenst vagy JSX-elemet**.

Egyszerűen:

> **A program állapota alapján eldöntjük, hogy mit lásson a felhasználó.**

Például egy bejelentkezett felhasználónak a profiloldalt, egy kijelentkezett felhasználónak pedig a bejelentkezési oldalt jelenítjük meg.

---

## 1. Egyszerű példa

```jsx
function App() {
    const isLoggedIn = true;

    return <div>{isLoggedIn && <Profile />}</div>;
}
```

Itt:

```jsx
isLoggedIn && <Profile />;
```

azt jelenti:

> Ha `isLoggedIn` igaz, jelenítsd meg a `Profile` komponenst.

Ha:

```jsx
isLoggedIn = true;
```

akkor:

```text
Profile
   ↓
megjelenik
```

Ha:

```jsx
isLoggedIn = false;
```

akkor:

```text
Profile
   ↓
nem jelenik meg
```

---

# 2. Két komponens közötti választás

A leggyakoribb eset, amikor két különböző komponenst szeretnénk megjeleníteni.

Erre használhatjuk a **ternáris operátort**:

```jsx
function App() {
    const isLoggedIn = true;

    return <div>{isLoggedIn ? <Dashboard /> : <Login />}</div>;
}
```

A React tehát:

```text
              isLoggedIn?
                  │
          ┌───────┴───────┐
          │               │
        true            false
          │               │
          ▼               ▼
     <Dashboard />      <Login />
```

---

# 3. Feltételes megjelenítés `&&` segítségével

Ha csak azt akarjuk eldönteni, hogy **megjelenjen-e valami**, akkor nagyon kényelmes a `&&`:

```jsx
function App() {
    const isAdmin = true;

    return (
        <div>
            <h1>Vezérlőpult</h1>

            {isAdmin && <AdminPanel />}
        </div>
    );
}
```

Ha `isAdmin` igaz, megjelenik:

```text
Vezérlőpult
AdminPanel
```

Ha hamis:

```text
Vezérlőpult
```

---

# 4. Feltételes megjelenítés `||` segítségével

A `||` általában nem komponens megjelenítésére, hanem **alapértelmezett érték megadására** használható.

Például:

```jsx
function User({ name }) {
    return <h2>{name || 'Ismeretlen felhasználó'}</h2>;
}
```

Ha:

```jsx
name = 'Péter';
```

akkor:

```text
Péter
```

Ha:

```jsx
name = '';
```

akkor:

```text
Ismeretlen felhasználó
```

---

# 5. Feltétel state alapján

A feltételes komponensmegjelenítés egyik legfontosabb alkalmazása a **state** használata.

```jsx
import { useState } from 'react';

function App() {
    const [isLoggedIn, setIsLoggedIn] = useState(false);

    return (
        <div>
            {isLoggedIn ? <Dashboard /> : <Login />}

            <button onClick={() => setIsLoggedIn(!isLoggedIn)}>
                Állapot váltása
            </button>
        </div>
    );
}
```

A gomb megnyomásakor a state megváltozik:

```text
false
  ↓
true
```

A React újrarendereli a komponenst, és a megjelenített komponens is megváltozik:

```text
<Login />
   ↓
<Dashboard />
```

---

# 6. Feltételes megjelenítés betöltés esetén

API-hívásoknál nagyon gyakori:

```jsx
function Users() {
    const loading = true;

    return <div>{loading ? <Loading /> : <UserList />}</div>;
}
```

Betöltés alatt:

```text
<Loading />
```

Betöltés után:

```text
<UserList />
```

jelenik meg.

---

# 7. Hiba kezelése

Ugyanez használható hibák esetén:

```jsx
function Users() {
    const error = true;

    return <div>{error ? <ErrorMessage /> : <UserList />}</div>;
}
```

A feltételtől függően:

```text
error = true
      ↓
<ErrorMessage />
```

vagy:

```text
error = false
      ↓
<UserList />
```

---

# 8. Több feltétel

Több állapot esetén egymásba ágyazott ternáris operátor is használható:

```jsx
function App() {
    const status = 'loading';

    return (
        <div>
            {status === 'loading' ? (
                <Loading />
            ) : status === 'error' ? (
                <ErrorMessage />
            ) : (
                <UserList />
            )}
        </div>
    );
}
```

Itt három lehetőség van:

```text
loading
   ↓
<Loading />

error
   ↓
<ErrorMessage />

egyéb
   ↓
<UserList />
```

Ha azonban túl sok feltételünk van, az egymásba ágyazott ternáris operátor gyorsan nehezen olvashatóvá válik. Ilyenkor célszerűbb lehet `if`, `switch` vagy külön komponens használata.

---

# 9. Mi történik valójában?

A feltételes renderelésnél nem arról van szó, hogy a React „elrejti” a komponenst.

A React a feltétel alapján eldönti, hogy **milyen elemek kerüljenek a renderelési eredménybe**.

Például:

```jsx
{
    isAdmin && <AdminPanel />;
}
```

ha `isAdmin` hamis, akkor az `AdminPanel` nem kerül bele az adott renderelés eredményébe.

Ez különbözik például egy CSS-es megoldástól:

```css
display: none;
```

A `display: none` esetén az elem továbbra is létezik a DOM-ban, csak nem látható. Feltételes renderelésnél az elem az adott renderelésben **nem kerül be a DOM-ba**.

---

# 10. A legfontosabb módszerek

| Megoldás | Használat                                       |     |                       |
| -------- | ----------------------------------------------- | --- | --------------------- |
| `&&`     | Megjelenít vagy nem jelenít meg valamit         |     |                       |
| `? :`    | Két lehetőség közül választ                     |     |                       |
| `if`     | Összetettebb logika                             |     |                       |
| `switch` | Több különböző eset kezelése                    |     |                       |
| `        |                                                 | `   | Alapértelmezett érték |
| `??`     | Alapértelmezett érték `null`/`undefined` esetén |     |                       |

---

## Összefoglalva

A **feltételes komponensmegjelenítés** a React egyik alapvető technikája:

```text
        Feltétel
           │
     ┌─────┴─────┐
     │           │
   igaz        hamis
     │           │
     ▼           ▼
  Komponens    másik
  megjelenik   komponens
```

Például:

```jsx
{
    isLoggedIn ? <Dashboard /> : <Login />;
}
```

A gyakorlatban a feltételes renderelés segítségével kezeljük többek között a **bejelentkezési állapotot, jogosultságokat, betöltési állapotot, hibákat, üres adatokat és különböző felhasználói felületeket**.
