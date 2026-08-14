# Mi az `src` mappa szerepe `Vue.js` esetén?

Az **`src`** a _source_ (forrás) rövidítése. A Vue projekt **legfontosabb forráskód-mappája**, amelyben az alkalmazás fejlesztéséhez szükséges kód nagy része található.

> **Az `src` mappában található az alkalmazás tényleges forráskódja, amelyet a Vite a buildelés során feldolgoz és production alkalmazássá alakít.**

Egy egyszerű Vue projektben például:

```text
src/
├── assets/
├── components/
├── App.vue
└── main.js
```

## 1. `main.js`

Ez az alkalmazás **belépési pontja**:

```javascript
import { createApp } from 'vue';
import App from './App.vue';

createApp(App).mount('#app');
```

Innen indul el a Vue alkalmazás.

---

## 2. `App.vue`

Az `App.vue` az alkalmazás **legfelső szintű komponense**.

```vue
<template>
    <h1>Hello Vue!</h1>
</template>
```

Az `App.vue` további komponenseket is tartalmazhat.

---

## 3. `components/`

Ide kerülnek az alkalmazás **újrafelhasználható komponensei**.

Például:

```text
components/
├── Header.vue
├── Footer.vue
├── Button.vue
└── Book.vue
```

Ezeket az `App.vue` vagy más komponensek importálhatják.

---

## 4. `assets/`

Ide kerülhetnek az alkalmazás által használt, Vite által feldolgozható erőforrások:

```text
assets/
├── images/
├── styles/
└── logo.svg
```

Például:

```vue
<script setup>
import logo from './assets/logo.svg';
</script>
```

---

## 5. Nagyobb projektnél

Ahogy nő az alkalmazás, az `src` mappa további részekre bontható:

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

Például:

- `components/` → újrafelhasználható komponensek
- `views/` → oldalszintű komponensek
- `router/` → útvonalkezelés
- `stores/` → központi állapotkezelés
- `composables/` → újrafelhasználható Composition API logika

---

## 6. Mi történik az `src` tartalmával?

Fejlesztéskor:

```text
src/
   │
   ▼
Vite
   │
   ▼
feldolgozás
   │
   ▼
build
   │
   ▼
dist/
```

Tehát az `src`-ben lévő `.vue`, `.js`, `.css` stb. fájlokból a Vite elkészíti a böngészőben futtatható alkalmazást.

### Röviden

> **Az `src` mappa a Vue alkalmazás forráskódjának központi helye. Itt található a komponensek, a JavaScript logika, a stílusok és az alkalmazás egyéb fejlesztéshez szükséges kódja.**
