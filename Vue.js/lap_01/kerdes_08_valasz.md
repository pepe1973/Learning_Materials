# Mit értünk `reaktivitás` alatt `Vue.js` esetén?

A **reaktivitás (reactivity)** a Vue.js egyik legfontosabb tulajdonsága. Azt jelenti, hogy a Vue **figyeli a reaktív adatok változását**, és amikor azok megváltoznak, **automatikusan frissíti azokat a felületi elemeket, amelyek az adatoktól függenek**.

> **Ha egy reaktív adat megváltozik, Vue automatikusan gondoskodik a hozzá kapcsolódó UI frissítéséről.**

---

## 1. Egyszerű példa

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
count = 0
```

A böngészőben:

```text
0
[ Növelés ]
```

A gombra kattintva:

```text
count = 1
```

Vue automatikusan frissíti a felületet:

```text
1
[ Növelés ]
```

Nem kell például ilyet írnunk:

```javascript
document.querySelector('p').textContent = count;
```

---

# 2. Mi történik a háttérben?

Egyszerűsítve:

```text
       reaktív adat
           │
           ▼
      count = 0
           │
           ▼
       Vue figyeli
           │
           ▼
       template
           │
           ▼
          DOM
```

Amikor az adat megváltozik:

```text
count = 0
    │
    │ változás
    ▼
count = 1
    │
    ▼
Vue érzékeli
    │
    ▼
szükséges UI-frissítés
    │
    ▼
DOM
```

---

# 3. Miért kell a `ref()`?

Vue-ban a primitív értékeket gyakran `ref()` segítségével tesszük reaktívvá:

```javascript
import { ref } from 'vue';

const count = ref(0);
```

A `ref()` egy reaktív referenciát hoz létre.

JavaScriptben az értéket:

```javascript
count.value;
```

formában érjük el.

Például:

```javascript
count.value++;
```

A template-ben viszont a Vue automatikusan kezeli a `.value` részt:

```vue
<p>{{ count }}</p>
```

---

# 4. A reaktivitás egyik fontos tulajdonsága

A Vue nem egyszerűen azt figyeli, hogy **bármi megváltozott-e**.

Azt is nyomon követi, hogy **melyik UI-rész melyik adatoktól függ**.

Például:

```vue
<template>
    <h1>{{ name }}</h1>

    <p>{{ age }}</p>
</template>
```

Ha csak:

```javascript
name.value = 'Anna';
```

változik, akkor nincs szükség az egész alkalmazás újrarenderelésére.

A Vue tudja, hogy a változás a `name`-hez kapcsolódó UI-t érinti.

Egyszerűsítve:

```text
name változik
    │
    ▼
<h1> érintett
    │
    ▼
<h1> frissül
```

---

# 5. Reaktív objektumok

Nem csak egyszerű értékeket tehetünk reaktívvá.

Objektum esetén használhatjuk például a `reactive()` függvényt:

```javascript
import { reactive } from 'vue';

const user = reactive({
    name: 'Péter',
    age: 30,
});
```

Template:

```vue
<template>
    <p>{{ user.name }}</p>
    <p>{{ user.age }}</p>
</template>
```

Ha módosítjuk:

```javascript
user.age = 31;
```

Vue érzékeli a változást, és frissíti a megfelelő UI-t.

---

# 6. `ref()` és `reactive()`

Egyszerűen:

### `ref()`

Gyakran egyetlen értékhez:

```javascript
const count = ref(0);
const name = ref('Péter');
```

### `reactive()`

Gyakran objektumokhoz:

```javascript
const user = reactive({
    name: 'Péter',
    age: 30,
});
```

Mindkettő a Vue reaktivitási rendszerének része.

---

# 7. Reaktív számított értékek

A Vue-ban számított értékeket is készíthetünk `computed()` segítségével.

Például:

```javascript
import { ref, computed } from 'vue';

const price = ref(1000);
const quantity = ref(3);

const total = computed(() => {
    return price.value * quantity.value;
});
```

A `total` automatikusan követi a függőségeit.

```text
price ──────┐
            ├──→ total
quantity ───┘
```

Ha:

```text
price = 1000
quantity = 3
```

akkor:

```text
total = 3000
```

Ha:

```text
quantity = 4
```

akkor Vue automatikusan újraszámolja:

```text
total = 4000
```

---

# 8. Reaktivitás és eseménykezelés

A reaktivitás különösen jól látható eseménykezelésnél.

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<template>
    <button @click="count++">
        {{ count }}
    </button>
</template>
```

A folyamat:

```text
Felhasználó kattint
       │
       ▼
@click
       │
       ▼
count++
       │
       ▼
reaktív állapot változik
       │
       ▼
Vue frissíti a UI-t
```

---

# 9. Reaktivitás és deklaratív programozás

A reaktivitás szorosan kapcsolódik a **deklaratív programozáshoz**.

Nem azt mondjuk:

```javascript
element.textContent = count;
```

hanem azt:

```vue
<p>{{ count }}</p>
```

Ezzel azt deklaráljuk:

> A `<p>` tartalma legyen mindig a `count` aktuális értéke.

A Vue feladata, hogy fenntartsa ezt a kapcsolatot.

```text
       count
         │
         │ reaktív kapcsolat
         ▼
      <p>{{ count }}</p>
         │
         ▼
        DOM
```

---

# 10. Reaktivitás és Virtual DOM

A két fogalom kapcsolódik egymáshoz, de **nem ugyanaz**.

### Reaktivitás

Megfigyeli az adatok változását:

```text
count: 0 → 1
```

### Virtual DOM

Segít a UI változásának kezelésében:

```text
<h1>0</h1>
     ↓
<h1>1</h1>
```

### Valódi DOM

Végül frissül:

```text
<h1>1</h1>
```

Egyszerűsítve:

```text
Reaktív állapot
      │
      ▼
  változás
      │
      ▼
Vue renderelés
      │
      ▼
Virtual DOM / optimalizációk
      │
      ▼
Valódi DOM
```

---

# 11. Reaktivitás és `v-model`

A reaktivitás nagyon jól látható az űrlapoknál is.

```vue
<script setup>
import { ref } from 'vue';

const name = ref('');
</script>

<template>
    <input v-model="name" />

    <p>Üdv, {{ name }}!</p>
</template>
```

Ha a felhasználó beírja:

```text
Péter
```

akkor:

```text
input
  │
  ▼
v-model
  │
  ▼
name
  │
  ▼
<p>Üdv, Péter!</p>
```

A felület automatikusan követi az állapot változását.

---

# 12. Miért fontos a reaktivitás?

A reaktivitás segítségével nem kell folyamatosan manuálisan szinkronban tartanunk:

```text
JavaScript adatok
       ↕
      DOM
```

A Vue ezt a kapcsolatot nagyrészt automatikusan kezeli.

Ez különösen nagy alkalmazásoknál fontos, ahol sok adat és sok UI-elem változhat.

---

## Összefoglalás

A **Vue.js reaktivitása** azt jelenti, hogy a Vue nyomon követi a reaktív adatok változását, és **automatikusan frissíti az azokhoz kapcsolódó felhasználói felületet**.

A legfontosabb folyamat:

```text
       State
         │
         ▼
   reaktív adat
         │
         │ változik
         ▼
        Vue
         │
         ▼
    UI frissítése
         │
         ▼
        DOM
```

Például:

```javascript
const count = ref(0);

count.value++;
```

eredményeként Vue automatikusan frissíti azokat a template-részeket, amelyek a `count` értékét használják.

**Röviden:**

> **Reaktivitás = az adatok változásának automatikus követése és az ezekhez kapcsolódó UI automatikus frissítése.**
