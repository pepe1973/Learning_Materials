# Mit értünk az `alkalmazás build-elése` alatt?

Az **alkalmazás build-elése** azt a folyamatot jelenti, amikor a fejlesztés során elkészített **forráskódból egy böngészőben futtatható, optimalizált production változatot készítünk**.

Vue.js esetén ezt modern projektekben jellemzően a **Vite** végzi.

> **Buildelés = a fejlesztői forráskód átalakítása és optimalizálása éles környezetben használható alkalmazássá.**

---

## 1. Fejlesztési és production változat

Fejlesztéskor például ilyen fájljaink vannak:

```text
src/
├── components/
│   └── Book.vue
├── App.vue
└── main.js
```

Ezeket a böngésző nem feltétlenül úgy használja, ahogy a fejlesztő megírta őket.

Buildeléskor:

```text
        Forráskód
           │
           ▼
         Vite
           │
           ▼
     feldolgozás
           │
           ▼
     optimalizálás
           │
           ▼
   Production build
```

---

# 2. Hogyan buildeljük a Vue alkalmazást?

A projekt könyvtárában:

```bash
npm run build
```

A `package.json` általában tartalmazza:

```json
{
    "scripts": {
        "dev": "vite",
        "build": "vite",
        "preview": "vite preview"
    }
}
```

Ezért:

```bash
npm run build
```

elindítja a:

```bash
vite build
```

folyamatot.

---

# 3. Mi történik buildeléskor?

A Vite többek között:

### Feldolgozza a forráskódot

Például:

```text
.vue
.js
.css
```

fájlokat.

### Feloldja a modulfüggőségeket

Például:

```javascript
import Book from './components/Book.vue';
```

A build rendszer követi és feldolgozza az importokat.

### Optimalizálja a kódot

A cél, hogy a böngészőnek a lehető legjobban használható fájlokat adjuk.

### Elkészíti a production fájlokat

Ezek általában a:

```text
dist/
```

mappába kerülnek.

---

# 4. A `dist` mappa

A build után például:

```text
dist/
├── index.html
└── assets/
    ├── index-abc123.js
    ├── index-def456.css
    └── logo-xyz789.svg
```

A `dist` tehát a **build eredménye**.

A fejlesztői forrás:

```text
src/
```

A production eredmény:

```text
dist/
```

Egyszerűen:

```text
src/
 │
 │ npm run build
 ▼
Vite
 │
 ▼
dist/
```

---

# 5. Miért más a production build?

Fejlesztés közben fontos:

- a gyors újratöltés,
- a hibakeresés,
- a fejlesztői információk,
- a gyors visszajelzés.

Production környezetben viszont inkább:

- kisebb fájlméret,
- jobb betöltési sebesség,
- optimalizált kód,
- hatékony erőforrás-kezelés

a cél.

Ezért a buildelt alkalmazás nem egyszerűen a `src` mappa lemásolása.

---

# 6. Minifikáció

A build egyik fontos része lehet a **minifikáció**.

Például fejlesztéskor:

```javascript
function add(a, b) {
    return a + b;
}

console.log(add(10, 20));
```

A production változatban a kód tömörebb formában jelenhet meg.

A cél:

```text
kevesebb karakter
      ↓
kisebb fájl
      ↓
gyorsabb letöltés
```

---

# 7. Fájlnév-hash

A build során gyakran ilyen fájlnevek keletkeznek:

```text
index-Bx3kP9.js
index-D7f4L2.css
```

A fájlnévben szereplő hash segíthet a **böngésző cache-elésének** kezelésében.

Ha a fájl tartalma megváltozik, általában a hash is változik:

```text
index-ABC123.js
        ↓
kód módosul
        ↓
index-XYZ789.js
```

A böngésző így felismeri, hogy új fájlról van szó.

---

# 8. Buildelés és fejlesztői szerver

Fontos megkülönböztetni:

### Fejlesztői futtatás

```bash
npm run dev
```

```text
src/
 ↓
Vite development server
 ↓
böngésző
```

### Production build

```bash
npm run build
```

```text
src/
 ↓
Vite build
 ↓
dist/
 ↓
production szerver
 ↓
felhasználó böngészője
```

---

# 9. A buildelt alkalmazás ellenőrzése

A production build elkészítése után a következő paranccsal helyileg meg is nézhetjük:

```bash
npm run preview
```

Ez nem új buildet készít, hanem a már elkészült `dist` tartalmat szolgálja ki egy helyi szerveren.

A folyamat:

```text
npm run build
      ↓
    dist/
      ↓
npm run preview
      ↓
böngésző
```

---

# 10. Miért fontos a build?

Egy Vue alkalmazás fejlesztői formában:

```text
src/
├── App.vue
├── main.js
├── components/
└── assets/
```

elsősorban **fejlesztésre alkalmas forráskód**.

A build után:

```text
dist/
├── index.html
└── assets/
    ├── *.js
    ├── *.css
    └── ...
```

kapunk egy olyan változatot, amelyet egy webszerverre vagy hosting szolgáltatásra telepíthetünk.

---

## Összefoglalás

A Vue alkalmazás buildelése:

```text
       Fejlesztői kód
            │
            ▼
          src/
            │
            ▼
      npm run build
            │
            ▼
           Vite
            │
     ┌──────┼───────┐
     │      │       │
  feldolgozás optimalizálás
     │      │       │
     └──────┼───────┘
            ▼
          dist/
            │
            ▼
     Production alkalmazás
```

**Röviden:**

> **A buildelés a Vue alkalmazás forráskódjának feldolgozása, optimalizálása és production környezetben használható fájlokká alakítása.**

A legfontosabb parancs:

```bash
npm run build
```

és az elkészült production változat jellemzően a **`dist/`** mappában található.
