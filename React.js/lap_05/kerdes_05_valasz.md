# Mi a `loading állapot` és mi az `error állapot` `React.js` esetén?

A **loading állapot** és az **error állapot** olyan állapotváltozók, amelyeket főleg **aszinkron műveletek**, például API-kérések során használunk.

A két állapot segítségével a felhasználónak meg tudjuk mutatni, hogy:

- az adatbetöltés még folyamatban van-e,
- történt-e hiba,
- vagy sikeresen megérkeztek-e az adatok.

---

## 1. Loading állapot

A **loading** azt jelzi, hogy egy művelet, például egy API-kérés **még folyamatban van**.

Általában boolean értéket használunk:

```jsx
const [loading, setLoading] = useState(false);
```

Jelentése:

```text
loading = false
    ↓
nincs folyamatban betöltés

loading = true
    ↓
a betöltés folyamatban van
```

### Példa

```jsx
function App() {
    const [loading, setLoading] = useState(true);

    return <div>{loading && <p>Betöltés...</p>}</div>;
}
```

Ha:

```jsx
loading = true;
```

akkor megjelenik:

```text
Betöltés...
```

Ha:

```jsx
loading = false;
```

akkor a `Betöltés...` szöveg eltűnik.

---

# 2. Miért van szükség loading állapotra?

Tegyük fel, hogy egy React alkalmazás adatokat kér egy szervertől:

```text
React alkalmazás
      │
      │ API-kérés
      ▼
   Szerver
      │
      │ adatok
      ▼
React alkalmazás
```

A válasz nem feltétlenül érkezik meg azonnal.

Ez idő alatt a felhasználónak érdemes jelezni:

```text
Adatok betöltése...
```

Például:

```jsx
{
    loading && <p>Adatok betöltése...</p>;
}
```

Akár egy töltésjelző komponenst is megjeleníthetünk:

```jsx
{
    loading && <LoadingSpinner />;
}
```

---

# 3. Error állapot

Az **error állapot** azt jelzi, hogy az aszinkron művelet során **hiba történt**.

Például:

```jsx
const [error, setError] = useState(null);
```

Kezdetben:

```text
error = null
```

ami azt jelenti, hogy jelenleg nincs hiba.

Ha hiba történik:

```jsx
setError('Nem sikerült betölteni az adatokat.');
```

akkor:

```text
error = "Nem sikerült betölteni az adatokat."
```

---

## 4. Error megjelenítése

A `&&` operátorral:

```jsx
{
    error && <p>{error}</p>;
}
```

Ha nincs hiba:

```text
error = null
    ↓
nem jelenik meg semmi
```

Ha van hiba:

```text
error = "Nem sikerült betölteni az adatokat."
    ↓
megjelenik a hibaüzenet
```

---

# 5. Loading és error együtt

Egy tipikus komponensben mindkettőt használjuk:

```jsx
function Users() {
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    return (
        <div>
            {loading && <p>Betöltés...</p>}

            {error && <p>{error}</p>}
        </div>
    );
}
```

De általában nem szeretnénk egyszerre megjeleníteni a betöltési és a normál tartalmat. Ezért gyakran ternáris operátort használunk.

---

# 6. Loading → error → adat

Egy egyszerű modell:

```text
       API-kérés
           │
           ▼
       LOADING
           │
      ┌────┴────┐
      │         │
    siker      hiba
      │         │
      ▼         ▼
    DATA      ERROR
```

Reactben például:

```jsx
function Users() {
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);
    const [users, setUsers] = useState([]);

    return (
        <div>
            {loading ? (
                <p>Betöltés...</p>
            ) : error ? (
                <p>{error}</p>
            ) : (
                <UserList users={users} />
            )}
        </div>
    );
}
```

Itt három állapotot különböztetünk meg:

### 1. Betöltés

```text
loading = true
```

→ `Betöltés...`

### 2. Hiba

```text
loading = false
error = "Hiba történt"
```

→ `Hiba történt`

### 3. Siker

```text
loading = false
error = null
```

→ `UserList`

---

# 7. Valós API-kérés esetén

Például:

```jsx
useEffect(() => {
    async function fetchUsers() {
        setLoading(true);
        setError(null);

        try {
            const response = await fetch('https://example.com/api/users');

            if (!response.ok) {
                throw new Error('Sikertelen kérés');
            }

            const data = await response.json();

            setUsers(data);
        } catch (err) {
            setError(err.message);
        } finally {
            setLoading(false);
        }
    }

    fetchUsers();
}, []);
```

A folyamat:

```text
fetchUsers()
    │
    ├── setLoading(true)
    │
    ├── API-kérés
    │
    ├── siker → setUsers(data)
    │
    ├── hiba → setError(...)
    │
    └── finally → setLoading(false)
```

A `finally` azért hasznos, mert **akár sikeres, akár sikertelen a kérés**, a betöltés végén a `loading` értéket vissza tudjuk állítani `false` értékre.

---

# 8. Miért külön state a loading és az error?

Mert két külön dolgot jelentenek.

```jsx
const [loading, setLoading] = useState(false);
const [error, setError] = useState(null);
```

A `loading` arra válaszol:

> **Folyamatban van még a művelet?**

Az `error` pedig:

> **Történt hiba?**

Ezért például teljesen normális állapot:

```text
loading = true
error = null
```

Ez azt jelenti:

> Még töltjük az adatokat, és egyelőre nincs hiba.

És:

```text
loading = false
error = "Hiba történt"
```

jelentése:

> A betöltés befejeződött, de sikertelen volt.

---

# 9. A három legfontosabb UI-állapot

Adatbetöltésnél gyakran ezt a három állapotot kezeljük:

| Állapot   | Mit jelent?                  | Mit jelenítünk meg? |
| --------- | ---------------------------- | ------------------- |
| `loading` | Adatok betöltése folyamatban | Loading jelző       |
| `error`   | Hiba történt                 | Hibaüzenet          |
| sikeres   | Adatok rendelkezésre állnak  | Adatok              |

Például:

```jsx
{
    loading ? (
        <Loading />
    ) : error ? (
        <ErrorMessage message={error} />
    ) : (
        <UserList users={users} />
    );
}
```

### Lényeg

> **A `loading` állapot azt jelzi, hogy egy aszinkron művelet még folyamatban van, az `error` állapot pedig azt jelzi, hogy a művelet során hiba történt. A kettő együtt lehetővé teszi, hogy a React alkalmazás megfelelő felületet jelenítsen meg a betöltés, a hiba és a sikeres adatbetöltés állapotában.**
