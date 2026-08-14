# Hogyan tudunk `kommenteket` elhelyezni `Vue` kódba?

A Vue.js kódban a kommentelés attól függ, hogy **a template-ben, a JavaScript-kódban vagy a CSS-ben** szeretnénk-e megjegyzést elhelyezni.

A Vue Single-File Component (`.vue`) mindhárom területet tartalmazhatja:

```vue
<template>...</template>

<script setup>
...
</script>

<style>
...
</style>
```

Mindegyik részben a hozzá tartozó kommentelési szabályokat kell használni.

---

# 1. Komment a `<template>` részben

A template HTML-szerű szintaxist használ, ezért HTML-kommentet írunk:

```vue
<!-- Ez egy komment -->
```

Például:

```vue
<template>
    <!-- A főcím -->
    <h1>Webáruház</h1>

    <p>Üdvözöljük az oldalon!</p>
</template>
```

A komment **nem jelenik meg az oldal látható tartalmában**.

---

# 2. Többsoros komment a template-ben

HTML-kommenttel több sort is megjegyzésként kezelhetünk:

```vue
<template>
    <!--
        Ez egy
        többsoros
        komment.
    -->

    <h1>Webáruház</h1>
</template>
```

A komment teljes tartalma figyelmen kívül marad a megjelenítés szempontjából.

---

# 3. Komment a `<script setup>` részben

A `<script setup>` JavaScript-kódot tartalmaz, ezért a JavaScript kommentelési szabályait használjuk.

### Egysoros komment

```vue
<script setup>
// Ez egy JavaScript komment

const name = 'Péter';
</script>
```

A `//` után az adott sor hátralévő része kommentnek számít.

---

# 4. Többsoros JavaScript-komment

A JavaScriptben a:

```javascript
/*
    Ez egy
    többsoros
    komment.
*/
```

szintaxist használhatjuk.

Vue-ban például:

```vue
<script setup>
/*
    A könyv adatait
    itt tároljuk.
*/
const book = {
    title: 'Egri csillagok',
    price: 3500,
};
</script>
```

---

# 5. Komment a `<style>` részben

A `<style>` blokk CSS-kódot tartalmaz.

CSS-ben a komment szintaxisa:

```css
/* Ez egy CSS komment */
```

Például:

```vue
<style>
/* A főcím stílusa */
h1 {
    color: blue;
    font-size: 30px;
}
</style>
```

Többsoros komment is használható:

```vue
<style>
/*
    Ez a CSS blokk
    a címsor megjelenését
    szabályozza.
*/

h1 {
    color: blue;
}
</style>
```

---

# 6. Komment egy teljes Vue komponensben

Egy `.vue` fájlban mindhárom kommentelési forma előfordulhat:

```vue
<template>
    <!-- A felhasználó neve -->
    <h1>{{ name }}</h1>
</template>

<script setup>
// A felhasználó neve
const name = 'Péter';

/*
    A komponens adatai
    itt találhatók.
*/
</script>

<style scoped>
/* A cím stílusa */
h1 {
    color: blue;
}
</style>
```

Fontos megfigyelni:

```text
<template>       → <!-- -->
<script setup>   → // vagy /* */
<style>          → /* */
```

---

# 7. Kommentek használata kód kikapcsolására

A kommenteket gyakran használjuk egy kódrészlet ideiglenes kikapcsolására is.

Például:

```vue
<template>
    <h1>Webáruház</h1>

    <!-- <p>Ez jelenleg ki van kapcsolva.</p> -->
</template>
```

A `<p>` elem nem jelenik meg az oldalon.

JavaScript esetén:

```vue
<script setup>
const name = 'Péter';

// const age = 25;
</script>
```

Az `age` változó így nem kerül végrehajtásra.

---

# 8. Kommentek a Vue direktívák mellett

A kommentekkel dokumentálhatjuk azt is, hogy egy-egy Vue direktíva mire szolgál:

```vue
<template>
    <!-- A név megjelenítése -->
    <p>{{ name }}</p>

    <!-- Dinamikus kép -->
    <img :src="imageUrl" />

    <!-- Kattintás kezelése -->
    <button @click="count++">Növelés</button>
</template>
```

Ez különösen hasznos lehet nagyobb komponenseknél.

---

# 9. Fontos: a komment nem JavaScript-interpoláció

A kommentet nem így írjuk:

```vue
{{
<!-- komment -->
}}
```

Ez hibás.

A `{{ }}` JavaScript-kifejezések megjelenítésére szolgál, például:

```vue
{{ name }}
```

A template kommentje pedig:

```vue
<!-- komment -->
```

---

# 10. Kommentek és a böngésző

A template-ben elhelyezett HTML-kommentek a renderelt HTML-ben is megjelenhetnek kommentként, de **nem jelennek meg látható tartalomként az oldalon**.

Például:

```vue
<template>
    <!-- Ez egy megjegyzés -->
    <h1>Hello!</h1>
</template>
```

A felhasználó csak ezt látja:

```text
Hello!
```

A komment azonban a fejlesztői eszközökben megjelenhet.

Ezért **ne helyezzünk érzékeny vagy titkos információt HTML-kommentbe**.

---

# Összefoglalás

Vue.js esetén a kommentelés formája attól függ, melyik részben dolgozunk:

| Vue rész         | Komment szintaxisa | Példa              |
| ---------------- | ------------------ | ------------------ |
| `<template>`     | HTML               | `<!-- komment -->` |
| `<script setup>` | JavaScript         | `// komment`       |
| `<script setup>` | JavaScript         | `/* komment */`    |
| `<style>`        | CSS                | `/* komment */`    |

Egy teljes `.vue` fájlban tehát például:

```vue
<template>
    <!-- HTML-komment -->
    <h1>{{ name }}</h1>
</template>

<script setup>
// JavaScript-komment
const name = 'Péter';

/*
   Többsoros
   JavaScript-komment
*/
</script>

<style scoped>
/* CSS-komment */
h1 {
    color: blue;
}
</style>
```

**A legfontosabb szabály:**

> A Vue nem saját, külön kommentelési szintaxist használ. A `.vue` fájl egyes részeiben az adott nyelv — HTML, JavaScript, CSS — kommentelési szabályait követjük.
