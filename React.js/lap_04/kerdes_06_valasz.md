# Mit jelent a `Lifting State Up`?

A **Lifting State Up**, magyarul nagyjából **az állapot feljebb emelése**, egy gyakori React-minta.

Azt jelenti, hogy amikor **két vagy több gyermekkomponensnek ugyanazt az állapotot kell használnia**, akkor az állapotot a **közös szülőkomponensbe helyezzük át**.

> **Az állapotot oda emeljük fel, ahol az azt használó komponensek közös szülője található.**

---

## 1. Miért van erre szükség?

Tegyük fel, hogy van két komponensünk:

```text
        App
       /   \
      /     \
   ChildA  ChildB
```

A `ChildA` rendelkezik egy state-tel:

```jsx
const [value, setValue] = useState(0);
```

De a `ChildB`-nek is szüksége van ugyanennek az értéknek az ismeretére.

A probléma:

```text
ChildA
  │
  └── state
       │
       ✕
       │
ChildB
```

A testvérkomponensek között nincs közvetlen state-adatátadás.

---

# 2. Az állapot feljebb emelése

Az állapotot áthelyezzük a közös szülőbe:

```text
          App
       state + setter
        /         \
       ▼           ▼
   ChildA        ChildB
```

Az `App` kezeli az állapotot, a gyermekek pedig **propsokon keresztül** kapják meg.

---

# 3. Egyszerű példa

Legyen egy közös számláló:

```jsx
import { useState } from 'react';

function App() {
    const [count, setCount] = useState(0);

    return (
        <>
            <Display count={count} />
            <Button setCount={setCount} />
        </>
    );
}
```

A `Display` csak megjeleníti az értéket:

```jsx
function Display({ count }) {
    return <p>Érték: {count}</p>;
}
```

A `Button` pedig módosítja:

```jsx
function Button({ setCount }) {
    return (
        <button onClick={() => setCount((prev) => prev + 1)}>Növelés</button>
    );
}
```

Az adatfolyam:

```text
                  App
            ┌──────┴──────┐
            │             │
          count        setCount
            │             │
            ▼             ▼
        Display         Button
            │             │
            ▼             │
          megjelenít      │
                          │
                       módosít
                          │
                          └──────► App state
```

---

# 4. Mi történik kattintáskor?

Kezdetben:

```text
count = 0
```

A `Display` ezt kapja:

```jsx
<Display count={count} />
```

és megjeleníti:

```text
Érték: 0
```

A felhasználó megnyomja a gombot:

```jsx
setCount((prev) => prev + 1);
```

Az `App` state-je:

```text
0 → 1
```

Ezután az `App` újrarenderelődik, és az új értéket továbbadja:

```jsx
<Display count={count} />
```

A képernyőn:

```text
Érték: 1
```

jelenik meg.

---

# 5. Miért az állapotot emeljük fel?

Mert a közös szülő lesz az **állapot egyetlen forrása**.

Ezt gyakran úgy fogalmazzuk meg:

> **Single source of truth** – az adatnak egyetlen központi forrása van az adott komponensfán belül.

Például:

```text
             App
              │
          count = 5
              │
       ┌──────┴──────┐
       ▼             ▼
    Display        Button
       │             │
   megjelenít      módosít
```

Nem lesz külön `count` a `Display` és a `Button` komponensben.

---

# 6. Mi történne state lifting nélkül?

Ha mindkét komponens saját state-et használna:

```text
        App
       /   \
      ▼     ▼
 Display   Button
  count     count
```

akkor két különálló állapotunk lenne:

```text
Display count = 0
Button  count = 0
```

Ha a `Button` megváltoztatná:

```text
Button count = 1
```

a `Display` saját state-je továbbra is:

```text
Display count = 0
```

maradna.

Ez nem megfelelő, ha ugyanazt az adatot szeretnénk megosztani.

---

# 7. State lifting és props

A minta tulajdonképpen a React két alapvető mechanizmusát kapcsolja össze:

**1. State a szülőben**

```jsx
const [count, setCount] = useState(0);
```

**2. Adat továbbadása propsként**

```jsx
<Display count={count} />
```

**3. Setter továbbadása propsként**

```jsx
<Button setCount={setCount} />
```

Így az adatáramlás egyirányú marad:

```text
State
  │
  │ props
  ▼
Gyermek
```

A gyermek a szülőtől kapott setter segítségével jelezheti, hogy szeretné megváltoztatni az állapotot.

---

# 8. Egy gyakori példa: keresőmező

Tegyük fel, hogy van:

```text
          App
        /     \
       ▼       ▼
   SearchBox  BookList
```

A `SearchBox`-ban beírt keresési szöveget a `BookList`-nek is ismernie kell.

Ezért a state-et az `App`-ba emeljük:

```jsx
function App() {
    const [search, setSearch] = useState('');

    return (
        <>
            <SearchBox
                search={search}
                setSearch={setSearch}
            />

            <BookList search={search} />
        </>
    );
}
```

Így:

```text
                    App
                     │
                 search state
                /           \
               ▼             ▼
          SearchBox       BookList
               │
          módosítja
               │
               └──────► App
```

A `BookList` pedig az aktuális `search` alapján szűrheti a könyveket.

---

# 9. Mikor használjuk?

Érdemes state liftinget használni, amikor:

- két testvérkomponensnek ugyanarra az adatra van szüksége,
- több komponensnek kell ugyanazt az állapotot látnia,
- egy komponens módosítja az állapotot, egy másik pedig megjeleníti,
- szeretnénk elkerülni ugyanazon állapot több példányban való tárolását.

---

## Összefoglalás

A **Lifting State Up** lényege:

```text
Különálló state-ek
      ↓
Közös szülőbe emelés
      ↓
Egyetlen state
      ↓
Props segítségével továbbadás
```

Például:

```jsx
function App() {
    const [count, setCount] = useState(0);

    return (
        <>
            <Display count={count} />
            <Button setCount={setCount} />
        </>
    );
}
```

> **A state lifting tehát azt jelenti, hogy egy közös állapotot a használó komponensek legközelebbi közös szülőjébe helyezünk, majd az állapotot és szükség esetén a módosításához szükséges függvényt propsokon keresztül továbbadjuk a gyermekkomponenseknek.**
