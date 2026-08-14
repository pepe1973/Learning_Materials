# Mire használható a `useEffect() hook`? (A végén feladatokkal!)

A **`useEffect()`** egy React Hook, amelyet akkor használunk, amikor a komponensnek a **renderelésen kívül valamilyen mellékhatást (side effectet)** kell végrehajtania.

Egyszerűen megfogalmazva:

> A `useEffect()` segítségével megadhatjuk, hogy egy komponens **mikor és milyen változás hatására hajtson végre egy műveletet**.

Tipikus felhasználási területei:

- API-kérések indítása
- adatok betöltése
- időzítők létrehozása
- eseményfigyelők feliratkozása
- külső erőforrások kezelése
- `document.title` módosítása
- komponenshez kapcsolódó erőforrások felszabadítása

---

# 1. A `useEffect()` alapvető szintaxisa

```jsx
useEffect(() => {
    // végrehajtandó művelet
}, []);
```

Először importálni kell:

```jsx
import { useEffect } from 'react';
```

Például:

```jsx
function App() {
    useEffect(() => {
        console.log('A komponens renderelődött.');
    }, []);

    return <h1>Hello React!</h1>;
}
```

---

# 2. Mi az a side effect?

A **side effect (mellékhatás)** olyan művelet, amely valamilyen, a komponens renderelésén kívüli hatással jár.

Például:

```jsx
document.title = 'React alkalmazás';
```

vagy:

```jsx
fetch('/api/books');
```

vagy:

```jsx
setInterval(() => {
    console.log('Tick');
}, 1000);
```

Ezek nem egyszerű JSX-generálások.

Ezért az ilyen műveletek kezelésére használhatjuk a `useEffect()` Hookot.

---

# 3. `useEffect()` és a renderelés kapcsolata

Fontos megérteni, hogy a `useEffect()` **a renderelés után fut le**.

Egyszerűsítve:

```text
State / Props változás
        ↓
   újrarenderelés
        ↓
     DOM frissítés
        ↓
    useEffect()
        ↓
 side effect végrehajtása
```

Például:

```jsx
function App() {
    const [count, setCount] = useState(0);

    useEffect(() => {
        console.log('Effect lefutott.');
    });

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Minden state-változás után új render történik, majd az effect is lefut.

---

# 4. Üres dependency array: `[]`

Az egyik leggyakoribb forma:

```jsx
useEffect(() => {
    console.log('Effect');
}, []);
```

A második paraméter a **dependency array**, vagyis függőségi tömb.

Az üres tömb azt jelenti, hogy az effectnek **nincs megadott függősége**.

Tipikusan egyszeri inicializálási feladatokra használjuk, például egy kezdeti adatbetöltésre:

```jsx
useEffect(() => {
    fetchBooks();
}, []);
```

---

# 5. Dependency array nélkül

Ha a második paramétert teljesen elhagyjuk:

```jsx
useEffect(() => {
    console.log('Effect');
});
```

akkor az effect **minden renderelés után** lefut.

Például:

```jsx
function App() {
    const [count, setCount] = useState(0);

    useEffect(() => {
        console.log('Render után');
    });

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Minden kattintás:

```text
kattintás
   ↓
state változik
   ↓
új render
   ↓
useEffect()
```

---

# 6. Függőség megadása

Az effecthez megadhatunk egy vagy több függőséget.

```jsx
useEffect(() => {
    console.log('count megváltozott');
}, [count]);
```

Ebben az esetben az effect akkor fut le, amikor a `count` értéke megváltozik.

Például:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    useEffect(() => {
        document.title = `Érték: ${count}`;
    }, [count]);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Ha:

```text
count = 0
```

akkor:

```text
Érték: 0
```

Ha a felhasználó kattint:

```text
count = 1
```

akkor:

```text
Érték: 1
```

lesz az oldal címe.

---

# 7. Több függőség

Több értéket is megadhatunk:

```jsx
useEffect(() => {
    // ...
}, [userId, language]);
```

Az effect akkor fut újra, ha a `userId` vagy a `language` értéke megváltozik.

```text
userId változik ──┐
                  ├──→ useEffect()
language változik ─┘
```

---

# 8. API-kérés `useEffect()` segítségével

Az egyik leggyakoribb felhasználás az adatok betöltése.

```jsx
function Books() {
    const [books, setBooks] = useState([]);

    useEffect(() => {
        fetch('/api/books')
            .then((response) => response.json())
            .then((data) => {
                setBooks(data);
            });
    }, []);

    return (
        <ul>
            {books.map((book) => (
                <li key={book.id}>{book.title}</li>
            ))}
        </ul>
    );
}
```

A folyamat:

```text
Komponens megjelenik
       ↓
useEffect()
       ↓
API-kérés
       ↓
adatok megérkeznek
       ↓
setBooks()
       ↓
state megváltozik
       ↓
új render
       ↓
könyvek megjelennek
```

---

# 9. Loading állapottal együtt

A `useEffect()` gyakran együtt használható `loading` és `error` state-tel.

```jsx
function Books() {
    const [books, setBooks] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    useEffect(() => {
        fetch('/api/books')
            .then((response) => {
                if (!response.ok) {
                    throw new Error('Sikertelen kérés');
                }

                return response.json();
            })
            .then((data) => {
                setBooks(data);
            })
            .catch((error) => {
                setError(error.message);
            })
            .finally(() => {
                setLoading(false);
            });
    }, []);

    if (loading) {
        return <p>Betöltés...</p>;
    }

    if (error) {
        return <p>Hiba: {error}</p>;
    }

    return (
        <ul>
            {books.map((book) => (
                <li key={book.id}>{book.title}</li>
            ))}
        </ul>
    );
}
```

Ez egy nagyon gyakori React-minta.

---

# 10. `useEffect()` és időzítő

Az `setInterval()` is mellékhatás.

Például:

```jsx
useEffect(() => {
    const timer = setInterval(() => {
        console.log('Egy másodperc eltelt.');
    }, 1000);

    return () => {
        clearInterval(timer);
    };
}, []);
```

Itt két fontos rész van:

```jsx
setInterval(...)
```

létrehozza az időzítőt.

A:

```jsx
return () => {
    clearInterval(timer);
};
```

pedig **megszünteti**.

---

# 11. Cleanup – takarítás

A `useEffect()` visszaadhat egy függvényt:

```jsx
useEffect(() => {
    // beállítás

    return () => {
        // takarítás
    };
}, []);
```

Ezt **cleanup functionnek** nevezzük.

A cleanup feladata például:

- időzítő törlése,
- eseményfigyelő eltávolítása,
- kapcsolat lezárása,
- feliratkozás megszüntetése.

---

# 12. Eseményfigyelő kezelése

Például ablakméret figyelése:

```jsx
useEffect(() => {
    function handleResize() {
        console.log(window.innerWidth);
    }

    window.addEventListener('resize', handleResize);

    return () => {
        window.removeEventListener('resize', handleResize);
    };
}, []);
```

A folyamat:

```text
useEffect()
   ↓
feliratkozás
   ↓
resize események
   ↓
handleResize()

komponens megszűnik
   ↓
cleanup
   ↓
feliratkozás megszüntetése
```

Ez azért fontos, mert különben az eseményfigyelő feleslegesen tovább működhet.

---

# 13. `useEffect()` dependency array nélkül, üres tömbbel és függőségekkel

A három alapvető forma:

### 1. Dependency array nélkül

```jsx
useEffect(() => {
    // ...
});
```

**Minden renderelés után** lefut.

---

### 2. Üres dependency array

```jsx
useEffect(() => {
    // ...
}, []);
```

Tipikusan a komponens megjelenéséhez kapcsolódó egyszeri setuphoz használjuk.

---

### 3. Függőségekkel

```jsx
useEffect(() => {
    // ...
}, [count]);
```

Az effect akkor fut újra, amikor a `count` függőség értéke megváltozik.

---

# 14. Fontos: a `useEffect()` nem minden kódhoz szükséges

Gyakori kezdő hiba, hogy valaki minden művelethez `useEffect()`-et használ.

Például ehhez **nem szükséges**:

```jsx
function App() {
    const [name, setName] = useState('');

    const upperName = name.toUpperCase();

    return <p>{upperName}</p>;
}
```

Nem kell:

```jsx
useEffect(() => {
    // ...
}, [name]);
```

Az egyszerű számításokat közvetlenül is elvégezhetjük.

A `useEffect()` elsősorban akkor hasznos, amikor **a React komponensen kívüli rendszerrel vagy mellékhatással kell kapcsolatot kezelni**.

---

# 15. `useEffect()` és komponens életciklusa

A Hook segítségével bizonyos életciklus-jellegű feladatokat is kezelhetünk.

Egyszerűsítve:

```text
      Komponens
          │
          ▼
     megjelenik
          │
          ▼
      useEffect
          │
          ▼
     működés közben
          │
          ▼
   dependency változik
          │
          ▼
     effect újrafut
          │
          ▼
     komponens eltűnik
          │
          ▼
       cleanup
```

Ezért találkozhatunk a `useEffect()` kapcsán az **inicializálás**, **frissítés** és **eltávolítás** fogalmával is.

---

# 16. Egy összetett példa

Nézzünk egy olyan komponenst, amely:

- adatokat tölt be,
- loading állapotot kezel,
- hiba esetén üzenetet jelenít meg,
- cleanupot is használ.

```jsx
function Users() {
    const [users, setUsers] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    useEffect(() => {
        let cancelled = false;

        async function loadUsers() {
            try {
                const response = await fetch('/api/users');

                if (!response.ok) {
                    throw new Error('Nem sikerült betölteni az adatokat.');
                }

                const data = await response.json();

                if (!cancelled) {
                    setUsers(data);
                }
            } catch (error) {
                if (!cancelled) {
                    setError(error.message);
                }
            } finally {
                if (!cancelled) {
                    setLoading(false);
                }
            }
        }

        loadUsers();

        return () => {
            cancelled = true;
        };
    }, []);

    if (loading) {
        return <p>Betöltés...</p>;
    }

    if (error) {
        return <p>Hiba: {error}</p>;
    }

    return (
        <ul>
            {users.map((user) => (
                <li key={user.id}>{user.name}</li>
            ))}
        </ul>
    );
}
```

Ez már egy tipikus, valós alkalmazásban előforduló `useEffect()`-használat.

---

# 17. A legfontosabb tudnivalók

| Forma                          | Mikor fut az effect?                                                             |
| ------------------------------ | -------------------------------------------------------------------------------- |
| `useEffect(() => {})`          | Minden render után                                                               |
| `useEffect(() => {}, [])`      | A komponens megjelenése után                                                     |
| `useEffect(() => {}, [value])` | Amikor `value` megváltozik                                                       |
| `return () => {}`              | Cleanup, az effect újrafutása/komponens eltávolítása előtt a megfelelő esetekben |

A leggyakoribb felhasználási területek:

```text
useEffect()
   │
   ├── API-kérés
   ├── időzítő
   ├── eseményfigyelő
   ├── document.title
   ├── külső rendszer
   ├── feliratkozás
   └── cleanup
```

### Lényeg

> **A `useEffect()` Hook arra szolgál, hogy a React komponens rendereléséhez kapcsolódó mellékhatásokat kezeljük, például adatbetöltést, időzítőket, eseményfigyelőket vagy külső rendszerekkel való kapcsolatot. A dependency array határozza meg, hogy mikor fusson újra az effect, a cleanup function pedig lehetővé teszi a létrehozott erőforrások felszabadítását.**

---

# Gyakorló feladatok – megoldás nélkül

### 1. Egyszerű `useEffect()`

Hozz létre egy komponenst, amelyben a `useEffect()` kiírja a konzolra:

```text
A komponens betöltődött.
```

Az effect csak a komponens első megjelenésekor fusson le.

---

### 2. `document.title`

Készíts egy számlálót `useState()` segítségével.

A `useEffect()` segítségével állítsd be az oldal címét úgy, hogy mindig tartalmazza a számláló aktuális értékét.

Például:

```text
Számláló: 5
```

---

### 3. Effect dependencyvel

Legyen két state:

```text
count
name
```

Készíts olyan `useEffect()`-et, amely csak akkor fut le, amikor a `count` megváltozik.

A `name` megváltozása ne indítsa újra az effectet.

---

### 4. Időzítő

Készíts egy komponenst, amely egy `setInterval()` segítségével másodpercenként növeli egy számláló értékét.

A komponens eltávolításakor az időzítőt szüntesd meg cleanup segítségével.

---

### 5. Ablakméret figyelése

Készíts egy komponenst, amely megjeleníti a böngészőablak aktuális szélességét.

Használj `resize` eseményfigyelőt és `useEffect()`-et.

A komponens megszűnésekor távolítsd el az eseményfigyelőt.

---

### 6. Adatok betöltése API-ból

Készíts egy komponenst, amely a `useEffect()` segítségével lekér egy felhasználólistát egy API-ról.

A kapott adatokat tárold state-ben, majd `map()` segítségével jelenítsd meg.

---

### 7. Loading állapot

Az előző feladatot egészítsd ki `loading` state-tel.

Az adatok betöltése alatt jelenjen meg:

```text
Betöltés...
```

Az adatok megérkezése után jelenjen meg a lista.

---

### 8. Error állapot

Egészítsd ki az API-kérést `error` state-tel.

Sikertelen kérés esetén jelenjen meg:

```text
Hiba történt az adatok betöltése közben.
```

---

### 9. Felhasználó azonosító alapján

Legyen:

```jsx
const [userId, setUserId] = useState(1);
```

A `useEffect()` töltsön be egy felhasználót a `userId` alapján.

Ha a `userId` megváltozik, az effect kérje le az új felhasználó adatait.

---

### 10. Komplex adatbetöltő komponens

Készíts egy React komponenst, amely:

- `useState()` segítségével tárolja az adatokat,
- `useEffect()` segítségével tölti be az adatokat,
- `loading` állapotot kezel,
- `error` állapotot kezel,
- sikeres betöltés után listát jelenít meg,
- `map()` segítségével rendereli a listaelemeket,
- az API-kéréshez tartozó mellékhatást megfelelően kezeli.

A cél egy olyan komponens elkészítése, amelyben együtt használod:

```text
useState()
useEffect()
fetch()
loading
error
map()
cleanup
```

és közben megérted, hogy **mikor és miért fut le az effect**.
