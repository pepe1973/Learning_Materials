# Mit értünk `egyirányú adatfolyam` alatt?

Az **egyirányú adatfolyam (one-way data flow / unidirectional data flow)** egy olyan frontend architekturális elv, amely szerint az adatok **meghatározott irányban, jellemzően a szülő komponensből a gyermek komponens felé áramlanak**.

Egyszerűen:

> **Az adat egy meghatározott irányban halad a komponensek között, nem pedig tetszőlegesen oda-vissza.**

Ez különösen fontos a **React** és más komponensalapú frontend rendszerek esetében.

---

# 1. Az alapötlet

Tegyük fel, hogy van egy szülő és egy gyermek komponens:

```text id="z3f8bx"
Szülő komponens
       │
       │ adat
       ▼
Gyermek komponens
```

A szülő átad egy adatot a gyermeknek.

Reactben ezt általában **props** segítségével tesszük:

```jsx id="x8d4uk"
function Parent() {
    return <Child name="Péter" />;
}

function Child({ name }) {
    return <h1>Hello {name}!</h1>;
}
```

Az adat útja:

```text id="t3q9zp"
Parent
  │
  │ name="Péter"
  ▼
Child
```

Ez az **egyirányú adatfolyam** egyik legegyszerűbb példája.

---

# 2. Miért „egyirányú”?

Az adat alapvetően:

```text id="zj1g2s"
Szülő
  │
  ▼
Gyermek
```

irányban halad.

Nem úgy működik, hogy a gyermek közvetlenül átírja a szülő állapotát:

```text id="i9q9a4"
Szülő
  ▲
  │
  │ közvetlen módosítás
  │
Gyermek
```

A gyermek helyette **jelezheti a szülőnek**, hogy valamilyen esemény történt.

---

# 3. Adat lefelé, esemény felfelé

Ez egy nagyon fontos minta.

```text id="n5t5qv"
        Szülő
        │
        │ props
        ▼
     Gyermek
        │
        │ callback / esemény
        ▼
        Szülő
```

Első látásra úgy tűnhet, hogy az adat oda-vissza áramlik, de valójában más történik:

- az **adat lefelé** áramlik,
- az **esemény vagy jelzés felfelé** jut.

---

# 4. React példa

Tegyük fel, hogy van egy számláló.

A state a szülőben van:

```jsx id="ypsnwr"
function Parent() {
    const [count, setCount] = useState(0);

    return (
        <Child
            count={count}
            onIncrement={() => setCount(count + 1)}
        />
    );
}
```

A gyermek:

```jsx id="ojqvqc"
function Child({ count, onIncrement }) {
    return (
        <>
            <p>{count}</p>

            <button onClick={onIncrement}>+1</button>
        </>
    );
}
```

Az adatfolyam:

```text id="y00j4y"
          Parent
            │
            │ count
            ▼
          Child
```

A gomb megnyomásakor viszont:

```text id="f6j0h8"
          Parent
            │
            │ count
            ▼
          Child
            │
            │ onIncrement()
            ▼
          Parent
            │
            ▼
        state változás
```

A gyermek **nem módosítja közvetlenül** a `count` state-et.

A gyermek csak meghívja:

```javascript id="h2pjvi"
onIncrement();
```

A tényleges módosítást a szülő végzi:

```javascript id="q3xw2m"
setCount(count + 1);
```

---

# 5. Az adatfolyam teljes folyamata

A fenti példát részletesebben:

```text id="7k5wqi"
1. Parent state
      │
      │ count = 0
      ▼
2. Child megkapja propsként
      │
      ▼
3. Child megjeleníti
      │
      ▼
4. Felhasználó kattint
      │
      ▼
5. Child meghívja a callbacket
      │
      ▼
6. Parent módosítja a state-et
      │
      ▼
7. Új renderelés
      │
      ▼
8. Új count kerül a Child propsába
```

Tehát:

```text id="qg7h7m"
STATE
  │
  ▼
PROPS
  │
  ▼
COMPONENT
  │
  ▼
UI
  │
  │ esemény
  ▼
STATE MÓDOSÍTÁSA
  │
  ▼
ÚJ RENDER
```

---

# 6. Miért hasznos az egyirányú adatfolyam?

A legfontosabb előnye az, hogy **könnyebben követhetővé teszi az alkalmazás működését**.

Ha egy érték megváltozik, könnyebb megállapítani:

```text id="nqq6p5"
Honnan jött az adat?
        │
        ▼
Ki módosította?
        │
        ▼
Melyik komponens kapta meg?
        │
        ▼
Miért változott meg a UI?
```

Ez különösen nagy alkalmazásoknál fontos.

---

# 7. Egyirányú adatfolyam nélkül

Egy olyan rendszerben, ahol a komponensek tetszőlegesen módosíthatják egymás állapotát:

```text id="j8j8qz"
A ─────► B
▲        │
│        ▼
D ◄───── C
```

nehéz lehet megállapítani:

> Miért változott meg az adat?

Egy nagy alkalmazásban ez gyorsan átláthatatlanná válhat.

---

# 8. Egyirányú adatfolyam esetén

Az adatáramlás jobban meghatározott:

```text id="0j8i0b"
              App
               │
               ▼
            Parent
               │
             props
               │
               ▼
            Child
               │
             props
               ▼
        GrandChild
```

Az adat útja jól követhető:

```text id="yj0s7k"
Parent
  ↓
Child
  ↓
GrandChild
```

---

# 9. Egyirányú adatfolyam és state

A state általában valamelyik komponensben található:

```text id="uh5wqe"
Parent
 │
 └── state
```

A state-ből származó adat lefelé továbbadható:

```text id="8x2m39"
Parent
 │
 │ props
 ▼
Child
 │
 │ props
 ▼
GrandChild
```

Ha egy gyermek szeretné megváltoztatni a state-et, callbacken keresztül jelezhet:

```text id="8d4f8x"
Parent
 │
 │ state
 ▼
Child
 │
 │ callback
 ▼
Parent
 │
 ▼
state módosítása
```

---

# 10. Egyirányú adatfolyam és globális állapot

A globális állapot esetén is megmaradhat az egyirányú adatfolyam elve.

Például:

```text id="5t6xww"
              Global State
                   │
                   ▼
                Header
                   │
                   ▼
              Products
                   │
                   ▼
               Checkout
```

Egy komponens módosítást kezdeményez:

```text id="bhv6zo"
Product
   │
   │ addToCart()
   ▼
Global State
   │
   ├──────► Header
   │
   └──────► Checkout
```

A state megváltozik, majd a megfelelő komponensek megkapják az új állapotot.

---

# 11. Egyirányú adatfolyam és React

A React egyik alapvető filozófiája az egyirányú adatfolyam.

Tipikusan:

```text id="x8m0z5"
State
  │
  ▼
Props
  │
  ▼
Component
  │
  ▼
UI
```

A React komponens tehát az állapotból és a propsokból előállítja a felhasználói felületet.

Egyszerűsítve:

```text id="25jzlv"
UI = f(state, props)
```

Vagyis a UI az aktuális állapot és a komponensnek átadott adatok alapján alakul ki.

---

# 12. Egyirányú adatfolyam és kétirányú adatfolyam

Érdemes összehasonlítani.

### Egyirányú

```text id="qf8kpk"
Szülő
  │
  ▼
Gyermek
```

Az adatnak meghatározott iránya van.

### Kétirányú

```text id="f6w3qm"
Szülő
  ⇄
Gyermek
```

Az adatok módosítása közvetlenebbül történhet mindkét irányban.

A kétirányú adatbindingre klasszikus példa az Angular bizonyos használati módja, míg React alapvetően az egyirányú adatfolyamot követi.

---

# 13. Űrlapoknál is megfigyelhető

Reactben például egy input értékét a state tárolhatja:

```jsx id="c6f9vy"
const [name, setName] = useState('');

<input
    value={name}
    onChange={(e) => setName(e.target.value)}
/>;
```

Itt:

```text id="6cl1pw"
state
  │
  │ value
  ▼
<input>
  │
  │ onChange
  ▼
setName()
  │
  ▼
state
```

Ez elsőre körkörösnek tűnhet, de fontos megérteni:

**az adatfolyam továbbra is szabályozott.**

Az input eseményt generál, a state változását pedig a program kezeli.

---

# 14. Az egyirányú adatfolyam előnyei

### Átláthatóság

Könnyebb követni az adatok útját.

### Karbantarthatóság

Nagyobb alkalmazásokban is könnyebb megérteni a komponensek kapcsolatát.

### Hibakeresés

Könnyebb megkeresni, hol változott meg egy adat.

### Kiszámíthatóság

A komponens működése jobban meghatározható:

```text id="8wwv1g"
state + props
      │
      ▼
    UI
```

### Komponensek újrafelhasználhatósága

A komponensek gyakran egyszerűbben használhatók újra, ha a szükséges adatokat propsokon keresztül kapják.

---

# 15. Egy egyszerű könyves példa

Tegyük fel:

```text id="b5o1g3"
BooksPage
    │
    │ books
    ▼
BookList
    │
    │ book
    ▼
Book
```

Az adatok lefelé haladnak:

```text id="a7t3sd"
BooksPage
    ↓
BookList
    ↓
Book
```

Ha a `Book` komponensben van egy:

```text id="m7p1rj"
[Kedvenc]
```

gomb, akkor a gyermek nem közvetlenül módosítja a szülő állapotát.

Ehelyett egy callback segítségével jelez:

```text id="b8s7x2"
Book
 │
 │ onFavorite()
 ▼
BookList / BooksPage
 │
 ▼
state módosítása
```

Ezután az új állapot ismét lefelé áramlik:

```text id="y8g9o0"
state
  ↓
BooksPage
  ↓
BookList
  ↓
Book
```

---

# Összefoglalás

Az **egyirányú adatfolyam** azt jelenti, hogy a frontend alkalmazásban az adatoknak **meghatározott, jól követhető iránya van**.

A komponensalapú rendszerekben tipikusan:

```text id="f7nq9b"
             STATE
               │
               ▼
            SZÜLŐ
               │
             props
               ▼
           GYERMEK
               │
             props
               ▼
         UNOKA KOMPONENS
```

Ha egy gyermek szeretné megváltoztatni a szülőben lévő állapotot, általában **callbacken vagy eseményen keresztül jelez**, és a tényleges state-módosítás a megfelelő helyen történik.

A legfontosabb gondolat:

> **Az adat alapvetően lefelé, a szülőtől a gyermek felé áramlik, míg a gyermek a szülő felé eseménnyel vagy callbackkel jelezheti, hogy valamilyen változás történt.**

Ez az elv a **React komponensalapú architektúrájának egyik alapvető része**.
