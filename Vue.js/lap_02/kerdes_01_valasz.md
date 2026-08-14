# Hogyan kell létrehozni egy `Vue projektet`?

Egy modern **Vue.js projekt létrehozásához** ma leggyakrabban a **Vite**-ot használjuk. A Vue hivatalos projektlétrehozó eszköze a `create-vue`, amely Vite-alapú projektet hoz létre.

## 1. Előfeltétel: Node.js

Először telepítve kell lennie a **Node.js**-nek.

Ellenőrzés:

```bash
node -v
```

Az npm verziója:

```bash
npm -v
```

Ha mindkettő működik, folytathatjuk.

---

## 2. Vue projekt létrehozása

A projekt létrehozására használjuk:

```bash
npm create vue@latest
```

A parancs elindít egy interaktív beállítóprogramot.

Például:

```text
Project name:
> my-vue-app
```

Ezután különböző kérdéseket kapunk, például:

```text
Add TypeScript?          No
Add JSX Support?        No
Add Vue Router?         Yes
Add Pinia?              Yes
Add Vitest?             No
Add ESLint?             Yes
Add Prettier?           No
```

A válaszokat természetesen a projekt igényei szerint kell kiválasztani.

---

## 3. Belépés a projekt mappájába

Ha a projekt létrejött:

```bash
cd my-vue-app
```

---

## 4. Függőségek telepítése

Ezután:

```bash
npm install
```

Az npm a `package.json` alapján telepíti a projekt függőségeit.

Létrejön például:

```text
node_modules/
```

és a függőségek pontos verzióit tartalmazó:

```text
package-lock.json
```

is rendelkezésre áll.

---

## 5. Fejlesztői szerver indítása

A projekt elindítása:

```bash
npm run dev
```

A Vite elindítja a fejlesztői szervert, és általában egy ehhez hasonló címet kapunk:

```text
http://localhost:5173/
```

Ezt megnyitva a böngészőben láthatjuk a Vue alkalmazást.

---

# 6. A teljes folyamat

A leggyakoribb folyamat tehát:

```bash
npm create vue@latest
```

majd:

```bash
cd my-vue-app
```

majd:

```bash
npm install
```

végül:

```bash
npm run dev
```

Vagyis:

```text
Vue projekt létrehozása
        ↓
npm create vue@latest
        ↓
Projekt konfigurálása
        ↓
cd my-vue-app
        ↓
npm install
        ↓
npm run dev
        ↓
Fejlesztői szerver
        ↓
http://localhost:5173/
```

---

## 7. Miért nem `vue create`?

Régebbi Vue-tananyagokban találkozhatunk ezzel:

```bash
vue create my-project
```

Ez a **Vue CLI** megoldásához kapcsolódik.

Modern Vue-projekteknél érdemes a:

```bash
npm create vue@latest
```

megoldást megtanulni, amely a **Vite**-ra épül.

---

## 8. Mit hoz létre a parancs?

Egy alap Vue projekt például ilyen szerkezetű lehet:

```text
my-vue-app/
│
├── public/
│
├── src/
│   ├── assets/
│   ├── components/
│   ├── App.vue
│   └── main.js
│
├── index.html
├── package.json
├── package-lock.json
└── vite.config.js
```

A legfontosabb fájlok:

| Fájl/mappa        | Szerepe                                   |
| ----------------- | ----------------------------------------- |
| `src/`            | Az alkalmazás forráskódja                 |
| `src/main.js`     | Az alkalmazás belépési pontja             |
| `src/App.vue`     | A legfelső szintű komponens               |
| `src/components/` | Újrafelhasználható komponensek            |
| `public/`         | Statikus fájlok                           |
| `index.html`      | A webalkalmazás kiinduló HTML-dokumentuma |
| `package.json`    | Projekt és függőségek konfigurációja      |
| `vite.config.js`  | Vite konfigurációja                       |

### Röviden

> **Modern Vue projekt létrehozásához a `npm create vue@latest` parancsot használjuk. Ez létrehozza a Vite-alapú Vue projektet, amelynek függőségeit az `npm install`, fejlesztői szerverét pedig az `npm run dev` paranccsal indíthatjuk el.**
