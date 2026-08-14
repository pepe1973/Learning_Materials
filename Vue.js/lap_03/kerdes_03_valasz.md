# Mik azok az `attribútumok` `Vue.js` esetén? (Végén feladatokkal!)

Az **attribútumok (attributes)** a HTML-elemekhez tartozó **tulajdonságok**, amelyek további információt adnak az adott elemről, illetve meghatározhatják annak működését vagy megjelenését.

Vue esetén az attribútumokat **dinamikusan is összekapcsolhatjuk a komponens adataival**.

> **Az attribútum egy HTML-elem nyitó tagjében megadott tulajdonság, amely az elem valamely jellemzőjét határozza meg.**

---

# 1. Egyszerű HTML attribútum

Például:

```html
<img
    src="book.jpg"
    alt="Könyv"
/>
```

Ebben:

```text
src="book.jpg"
alt="Könyv"
```

két attribútum található.

A `src` meghatározza, hogy **melyik képet** kell betölteni.

Az `alt` pedig a kép alternatív szövege.

---

# 2. Gyakori HTML attribútumok

Néhány gyakran használt attribútum:

| Attribútum | Feladata               |
| ---------- | ---------------------- |
| `id`       | Egyedi azonosító       |
| `class`    | CSS-osztály megadása   |
| `src`      | Erőforrás elérési útja |
| `href`     | Hivatkozás célja       |
| `alt`      | Kép alternatív szövege |
| `title`    | Kiegészítő információ  |
| `disabled` | Elem letiltása         |
| `value`    | Érték megadása         |
| `name`     | Elem neve              |

Például:

```html
<input
    type="text"
    name="username"
    value="Péter"
    disabled
/>
```

Itt több attribútumot használunk.

---

# 3. Attribútumok Vue template-ben

Vue-ban ugyanúgy használhatunk hagyományos HTML-attribútumokat:

```vue
<template>
    <img
        src="/images/book.jpg"
        alt="Könyv"
    />
</template>
```

Ezek értéke ebben az esetben **statikus**, vagyis nem változik a komponens állapotától függően.

---

# 4. Dinamikus attribútumok

Vue egyik fontos lehetősége, hogy egy attribútum értékét **JavaScript-változóhoz köthetjük**.

Például:

```vue
<script setup>
const imageUrl = '/images/book.jpg';
</script>

<template>
    <img :src="imageUrl" />
</template>
```

Itt:

```vue
:src="imageUrl"
```

azt jelenti:

> Az `src` attribútum értékét az `imageUrl` változó aktuális értéke adja.

---

# 5. A `:` jelentése

A:

```vue
:src="imageUrl"
```

a következő rövid formája:

```vue
v-bind:src="imageUrl"
```

Tehát:

```vue
:src="imageUrl"
```

és:

```vue
v-bind:src="imageUrl"
```

ugyanazt jelenti.

A `v-bind` segítségével **dinamikus adatkapcsolatot** hozunk létre egy Vue-adat és egy HTML-attribútum között.

---

# 6. Dinamikus `class`

A `class` attribútum értékét is dinamikusan meghatározhatjuk.

```vue
<script setup>
const isActive = true;
</script>

<template>
    <p :class="{ active: isActive }">Szöveg</p>
</template>
```

Ha:

```text
isActive = true
```

akkor az elem megkapja az:

```text
active
```

CSS-osztályt.

---

# 7. Dinamikus `style`

A `style` attribútum is lehet dinamikus:

```vue
<script setup>
const color = 'red';
</script>

<template>
    <p :style="{ color: color }">Piros szöveg</p>
</template>
```

Itt a `color` változó határozza meg a szöveg színét.

---

# 8. Dinamikus `href`

Linkeknél is használhatunk attribútum-kötést:

```vue
<script setup>
const url = 'https://example.com';
</script>

<template>
    <a :href="url"> Weboldal </a>
</template>
```

A Vue az `url` változó aktuális értékét fogja használni a `href` attribútumban.

---

# 9. Dinamikus `disabled`

Egy gomb engedélyezett vagy letiltott állapotát is meghatározhatjuk:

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

akkor a gomb letiltott lesz.

---

# 10. Attribútum és interpoláció közötti különbség

Ez fontos!

### Szöveg megjelenítéséhez:

```vue
<p>{{ name }}</p>
```

A `{{ }}` **szöveginterpoláció**.

### Attribútum dinamikus értékéhez:

```vue
<img :src="imageUrl" />
```

A `:` vagyis a `v-bind` **attribútumkötés**.

Nem így:

```vue
<img src="{{ imageUrl }}" />
```

hanem:

```vue
<img :src="imageUrl" />
```

---

# 11. Több attribútum egyidejű használata

Természetesen egy elemen több attribútum is lehet:

```vue
<img :src="imageUrl" :alt="imageAlt" :class="imageClass" />
```

Itt három attribútum értékét kapcsoltuk Vue-adatokhoz:

```text
src   → imageUrl
alt   → imageAlt
class → imageClass
```

---

# 12. Attribútumok komponenseknél

A Vue-ban az attribútum fogalma nem csak HTML-elemeknél fontos.

Saját komponensnek is adhatunk úgynevezett **propokat**:

```vue
<Book title="Egri csillagok" author="Gárdonyi Géza" />
```

Itt:

```text
title="Egri csillagok"
author="Gárdonyi Géza"
```

a komponens számára átadott adatok.

Ezeket a gyermekkomponens **props** segítségével kaphatja meg.

Például:

```vue
<script setup>
defineProps(['title', 'author']);
</script>

<template>
    <h2>{{ title }}</h2>
    <p>{{ author }}</p>
</template>
```

---

# 13. Attribútumok és reaktivitás

A dinamikus attribútumok a Vue reaktivitásával is együtt működnek.

Például:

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

# 14. Rövid összehasonlítás

| Megoldás                | Jelentése            |
| ----------------------- | -------------------- |
| `src="image.jpg"`       | Statikus attribútum  |
| `:src="imageUrl"`       | Dinamikus attribútum |
| `v-bind:src="imageUrl"` | Ugyanaz, mint `:src` |
| `{{ imageUrl }}`        | Szöveginterpoláció   |
| `@click="..."`          | Eseménykezelés       |

---

# Összefoglalás

Az **attribútumok** a HTML-elemek tulajdonságai, amelyek meghatározzák az elemek különböző jellemzőit.

Például:

```html
<img
    src="book.jpg"
    alt="Könyv"
/>
```

Vue-ban az attribútumok értékeit dinamikusan is megadhatjuk:

```vue
<img :src="imageUrl" :alt="imageAlt" />
```

A `:` a `v-bind` rövidítése.

**Röviden:**

> **Az attribútumok a HTML-elemek tulajdonságai; Vue-ban a `v-bind` (`:`) segítségével ezek értékét dinamikusan összekapcsolhatjuk a komponens adataival.**

---

# Gyakorló feladatok

Az alábbi **20 feladat megoldás nélkül** készült.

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
