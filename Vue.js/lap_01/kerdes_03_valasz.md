# Mit értünk `deklaratív programozás` alatt `Vue.js` esetén?

A **deklaratív programozás Vue.js-ben** azt jelenti, hogy elsősorban azt írjuk le, **milyen felületet szeretnénk látni az aktuális adatok és állapot alapján**, és nem azt, hogy a DOM-ot milyen lépésekkel kell manuálisan módosítani.

> **Vue-ban az adatokat és a hozzájuk tartozó UI-t deklaráljuk, a DOM tényleges frissítését pedig a Vue reaktivitási rendszere végzi.**

---

## 1. Imperatív megközelítés

Hagyományos JavaScriptben nekünk kell megmondanunk, hogyan módosítsuk a DOM-ot:

```javascript
const button = document.querySelector('#button');
const message = document.querySelector('#message');

button.addEventListener('click', () => {
    message.textContent = 'Megnyomtad a gombot!';
});
```

Itt konkrét lépéseket határozunk meg:

```text
gomb megkeresése
      ↓
üzenet elem megkeresése
      ↓
kattintás figyelése
      ↓
textContent módosítása
      ↓
DOM frissítése
```

Ez **imperatív** megközelítés.

---

# 2. Ugyanez deklaratívan Vue-ban

Vue-ban inkább azt mondjuk meg, hogy **milyen UI tartozzon az aktuális állapothoz**.

```vue
<script setup>
import { ref } from 'vue';

const clicked = ref(false);
</script>

<template>
    <button @click="clicked = true">Kattints!</button>

    <h1 v-if="clicked">Megnyomtad a gombot!</h1>
</template>
```

Itt nem írjuk le, hogyan kell a DOM-ból megkeresni a `<h1>` elemet, majd azt megjeleníteni.

Azt deklaráljuk:

```text
clicked = false
    ↓
ne jelenjen meg a <h1>

clicked = true
    ↓
jelenjen meg a <h1>
```

A DOM módosítását a Vue végzi.

---

# 3. A Vue reaktivitása

A deklaratív működés szorosan kapcsolódik a **Vue reaktivitási rendszeréhez**.

Például:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<template>
    <h1>{{ count }}</h1>

    <button @click="count++">Növelés</button>
</template>
```

Kezdetben:

```text
count = 0
    ↓
<h1>0</h1>
```

A gomb megnyomása után:

```text
count = 1
    ↓
<h1>1</h1>
```

Majd:

```text
count = 2
    ↓
<h1>2</h1>
```

A fejlesztőnek nem kell ilyet írnia:

```javascript
document.querySelector('h1').textContent = count;
```

A Vue automatikusan követi a `count` változását, és frissíti az érintett DOM-részt.

---

# 4. A deklaratív szemlélet lényege Vue-ban

A gondolkodásmód:

```text
       REAKTÍV ADAT
             │
             ▼
      Vue template
             │
             ▼
       kívánt UI
             │
             ▼
           Vue
             │
             ▼
           DOM
```

A fejlesztő azt írja le:

> **„Ha az adatok ilyenek, akkor a felület nézzen ki így.”**

Nem pedig:

> **„Keresd meg ezt a DOM-elemet, majd változtasd meg ezt a tulajdonságát.”**

---

# 5. Feltételes megjelenítés

A deklaratív szemlélet nagyon jól látható a `v-if` használatánál.

```vue
<template>
    <p v-if="isLoggedIn">Be vagy jelentkezve.</p>

    <p v-else>Kérlek, jelentkezz be!</p>
</template>
```

A Vue számára deklaráljuk:

```text
isLoggedIn = true
    ↓
"Be vagy jelentkezve."

isLoggedIn = false
    ↓
"Kérlek, jelentkezz be!"
```

Nem kell manuálisan:

```text
DOM elem létrehozása
DOM elem törlése
DOM elem keresése
szöveg módosítása
```

---

# 6. Lista megjelenítése

Hasonló a helyzet a `v-for` használatakor:

```vue
<script setup>
import { ref } from 'vue';

const books = ref(['JavaScript', 'React', 'Vue']);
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

Itt azt deklaráljuk:

> A `books` tömb minden eleméhez tartozzon egy `<li>` elem.

Ha a tömb megváltozik, a Vue gondoskodik a szükséges UI-frissítésről.

---

# 7. Adat kötése a HTML attribútumhoz

Vue-ban deklaratív módon attribútumokat is köthetünk adatokhoz.

```vue
<script setup>
import { ref } from 'vue';

const imageUrl = ref('/images/book.jpg');
</script>

<template>
    <img :src="imageUrl" />
</template>
```

A:

```vue
:src="imageUrl"
```

jelentése:

> Az `<img>` `src` attribútumának értéke legyen az `imageUrl` aktuális értéke.

Ha az `imageUrl` megváltozik, Vue frissíti az attribútumot.

---

# 8. Deklaratív eseménykezelés

Az eseménykezelés is deklaratív módon írható le:

```vue
<button @click="count++">
    Növelés
</button>
```

Azt mondjuk:

> Ha a gombra kattintanak, módosítsd a `count` értékét.

A DOM-eseményfigyelő kezelésének részleteit Vue kezeli.

---

# 9. Vue és a DOM

A lényeges különbség:

### Imperatív JavaScript

```text
Adat változik
    ↓
DOM megkeresése
    ↓
DOM manuális módosítása
```

### Deklaratív Vue

```text
Adat változik
    ↓
Vue reaktivitás
    ↓
Vue meghatározza a szükséges UI-frissítést
    ↓
DOM frissül
```

Ezért a Vue-ban általában **nem kell közvetlenül manipulálnunk a DOM-ot**.

---

# 10. Deklaratív programozás és komponensek

A komponensalapú fejlesztés és a deklaratív programozás jól kiegészíti egymást.

Például:

```text
App
 │
 ├── Header
 ├── ProductList
 │     └── Product
 └── Footer
```

A komponensek deklarálják, hogy az adott állapot és adatok alapján milyen UI-t kell megjeleníteniük.

Például egy `Product` komponens:

```vue
<template>
    <article>
        <h2>{{ name }}</h2>
        <p>{{ price }} Ft</p>
    </article>
</template>
```

A komponensnek nem kell tudnia, hogyan kell a DOM-ban létrehozni az `<article>`, `<h2>` és `<p>` elemeket.

Egyszerűen **deklarálja a kívánt struktúrát**.

---

# 11. Deklaratív vs. imperatív Vue-ban

| Imperatív                    | Deklaratív Vue                   |
| ---------------------------- | -------------------------------- |
| DOM-ot közvetlenül kezeljük  | A kívánt UI-t írjuk le           |
| `querySelector()`            | Template                         |
| `textContent = ...`          | `{{ value }}`                    |
| `createElement()`            | HTML elem a template-ben         |
| `appendChild()`              | `v-for`                          |
| `removeChild()`              | `v-if`                           |
| `addEventListener()`         | `@click`, `@input` stb.          |
| DOM-frissítést mi vezéreljük | Vue végzi a szükséges frissítést |

---

# 12. Fontos: Vue-ban is lehet imperatív módon dolgozni

A deklaratív megközelítés **nem azt jelenti, hogy Vue-ban soha nem nyúlunk közvetlenül a DOM-hoz**.

Speciális esetekben például `template ref` segítségével hozzáférhetünk egy DOM-elemhez.

```vue
<script setup>
import { ref, onMounted } from 'vue';

const input = ref(null);

onMounted(() => {
    input.value.focus();
});
</script>

<template>
    <input ref="input" />
</template>
```

Itt már közvetlenül használjuk a DOM-elemet:

```javascript
input.value.focus();
```

Ez azonban inkább kivételes, speciális eset.

A Vue alkalmazások alapvető működését a **deklaratív szemlélet** jellemzi.

---

## Összefoglalás

Vue.js esetén a deklaratív programozás lényege:

> **Azt írjuk le, hogy az aktuális adatok és állapot alapján milyen felületet szeretnénk, a DOM tényleges módosítását pedig a Vue reaktív rendszere végzi.**

A Vue alapvető modellje:

```text
        STATE / ADAT
             │
             ▼
       Vue reaktivitás
             │
             ▼
          TEMPLATE
             │
             ▼
        kívánt UI
             │
             ▼
            DOM
```

Ezért például:

```vue
<h1>{{ count }}</h1>
```

deklaratív módon azt fejezi ki:

> **„A `<h1>` tartalma mindig legyen az aktuális `count` értéke.”**

Nem nekünk kell minden `count` változáskor megkeresni a DOM-elemet és átírni a tartalmát — **ezt a Vue automatikusan kezeli.**
