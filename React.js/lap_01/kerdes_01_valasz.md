# Mi a `React.js` és mire használható? (Rövid történelmi áttekintéssel)

A **React.js** egy nyílt forráskódú, JavaScript-alapú **frontend könyvtár**, amelyet elsősorban **felhasználói felületek (UI – User Interface)** és interaktív webalkalmazások készítésére használnak.

A React legfontosabb alapelve, hogy a felületet **újrafelhasználható komponensekből** építjük fel.

```text
React alkalmazás
      │
      ├── Komponens
      │     ├── Header
      │     ├── Navigation
      │     ├── Content
      │     └── Footer
      │
      └── Állapot (state)
```

A React nem egy komplett backend vagy full-stack rendszer, hanem elsősorban a **frontend réteg** megvalósítására szolgál.

---

# Mire használható?

Reacttel például készíthetünk:

- egyszerű weboldalakat,
- SPA-kat (Single Page Application),
- adminisztrációs felületeket,
- webáruházakat,
- dashboardokat,
- közösségi alkalmazások frontendjét,
- dinamikus űrlapokat,
- valós időben frissülő felületeket,
- REST API-val kommunikáló frontendeket.

Például egy könyvesbolt alkalmazás:

```text
React
  │
  ├── Könyvek listája
  ├── Könyv részletei
  ├── Új könyv
  ├── Könyv módosítása
  └── Könyv törlése
        │
        ▼
     REST API
        │
        ▼
     Backend
        │
        ▼
    Adatbázis
```

---

# A React legfontosabb fogalmai

A React megtanulásakor ezekkel fogsz találkozni:

1. **Component** – komponens
2. **JSX** – JavaScript XML
3. **Props** – adatok átadása komponensnek
4. **State** – komponens állapota
5. **Event handling** – eseménykezelés
6. **Hooks** – például `useState`, `useEffect`
7. **Conditional rendering** – feltételes megjelenítés
8. **List rendering** – listák megjelenítése
9. **Forms** – űrlapok
10. **Context** – adatok megosztása komponensek között
11. **Routing** – oldalak közötti navigáció
12. **API communication** – backenddel történő kommunikáció

---

# Mi az a komponens?

A React egyik legfontosabb fogalma a **komponens**.

Egy komponens egy önállóan kezelhető, újrafelhasználható UI-rész.

Például:

```jsx
function Welcome() {
    return <h1>Üdvözöllek!</h1>;
}
```

Majd:

```jsx
function App() {
    return (
        <div>
            <Welcome />
            <Welcome />
        </div>
    );
}
```

Ugyanazt a komponenst többször is felhasználhatjuk.

---

# Mi az a JSX?

A React gyakran használja a **JSX** szintaxist, amely lehetővé teszi, hogy HTML-szerű kódot írjunk JavaScriptben.

```jsx
const name = 'Péter';

function App() {
    return <h1>Hello, {name}!</h1>;
}
```

Fontos:

> A JSX nem HTML, hanem egy JavaScript-szintaxis-kiterjesztés, amelyből a build folyamat során JavaScript kód készül.

---

# Mi az a State?

A **state** a komponens aktuális állapotát reprezentálja.

Például egy számláló:

```jsx
import { useState } from 'react';

function Counter() {
    const [count, setCount] = useState(0);

    return <button onClick={() => setCount(count + 1)}>{count}</button>;
}
```

Ha a state megváltozik, React újrarendereli a szükséges felületet.

---

# Mi az a Virtual DOM?

A React történetileg egyik legismertebb koncepciója a **Virtual DOM**.

Egyszerűsítve:

```text
State változik
      ↓
React újraszámolja a UI-t
      ↓
Virtual DOM összehasonlítás
      ↓
Szükséges DOM-módosítások
      ↓
Böngésző megjeleníti
```

A modern React működése ennél összetettebb, ezért a Reactet ma már nem érdemes egyszerűen csak „Virtual DOM könyvtárként” definiálni.

---

# Rövid története

### 2011 – Facebook

A React fejlesztését a **Facebook** egyik mérnöke, **Jordan Walke** kezdte.

A cél az volt, hogy a Facebook egyre összetettebb és dinamikusabb felületeit könnyebben lehessen kezelni.

### 2012 – Instagram

Az Instagram frontendjében is elkezdték alkalmazni a Reactet.

### 2013 – Nyílt forráskód

A Reactet a Facebook **2013-ban nyílt forráskódúvá tette**, és bemutatta a JSConf US konferencián.

### 2015 – React Native

Megjelent a **React Native**, amely React-alapú fejlesztési modellt biztosít natív mobilalkalmazások készítéséhez.

### 2017 – React 16

A React 16 jelentős belső változást hozott a **Fiber** architektúrával.

### 2019 – Hooks

A React 16.8-cal megjelentek a **Hooks**, például:

```jsx
useState();
useEffect();
```

Ez jelentősen megváltoztatta a React komponensek fejlesztésének módját.

### 2022 – React 18

Megjelent a React 18, amely többek között a **concurrent rendering** lehetőségeit és az új root API-t vezette be.

### Napjainkban

A React ma az egyik legelterjedtebb frontend UI-technológia. A React köré egy jelentős ökoszisztéma épült, például routing, state management, tesztelési és full-stack keretrendszerek.

---

# React könyvtár vagy framework?

A Reactet hagyományosan **UI könyvtárnak (library)** nevezik, nem teljes értékű frameworknek.

Ennek oka, hogy a React elsősorban a **UI megjelenítésével és komponensekkel** foglalkozik.

Más feladatokhoz külön eszközöket használhatunk:

```text
React
 │
 ├── UI / komponensek
 │
 ├── React Router → routing
 │
 ├── Redux / Zustand → state management
 │
 └── Next.js → full-stack / SSR / routing stb.
```

Ez különbözteti meg például az **Angulartól**, amely sokkal több funkcionalitást biztosít beépítetten.

---

# React és a korábban tanult frontend fogalmak

A korábbi fogalmaidhoz kapcsolva:

```text
HTML
  ↓
DOM
  ↓
CSS
  ↓
JavaScript
  ↓
React
  ↓
Komponensek
  ↓
State / Props
  ↓
DOM frissítése
```

A React tehát **nem váltja ki a HTML-t, CSS-t és JavaScriptet**. Ezekre épül, és egy magasabb szintű komponensalapú fejlesztési modellt biztosít.

## Röviden

> **A React egy JavaScript-alapú frontend UI könyvtár, amely komponensek segítségével teszi lehetővé dinamikus, interaktív és újrafelhasználható felhasználói felületek készítését.**

A React tanulásához a korábban összeállított JavaScript-tanulási sorrendből különösen fontos a **függvények, objektumok, tömbmetódusok, destructuring, spread/rest, modulok, DOM, eseménykezelés, Promise és `async/await`** biztos ismerete.
