# Mire jó a `v-bind` direktíva `Vue.js` esetén? (Végén feladatokkal!)

A **`v-bind` direktíva** arra szolgál, hogy egy HTML-elem vagy Vue-komponens **attribútumának értékét dinamikusan összekapcsoljuk a JavaScriptben található adatokkal**.

> **A `v-bind` segítségével a HTML-attribútumok értékeit a komponens aktuális állapotához köthetjük.**

---

# 1. Egyszerű példa

Tegyük fel, hogy van egy változónk:

```vue
<script setup>
const imageUrl = '/images/book.jpg';
</script>
```

Ezt az `<img>` `src` attribútumához így kapcsolhatjuk:

```vue
<template>
    <img v-bind:src="imageUrl" />
</template>
```

A Vue az `imageUrl` aktuális értékét fogja használni az `src` attribútum értékeként.

---

# 2. A `v-bind` rövid formája

A `v-bind` leggyakrabban rövid formában szerepel:

```vue
:src="imageUrl"
```

Ez teljesen ugyanaz, mint:

```vue
v-bind:src="imageUrl"
```

Tehát:

```vue
<img v-bind:src="imageUrl" />
```

és:

```vue
<img :src="imageUrl" />
```

**ugyanazt jelenti.**

A Vue fejlesztésben a rövid `:` forma nagyon gyakori.

---

# 3. Mi történik `v-bind` nélkül?

Ha ezt írjuk:

```vue
<img src="imageUrl" />
```

akkor a böngésző az `"imageUrl"` szöveget fogja attribútumértékként kezelni.

Nem a JavaScriptben található `imageUrl` változót.

Ezzel szemben:

```vue
<img :src="imageUrl" />
```

azt jelenti:

> Az `src` értéke legyen az `imageUrl` változó aktuális értéke.

---

# 4. `v-bind` és szöveginterpoláció

Fontos megkülönböztetni a `v-bind`-ot a `{{ }}` jelöléstől.

### Szöveg megjelenítése:

```vue
<p>{{ name }}</p>
```

Itt **szöveginterpolációt** használunk.

### Attribútum értékének megadása:

```vue
<img :src="imageUrl" />
```

Itt **attribútumkötést** használunk.

Egyszerűen:

```text
{{ value }}
     ↓
HTML tartalma

:attribute="value"
     ↓
HTML attribútuma
```

---

# 5. `v-bind` a `class` attribútummal

A CSS-osztályt is dinamikusan megadhatjuk:

```vue
<script setup>
const isActive = true;
</script>

<template>
    <p :class="{ active: isActive }">Szöveg</p>
</template>
```

Ha az `isActive` értéke `true`, akkor az elem megkapja az:

```text
active
```

CSS-osztályt.

---

# 6. `v-bind` a `style` attribútummal

Például:

```vue
<script setup>
const textColor = 'red';
</script>

<template>
    <p :style="{ color: textColor }">Piros szöveg</p>
</template>
```

A `color` változó határozza meg az elem színét.

---

# 7. `v-bind` a `href` attribútummal

```vue
<script setup>
const url = 'https://example.com';
</script>

<template>
    <a :href="url"> Weboldal </a>
</template>
```

A Vue az `url` változó értékét rendeli a link `href` attribútumához.

---

# 8. `v-bind` a `disabled` attribútummal

A gomb állapotát is vezérelhetjük:

```vue
<script setup>
const isDisabled = true;
</script>

<template>
    <button :disabled="isDisabled">Mentés</button>
</template>
```

Ha:

```text
isDisabled = true
```

akkor a gomb letiltott.

Ha:

```text
isDisabled = false
```

akkor a gomb használható.

---

# 9. Reaktív adatokkal

A `v-bind` különösen hasznos reaktív adatok esetén.

```vue
<script setup>
import { ref } from 'vue';

const isDisabled = ref(false);
</script>

<template>
    <button :disabled="isDisabled">Mentés</button>

    <button @click="isDisabled = !isDisabled">Állapot váltása</button>
</template>
```

Amikor az `isDisabled` értéke megváltozik, a Vue automatikusan frissíti a `disabled` attribútumot.

---

# 10. `v-bind` komponenseknél

A `v-bind` nem csak HTML-elemeknél használható.

Vue komponensnek is adhatunk vele dinamikus értékeket.

Például:

```vue
<script setup>
const bookTitle = 'Egri csillagok';
</script>

<template>
    <Book :title="bookTitle" />
</template>
```

A `Book` komponens megkapja a `bookTitle` aktuális értékét a `title` propban.

---

# 11. Több attribútum egyidejű kötése

Egy komponensnek több értéket is átadhatunk:

```vue
<Book :title="bookTitle" :author="bookAuthor" :price="bookPrice" />
```

Itt:

```text
title  → bookTitle
author → bookAuthor
price  → bookPrice
```

Mindhárom érték dinamikusan kapcsolódik a komponens adataihoz.

---

# 12. Objektum teljes átadása `v-bind` segítségével

A `v-bind` egy speciális formája lehetővé teszi, hogy egy objektum több tulajdonságát egyszerre adjuk át.

Például:

```vue
<script setup>
const book = {
    title: 'Egri csillagok',
    author: 'Gárdonyi Géza',
    price: 3500,
};
</script>

<template>
    <Book v-bind="book" />
</template>
```

Ez lényegében olyan, mintha ezt írtuk volna:

```vue
<Book :title="book.title" :author="book.author" :price="book.price" />
```

Ez különösen hasznos, ha sok adatot szeretnénk átadni egy komponensnek.

---

# 13. `v-bind` és a dinamikus attribútumok

A `v-bind` segítségével tehát például ezeket is dinamikussá tehetjük:

```vue
<img :src="imageUrl" />
```

```vue
<a :href="url">
```

```vue
<div :class="className">
```

```vue
<p :style="styleObject">
```

```vue
<button :disabled="isDisabled">
```

```vue
<input :value="inputValue" />
```

---

# 14. `v-bind` és reaktivitás

A kapcsolat lényege:

```text
        Vue állapot
            │
            ▼
       JavaScript adat
            │
            ▼
         v-bind
            │
            ▼
    HTML attribútum
            │
            ▼
       megjelenítés
```

Ha a Vue által követett adat megváltozik, a hozzá kötött attribútum is frissülhet.

---

# 15. `v-bind` és a `{{ }}` közötti különbség

| Szintaxis               | Mire használjuk?                    |
| ----------------------- | ----------------------------------- |
| `{{ name }}`            | Szöveg megjelenítésére              |
| `v-bind:src="imageUrl"` | Attribútum dinamikus értékére       |
| `:src="imageUrl"`       | A `v-bind:src` rövid formája        |
| `v-bind="object"`       | Objektum tulajdonságainak átadására |

Például:

```vue
<p>{{ name }}</p>

<img :src="imageUrl" />
```

---

# Összefoglalás

A **`v-bind` direktíva** lehetővé teszi, hogy egy HTML-elem vagy Vue-komponens attribútumát **dinamikusan összekapcsoljuk egy JavaScript-adattal**.

Teljes formában:

```vue
v-bind:src="imageUrl"
```

Rövid formában:

```vue
:src="imageUrl"
```

A kettő ugyanazt jelenti.

**A legfontosabb szabály:**

> **`{{ }}` → adat megjelenítése szövegként.**
> **`v-bind` / `:` → adat hozzákötése egy attribútumhoz.**

Például:

```vue
<template>
    <h2>{{ title }}</h2>

    <img :src="imageUrl" />

    <a :href="url"> Megnyitás </a>

    <button :disabled="isDisabled">Mentés</button>
</template>
```

Ebben a példában a `v-bind` rövid formájával (`:`) **három különböző attribútumot kapcsoltunk a komponens adataihoz**.

---

# Gyakorló feladatok

Az alábbi feladatok **megoldás nélkül** értendők.

### 1. feladat – Statikus `src`

Készíts egy `<img>` elemet, amelynek `src` attribútuma egy `book.jpg` nevű képre mutat, az `alt` attribútuma pedig `"Könyv"` legyen.

---

### 2. feladat – Statikus `href`

Készíts egy `<a>` elemet, amely egy tetszőleges weboldalra mutat.

A link szövege legyen:

```text
Weboldal megnyitása
```

---

### 3. feladat – Dinamikus `src`

Hozz létre egy `imageUrl` változót, amely egy kép elérési útját tartalmazza.

A kép `src` attribútumát kösd a változóhoz.

---

### 4. feladat – Dinamikus `alt`

Hozz létre egy `imageAlt` változót.

Az `<img>` elem `alt` attribútuma dinamikusan a változó értékét használja.

---

### 5. feladat – `v-bind` használata

Készíts egy `<a>` elemet, amelynek `href` attribútumát a teljes:

```vue
v-bind:href
```

szintaxissal kapcsolod egy `url` változóhoz.

---

### 6. feladat – Rövidített `v-bind`

Az előző feladatot készítsd el újra, de a `v-bind:href` helyett használd a rövid:

```vue
:href
```

szintaxist.

---

### 7. feladat – Dinamikus `class`

Hozz létre egy `isActive` változót.

Egy `<p>` elem kapja meg az `active` CSS-osztályt akkor, amikor az `isActive` értéke `true`.

---

### 8. feladat – Dinamikus `style`

Hozz létre egy `color` változót.

Egy `<p>` elem színét a változó aktuális értéke határozza meg.

---

### 9. feladat – Dinamikus `disabled`

Hozz létre egy `isDisabled` változót.

Készíts egy gombot, amelynek `disabled` attribútuma ettől a változótól függ.

---

### 10. feladat – Attribútum módosítása

Hozz létre egy reaktív `imageUrl` változót.

Készíts két gombot, amelyek két különböző kép URL-jére állítják át a változó értékét.

A megjelenített kép ennek megfelelően változzon.

---

### 11. feladat – Több dinamikus attribútum

Készíts egy `<img>` elemet, amelynek:

```text
src
alt
class
```

attribútumai külön-külön Vue-változókhoz vannak kötve.

---

### 12. feladat – `title` attribútum

Hozz létre egy `tooltip` változót.

Egy HTML-elem `title` attribútumát kösd ehhez a változóhoz.

---

### 13. feladat – `value` attribútum

Hozz létre egy `username` változót.

Egy `<input>` elem `value` attribútuma a változó aktuális értékét jelenítse meg.

---

### 14. feladat – Dinamikus `id`

Hozz létre egy `elementId` változót.

Egy `<div>` elem `id` attribútumát kösd ehhez a változóhoz.

---

### 15. feladat – Attribútum és interpoláció

Készíts egy példát, amelyben ugyanazt a `name` változót:

- egy `<p>` elemben `{{ }}` interpolációval,
- egy HTML-attribútumban pedig `:` segítségével

használod.

---

### 16. feladat – Dinamikus gombállapot

Hozz létre egy `isDisabled` reaktív változót.

Készíts két gombot:

- az egyik tiltsa le a másikat,
- a másik engedélyezze a letiltott gombot.

---

### 17. feladat – Dinamikus CSS-osztály

Hozz létre két állapotot:

```text
active
error
```

Egy elem kapja meg az `active` vagy az `error` CSS-osztályt az aktuális állapot alapján.

---

### 18. feladat – Dinamikus komponensattribútumok

Készíts egy `Book.vue` komponenst, amely `title` és `author` adatokat kap.

Az `App.vue` template-jében add át ezeket attribútumszerű formában:

```vue
<Book title="..." author="..." />
```

A `Book.vue` jelenítse meg a kapott adatokat.

---

### 19. feladat – Dinamikus propok

Készíts egy `book` objektumot, amely tartalmazza:

```text
title
author
price
```

A teljes objektum adatait dinamikusan add át a `Book` komponensnek.

A gyermekkomponens jelenítse meg a kapott adatokat.

---

### 20. feladat – Összetett attribútumkezelés

Készíts egy könyvmegjelenítő komponenst, amelyben:

- a kép `src` attribútuma dinamikus,
- a kép `alt` attribútuma dinamikus,
- a könyv CSS-osztálya dinamikus,
- egy link `href` attribútuma dinamikus,
- egy gomb `disabled` állapota dinamikus.

A komponensben használj **reaktív adatokat és `v-bind` (`:`) attribútumkötést**.
