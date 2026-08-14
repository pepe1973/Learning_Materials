# Hogyan épül fel egy `Vue alkalmazás`?

Egy **Vue alkalmazás** több, egymással együttműködő részből épül fel. A legfontosabb építőelemek a **komponensek**, a **template-ek**, a **JavaScript logika**, a **reaktív állapot**, a **routing** és – nagyobb alkalmazásoknál – a **központi állapotkezelés**.

Egy tipikus Vue projekt felépítése például:

```text
my-vue-app/
│
├── public/
│
├── src/
│   ├── assets/
│   ├── components/
│   ├── views/
│   ├── router/
│   ├── stores/
│   ├── App.vue
│   └── main.js
│
├── index.html
├── package.json
└── vite.config.js
```

Nézzük meg ezeket!

---

# 1. `index.html`

Az `index.html` az alkalmazás kiindulópontja.

Egyszerűsítve:

```html
<body>
    <div id="app"></div>

    <script
        type="module"
        src="/src/main.js"
    ></script>
</body>
```

A legfontosabb elem:

```html
<div id="app"></div>
```

Ez lesz az a DOM-elem, amelyhez a Vue alkalmazást csatoljuk.

---

# 2. `main.js`

A `main.js` az alkalmazás **belépési pontja**.

Például:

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
#app
```

A:

```javascript
createApp(App);
```

létrehozza a Vue alkalmazás példányát.

A:

```javascript
.mount("#app")
```

pedig hozzákapcsolja az alkalmazást az `index.html`:

```html
<div id="app"></div>
```

eleméhez.

---

# 3. `App.vue`

Az `App.vue` általában az alkalmazás **legfelső szintű komponense**.

Például:

```vue
<script setup></script>

<template>
    <h1>Üdvözöllek!</h1>
</template>

<style></style>
```

Az alkalmazás komponensfájának tetején általában:

```text
App.vue
```

áll.

---

# 4. A Vue komponens

A Vue egyik legfontosabb építőeleme a **komponens**.

Egy `.vue` fájl például:

```vue
<template>
    <button @click="count++">
        {{ count }}
    </button>
</template>

<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<style scoped>
button {
    padding: 10px;
}
</style>
```

A komponens három fő része:

```text
Komponens
│
├── <template>
│      ↓
│    felület
│
├── <script>
│      ↓
│    JavaScript logika
│
└── <style>
       ↓
     megjelenés
```

---

# 5. `template`

A `<template>` tartalmazza, hogy **mit szeretnénk megjeleníteni**.

Például:

```vue
<template>
    <h1>{{ title }}</h1>

    <button>Kattints!</button>
</template>
```

A Vue template rendszerében használhatunk például:

```text
{{ }}
v-if
v-for
v-model
v-bind
v-on
```

---

# 6. `script`

A `<script>` részben található a komponens **JavaScript logikája**.

Például:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);

function increment() {
    count.value++;
}
</script>
```

Itt definiálhatunk:

- változókat,
- reaktív állapotot,
- függvényeket,
- eseménykezelőket,
- propsokat,
- composable-okat,
- API-hívásokat.

---

# 7. `style`

A `<style>` részben a komponens CSS-e helyezhető el:

```vue
<style scoped>
button {
    background: blue;
    color: white;
}
</style>
```

A `scoped` azt eredményezi, hogy a stílus alapvetően az adott komponens elemeire vonatkozik.

---

# 8. `components` mappa

A `src/components` mappába általában **újrafelhasználható komponenseket** helyezünk.

Például:

```text
components/
│
├── Header.vue
├── Footer.vue
├── Button.vue
├── Product.vue
└── ProductList.vue
```

Ezeket más komponensek importálhatják.

Például:

```vue
<script setup>
import Header from './components/Header.vue';
import Product from './components/Product.vue';
</script>
```

Majd:

```vue
<template>
    <Header />
    <Product />
</template>
```

---

# 9. `views` mappa

Nagyobb alkalmazásokban gyakran találunk `views` mappát is.

Ide kerülhetnek az alkalmazás **nézetei vagy oldalszintű komponensei**.

Például:

```text
views/
│
├── HomeView.vue
├── BooksView.vue
├── BookDetailsView.vue
├── LoginView.vue
└── ProfileView.vue
```

A különbség leegyszerűsítve:

```text
components/
    ↓
kisebb, újrafelhasználható UI-elemek

views/
    ↓
oldalszintű komponensek
```

---

# 10. `router`

Ha az alkalmazás SPA-ként működik, szükség lehet kliensoldali routingra.

A Vue ökoszisztémájában erre a **Vue Router** használható.

Például:

```text
router/
└── index.js
```

Egyszerű példa:

```javascript
import { createRouter, createWebHistory } from 'vue-router';

import HomeView from '../views/HomeView.vue';
import BooksView from '../views/BooksView.vue';

const router = createRouter({
    history: createWebHistory(),

    routes: [
        {
            path: '/',
            component: HomeView,
        },
        {
            path: '/books',
            component: BooksView,
        },
    ],
});

export default router;
```

Így:

```text
/       → HomeView
/books  → BooksView
```

---

# 11. `RouterView`

A routinghoz az `App.vue`-ban például:

```vue
<template>
    <RouterView />
</template>
```

A `<RouterView>` kijelöli azt a helyet, ahová az aktuális útvonalhoz tartozó komponens kerül.

Például:

```text
/books
   │
   ▼
Vue Router
   │
   ▼
BooksView.vue
   │
   ▼
<RouterView />
```

---

# 12. `stores`

Nagyobb alkalmazásoknál szükség lehet **központi állapotkezelésre**.

Vue esetén erre gyakran a **Pinia** használható.

Például:

```text
stores/
│
├── user.js
├── cart.js
└── books.js
```

A store olyan adatokat kezelhet, amelyeket több komponensnek is el kell érnie.

```text
        Store
       /  |  \
      /   |   \
     ▼    ▼    ▼
  Header Cart Product
```

---

# 13. `assets`

Az `assets` mappába általában a frontendhez tartozó statikus erőforrások kerülnek.

Például:

```text
assets/
│
├── images/
├── styles/
└── logo.svg
```

Ide kerülhetnek például:

- képek,
- CSS-fájlok,
- ikonok,
- betűtípusok.

---

# 14. `public`

A `public` mappa szintén statikus fájlokat tartalmazhat.

Például:

```text
public/
│
├── favicon.ico
└── images/
```

A `public` és az `assets` között az egyik fontos különbség, hogy a `public` fájljait a build rendszer nem ugyanúgy kezeli és csomagolja, mint az `src` alatt található erőforrásokat.

---

# 15. `package.json`

A `package.json` a projekt fontos konfigurációs fájlja.

Például:

```json
{
    "name": "my-vue-app",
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

Tartalmazhat:

- projektnevet,
- verziót,
- függőségeket,
- fejlesztési függőségeket,
- npm scripteket.

---

# 16. `vite.config.js`

A modern Vue projektek gyakran **Vite**-ot használnak build eszközként.

A `vite.config.js` a Vite konfigurációjára szolgál.

Például:

```javascript
import { defineConfig } from 'vite';
import vue from '@vitejs/plugin-vue';

export default defineConfig({
    plugins: [vue()],
});
```

---

# 17. Hogyan kapcsolódnak egymáshoz?

Egy tipikus Vue alkalmazás működése:

```text
                    index.html
                        │
                        ▼
                     main.js
                        │
                        ▼
                     App.vue
                        │
             ┌──────────┼──────────┐
             ▼          ▼          ▼
          Header      RouterView  Footer
                         │
                         ▼
                    Vue Router
                         │
              ┌──────────┼──────────┐
              ▼          ▼          ▼
           HomeView   BooksView   ProfileView
                         │
                         ▼
                    Components
```

Ha van központi állapotkezelés:

```text
                  Pinia Store
                 /     |      \
                ▼      ▼       ▼
             Header   Books    Cart
```

---

# 18. Egy teljesebb projektstruktúra

Egy nagyobb Vue alkalmazás például így nézhet ki:

```text
my-vue-app/
│
├── public/
│   └── favicon.ico
│
├── src/
│   │
│   ├── assets/
│   │   ├── images/
│   │   └── styles/
│   │
│   ├── components/
│   │   ├── Header.vue
│   │   ├── Footer.vue
│   │   ├── Product.vue
│   │   └── Button.vue
│   │
│   ├── views/
│   │   ├── HomeView.vue
│   │   ├── BooksView.vue
│   │   └── ProfileView.vue
│   │
│   ├── router/
│   │   └── index.js
│   │
│   ├── stores/
│   │   └── cart.js
│   │
│   ├── App.vue
│   └── main.js
│
├── index.html
├── package.json
├── package-lock.json
└── vite.config.js
```

---

# 19. A Vue alkalmazás működési modellje

A legfontosabb részeket így érdemes elképzelni:

```text
                 Vue alkalmazás
                       │
                       ▼
                  main.js
                       │
                       ▼
                    App.vue
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
     Components      Router       Store
          │            │            │
          ▼            ▼            ▼
         UI          Views        State
          │
          ▼
       Browser
```

A folyamat során:

1. a böngésző betölti az `index.html`-t,
2. az `index.html` betölti a `main.js`-t,
3. a `main.js` létrehozza a Vue alkalmazást,
4. az alkalmazás betölti az `App.vue`-t,
5. az `App.vue` további komponenseket használhat,
6. a Vue Router kezeli a kliensoldali navigációt,
7. a komponensek reaktív állapotokkal és propsokkal dolgozhatnak,
8. a Vue a változásoknak megfelelően frissíti a felületet.

## Röviden

A Vue alkalmazás **központi eleme a komponensfa**, amelynek a tetején általában az `App.vue` áll:

```text
index.html
    ↓
main.js
    ↓
App.vue
    ↓
┌───┴──────────────┐
↓                  ↓
Components       Router
↓                  ↓
UI               Views
                   ↓
                 Store
```

**Lényegében:** a `main.js` elindítja az alkalmazást, az `App.vue` a legfelső komponens, a `components` és `views` a felhasználói felületet építik fel, a `router` a navigációt, a `stores` pedig a megosztott állapotot kezelheti.
