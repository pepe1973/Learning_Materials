# Mit értünk `fejlesztői szerver` alatt?

A **fejlesztői szerver (development server)** egy olyan helyi szerver, amelyet a fejlesztés során használunk az alkalmazás **futtatására, tesztelésére és fejlesztés közbeni kiszolgálására**.

React + Vite esetén például:

```bash
npm run dev
```

elindítja a Vite fejlesztői szerverét.

---

## Mi történik?

A parancs kiadása után a Vite elindít egy helyi HTTP-szervert, például:

```text
http://localhost:5173/
```

A folyamat:

```text
React forráskód
      │
      ▼
   Vite dev server
      │
      ▼
   localhost:5173
      │
      ▼
    Böngésző
```

A böngésző ezen keresztül éri el a React alkalmazást.

---

# Miért van rá szükség?

A React projekt fejlesztés közben nem egyszerűen úgy működik, hogy megnyitjuk az `index.html` fájlt:

```text
file:///C:/projektek/react-app/index.html
```

A modern frontend alkalmazásoknál szükség van egy fejlesztési környezetre, amely például:

- kiszolgálja a fájlokat,
- feldolgozza a JSX-et,
- kezeli a modulokat,
- újratölti az alkalmazást változtatáskor,
- jelzi a fordítási vagy futási hibákat.

---

# Hot Module Replacement

A fejlesztői szerver egyik nagyon hasznos szolgáltatása a **HMR (Hot Module Replacement)**.

Például módosítjuk:

```jsx
<h1>Hello React!</h1>
```

erre:

```jsx
<h1>Hello Péter!</h1>
```

A Vite észleli a változást, és a böngészőben frissíti a szükséges részt.

```text
Fájl módosítása
      ↓
Vite észleli
      ↓
HMR
      ↓
Böngésző frissül
```

Így nem kell minden apró változtatás után manuálisan újraindítani az alkalmazást.

---

# Fejlesztői szerver ≠ éles webszerver

Fontos különbség.

### Fejlesztés közben

```bash
npm run dev
```

↓

```text
Vite Development Server
        ↓
http://localhost:5173
```

### Éles alkalmazás készítésekor

Először:

```bash
npm run build
```

Ez létrehozza a buildelt alkalmazást, általában:

```text
dist/
```

Ezután a `dist` tartalmát egy **production webszerver** vagy hosting szolgáltatás szolgálhatja ki.

```text
src/
 ↓
Vite build
 ↓
dist/
 ↓
Production server
 ↓
Felhasználó böngészője
```

---

# A fejlesztői szerver és a backend szerver

A kettőt érdemes megkülönböztetni.

Egy React + Express alkalmazás fejlesztéskor például:

```text
                 Böngésző
                    │
          ┌─────────┴─────────┐
          ▼                   ▼
 localhost:5173          localhost:3000
          │                   │
          ▼                   ▼
    Vite dev server       Express
          │                   │
          │                   ▼
          │               Adatbázis
          │
       React
```

A **Vite fejlesztői szerver** elsősorban a frontend fejlesztését és kiszolgálását végzi.

Az **Express szerver** pedig a backend feladatokat, például:

- API-kat,
- üzleti logikát,
- adatbázis-műveleteket,
- hitelesítést.

---

## Röviden

> **A fejlesztői szerver egy fejlesztéshez használt helyi szerver, amely a frontend alkalmazást kiszolgálja, és olyan fejlesztést segítő funkciókat biztosít, mint a gyors újratöltés, a modulok kezelése és a hibák jelzése.**

React + Vite esetén a legfontosabb parancs:

```bash
npm run dev
```

és tipikusan ezt kapjuk:

```text
Vite
 ↓
Development Server
 ↓
http://localhost:5173
 ↓
Böngésző
```
