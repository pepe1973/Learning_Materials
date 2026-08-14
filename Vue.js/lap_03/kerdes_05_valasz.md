# Hogyan tudunk `JavaScript` tartalmat beszúrni `Vue.js template-be`? (Végén feladatokkal!)

Vue.js esetén a **JavaScript-kifejezéseket** elsősorban a **`{{ }}` interpolációval** tudjuk beilleszteni a template HTML-szerű részébe.

A `{{ }}` között JavaScript-kifejezést írhatunk, amelynek eredményét a Vue megjeleníti.

---

# 1. Egyszerű változó megjelenítése

```vue
<script setup>
const name = 'Péter';
</script>

<template>
    <h1>Hello {{ name }}!</h1>
</template>
```

A böngészőben:

```text
Hello Péter!
```

jelenik meg.

A:

```vue
{{ name }}
```

azt jelenti:

> A Vue értékelje ki a `name` változót, és az eredményét helyezze be ide.

---

# 2. JavaScript-kifejezések használata

Nem csak változókat írhatunk a `{{ }}` közé.

Például:

```vue
<script setup>
const a = 10;
const b = 20;
</script>

<template>
    <p>{{ a + b }}</p>
</template>
```

Eredmény:

```text
30
```

A `{{ }}` tehát **JavaScript-kifejezések kiértékelésére** is alkalmas.

---

# 3. Szövegek összefűzése

```vue
<script setup>
const firstName = 'Péter';
const lastName = 'Kovács';
</script>

<template>
    <p>{{ firstName + ' ' + lastName }}</p>
</template>
```

Eredmény:

```text
Péter Kovács
```

Használhatunk template stringet is:

```vue
<p>{{ `${firstName} ${lastName}` }}</p>
```

---

# 4. Tulajdonság elérése objektumból

Ha van egy objektumunk:

```vue
<script setup>
const book = {
    title: 'Egri csillagok',
    author: 'Gárdonyi Géza',
};
</script>
```

akkor:

```vue
<template>
    <h2>{{ book.title }}</h2>
    <p>{{ book.author }}</p>
</template>
```

Az objektum tulajdonságait a JavaScript szokásos pontozásos szintaxisával érjük el:

```text
book.title
book.author
```

---

# 5. Tömbök használata

Tömb elemeit is elérhetjük:

```vue
<script setup>
const books = ['Egri csillagok', 'A Pál utcai fiúk', 'Tüskevár'];
</script>

<template>
    <p>{{ books[0] }}</p>
</template>
```

Eredmény:

```text
Egri csillagok
```

---

# 6. Metódusok használata

JavaScript-metódusokat is használhatunk:

```vue
<script setup>
const name = 'Péter';
</script>

<template>
    <p>{{ name.toUpperCase() }}</p>
</template>
```

Eredmény:

```text
PÉTER
```

Másik példa:

```vue
<p>{{ name.length }}</p>
```

Ez a név karaktereinek számát jeleníti meg.

---

# 7. Feltételes kifejezés

A ternáris operátort is használhatjuk:

```vue
<script setup>
const age = 20;
</script>

<template>
    <p>
        {{ age >= 18 ? 'Felnőtt' : 'Kiskorú' }}
    </p>
</template>
```

Ha `age` legalább 18, akkor:

```text
Felnőtt
```

ellenkező esetben:

```text
Kiskorú
```

jelenik meg.

---

# 8. JavaScript-tartalom attribútumban

A `{{ }}` **nem használható attribútumok dinamikus értékének megadására**.

Például ez nem megfelelő:

```vue
<img src="{{ imageUrl }}" />
```

Ehelyett a `v-bind` vagy annak rövid formája használatos:

```vue
<img :src="imageUrl" />
```

Ugyanez például `href` esetén:

```vue
<a :href="url">
    Weboldal
</a>
```

Tehát:

```text
{{ expression }}
       ↓
HTML tartalma

:attribute="expression"
       ↓
HTML attribútuma
```

---

# 9. JavaScript-kifejezés eseménykezelésben

JavaScript-kódot eseménykezelőknél is megadhatunk.

Például:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<template>
    <p>{{ count }}</p>

    <button @click="count++">Növelés</button>
</template>
```

A:

```vue
@click="count++"
```

egy JavaScript-kifejezést tartalmaz.

A gomb megnyomásakor a `count` értéke eggyel növekszik.

---

# 10. Függvény meghívása

JavaScript-függvényt is meghívhatunk:

```vue
<script setup>
const name = 'Péter';

function greet() {
    return `Szia, ${name}!`;
}
</script>

<template>
    <p>{{ greet() }}</p>
</template>
```

A template-ben:

```vue
{{ greet() }}
```

meghívjuk a `greet()` függvényt, és a visszatérési értéke jelenik meg.

---

# 11. Fontos korlátozás

A `{{ }}` között **JavaScript-kifejezéseket** használunk, nem tetszőleges JavaScript-programot.

Például ez helyes:

```vue
{{ price * quantity }}
```

Ez is:

```vue
{{ name.toUpperCase() }}
```

Viszont összetett utasításokat, például `if`, `for`, változódeklarációt nem írunk közvetlenül a `{{ }}` közé.

Nem így:

```vue
{{ if (age >= 18) { ... } }}
```

Ha összetettebb logikára van szükség, azt a `<script setup>` részben célszerű megvalósítani.

---

# 12. Számítások a `<script setup>` részben

Összetettebb számítás esetén használhatunk például `computed` értéket:

```vue
<script setup>
import { ref, computed } from 'vue';

const price = ref(3000);
const quantity = ref(2);

const total = computed(() => {
    return price.value * quantity.value;
});
</script>

<template>
    <p>Összesen: {{ total }} Ft</p>
</template>
```

A template így egyszerű és áttekinthető marad.

---

# 13. Interpoláció és reaktivitás

A `{{ }}` egyik legfontosabb tulajdonsága, hogy **reaktív adatokkal együtt használható**.

Például:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<template>
    <p>Érték: {{ count }}</p>

    <button @click="count++">Növelés</button>
</template>
```

Kezdetben:

```text
Érték: 0
```

A gomb megnyomása után:

```text
Érték: 1
```

majd:

```text
Érték: 2
```

és így tovább.

A Vue automatikusan frissíti a megjelenített értéket.

---

# 14. A legfontosabb szabályok

Vue template-ben a JavaScript-tartalom beszúrásának legfontosabb módjai:

### Szövegbe:

```vue
{{ expression }}
```

### Attribútumba:

```vue
:attribute="expression"
```

### Eseményhez:

```vue
@click="expression"
```

Például:

```vue
<template>
    <h1>{{ title }}</h1>

    <img :src="imageUrl" />

    <button @click="count++">Kattintás</button>
</template>
```

---

# Összefoglalás

Vue.js template-ben JavaScript-tartalmat elsősorban **interpolációval** tudunk megjeleníteni:

```vue
{{ JavaScript - kifejezés }}
```

Például:

```vue
<p>{{ name }}</p>

<p>{{ price * quantity }}</p>

<p>{{ name.toUpperCase() }}</p>

<p>{{ age >= 18 ? "Felnőtt" : "Kiskorú" }}</p>
```

Dinamikus attribútumoknál a `v-bind` rövid formáját használjuk:

```vue
<img :src="imageUrl" />
```

Eseményeknél pedig:

```vue
<button @click="count++">
    Növelés
</button>
```

**Lényegében tehát:**

> **`{{ }}` → JavaScript-kifejezés eredményének megjelenítése a template-ben.**
> **`:` → JavaScript-adat hozzákötése egy attribútumhoz.**
> **`@` → JavaScript-kifejezés végrehajtása egy esemény hatására.**

---

# Gyakorló feladatok

Az alábbi **20 feladatot megoldás nélkül** kell elkészíteni.

### 1. feladat – Egyszerű változó

Hozz létre egy `name` változót, amely egy nevet tartalmaz.

Jelenítsd meg a nevet egy `<h1>` elemben interpoláció segítségével.

---

### 2. feladat – Két szám összeadása

Hozz létre két változót:

```text
a
b
```

Jelenítsd meg a két változó összegét egy `<p>` elemben.

---

### 3. feladat – Szorzás

Hozz létre egy `price` és egy `quantity` változót.

Jelenítsd meg a termék teljes árát a `{{ }}` segítségével.

---

### 4. feladat – Szöveg összefűzése

Hozz létre:

```text
firstName
lastName
```

változókat.

Jelenítsd meg a teljes nevet egyetlen `<p>` elemben.

---

### 5. feladat – Template string

Hozz létre egy `name` és egy `age` változót.

Jelenítsd meg az alábbihoz hasonló szöveget:

```text
Péter 25 éves.
```

A megoldásban template stringet használj.

---

### 6. feladat – Objektum tulajdonságai

Hozz létre egy `book` objektumot az alábbi tulajdonságokkal:

```text
title
author
price
```

Jelenítsd meg mindhárom adatot a template-ben.

---

### 7. feladat – Tömb elemének megjelenítése

Hozz létre egy `books` tömböt legalább három könyvcímmel.

Jelenítsd meg a tömb első elemét.

---

### 8. feladat – `toUpperCase()`

Hozz létre egy `name` változót.

Jelenítsd meg a nevet csupa nagybetűvel a template-ben.

---

### 9. feladat – `length`

Hozz létre egy `name` változót.

Jelenítsd meg, hogy hány karakterből áll a név.

---

### 10. feladat – Ternáris operátor

Hozz létre egy `age` változót.

A template-ben jelenjen meg:

```text
Felnőtt
```

ha az életkor legalább 18, egyébként:

```text
Kiskorú
```

---

### 11. feladat – Dinamikus `src`

Hozz létre egy `imageUrl` változót.

Egy `<img>` elem `src` attribútumát kösd a változóhoz.

A `{{ }}` interpolációt ne használd az attribútum értékéhez.

---

### 12. feladat – Dinamikus `href`

Hozz létre egy `url` változót.

Egy `<a>` elem `href` attribútumát kösd hozzá.

A link szövege legyen:

```text
Weboldal megnyitása
```

---

### 13. feladat – Gomb és esemény

Hozz létre egy `count` reaktív változót, amelynek kezdeti értéke `0`.

Jelenítsd meg az értékét, és készíts egy gombot, amely minden kattintáskor növeli eggyel.

---

### 14. feladat – Függvény meghívása

Hozz létre egy `greet()` függvényt, amely egy üdvözlő szöveget ad vissza.

Jelenítsd meg a függvény visszatérési értékét a template-ben.

---

### 15. feladat – Objektum és számítás

Hozz létre egy `book` objektumot:

```text
title
price
quantity
```

Jelenítsd meg:

- a könyv címét,
- az egységárat,
- a darabszámot,
- a teljes árat.

A teljes árat JavaScript-kifejezéssel számítsd ki.

---

### 16. feladat – Reaktív szöveg

Hozz létre egy `message` reaktív változót.

Jelenítsd meg a változó értékét.

Készíts egy gombot, amely megváltoztatja a megjelenített szöveget.

---

### 17. feladat – Feltételes megjelenítés kifejezéssel

Hozz létre egy `isLoggedIn` változót.

A template-ben ternáris operátor segítségével jelenítsd meg:

```text
Bejelentkezve
```

vagy:

```text
Nincs bejelentkezve
```

---

### 18. feladat – `computed` használata

Hozz létre:

```text
price
quantity
```

reaktív változókat.

Hozz létre egy `computed` értéket, amely kiszámítja a teljes árat.

A template-ben csak a számított értéket jelenítsd meg.

---

### 19. feladat – Könyv adatainak megjelenítése

Hozz létre egy `book` objektumot:

```text
title
author
year
price
```

A template-ben jelenítsd meg az összes adatot.

A könyv ára mellett jelenjen meg a `Ft` szöveg is.

---

### 20. feladat – Összetett Vue-feladat

Készíts egy egyszerű könyvmegjelenítő komponenst.

Legyen benne egy `book` objektum:

```text
title
author
price
quantity
imageUrl
url
```

A template-ben:

- jelenítsd meg a könyv címét,
- jelenítsd meg a szerzőt,
- számítsd ki és jelenítsd meg a teljes árat,
- jelenítsd meg a könyv képét,
- készíts dinamikus linket a könyvhöz,
- használj legalább egy JavaScript-metódust,
- használj egy ternáris kifejezést,
- készíts egy gombot, amely módosít egy reaktív értéket.

A feladatot **megoldás nélkül** készítsd el.
