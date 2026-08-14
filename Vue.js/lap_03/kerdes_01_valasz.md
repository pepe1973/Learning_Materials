# Mi az a `Vue template`? (Végén feladatokkal!)

A **Vue template** egy Vue komponensnek az a része, amely meghatározza, hogy **milyen felhasználói felület (UI) jelenjen meg**, és hogyan kapcsolódjon az alkalmazás adataihoz.

Egy SFC-ben a template-et a:

```vue
<template>...</template>
```

elem határolja.

> **A Vue template lényegében HTML-alapú, deklaratív leírása annak, hogy a komponens milyen UI-t jelenítsen meg.**

---

## 1. Egyszerű példa

```vue
<template>
    <h1>Hello Vue!</h1>
    <p>Ez egy Vue alkalmazás.</p>
</template>
```

Ez a böngészőben:

```text
Hello Vue!
Ez egy Vue alkalmazás.
```

felületet eredményezi.

A Vue template alapvetően **HTML-szerű szintaxist** használ, de a Vue számos saját lehetőséggel egészíti ki.

---

# 2. JavaScript érték megjelenítése

A template-ben a `{{ }}` szintaxissal JavaScript-adatokat jeleníthetünk meg.

```vue
<script setup>
const name = 'Péter';
</script>

<template>
    <h1>Üdvözöllek, {{ name }}!</h1>
</template>
```

A megjelenő eredmény:

```text
Üdvözöllek, Péter!
```

A:

```vue
{{ name }}
```

kifejezést **interpolációnak** nevezzük.

---

# 3. Kifejezések használata

Nem csak egyszerű változókat használhatunk:

```vue
<template>
    <p>{{ 10 + 20 }}</p>
</template>
```

Eredmény:

```text
30
```

Vagy:

```vue
<template>
    <p>{{ name.toUpperCase() }}</p>
</template>
```

A template-ben tehát bizonyos JavaScript-kifejezéseket is használhatunk.

---

# 4. Adatok kötése HTML-attribútumokhoz

A Vue segítségével egy adatot HTML-attribútumhoz is kapcsolhatunk.

```vue
<script setup>
const imageUrl = '/images/book.png';
</script>

<template>
    <img :src="imageUrl" />
</template>
```

A:

```vue
:src="imageUrl"
```

azt jelenti, hogy az `src` értékét a Vue az `imageUrl` adatból állítja elő.

A `:` a `v-bind:` rövidítése.

Tehát:

```vue
:src="imageUrl"
```

ugyanazt jelenti, mint:

```vue
v-bind:src="imageUrl"
```

---

# 5. Eseménykezelés

A template-ben eseményeket is kezelhetünk.

```vue
<script setup>
function sayHello() {
    alert('Hello!');
}
</script>

<template>
    <button @click="sayHello">Kattints!</button>
</template>
```

A:

```vue
@click
```

a Vue eseménykezelési szintaxisa.

Ez rövidítése:

```vue
v-on:click
```

---

# 6. Feltételes megjelenítés

A Vue template segítségével feltételesen is megjeleníthetünk elemeket.

```vue
<script setup>
const loggedIn = true;
</script>

<template>
    <p v-if="loggedIn">Üdvözöllek!</p>

    <p v-else>Kérlek, jelentkezz be!</p>
</template>
```

A Vue a `loggedIn` értéke alapján dönti el, melyik elem jelenjen meg.

---

# 7. Listák megjelenítése

A `v-for` segítségével tömb elemeit jeleníthetjük meg.

```vue
<script setup>
const books = ['Egri csillagok', 'A Pál utcai fiúk', 'Tüskevár'];
</script>

<template>
    <ul>
        <li
            v-for="book in books"
            :key="book"
        >
            {{ book }}
        </li>
    </ul>
</template>
```

Eredmény:

```text
• Egri csillagok
• A Pál utcai fiúk
• Tüskevár
```

---

# 8. Űrlapok kezelése

A template-ben a `v-model` segítségével kétirányú adatkapcsolatot hozhatunk létre egy űrlapelem és egy reaktív adat között.

```vue
<script setup>
import { ref } from 'vue';

const name = ref('');
</script>

<template>
    <input v-model="name" />

    <p>Az Ön neve: {{ name }}</p>
</template>
```

Ha a felhasználó beírja:

```text
Péter
```

akkor a `name` értéke automatikusan:

```text
"Péter"
```

lesz.

---

# 9. Komponensek használata

A Vue template-ben saját komponenseket is használhatunk.

```vue
<script setup>
import Book from './components/Book.vue';
</script>

<template>
    <h1>Könyvek</h1>

    <Book />
    <Book />
</template>
```

Így a template nemcsak HTML-elemekből állhat, hanem saját Vue komponensekből is.

---

# 10. A template deklaratív

Ez különösen fontos a Vue megértéséhez.

Nem azt mondjuk meg részletesen, **hogyan** módosítsa a DOM-ot:

```javascript
document.querySelector(...)
```

hanem azt írjuk le, **milyen UI-t szeretnénk** az aktuális adatok alapján.

Például:

```vue
<template>
    <h1>{{ title }}</h1>
</template>
```

Ez lényegében azt jelenti:

> A `<h1>` tartalma mindig legyen a `title` aktuális értéke.

A Vue gondoskodik arról, hogy az UI kövesse az adatok változását.

---

# 11. A template és az SFC kapcsolata

Egy tipikus Vue SFC:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<template>
    <p>{{ count }}</p>

    <button @click="count++">Növelés</button>
</template>

<style scoped>
button {
    padding: 10px;
}
</style>
```

Itt:

```text
<script setup>
      ↓
komponens logikája

<template>
      ↓
komponens UI-ja

<style>
      ↓
komponens stílusa
```

---

# 12. Fontosabb Vue template elemek

| Szintaxis         | Feladat                              |
| ----------------- | ------------------------------------ |
| `{{ value }}`     | Adat megjelenítése                   |
| `:src="url"`      | Attribútum dinamikus kötése          |
| `@click="..."`    | Esemény kezelése                     |
| `v-if`            | Feltételes megjelenítés              |
| `v-for`           | Lista megjelenítése                  |
| `v-model`         | Űrlapelem és állapot összekapcsolása |
| `:class`          | Dinamikus CSS-osztály                |
| `:style`          | Dinamikus inline stílus              |
| `<MyComponent />` | Saját komponens használata           |

---

# Összefoglalás

A **Vue template** egy komponens felhasználói felületének deklaratív leírása.

Például:

```vue
<template>
    <h1>{{ title }}</h1>

    <button @click="count++">
        {{ count }}
    </button>
</template>
```

A template tehát **HTML-alapú**, de a Vue saját szintaxisával kiegészítve lehetővé teszi:

- adatok megjelenítését,
- események kezelését,
- feltételek kezelését,
- listák megjelenítését,
- adatkövetést,
- komponensek használatát.

**Röviden:**

> **A Vue template azt írja le deklaratív módon, hogy a komponens aktuális állapota alapján hogyan nézzen ki a felhasználói felület.**

---

# Gyakorló feladatok

Az alábbi feladatok **megoldás nélkül** értendők.

### 1. feladat – Egyszerű template

Készíts egy Vue komponenst, amely egy `<h1>` elemben megjeleníti:

```text
Hello Vue!
```

---

### 2. feladat – Interpoláció

Hozz létre egy `name` változót, amelynek értéke `"Péter"`, majd jelenítsd meg a template-ben:

```text
Üdvözöllek, Péter!
```

---

### 3. feladat – Kifejezés a template-ben

Hozz létre két számot:

```text
a = 15
b = 25
```

A template-ben jelenítsd meg az összegüket interpoláció segítségével.

---

### 4. feladat – `v-bind`

Hozz létre egy `imageUrl` változót, amely egy kép elérési útját tartalmazza.

A template-ben egy `<img>` elem `src` attribútumát kösd hozzá a változóhoz.

---

### 5. feladat – Dinamikus link

Hozz létre egy `url` változót, majd készíts egy `<a>` elemet, amelynek `href` attribútuma a változó értékét használja.

---

### 6. feladat – Eseménykezelés

Készíts egy gombot, amelyre kattintva egy `sayHello()` függvény fut le.

A függvény jelenítsen meg egy `"Hello!"` üzenetet.

---

### 7. feladat – Számláló

Hozz létre egy `count` reaktív változót `0` kezdőértékkel.

Készíts egy gombot, amely minden kattintáskor eggyel növeli az értékét.

A számláló aktuális értéke jelenjen meg a template-ben.

---

### 8. feladat – `v-if`

Hozz létre egy `loggedIn` változót.

Ha az értéke `true`, jelenjen meg:

```text
Bejelentkezve
```

Ha `false`, jelenjen meg:

```text
Nincs bejelentkezve
```

---

### 9. feladat – `v-else`

Készíts olyan template-et, amely egy `isAdmin` változó alapján jeleníti meg:

```text
Adminisztrátor
```

vagy:

```text
Felhasználó
```

---

### 10. feladat – `v-for`

Hozz létre egy tömböt három könyv címével.

A `v-for` segítségével jelenítsd meg a címeket egy rendezetlen listában.

---

### 11. feladat – `key`

Az előző feladatban létrehozott `v-for` ciklust egészítsd ki megfelelő `:key` attribútummal.

---

### 12. feladat – `v-model`

Hozz létre egy szöveges `input` mezőt és egy `name` reaktív változót.

A felhasználó által beírt név jelenjen meg az input alatt:

```text
Az Ön neve: ...
```

---

### 13. feladat – Dinamikus class

Hozz létre egy `active` nevű változót.

Egy elem CSS-osztálya attól függjön, hogy az `active` értéke `true` vagy `false`.

---

### 14. feladat – Dinamikus style

Hozz létre egy `fontSize` változót.

Egy `<p>` elem betűméretét a változó értéke határozza meg.

---

### 15. feladat – Saját komponens

Készíts egy `Book.vue` komponenst, majd használd fel az `App.vue` template-jében.

A `Book.vue` jelenítsen meg egy könyvcímet.

---

### 16. feladat – Több komponens

Készíts három komponenst:

```text
Header.vue
Content.vue
Footer.vue
```

Az `App.vue` template-jében jelenítsd meg mindhárom komponenst.

---

### 17. feladat – Feltételes lista

Hozz létre egy `books` tömböt.

Ha a tömb tartalmaz könyveket, jelenítsd meg őket `v-for` segítségével.

Ha üres a tömb, jelenjen meg:

```text
Nincs elérhető könyv.
```

---

### 18. feladat – Interpoláció és eseménykezelés

Készíts egy `message` reaktív változót.

A template jelenítse meg az aktuális értékét, és legyen egy gomb, amely kattintáskor megváltoztatja az üzenetet.

---

### 19. feladat – Űrlap

Készíts egy egyszerű űrlapot az alábbi mezőkkel:

```text
Név
Email
```

A mezőket `v-model` segítségével kösd reaktív változókhoz.

A template-ben jelenítsd meg az aktuálisan beírt adatokat.

---

### 20. feladat – Összetett Vue template

Készíts egy egyszerű könyvlistát, amelyben minden könyvhöz tartozik:

```text
cím
szerző
ár
```

A template:

- `v-for` segítségével jelenítse meg a könyveket,
- használjon `:key` attribútumot,
- interpolációval jelenítse meg az adatokat,
- `v-if` segítségével jelezze, ha nincs könyv,
- és egy gomb segítségével jelenítse meg, hogy egy könyv kiválasztásra került.
