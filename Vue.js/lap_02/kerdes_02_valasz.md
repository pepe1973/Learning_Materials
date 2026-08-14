# Milyen részei vannak egy `Vue projekt` kezdő struktúrájának?

Egy `npm create vue@latest` paranccsal létrehozott, modern **Vue + Vite** projekt alapértelmezett struktúrája leegyszerűsítve így néz ki:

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
├── .gitignore
├── index.html
├── package.json
├── package-lock.json
└── vite.config.js
```

Nézzük meg a részeket!

---

## 1. `public/`

A `public` mappába olyan **statikus fájlokat** helyezhetünk, amelyeket közvetlenül szeretnénk elérni.

Például:

```text
public/
├── favicon.ico
└── logo.png
```

Az itt található fájlokat a Vite nem kezeli ugyanúgy, mint az `src` alatt található erőforrásokat.

---

# 2. `src/`

Az `src` (**source**) mappa a projekt **forráskódjának fő helye**.

Ide kerül az alkalmazás fejlesztés során írt kódjának nagy része.

```text
src/
├── assets/
├── components/
├── App.vue
└── main.js
```

Később további mappákkal is bővíthetjük:

```text
src/
├── assets/
├── components/
├── views/
├── router/
├── stores/
├── composables/
├── App.vue
└── main.js
```

---

# 3. `src/assets/`

Az `assets` mappába az alkalmazáshoz tartozó **erőforrásokat** helyezhetjük.

Például:

```text
assets/
├── images/
├── styles/
└── logo.svg
```

Ide kerülhetnek például:

- képek,
- CSS-fájlok,
- SVG-fájlok,
- egyéb frontend erőforrások.

Ezeket a Vite a build folyamat során feldolgozhatja.

---

# 4. `src/components/`

Ide kerülnek a **Vue komponensek**.

Például:

```text
components/
├── Header.vue
├── Footer.vue
├── Button.vue
└── Book.vue
```

Egy komponens például:

```vue
<template>
    <button>Kattints!</button>
</template>
```

A komponensek előnye, hogy **újrafelhasználhatók**.

Például:

```vue
<script setup>
import Button from './components/Button.vue';
</script>

<template>
    <Button />
    <Button />
</template>
```

---

# 5. `App.vue`

Az `App.vue` általában az alkalmazás **legfelső szintű komponense**.

Egyszerű példája:

```vue
<template>
    <h1>Vue alkalmazás</h1>
</template>

<script setup></script>

<style></style>
```

A komponensfa kiindulópontja:

```text
App.vue
   │
   ├── Header.vue
   ├── Content.vue
   └── Footer.vue
```

Nagyobb alkalmazásokban az `App.vue` gyakran például a router által megjelenített oldalaknak biztosít helyet:

```vue
<template>
    <RouterView />
</template>
```

---

# 6. `main.js`

A `main.js` az alkalmazás **belépési pontja**.

Egy alapvető Vue alkalmazásban:

```javascript
import { createApp } from 'vue';
import App from './App.vue';

createApp(App).mount('#app');
```

A folyamat:

```text
index.html
     │
     ▼
  main.js
     │
     ▼
  App.vue
     │
     ▼
 Vue alkalmazás
     │
     ▼
<div id="app">
```

A:

```javascript
createApp(App);
```

létrehozza a Vue alkalmazást.

A:

```javascript
.mount("#app")
```

pedig hozzákapcsolja azt az `index.html` megfelelő eleméhez.

---

# 7. `index.html`

Az `index.html` a webalkalmazás **kiinduló HTML-dokumentuma**.

Egyszerűsítve:

```html
<!DOCTYPE html>
<html>
    <head>
        <title>Vue App</title>
    </head>

    <body>
        <div id="app"></div>

        <script
            type="module"
            src="/src/main.js"
        ></script>
    </body>
</html>
```

A legfontosabb rész:

```html
<div id="app"></div>
```

Ide csatolja a Vue a teljes alkalmazást.

---

# 8. `package.json`

A `package.json` az npm projekt **konfigurációs fájlja**.

Tartalmazhatja például:

```json
{
    "name": "my-vue-app",
    "version": "0.0.0",
    "scripts": {
        "dev": "vite",
        "build": "vite",
        "preview": "vite preview"
    },
    "dependencies": {
        "vue": "..."
    }
}
```

Fontos részei:

### `dependencies`

Az alkalmazás futásához szükséges csomagok.

Például:

```json
"dependencies": {
    "vue": "..."
}
```

### `scripts`

Parancsok, amelyeket az npm-en keresztül futtathatunk:

```bash
npm run dev
npm run build
npm run preview
```

---

# 9. `package-lock.json`

A `package-lock.json` az npm által kezelt fájl, amely a telepített függőségek **pontos verzióit és függőségi struktúráját** rögzíti.

Ennek köszönhetően egy másik gépen is sokkal pontosabban ugyanaz a függőségi kör telepíthető.

Általában **nem kézzel szerkesztjük**.

---

# 10. `vite.config.js`

A `vite.config.js` a **Vite konfigurációs fájlja**.

Egy egyszerű Vue projektben például:

```javascript
import { defineConfig } from 'vite';
import vue from '@vitejs/plugin-vue';

export default defineConfig({
    plugins: [vue()],
});
```

Itt konfigurálhatjuk többek között:

- a Vue plugint,
- aliasokat,
- fejlesztői szervert,
- proxykat,
- build beállításokat.

---

# 11. `.gitignore`

A `.gitignore` azt határozza meg, hogy mely fájlokat és mappákat **ne kövesse a Git**.

Például:

```text
node_modules/
dist/
.env
```

A `node_modules` különösen fontos:

```text
node_modules/
```

általában nem kerül fel a GitHubra, mert a függőségek a `package.json` és `package-lock.json` alapján újratelepíthetők.

---

# 12. `node_modules/`

Az `npm install` után létrejön:

```text
node_modules/
```

Ebben találhatók a projekt telepített npm-csomagjai.

Például:

```text
node_modules/
├── vue/
├── vite/
└── ...
```

**Ezt nem mi hozzuk létre kézzel**, hanem az npm.

---

# 13. `dist/`

A projekt buildelése után jön létre:

```bash
npm run build
```

Ekkor létrejöhet:

```text
dist/
├── assets/
└── index.html
```

A `dist` tartalmazza a **production környezetben használható buildelt alkalmazást**.

A fejlesztési és production struktúrát érdemes megkülönböztetni:

```text
Fejlesztés
    │
    ▼
src/
    │
    ▼
Vite build
    │
    ▼
Production
    │
    ▼
dist/
```

---

# 14. A legfontosabb fájlok kapcsolata

A projekt indulásakor a legfontosabb kapcsolat:

```text
             index.html
                  │
                  │ betölti
                  ▼
               main.js
                  │
                  │ létrehozza
                  ▼
               App.vue
                  │
          ┌───────┴────────┐
          ▼                ▼
    Components           Router
          │                │
          ▼                ▼
       UI elemek          Views
```

---

## 15. Érdemes így megjegyezni

| Elem                | Feladata                                 |
| ------------------- | ---------------------------------------- |
| `index.html`        | A kiinduló HTML-dokumentum               |
| `src/`              | Az alkalmazás forráskódja                |
| `src/main.js`       | A Vue alkalmazás belépési pontja         |
| `src/App.vue`       | A legfelső szintű komponens              |
| `src/components/`   | Újrafelhasználható komponensek           |
| `src/assets/`       | Feldolgozható frontend erőforrások       |
| `public/`           | Közvetlenül kiszolgált statikus fájlok   |
| `package.json`      | Projekt és npm-függőségek konfigurációja |
| `package-lock.json` | Függőségek pontos verzióinak rögzítése   |
| `vite.config.js`    | Vite konfigurációja                      |
| `node_modules/`     | Telepített npm-csomagok                  |
| `dist/`             | Production build eredménye               |

### A legfontosabb gondolat

Egy Vue projektben kezdetben elsősorban ezt a négy elemet érdemes megjegyezni:

```text
index.html
    ↓
main.js
    ↓
App.vue
    ↓
components/
```

Ehhez később, az alkalmazás növekedésével kapcsolódhat például:

```text
router/
stores/
views/
composables/
```

Így a kezdeti Vue projektből fokozatosan egy teljes, komponensalapú SPA építhető fel.
