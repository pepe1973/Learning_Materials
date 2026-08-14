# Mit értünk `virtuális DOM` alatt?

A **virtuális DOM (Virtual DOM)** a React által használt, **memóriában lévő reprezentációja a felhasználói felületnek**. Nem a böngésző valódi DOM-ja, hanem egy JavaScript-objektumokból felépülő belső reprezentáció.

A célja, hogy a React hatékonyan meg tudja határozni, **milyen változtatásokat kell elvégezni a valódi DOM-on**.

---

## Valódi DOM és virtuális DOM

### Valódi DOM

A böngésző a HTML-ből létrehozza a DOM-fát:

```text id="q5nj2g"
HTML
 │
 ▼
DOM
 │
 ├── html
 │    ├── head
 │    └── body
 │         ├── h1
 │         └── button
```

A valódi DOM-ot maga a böngésző kezeli.

### Virtuális DOM

A React a felhasználói felületnek egy memóriabeli reprezentációjával is dolgozik:

```text id="y7g5mb"
React komponensek
       │
       ▼
Virtuális DOM
       │
       ▼
Valódi DOM
```

---

# Egyszerű példa

Legyen egy számlálónk:

```jsx
function Counter() {
    const [count, setCount] = useState(0);

    return (
        <div>
            <h1>{count}</h1>
            <button onClick={() => setCount(count + 1)}>Növelés</button>
        </div>
    );
}
```

Kezdetben:

```text id="h6mb2g"
Virtuális DOM

div
├── h1 → "0"
└── button → "Növelés"
```

Ha megnyomjuk a gombot:

```text id="g04x9c"
count: 0 → 1
```

A React új UI-reprezentációt készít:

```text id="w58k3p"
Régi:                 Új:

div                   div
├── h1 "0"            ├── h1 "1"
└── button             └── button
```

A React észleli, hogy az eltérés lényegében:

```text
h1 tartalma:
"0" → "1"
```

és ennek megfelelő DOM-változtatást végez.

---

# Mi a reconciliation?

Ezt a folyamatot **reconciliationnek** nevezzük.

Egyszerűsítve:

```text id="6n3k4g"
State változik
      ↓
Új UI-reprezentáció
      ↓
Régi és új reprezentáció összevetése
      ↓
Eltérések meghatározása
      ↓
Szükséges DOM-módosítások
      ↓
Böngésző
```

A React célja tehát nem az, hogy minden state-változáskor az egész DOM-ot újra létrehozza.

---

# Miért hasznos?

A virtuális DOM egyik előnye, hogy a fejlesztőnek **nem kell minden UI-változást manuálisan lekövetnie a DOM-ban**.

Hagyományos JavaScript esetén például:

```javascript
const title = document.querySelector('#title');

title.textContent = count;
```

Reactben inkább:

```jsx
<h1>{count}</h1>
```

Azt mondjuk meg, **milyen legyen a UI az aktuális `count` alapján**, a DOM frissítését pedig a React kezeli.

Ez kapcsolódik a **deklaratív programozáshoz**:

> Nem azt mondjuk meg, hogyan módosítsa a DOM-ot, hanem azt deklaráljuk, hogy az adott állapotban hogyan nézzen ki a felület.

---

# Fontos pontosítás

A „virtuális DOM” kifejezést gyakran úgy magyarázzák, mintha a React egyszerűen:

> „készít egy másolatot a teljes DOM-ról, majd összehasonlítja a kettőt.”

Ez **túlzott leegyszerűsítés**.

A modern React belső működése összetettebb, és a React által használt **Fiber architektúra** fontos szerepet játszik a renderelés és a frissítések kezelésében.

Ezért pontosabb így fogalmazni:

> A Virtual DOM a felhasználói felület memóriabeli reprezentációjának koncepciója, amelyet a React a renderelési és reconciliation folyamat részeként használ a szükséges DOM-frissítések meghatározására.

---

# Virtuális DOM és valódi DOM

| Virtuális DOM                             | Valódi DOM                                   |
| ----------------------------------------- | -------------------------------------------- |
| Memóriabeli reprezentáció                 | A böngésző DOM-ja                            |
| React kezeli                              | A böngésző kezeli                            |
| JavaScript-adatszerkezetekhez kapcsolódik | DOM objektumokból áll                        |
| React renderelésében használatos          | A tényleges weboldalt reprezentálja          |
| Nem jelenik meg közvetlenül a képernyőn   | A böngésző ebből állítja elő a megjelenítést |

---

## A teljes kép

```text id="2m07gx"
        React komponens
              │
              ▼
         JSX / UI leírás
              │
              ▼
       React renderelés
              │
              ▼
     Memóriabeli reprezentáció
              │
              ▼
       Reconciliation
              │
              ▼
      Szükséges DOM-változások
              │
              ▼
          Valódi DOM
              │
              ▼
           Böngésző
              │
              ▼
        Képernyő / UI
```

### Röviden

**A virtuális DOM a React által használt memóriabeli UI-reprezentáció.** Segítségével a React a state vagy props változásakor meghatározhatja, hogy a valódi DOM-on milyen változtatások szükségesek, miközben a fejlesztő deklaratívan írhatja le a felhasználói felületet.
