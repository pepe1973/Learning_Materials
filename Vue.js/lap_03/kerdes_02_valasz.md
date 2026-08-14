# Mit értünk `szöveginterpoláció` alatt `Vue.js` esetén? (Végén feladatokkal!)

A **szöveginterpoláció** a Vue template egyik alapvető lehetősége. Segítségével a JavaScriptben található **adatokat, változókat vagy kifejezéseket HTML-szövegként jeleníthetjük meg**.

A Vue erre a következő jelölést használja:

```vue
{{}}
```

Ezt **kettős kapcsos zárójelnek**, illetve **mustache szintaxisnak** is nevezzük.

> **A `{{ }}` segítségével a Vue template-ben JavaScript-adatok értékét tudjuk megjeleníteni.**

---

## 1. Egyszerű példa

```vue
<script setup>
const name = 'Péter';
</script>

<template>
    <h1>Üdvözöllek, {{ name }}!</h1>
</template>
```

A böngészőben:

```text
Üdvözöllek, Péter!
```

A:

```vue
{{ name }}
```

helyére a Vue behelyettesíti a `name` aktuális értékét.

---

## 2. Hogyan működik?

A folyamat egyszerűsítve:

```text
JavaScript változó
       │
       ▼
    name = "Péter"
       │
       ▼
{{ name }}
       │
       ▼
Vue template
       │
       ▼
Üdvözöllek, Péter!
```

A `{{ }}` tehát kapcsolatot teremt a **komponens adatai** és a **megjelenített szöveg** között.

---

# 3. Nem csak változó használható

A `{{ }}` között nem kizárólag egy változó szerepelhet.

Például:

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

---

# 4. Metódusokat is használhatunk

Például:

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

A `{{ }}` között tehát bizonyos **JavaScript-kifejezéseket** is használhatunk.

---

# 5. Feltételes kifejezés

Használhatunk például ternáris operátort is:

```vue
<script setup>
const age = 20;
</script>

<template>
    <p>{{ age >= 18 ? 'Felnőtt' : 'Kiskorú' }}</p>
</template>
```

Eredmény:

```text
Felnőtt
```

---

# 6. Reaktív adatok interpolációja

A szöveginterpoláció különösen fontos a **reaktivitás** miatt.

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

Kezdetben:

```text
0
```

Ha rákattintunk a gombra:

```text
1
```

Újabb kattintás:

```text
2
```

A Vue automatikusan frissíti a `{{ count }}` helyén megjelenő értéket.

```text
count
  │
  │ változik
  ▼
{{ count }}
  │
  ▼
UI frissül
```

---

# 7. Objektum tulajdonságának megjelenítése

Objektum esetén annak tulajdonságát is megjeleníthetjük:

```vue
<script setup>
const user = {
    name: 'Péter',
    age: 30,
};
</script>

<template>
    <p>Név: {{ user.name }}</p>
    <p>Életkor: {{ user.age }}</p>
</template>
```

Eredmény:

```text
Név: Péter
Életkor: 30
```

---

# 8. Tömb elemének megjelenítése

Tömbből is kiolvashatunk értéket:

```vue
<script setup>
const books = ['Egri csillagok', 'Tüskevár', 'A Pál utcai fiúk'];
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

# 9. Szöveg és interpoláció kombinálása

A `{{ }}` gyakran normál szöveggel együtt szerepel:

```vue
<script setup>
const price = 3500;
</script>

<template>
    <p>A könyv ára: {{ price }} Ft.</p>
</template>
```

Eredmény:

```text
A könyv ára: 3500 Ft.
```

---

# 10. A `{{ }}` nem HTML-beszúrásra való

Fontos különbség, hogy a `{{ }}` **szöveget jelenít meg**, nem pedig HTML-kódot értelmez.

Például:

```vue
<script setup>
const message = '<strong>Hello!</strong>';
</script>

<template>
    <p>{{ message }}</p>
</template>
```

A Vue ezt alapértelmezés szerint szövegként kezeli, nem pedig valódi `<strong>` elemként.

Ha valódi HTML-t szeretnénk renderelni, arra a Vue-ban külön direktíva, a `v-html` szolgál.

---

# 11. `{{ }}` és attribútumok

A `{{ }}` elsősorban **szövegtartalomhoz** használható.

Például helyes:

```vue
<p>{{ name }}</p>
```

Viszont attribútumban nem így írjuk:

```vue
<img src="{{ imageUrl }}" />
```

Helyette a `v-bind` rövid formáját használjuk:

```vue
<img :src="imageUrl" />
```

Tehát:

| Feladat                     | Vue szintaxis  |
| --------------------------- | -------------- |
| Szöveg megjelenítése        | `{{ value }}`  |
| Attribútum értékének kötése | `:src="value"` |
| Esemény kezelése            | `@click="..."` |

---

# 12. Mi történik, ha a változó értéke megváltozik?

Ha a változó reaktív, akkor a Vue automatikusan frissíti a megjelenített értéket.

Például:

```vue
<script setup>
import { ref } from 'vue';

const name = ref('Péter');
</script>

<template>
    <p>Üdv, {{ name }}!</p>

    <button @click="name = 'Anna'">Név módosítása</button>
</template>
```

Kezdetben:

```text
Üdv, Péter!
```

A gombra kattintva:

```text
Üdv, Anna!
```

Nem kell manuálisan módosítanunk a DOM-ot.

---

# 13. A szöveginterpoláció és a deklaratív programozás

A `{{ }}` jól szemlélteti a Vue **deklaratív működését**.

Nem azt mondjuk:

> „Keresd meg ezt a HTML-elemet, majd írd át a szövegét.”

Hanem azt mondjuk:

```vue
<p>{{ name }}</p>
```

vagyis:

> „Ennek a `<p>` elemnek a tartalma legyen a `name` aktuális értéke.”

A Vue pedig gondoskodik a DOM megfelelő frissítéséről.

---

# 14. A szöveginterpoláció összefoglalva

A:

```vue
{{ expression }}
```

forma segítségével egy Vue template-ben **JavaScript-kifejezés eredményét jeleníthetjük meg szövegként**.

Például:

```vue
{{ name }}
```

```vue
{{ user.name }}
```

```vue
{{ price * quantity }}
```

```vue
{{ name.toUpperCase() }}
```

```vue
{{ age >= 18 ? 'Felnőtt' : 'Kiskorú' }}
```

---

## Röviden

> **A Vue szöveginterpolációja lehetővé teszi, hogy a `{{ }}` jelölés segítségével JavaScript-adatokat és kifejezéseket jelenítsünk meg a template HTML-tartalmában.**

A legfontosabb forma:

```vue
{{ változó }}
```

például:

```vue
<p>Üdvözöllek, {{ name }}!</p>
```

---

# Gyakorló feladatok

Az alábbi **20 feladat megoldás nélkül** készült.

### 1. feladat – Egyszerű változó

Hozz létre egy `name` változót `"Péter"` értékkel, majd jelenítsd meg a template-ben a `{{ }}` segítségével.

---

### 2. feladat – Üdvözlő üzenet

Hozz létre egy `name` változót, majd jelenítsd meg:

```text
Üdvözöllek, Péter!
```

A nevet interpoláció segítségével illeszd a szövegbe.

---

### 3. feladat – Szám megjelenítése

Hozz létre egy `age` változót `35` értékkel, majd jelenítsd meg:

```text
Életkor: 35 év
```

---

### 4. feladat – Összeadás

Hozz létre két változót:

```text
a = 25
b = 17
```

A template-ben interpoláció segítségével jelenítsd meg az összegüket.

---

### 5. feladat – Szorzás

Hozz létre egy `price` és egy `quantity` változót.

Jelenítsd meg interpolációval a két érték szorzatát.

---

### 6. feladat – Objektum

Hozz létre egy `user` objektumot az alábbi tulajdonságokkal:

```text
name
age
email
```

A template-ben jelenítsd meg mindhárom tulajdonság értékét interpoláció segítségével.

---

### 7. feladat – Tömb első eleme

Hozz létre egy három könyvcímet tartalmazó tömböt.

Interpoláció segítségével jelenítsd meg a tömb első elemét.

---

### 8. feladat – Tömb utolsó eleme

Az előző feladat tömbjét használva jelenítsd meg annak utolsó elemét.

---

### 9. feladat – String metódus

Hozz létre egy `name` változót.

Interpoláció segítségével jelenítsd meg a nevét teljes egészében nagybetűkkel.

---

### 10. feladat – Szöveg összefűzése

Hozz létre két változót:

```text
firstName
lastName
```

Interpoláció segítségével jelenítsd meg a teljes nevet egyetlen `<p>` elemben.

---

### 11. feladat – Feltételes kifejezés

Hozz létre egy `age` változót.

Interpoláció segítségével jelenítsd meg:

```text
Felnőtt
```

ha az életkor legalább 18, egyébként pedig:

```text
Kiskorú
```

---

### 12. feladat – Ár kiszámítása

Hozz létre:

```text
price
quantity
```

változókat.

Interpoláció segítségével jelenítsd meg a teljes árat:

```text
Teljes ár: ... Ft
```

---

### 13. feladat – Kedvezmény

Hozz létre egy `price` és egy `discount` változót.

Interpoláció segítségével számítsd ki és jelenítsd meg a kedvezményes árat.

---

### 14. feladat – Boolean érték

Hozz létre egy `isLoggedIn` változót.

Interpoláció segítségével jelenítsd meg az értékét.

---

### 15. feladat – Reaktív változó

Hozz létre egy `count` nevű `ref()` változót `0` kezdőértékkel.

Jelenítsd meg az értékét interpoláció segítségével.

Készíts egy gombot, amely növeli a számláló értékét.

---

### 16. feladat – Név módosítása

Hozz létre egy reaktív `name` változót.

Jelenítsd meg:

```text
Az aktuális név: ...
```

Készíts egy gombot, amely megváltoztatja a név értékét.

---

### 17. feladat – Dátum megjelenítése

Hozz létre egy változót, amely egy dátumot tartalmaz.

Interpoláció segítségével jelenítsd meg:

```text
Mai dátum: ...
```

---

### 18. feladat – Több adat egyetlen szövegben

Hozz létre egy könyvet reprezentáló objektumot:

```text
title
author
price
```

Egyetlen `<p>` elemben jelenítsd meg az összes adatot interpoláció segítségével.

---

### 19. feladat – Interpoláció és `v-for`

Hozz létre egy könyveket tartalmazó tömböt.

A `v-for` segítségével járd be a tömböt, és minden könyv címét interpoláció segítségével jelenítsd meg.

---

### 20. feladat – Összetett feladat

Készíts egy egyszerű könyvkomponenst, amely egy könyv objektumából jeleníti meg:

```text
Cím
Szerző
Ár
Készlet
```

Az adatokat interpoláció segítségével jelenítsd meg.

Ha a készlet értéke `0`, jelenjen meg:

```text
Nincs készleten
```

Ha a készlet nagyobb mint `0`, jelenjen meg:

```text
Készleten: ... db
```

A feladat megoldásakor használd az eddig tanult Vue template-szintaxist, különösen a **`{{ }}` interpolációt**.
