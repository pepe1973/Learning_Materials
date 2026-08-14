# Mit értünk `fejlesztői szerver` alatt `Vue.js` esetén?

A **fejlesztői szerver (development server)** egy olyan helyi szerver, amelyet a fejlesztés során használunk a Vue alkalmazás **futtatására, tesztelésére és fejlesztésére**.

Vue + Vite projekt esetén ezt általában a **Vite fejlesztői szervere** biztosítja.

> **A fejlesztői szerver lehetővé teszi, hogy a Vue alkalmazást a saját számítógépünkön, böngészőből futtatva fejlesszük.**

---

## 1. A fejlesztői szerver elindítása

Egy Vue projekt mappájában:

```bash
npm run dev
```

A `package.json` általában tartalmazza:

```json
{
    "scripts": {
        "dev": "vite"
    }
}
```

Ezért az:

```bash
npm run dev
```

lényegében ezt indítja:

```bash
vite
```

---

## 2. Mi történik indításkor?

A Vite elindít egy helyi HTTP-szervert.

Például:

```text
http://localhost:5173/
```

A böngészőben ezt megnyitva láthatjuk a Vue alkalmazást.

A folyamat:

```text
Vue projekt
    │
    ▼
npm run dev
    │
    ▼
Vite fejlesztői szerver
    │
    ▼
localhost:5173
    │
    ▼
Böngésző
    │
    ▼
Vue alkalmazás
```

---

# 3. Miért van szükség rá?

A fejlesztői szerver több feladatot is ellát.

### 1. Kiszolgálja az alkalmazást

A böngésző HTTP-kéréseket küld:

```text
Böngésző
   │
   │ HTTP
   ▼
Vite
   │
   ▼
Vue alkalmazás
```

### 2. Feldolgozza a fejlesztéshez szükséges fájlokat

A Vite kezeli többek között:

- `.vue` fájlokat,
- JavaScript-modulokat,
- CSS-fájlokat,
- importokat,
- különböző frontend erőforrásokat.

### 3. Segíti a gyors fejlesztést

A Vite egyik fontos funkciója a **Hot Module Replacement (HMR)**.

---

# 4. Mi az a HMR?

A **HMR (Hot Module Replacement)** lehetővé teszi, hogy egy fájl módosítása után a változás **gyorsan megjelenjen a böngészőben**, anélkül, hogy minden alkalommal teljesen újra kellene indítani az alkalmazást.

Például módosítjuk:

```vue
<h1>Hello Vue!</h1>
```

erre:

```vue
<h1>Hello Péter!</h1>
```

A fájl mentése után a Vite érzékeli a változást, és frissíti a megfelelő részt.

```text
.vue fájl módosítása
        │
        ▼
       mentés
        │
        ▼
Vite érzékeli
        │
        ▼
HMR
        │
        ▼
böngésző frissül
```

Ez jelentősen felgyorsítja a fejlesztést.

---

# 5. Fejlesztői szerver ≠ production szerver

Fontos különbséget tenni.

### Fejlesztés közben

```bash
npm run dev
```

→ Vite fejlesztői szerver.

### Production alkalmazás készítésekor

```bash
npm run build
```

→ elkészül a production build, általában a:

```text
dist/
```

mappában.

A production buildet ezután egy valódi webszerver vagy hosting szolgáltatás szolgálhatja ki.

---

# 6. Példa a teljes fejlesztési folyamatra

```text
              Fejlesztő
                  │
                  │ módosítja
                  ▼
              src/App.vue
                  │
                  ▼
              Vite server
                  │
                  ▼
          http://localhost:5173
                  │
                  ▼
              Böngésző
```

Ha módosítjuk az `App.vue` fájlt:

```text
App.vue
  │
  ▼
Vite érzékeli a változást
  │
  ▼
HMR
  │
  ▼
Böngésző UI frissül
```

---

# 7. Miért „localhost”?

A fejlesztői szerver általában a saját számítógépünkön fut.

Ezért használjuk például:

```text
localhost:5173
```

A `localhost` lényegében a **saját számítógépünkre** hivatkozik.

A `5173` pedig a Vite által használt port egy gyakori alapértelmezett értéke.

---

## Összefoglalás

A **Vue fejlesztői szerver** egy helyi szerver, amely a fejlesztés alatt álló Vue alkalmazást kiszolgálja és a fejlesztő munkáját segítő funkciókat biztosít.

A legfontosabb parancs:

```bash
npm run dev
```

A folyamat:

```text
npm run dev
     ↓
Vite fejlesztői szerver
     ↓
localhost:5173
     ↓
Böngésző
     ↓
Vue alkalmazás
```

Legfontosabb tulajdonságai:

- helyben fut,
- kiszolgálja a Vue alkalmazást,
- kezeli a fejlesztéshez szükséges modulokat,
- támogatja a **HMR-t**,
- gyors visszajelzést ad a kód módosításakor.

**Röviden:**

> **A fejlesztői szerver a Vue alkalmazás fejlesztés közbeni helyi futtatási környezete, amelyet modern Vue projektekben jellemzően a Vite biztosít.**
