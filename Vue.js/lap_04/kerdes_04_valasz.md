# Hogyan tudjuk az `állapotot frissíteni`? Mi a `previous state` szerepe?

# Hogyan tudjuk az állapotot frissíteni?

Reactben az állapotot a `useState()` által visszaadott **setter függvénnyel** frissítjük.

Az alapforma:

```jsx
const [state, setState] = useState(kezdetiÉrték);
```

Például:

```jsx
const [count, setCount] = useState(0);
```

Az állapot frissítése:

```jsx
setCount(10);
```

Ekkor a `count` új értéke `10` lesz.

---

## 1. Egyszerű érték frissítése

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(5)}>{count}</button>;
}
```

A:

```jsx
setCount(5);
```

azt jelenti:

```text
régi state     új state

    0    ───►    5
```

A React ezután újrarendereli a komponenst.

---

# 2. Az előző state alapján történő frissítés

Nagyon gyakori, hogy az új állapot értéke **az előző állapottól függ**.

Például számlálónál:

```jsx
setCount(count + 1);
```

Ez működhet, de ilyen esetekben ajánlottabb a **functional update**:

```jsx
setCount((previousCount) => previousCount + 1);
```

A `previousCount` az előző state értékét jelenti.

---

# 3. Mi az a previous state?

A **previous state** az állapot **korábbi értéke**, amelyből kiindulva létrehozzuk az új értéket.

Például:

```jsx
setCount((previousCount) => previousCount + 1);
```

Ha az aktuális érték:

```text
previousCount = 5
```

akkor:

```text
5 + 1 = 6
```

és az új state:

```text
count = 6
```

A folyamat:

```text
previous state
      │
      ▼
  számítás
      │
      ▼
  új state
```

---

# 4. Miért jobb a previous state használata?

Különösen akkor fontos, amikor **több state-frissítés történik egymás után**, vagy amikor az új érték az előző értéktől függ.

Például:

```jsx
setCount((previousCount) => previousCount + 1);
setCount((previousCount) => previousCount + 1);
setCount((previousCount) => previousCount + 1);
```

Ha kezdetben:

```text
count = 0
```

akkor az eredmény:

```text
0 → 1 → 2 → 3
```

Tehát:

```text
previousCount = 0 → új = 1
previousCount = 1 → új = 2
previousCount = 2 → új = 3
```

---

# 5. Miért lehet problémás a közvetlen `count` használata?

Például:

```jsx
setCount(count + 1);
setCount(count + 1);
setCount(count + 1);
```

Itt mindhárom sor az adott renderben rendelkezésre álló `count` értékre hivatkozik.

Ha:

```text
count = 0
```

akkor mindhárom kifejezés lényegében:

```text
0 + 1
```

eredményt próbál beállítani.

Ezért ilyen esetben a functional update a helyes megoldás:

```jsx
setCount((previousCount) => previousCount + 1);
setCount((previousCount) => previousCount + 1);
setCount((previousCount) => previousCount + 1);
```

---

# 6. Tömb frissítése previous state segítségével

Tegyük fel, hogy könyveket tárolunk:

```jsx
const [books, setBooks] = useState([]);
```

Új könyv hozzáadása:

```jsx
setBooks((previousBooks) => [...previousBooks, newBook]);
```

Itt:

```jsx
...previousBooks
```

megtartja a korábbi könyveket, majd hozzáadjuk az új könyvet:

```text
previousBooks
     │
     ├── könyv 1
     ├── könyv 2
     └── könyv 3
            +
         newBook
            │
            ▼
      új books tömb
```

---

# 7. Objektum frissítése

Például:

```jsx
const [user, setUser] = useState({
    name: 'Péter',
    age: 30,
});
```

Ha a nevet szeretnénk módosítani:

```jsx
setUser((previousUser) => ({
    ...previousUser,
    name: 'Anna',
}));
```

A:

```jsx
...previousUser
```

megtartja a korábbi tulajdonságokat, majd a `name` új értéket kap.

Eredmény:

```text
Régi objektum:
{
    name: "Péter",
    age: 30
}

        ↓

Új objektum:
{
    name: "Anna",
    age: 30
}
```

---

# 8. Mikor használjuk a previous state formát?

Egyszerű érték esetén:

```jsx
setName('Anna');
```

nincs szükség previous state-re, mert az új érték nem függ a régitől.

Viszont ha:

```jsx
setCount((previousCount) => previousCount + 1);
```

az új érték a korábbitól függ.

**Szabály:**

> Ha az új state értékét a korábbi state alapján számítjuk ki, használjunk functional update-et.

Példák:

```jsx
setCount((previous) => previous + 1);
```

```jsx
setItems((previous) => [...previous, newItem]);
```

```jsx
setUser((previous) => ({
    ...previous,
    name: 'Anna',
}));
```

---

# 9. A `previous` név nem kötelező

A `previousCount` csak egy változónév.

Írhatjuk:

```jsx
setCount((prev) => prev + 1);
```

vagy:

```jsx
setCount((oldValue) => oldValue + 1);
```

vagy akár:

```jsx
setCount((x) => x + 1);
```

A leggyakoribb elnevezések:

```jsx
prev;
previous;
prevState;
previousState;
```

---

# Összefoglalás

Az állapot frissítésének két alapvető módja van:

### 1. Közvetlenül megadjuk az új értéket

```jsx
setCount(10);
```

Ha az új érték **nem függ a régitől**, ez megfelelő.

### 2. A previous state alapján számítjuk ki

```jsx
setCount((previousCount) => previousCount + 1);
```

Ha az új érték **függ az előzőtől**, ezt érdemes használni.

A legfontosabb minta:

```jsx
setState((previousState) => {
    return újState;
});
```

Rövidebb formában:

```jsx
setState((previousState) => újState);
```

**Lényeg:** a `previous state` lehetővé teszi, hogy a React által biztosított **legutóbbi állapotértékből megbízhatóan számítsuk ki az új állapotot**. Ez különösen fontos több egymás utáni state-frissítésnél.
