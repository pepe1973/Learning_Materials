# Mit értünk `SFC` alatt `Vue.js` esetén?

Az **SFC (Single-File Component)** a Vue.js egyik alapvető komponensformája. Magyarul általában **egyfájlos komponensnek** nevezzük.

> **Az SFC egy `.vue` fájl, amely egyetlen fájlban tartalmazza egy Vue komponens felületét, JavaScript logikáját és CSS stílusát.**

---

## 1. Egy egyszerű SFC

Például egy `Book.vue` fájl:

```vue
<script setup>
import { ref } from 'vue';

const title = ref('A Pál utcai fiúk');
</script>

<template>
    <div>
        <h2>{{ title }}</h2>
        <button>Megnyitás</button>
    </div>
</template>

<style scoped>
h2 {
    color: blue;
}

button {
    padding: 10px;
}
</style>
```

Egyetlen fájlban található:

```text
Book.vue
│
├── <script>
│      ↓
│   JavaScript logika
│
├── <template>
│      ↓
│   felhasználói felület
│
└── <style>
       ↓
     CSS
```

---

# 2. `<template>`

A `<template>` rész határozza meg a komponens **felhasználói felületét**.

```vue
<template>
    <h2>{{ title }}</h2>
    <button>Megnyitás</button>
</template>
```

Itt használhatjuk többek között a Vue template szintaxisát:

```vue
{{ title }} v-if v-for v-model @click
```

---

# 3. `<script setup>`

A `<script setup>` részben található a komponens **JavaScript/TypeScript logikája**.

Például:

```vue
<script setup>
import { ref } from 'vue';

const title = ref('A Pál utcai fiúk');

function openBook() {
    console.log('Könyv megnyitása');
}
</script>
```

A `<script setup>` a Vue **Composition API** használatának egyik kényelmes formája.

---

# 4. `<style>`

A `<style>` részben helyezhetjük el a komponenshez tartozó CSS-t.

```vue
<style>
h2 {
    color: blue;
}
</style>
```

Gyakran találkozhatunk ezzel:

```vue
<style scoped>
```

A `scoped` azt jelzi, hogy a Vue úgy kezeli a stílusokat, hogy azok alapvetően az adott komponens elemeire legyenek korlátozva.

---

# 5. Miért hasznos az SFC?

Hagyományos webfejlesztésnél külön fájlokban lehet például:

```text
Book.html
Book.js
Book.css
```

Vue SFC esetén ezek logikailag egy komponensben vannak:

```text
Book.vue
```

Ez jól illeszkedik a **komponensalapú fejlesztéshez**.

```text
             Book.vue
          /      |      \
         /       |       \
   Template    Script    Style
      │          │         │
      ▼          ▼         ▼
      UI       Logika     CSS
```

---

# 6. Az SFC és a komponens kapcsolata

Az SFC lényegében egy **Vue komponens fájlformátuma**.

Például:

```text
src/
└── components/
    ├── Header.vue
    ├── Book.vue
    └── Footer.vue
```

Ezek mind különálló komponensek lehetnek.

Az `App.vue` például felhasználhatja a `Book.vue` komponenst:

```vue
<script setup>
import Book from './components/Book.vue';
</script>

<template>
    <Book />
</template>
```

---

# 7. Az SFC nem egyszerű HTML-fájl

Egy `.vue` fájl nem egyszerűen egy HTML-dokumentum.

Például:

```vue
<template>
    <h1>{{ title }}</h1>
</template>
```

A:

```text
{{ title }}
```

Vue template szintaxis.

Ugyanígy:

```vue
<button @click="count++">
```

az:

```text
@click
```

Vue-specifikus eseménykezelés.

A Vite és a Vue compiler feldolgozza az SFC-t, és a böngésző számára megfelelő JavaScript/CSS kódot készít belőle.

---

# 8. Mi történik az SFC-vel buildeléskor?

Például:

```text
Book.vue
   │
   ▼
Vue Compiler
   │
   ▼
JavaScript + CSS
   │
   ▼
Vite build
   │
   ▼
dist/
```

Tehát a böngésző nem közvetlenül a `.vue` fájlt értelmezi.

A `.vue` fájlt a fejlesztési/build folyamat során a Vue eszközei feldolgozzák.

---

# 9. SFC és komponensfa

Egy Vue alkalmazásban az SFC-kből felépíthető egy komponensfa:

```text
App.vue
│
├── Header.vue
│
├── BookList.vue
│   │
│   ├── Book.vue
│   ├── Book.vue
│   └── Book.vue
│
└── Footer.vue
```

Ez a Vue **komponensalapú fejlesztésének** egyik fontos alapja.

---

## Összefoglalás

Az **SFC (Single-File Component)** egy `.vue` fájl, amely egy komponenshez tartozó:

- **template-et**,
- **JavaScript/TypeScript logikát**,
- **CSS stílusokat**

egy helyen tartalmazza.

Tipikus felépítése:

```vue
<script setup>
// JavaScript / TypeScript
</script>

<template>
    <!-- UI -->
</template>

<style scoped>
/* CSS */
</style>
```

**Röviden:**

> **Az SFC a Vue komponensek önálló, egyetlen `.vue` fájlba szervezett formája, amelyben a komponens megjelenése, működése és stílusa együtt kezelhető.**
