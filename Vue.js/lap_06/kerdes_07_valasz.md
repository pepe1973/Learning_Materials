# Mire használható a `useMemo()` Hook?

A **`useMemo()`** egy React Hook, amelynek segítségével egy **számítás eredményét eltárolhatjuk (memoizálhatjuk)**, így Reactnek nem kell minden rendereléskor újra elvégeznie ugyanazt a költséges számítást.

Egyszerűen:

> **A `useMemo()` segítségével egy számítás eredményét megőrizhetjük, és csak akkor számíttathatjuk újra, amikor valamelyik megadott függőség megváltozik.**

---

# 1. A `useMemo()` alapvető szintaxisa

Először importáljuk:

```jsx
import { useMemo } from 'react';
```

Az alapvető forma:

```jsx
const result = useMemo(() => {
    // számítás
    return eredmeny;
}, [függőségek]);
```

Például:

```jsx
const double = useMemo(() => {
    return count * 2;
}, [count]);
```

Itt a `double` érték csak akkor számolódik újra, amikor a `count` megváltozik.

---

# 2. Miért lehet erre szükség?

Egy React komponens minden state- vagy props-változás miatt újrarenderelődhet.

Például:

```jsx
function App() {
    const [count, setCount] = useState(0);
    const [name, setName] = useState('');

    const result = expensiveCalculation(count);

    // ...
}
```

Ha csak a `name` változik:

```text
name változik
    ↓
új render
    ↓
expensiveCalculation(count)
    ↓
újra lefut
```

Pedig a `count` nem változott.

A `useMemo()` segítségével:

```jsx
const result = useMemo(() => {
    return expensiveCalculation(count);
}, [count]);
```

ilyenkor a React felhasználhatja a korábban kiszámított eredményt.

```text
count változik
    ↓
számítás újra

name változik
    ↓
korábbi eredmény használata
```

---

# 3. Egyszerű példa

```jsx
import { useMemo, useState } from 'react';

function App() {
    const [count, setCount] = useState(0);

    const double = useMemo(() => {
        return count * 2;
    }, [count]);

    return (
        <>
            <p>Count: {count}</p>
            <p>Dupla: {double}</p>

            <button onClick={() => setCount(count + 1)}>Növelés</button>
        </>
    );
}
```

Itt:

```jsx
useMemo(() => {
    return count * 2;
}, [count]);
```

a `count * 2` eredményét memoizálja.

---

# 4. Mit jelent a memoizálás?

A **memoizálás** egy optimalizálási technika.

Lényege:

```text
bemenet
   ↓
számítás
   ↓
eredmény
```

Az eredményt eltároljuk:

```text
bemenet → eredmény
```

Ha ugyanazok a bemeneti értékek maradnak, akkor nem feltétlenül kell újra elvégezni a számítást.

Például:

```text
count = 10
      ↓
10 × 2
      ↓
20
```

A React megjegyezheti:

```text
10 → 20
```

Ha egy másik state változik, de `count` továbbra is `10`, akkor a korábbi eredmény használható.

---

# 5. A dependency array szerepe

A `useMemo()` második paramétere nagyon fontos:

```jsx
const result = useMemo(() => {
    return calculate(a, b);
}, [a, b]);
```

Ez azt jelenti:

> A számítást akkor kell újra elvégezni, ha `a` vagy `b` megváltozik.

Ha egyik sem változik:

```text
a ───────┐
         │
         ▼
       useMemo()
         │
b ───────┘
         │
         ▼
korábbi eredmény
```

---

# 6. Tömb szűrése

A `useMemo()` egyik gyakori gyakorlati használata a nagyobb tömbök szűrése.

```jsx
const filteredBooks = useMemo(() => {
    return books.filter((book) =>
        book.title.toLowerCase().includes(search.toLowerCase()),
    );
}, [books, search]);
```

A számítás csak akkor szükséges újra, ha:

```text
books
   vagy
search
```

megváltozik.

---

# 7. Rendezés

Tegyük fel, hogy van egy könyvlista:

```jsx
const books = [
    { id: 1, title: 'JavaScript' },
    { id: 2, title: 'React' },
    { id: 3, title: 'Node.js' },
];
```

A lista rendezése:

```jsx
const sortedBooks = useMemo(() => {
    return [...books].sort((a, b) => a.title.localeCompare(b.title));
}, [books]);
```

A `books` változása nélkül a rendezést nem szükséges minden rendereléskor újra elvégezni.

---

# 8. Miért használjuk a `[...books]` másolatot?

Fontos, hogy a `sort()` módosítja az eredeti tömböt.

Ezért nem célszerű:

```jsx
books.sort(...)
```

hanem:

```jsx
[...books].sort(...)
```

Így létrehozunk egy másolatot, és azt rendezzük.

---

# 9. `useMemo()` és `useState()` kapcsolata

A `useMemo()` **nem state kezelésére szolgál**.

Ez:

```jsx
const [count, setCount] = useState(0);
```

állapotot kezel.

Ez:

```jsx
const double = useMemo(() => {
    return count * 2;
}, [count]);
```

pedig egy **számítás eredményét memoizálja**.

Egyszerűen:

```text
useState()
    ↓
állapot tárolása

useMemo()
    ↓
számítás eredményének megőrzése
```

---

# 10. `useMemo()` és `useRef()` közötti különbség

Ez is fontos.

### `useRef()`

```jsx
const ref = useRef(0);
```

Egy módosítható értéket tárol:

```jsx
ref.current = 10;
```

A változás nem okoz renderelést.

### `useMemo()`

```jsx
const result = useMemo(() => {
    return calculate(value);
}, [value]);
```

Egy **számítás eredményét** memoizálja.

Tehát:

```text
useRef()
   ↓
érték megőrzése

useMemo()
   ↓
számítás eredményének megőrzése
```

---

# 11. `useMemo()` és komponensek

A `useMemo()` nem ugyanaz, mint a `React.memo()`.

A `useMemo()`:

```jsx
const result = useMemo(() => {
    // számítás
    return result;
}, [value]);
```

egy **értéket** memoizál.

A `React.memo()` pedig egy **komponens újrarenderelését** tudja optimalizálni bizonyos esetekben.

```text
useMemo()
   ↓
érték memoizálása

React.memo()
   ↓
komponens renderelésének optimalizálása
```

---

# 12. Mikor érdemes használni?

A `useMemo()` elsősorban akkor lehet hasznos, ha a számítás:

- sok adatot dolgoz fel,
- összetett,
- időigényes,
- gyakran történő újrarenderelés mellett feleslegesen újra lefutna.

Például:

```jsx
const filteredProducts = useMemo(() => {
    return products
        .filter(...)
        .sort(...)
        .map(...);
}, [products, search]);
```

---

# 13. Mikor NE használjuk?

Nem érdemes minden egyszerű számítást `useMemo()`-ba tenni.

Például:

```jsx
const double = count * 2;
```

teljesen megfelelő.

Nem feltétlenül kell:

```jsx
const double = useMemo(() => {
    return count * 2;
}, [count]);
```

A `useMemo()` maga is bizonyos többletkezeléssel jár, ezért **nem cél, hogy minden változót memoizáljunk**.

Jó szabály:

> **Először legyen helyes és egyszerű a kód, és csak akkor használjunk `useMemo()`-t, ha valóban szükség van az optimalizálásra.**

---

# 14. Egy összetettebb példa

Legyen egy terméklista:

```jsx
function Products({ products }) {
    const [search, setSearch] = useState('');
    const [sortAsc, setSortAsc] = useState(true);

    const filteredProducts = useMemo(() => {
        const filtered = products.filter((product) =>
            product.name.toLowerCase().includes(search.toLowerCase()),
        );

        return [...filtered].sort((a, b) => {
            if (sortAsc) {
                return a.name.localeCompare(b.name);
            }

            return b.name.localeCompare(a.name);
        });
    }, [products, search, sortAsc]);

    return (
        <>
            <input
                value={search}
                onChange={(event) => setSearch(event.target.value)}
            />

            <button onClick={() => setSortAsc(!sortAsc)}>Rendezés</button>

            <ul>
                {filteredProducts.map((product) => (
                    <li key={product.id}>{product.name}</li>
                ))}
            </ul>
        </>
    );
}
```

A `filteredProducts` csak akkor számolódik újra, ha valamelyik függőség megváltozik:

```text
products
search
sortAsc
```

---

# 15. Fontos: a `useMemo()` nem garantált gyorsítómechanizmus

A `useMemo()`-re nem úgy kell gondolni, hogy:

> „Ettől gyorsabb lesz minden React alkalmazás.”

Inkább:

> „Megengedjük a Reactnek, hogy megőrizze egy számítás eredményét, és bizonyos esetekben elkerülje annak felesleges újraszámítását.”

Ezért a `useMemo()` **optimalizációs eszköz**, nem pedig az alkalmazás működéséhez szükséges alapmechanizmus.

---

# 16. A működés összefoglalva

Például:

```jsx
const result = useMemo(() => {
    return expensiveCalculation(a);
}, [a]);
```

A React szempontjából:

```text
             render
                ↓
        a megváltozott?
          ↙          ↘
        igen          nem
         ↓             ↓
    új számítás    régi eredmény
         ↓             ↓
         └──────┬──────┘
                ↓
             result
```

---

# Összefoglalás

A `useMemo()`:

- **számítás eredményét memoizálja**,
- megőrzi az eredményt a renderelések között,
- a dependency array alapján dönti el, mikor kell újraszámolni,
- különösen költséges számításoknál lehet hasznos,
- gyakran használható tömbök **szűrésére és rendezésére**,
- nem state kezelésére való,
- nem kell minden egyszerű számításnál használni.

A legfontosabb szintaxis:

```jsx
const result = useMemo(() => {
    return expensiveCalculation(value);
}, [value]);
```

**Lényegében:**

> `useMemo()` → **„Ne számold újra ezt az értéket, amíg a számításhoz szükséges adatok nem változtak.”**

---

# Gyakorló feladatok – megoldás nélkül

### 1. Egyszerű számítás memoizálása

Hozz létre egy komponenst, amelyben van egy `count` state.

A `useMemo()` segítségével számítsd ki a `count` háromszorosát.

A számítás a `count` változásakor frissüljön.

---

### 2. Tömb szűrése

Hozz létre egy terméklistát, majd egy keresőmezőt.

A `useMemo()` segítségével szűrd ki azokat a termékeket, amelyek neve tartalmazza a keresési szöveget.

---

### 3. Tömb rendezése

Hozz létre egy könyvlistát.

A `useMemo()` segítségével rendezd a könyveket cím szerint ábécésorrendbe.

---

### 4. Szűrés és rendezés

Készíts egy terméklistát, amely:

- kereshető,
- név szerint rendezhető.

A szűrt és rendezett lista előállításához használj `useMemo()`-t.

---

### 5. Több state

Készíts egy komponenst két state-tel:

```text
count
name
```

Hozz létre egy költségesnek tekintett számítást `useMemo()` segítségével, amely csak akkor fusson újra, amikor a `count` változik.

Ellenőrizd konzol segítségével, hogy a `name` módosítása nem indítja újra a számítást.

---

### 6. Páros számok

Legyen egy számtömb:

```text
[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
```

A `useMemo()` segítségével állítsd elő csak a páros számokat tartalmazó tömböt.

---

### 7. Statisztika számítása

Készíts egy számokat tartalmazó tömböt.

`useMemo()` segítségével számítsd ki:

- az összeget,
- az átlagot,
- a legkisebb értéket,
- a legnagyobb értéket.

A számítás csak a tömb változásakor történjen meg.

---

### 8. Nagy lista keresése

Készíts egy legalább 1000 elemből álló tömböt.

Hozz létre egy keresőmezőt, amely alapján szűröd a listát.

A szűrést `useMemo()` segítségével valósítsd meg.

Konzol segítségével ellenőrizd, hogy mikor fut le a szűrés.

---

### 9. `useMemo()` és `useState()` összehasonlítása

Készíts egy komponenst, amelyben:

- `useState()` tárolja a keresési szöveget,
- `useMemo()` állítja elő a keresés eredményét.

Legyen egy másik state is, amely nincs kapcsolatban a kereséssel.

Vizsgáld meg, hogy ennek módosítása esetén újra lefut-e a keresési művelet.

---

### 10. Összetett terméklista

Készíts egy termékkezelő komponenst, amely:

- termékeket tartalmazó tömböt kezel,
- keresőmezővel rendelkezik,
- kategória alapján szűrhető,
- ár szerint rendezhető,
- növekvő és csökkenő sorrendet is támogat,
- a végső lista előállításához `useMemo()`-t használ.

A `useMemo()` dependency array-ébe csak azokat az értékeket tedd, amelyek valóban befolyásolják a számítás eredményét.
