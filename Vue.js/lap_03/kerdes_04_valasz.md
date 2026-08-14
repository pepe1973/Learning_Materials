# Hogyan tudunk stílust adni a `template` elemeinek `Vue.js` esetén?

Vue.js-ben a template elemeinek stílusozására alapvetően **ugyanazokat a CSS-eszközöket használhatjuk, mint hagyományos HTML esetén**. A Vue azonban lehetőséget biztosít arra is, hogy a CSS-osztályokat és az inline stílusokat **dinamikusan, a komponens adatai alapján** változtassuk.

A legfontosabb lehetőségek:

1. hagyományos CSS használata,
2. külső CSS-fájl használata,
3. `<style>` blokk használata,
4. `class` attribútum használata,
5. dinamikus `:class` használata,
6. inline `style` használata,
7. dinamikus `:style` használata,
8. scoped CSS használata.

---

# 1. Hagyományos CSS-osztály használata

A Vue template-ben ugyanúgy használhatjuk a `class` attribútumot, mint HTML-ben:

```vue
<template>
    <h1 class="cim">Könyvek</h1>
</template>
```

A CSS:

```css
.cim {
    color: blue;
    font-size: 30px;
}
```

A `cim` osztályhoz tartozó stílus így kerül alkalmazásra a `<h1>` elemre.

---

# 2. CSS a `<style>` blokkban

Egy Vue Single-File Componentben a CSS-t közvetlenül a `.vue` fájlban is elhelyezhetjük:

```vue
<template>
    <h1 class="cim">Könyvek</h1>
</template>

<style>
.cim {
    color: blue;
    font-size: 30px;
}
</style>
```

A `.vue` fájl tehát tartalmazhat:

```text
<template>
    ...
</template>

<script>
    ...
</script>

<style>
    ...
</style>
```

részeket.

---

# 3. Külső CSS-fájl használata

A CSS-t külön fájlba is tehetjük.

Például:

```text
src/
├── assets/
│   └── stilus.css
└── App.vue
```

A CSS:

```css
.cim {
    color: blue;
}
```

Ezután a CSS-fájlt importálhatjuk:

```vue
<script setup>
import './assets/stilus.css';
</script>

<template>
    <h1 class="cim">Könyvek</h1>
</template>
```

Ez különösen akkor hasznos, ha több komponensben is szeretnénk használni ugyanazokat a stílusokat.

---

# 4. Több CSS-osztály használata

Egy elemhez több osztályt is rendelhetünk:

```vue
<template>
    <p class="szoveg kiemelt">Fontos információ</p>
</template>
```

A CSS:

```css
.szoveg {
    font-size: 18px;
}

.kiemelt {
    font-weight: bold;
}
```

Mindkét osztály stílusa alkalmazásra kerül.

---

# 5. Dinamikus `class`

Vue egyik fontos lehetősége, hogy a CSS-osztályokat **dinamikusan** is beállíthatjuk.

Ehhez használhatjuk a `:class` kötést:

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

akkor az elem:

```html
<p class="active"></p>
```

lesz.

Ha:

```text
isActive = false
```

akkor az `active` osztály nem kerül rá.

---

# 6. Több dinamikus osztály

Több CSS-osztályt is feltételhez köthetünk:

```vue
<template>
    <p
        :class="{
            active: isActive,
            error: hasError,
        }"
    >
        Üzenet
    </p>
</template>
```

Ebben az esetben:

```text
isActive = true
```

esetén megkapja az `active` osztályt.

```text
hasError = true
```

esetén pedig az `error` osztályt.

---

# 7. Dinamikus osztály változóval

A `class` értékét közvetlenül egy változóhoz is köthetjük:

```vue
<script setup>
const className = 'kiemelt';
</script>

<template>
    <p :class="className">Fontos szöveg</p>
</template>
```

Ez azt eredményezi, hogy:

```html
<p class="kiemelt"></p>
```

---

# 8. Inline `style`

CSS-t közvetlenül a template-ben is megadhatunk:

```vue
<template>
    <p style="color: red; font-size: 20px;">Piros szöveg</p>
</template>
```

Ez a hagyományos HTML inline stílus.

Egyszerű esetekben használható, de nagyobb alkalmazásoknál általában célszerűbb CSS-osztályokat használni.

---

# 9. Dinamikus `:style`

A Vue lehetővé teszi, hogy a `style` attribútumot is dinamikusan kössük adatokhoz.

```vue
<script setup>
const textColor = 'red';
</script>

<template>
    <p :style="{ color: textColor }">Piros szöveg</p>
</template>
```

Itt:

```vue
:style="{ color: textColor }"
```

azt jelenti, hogy a `color` CSS-tulajdonság értékét a `textColor` változó adja.

---

# 10. Több dinamikus style tulajdonság

Több CSS-tulajdonságot is megadhatunk:

```vue
<script setup>
const textColor = 'blue';
const fontSize = '24px';
</script>

<template>
    <p
        :style="{
            color: textColor,
            fontSize: fontSize,
        }"
    >
        Szöveg
    </p>
</template>
```

A Vue létrehozza a megfelelő inline stílust.

---

# 11. Style objektummal

A stílusokat egy objektumban is tárolhatjuk:

```vue
<script setup>
const styleObject = {
    color: 'green',
    fontSize: '24px',
    fontWeight: 'bold',
};
</script>

<template>
    <p :style="styleObject">Zöld szöveg</p>
</template>
```

Ez akkor lehet hasznos, ha több CSS-tulajdonságot szeretnénk együtt kezelni.

---

# 12. `class` vagy `style`?

Általában érdemes megkülönböztetni a két megoldást.

### `class`

```vue
<p class="kiemelt">
```

A stílusokat CSS-ben határozzuk meg:

```css
.kiemelt {
    color: red;
    font-weight: bold;
}
```

### `style`

```vue
<p :style="{ color: textColor }">
```

A stílusérték közvetlenül az elemhez kapcsolódik.

**Általános szabály:**

> Ha egy stílushoz tartozó tulajdonságokat CSS-ben jól el lehet különíteni, általában célszerű CSS-osztályt használni. Dinamikus értékeknél a `:class` és `:style` különösen hasznos.

---

# 13. Scoped CSS

Vue SFC esetén használhatjuk a:

```vue
<style scoped>
```

formát is.

Például:

```vue
<template>
    <h1 class="cim">Könyvek</h1>
</template>

<style scoped>
.cim {
    color: blue;
}
</style>
```

A `scoped` azt eredményezi, hogy az adott komponenshez tartozó CSS-szabályok **ne általánosan az alkalmazás összes megfelelő elemére vonatkozzanak**, hanem az adott komponens elemeire legyenek korlátozva.

Ez nagyon hasznos komponensalapú fejlesztésnél.

---

# 14. Példa egy teljes komponensre

```vue
<script setup>
import { ref } from 'vue';

const isActive = ref(false);
const textColor = ref('blue');
</script>

<template>
    <div class="container">
        <h1 class="cim">Könyvek</h1>

        <p
            :class="{ active: isActive }"
            :style="{ color: textColor }"
        >
            Könyvek listája
        </p>

        <button @click="isActive = !isActive">Állapot váltása</button>
    </div>
</template>

<style scoped>
.container {
    padding: 20px;
}

.cim {
    font-size: 30px;
}

.active {
    font-weight: bold;
    background-color: lightgray;
}
</style>
```

Ebben egyszerre használjuk:

```text
class
:class
:style
<style scoped>
```

---

# 15. Összefoglaló

Vue-ban tehát többféleképpen adhatunk stílust a template elemeinek:

| Megoldás         | Példa                  | Felhasználás                     |
| ---------------- | ---------------------- | -------------------------------- |
| `class`          | `class="cim"`          | Statikus CSS-osztály             |
| `:class`         | `:class="className"`   | Dinamikus CSS-osztály            |
| `style`          | `style="color: red"`   | Statikus inline stílus           |
| `:style`         | `:style="styleObject"` | Dinamikus inline stílus          |
| `<style>`        | `<style>...</style>`   | Komponenshez tartozó CSS         |
| `<style scoped>` | `<style scoped>`       | Komponensre korlátozott CSS      |
| külső CSS        | `import "./style.css"` | Közös/újrahasznosítható stílusok |

A leggyakrabban használt megoldások:

```vue
<p class="cim">
```

statikus stílushoz,

```vue
<p :class="{ active: isActive }">
```

dinamikus CSS-osztályhoz,

és:

```vue
<p :style="{ color: textColor }">
```

dinamikus inline stílushoz.

---

# Gyakorló feladatok

Az alábbi **10 feladatot megoldás nélkül** kell elkészíteni.

### 1. feladat – Egyszerű CSS-osztály

Készíts egy Vue komponenst, amelyben egy `<h1>` elem `cim` nevű CSS-osztályt kap.

A címsor legyen:

- 30 px méretű,
- félkövér,
- középre igazított.

---

### 2. feladat – Több CSS-osztály

Készíts egy `<p>` elemet, amely egyszerre két CSS-osztályt használ:

```text
szoveg
kiemelt
```

A `szoveg` osztály állítsa be a betűméretet, a `kiemelt` pedig a betű vastagságát.

---

### 3. feladat – `:class` használata

Hozz létre egy `isActive` változót.

Egy `<p>` elem akkor kapja meg az `active` CSS-osztályt, amikor az `isActive` értéke `true`.

Készíts egy gombot is, amellyel az állapot megváltoztatható.

---

### 4. feladat – Több feltételes osztály

Hozz létre két állapotot:

```text
isActive
hasError
```

Készíts egy `<p>` elemet, amely:

- `active` osztályt kap, ha `isActive` igaz,
- `error` osztályt kap, ha `hasError` igaz.

---

### 5. feladat – Dinamikus osztálynév

Hozz létre egy `className` változót.

A változó értékét kösd egy `<div>` elem `class` attribútumához a `:class` segítségével.

Készíts lehetőséget arra, hogy a `className` értéke megváltozzon.

---

### 6. feladat – Inline `style`

Készíts egy `<p>` elemet, amelynek inline stílusban:

- piros legyen a szövege,
- 20 px legyen a betűmérete,
- félkövér legyen.

---

### 7. feladat – Dinamikus `:style`

Hozz létre egy `textColor` változót.

Egy `<p>` elem színét a `textColor` változó határozza meg.

Készíts egy gombot, amely megváltoztatja a szöveg színét.

---

### 8. feladat – Style objektum

Hozz létre egy `styleObject` objektumot, amely tartalmazza:

```text
color
fontSize
fontWeight
```

tulajdonságokat.

Az objektumot használd egy `<p>` elem dinamikus stílusának meghatározására.

---

### 9. feladat – `scoped` CSS

Készíts egy `Book.vue` komponenst.

A komponensben legyen:

- egy címsor,
- egy szerző,
- egy ár.

A komponenshez tartozó CSS-t `<style scoped>` blokkban helyezd el.

---

### 10. feladat – Összetett stílusozás

Készíts egy könyvmegjelenítő Vue komponenst, amelyben:

- a könyv címe CSS-osztályt használ,
- a könyv szerzője másik CSS-osztályt használ,
- a könyv ára dinamikus `:class` segítségével kapjon osztályt,
- a könyv státusza dinamikus `:style` segítségével változtassa meg a szöveg színét,
- a CSS-t `<style scoped>` blokkban helyezd el.

Az állapotokat gombok segítségével lehessen megváltoztatni.
