# Mit értünk `komponensalapú fejlesztés` alatt `Vue.js` esetén?

A **komponensalapú fejlesztés Vue.js-ben** azt jelenti, hogy az alkalmazás felhasználói felületét **kisebb, önálló és újrafelhasználható komponensekre bontjuk**, majd ezekből a komponensekből építjük fel a teljes alkalmazást.

> **A komponens egy önálló UI-egység, amely a megjelenítéséhez és működéséhez szükséges sablont, logikát és stílust is tartalmazhatja.**

---

## 1. Egy Vue alkalmazás komponensekből épül fel

Egy egyszerű webáruház például:

```text
App
│
├── Header
│   ├── Logo
│   └── Navigation
│
├── Main
│   ├── ProductList
│   │   ├── Product
│   │   ├── Product
│   │   └── Product
│   │
│   └── Sidebar
│
└── Footer
```

Ahelyett, hogy az egész alkalmazást egyetlen nagy `.vue` fájlban készítenénk el, kisebb részekre bontjuk.

---

# 2. Mi az a Vue komponens?

Egy Vue komponens általában egy `.vue` fájl.

Például:

```text
Product.vue
```

Tartalmazhatja:

```vue
<template>
    <article>
        <h2>{{ name }}</h2>
        <p>{{ price }} Ft</p>
        <button>Megvásárolom</button>
    </article>
</template>

<script setup>
defineProps({
    name: String,
    price: Number,
});
</script>

<style scoped>
article {
    padding: 20px;
}
</style>
```

Egy ilyen komponens három fontos részt foghat össze:

```text
Product.vue
│
├── template → UI
├── script   → logika
└── style    → megjelenés
```

---

# 3. Single-File Component

A Vue egyik jellegzetessége a **Single-File Component (SFC)**.

Egy `.vue` fájlban együtt lehet:

### Template

```vue
<template>
    <h1>Hello Vue!</h1>
</template>
```

### JavaScript

```vue
<script setup>
const message = 'Hello Vue!';
</script>
```

### CSS

```vue
<style>
h1 {
    font-size: 30px;
}
</style>
```

Ezért egy komponenshez tartozó kód jól elkülöníthető.

---

# 4. Komponens létrehozása

Készítsünk egy egyszerű `Button.vue` komponenst:

```vue
<template>
    <button>Kattints!</button>
</template>
```

Majd használhatjuk egy másik komponensben:

```vue
<script setup>
import Button from './Button.vue';
</script>

<template>
    <div>
        <h1>Főoldal</h1>

        <Button />
    </div>
</template>
```

A:

```vue
<Button />
```

saját Vue komponens használatát jelenti.

---

# 5. Komponensek egymásba ágyazása

A komponensek **hierarchikusan egymásba ágyazhatók**.

Például:

```text
App
│
├── Header
│
├── Main
│   ├── ProductList
│   │   └── Product
│   │
│   └── Sidebar
│
└── Footer
```

Az `App` használhatja a `Header` komponenst:

```vue
<template>
    <Header />

    <Main />

    <Footer />
</template>
```

A `Main` pedig használhatja a `ProductList` komponenst.

---

# 6. Adat átadása szülőtől gyermeknek

A Vue-ban a szülőkomponens **props** segítségével adatot adhat át a gyermekkomponensnek.

Például:

```vue
<Product name="JavaScript könyv" price="8000" />
```

A `Product` komponens fogadja az adatokat:

```vue
<script setup>
defineProps({
    name: String,
    price: Number,
});
</script>
```

A template-ben pedig használhatja:

```vue
<template>
    <article>
        <h2>{{ name }}</h2>
        <p>{{ price }} Ft</p>
    </article>
</template>
```

Az adatfolyam:

```text
Szülő
  │
  │ props
  ▼
Gyermek
```

---

# 7. Több termék ugyanazzal a komponenssel

Ez a komponensalapú fejlesztés egyik legfontosabb előnye.

Ugyanazt a `Product` komponenst többször használhatjuk:

```vue
<Product name="JavaScript" price="8000" />

<Product name="Vue.js" price="9000" />

<Product name="React" price="9500" />
```

A komponens ugyanaz:

```text
Product
```

Az adatok viszont különböznek:

```text
Product
 ├── JavaScript → 8000
 ├── Vue.js     → 9000
 └── React      → 9500
```

Ez az **újrafelhasználhatóság**.

---

# 8. A komponens saját állapota

Egy Vue komponens saját reaktív állapotot is kezelhet.

Például:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<template>
    <div>
        <p>{{ count }}</p>

        <button @click="count++">Növelés</button>
    </div>
</template>
```

Itt a komponens saját `count` állapottal rendelkezik.

Ha a `count` megváltozik, Vue automatikusan frissíti a hozzá kapcsolódó UI-t.

---

# 9. A komponens kommunikációja

A komponenseknek gyakran kommunikálniuk kell egymással.

A leggyakoribb irány:

```text
Szülő
  │
  │ props
  ▼
Gyermek
```

A másik irányban a gyermek **eseményt küldhet** a szülőnek:

```text
Szülő
  ▲
  │ event
  │
Gyermek
```

Például egy gyermek jelezheti:

> „A felhasználó megnyomta a gombot.”

A szülő pedig reagálhat erre.

---

# 10. Miért jó a komponensekre bontás?

Tegyük fel, hogy egy webáruház teljes kódját egyetlen komponensbe írnánk:

```text
App.vue
│
├── fejléc
├── navigáció
├── termékek
├── kosár
├── bejelentkezés
├── keresés
├── rendelés
├── lábléc
└── ...
```

Ez gyorsan nehezen kezelhetővé válna.

Ehelyett:

```text
App.vue
│
├── Header.vue
├── Navigation.vue
├── ProductList.vue
├── Product.vue
├── ShoppingCart.vue
├── Login.vue
├── Search.vue
├── Checkout.vue
└── Footer.vue
```

Így minden komponensnek jól meghatározott feladata lehet.

---

# 11. A komponensek felelőssége

Jó esetben egy komponens egy jól meghatározható feladatért felel.

Például:

```text
Header
→ fejléc

Navigation
→ navigáció

ProductList
→ terméklista

Product
→ egy termék

ShoppingCart
→ bevásárlókosár

Footer
→ lábléc
```

Ez a **felelősségek szétválasztását** segíti.

---

# 12. Újrafelhasználható komponensek

Érdemes általános komponenseket is létrehozni.

Például:

```text
Button.vue
Input.vue
Modal.vue
Card.vue
Table.vue
```

Ezeket az alkalmazás több pontján felhasználhatjuk:

```text
Login
 └── Button

Register
 └── Button

Product
 └── Button

Checkout
 └── Button
```

Egy jól megtervezett `Button` komponens tehát akár az egész alkalmazásban használható.

---

# 13. Komponensalapú fejlesztés és reaktivitás

A Vue komponensmodellje szorosan kapcsolódik a reaktivitáshoz.

```text
         Component
             │
      ┌──────┴──────┐
      ▼             ▼
   State          Props
      │             │
      └──────┬──────┘
             ▼
          Template
             │
             ▼
             UI
```

Ha a komponens állapota vagy a kapott props megváltozik, Vue szükség esetén frissíti a komponenshez tartozó felületet.

---

# 14. Komponensalapú fejlesztés előnyei

| Előny                     | Jelentése                                          |
| ------------------------- | -------------------------------------------------- |
| **Újrafelhasználhatóság** | Egy komponenst több helyen használhatunk           |
| **Modularitás**           | Az alkalmazást kisebb részekre bontjuk             |
| **Átláthatóság**          | Egy komponensnek jól meghatározható feladata lehet |
| **Karbantarthatóság**     | Könnyebb egy adott részt módosítani                |
| **Tesztelhetőség**        | A komponensek külön is tesztelhetők                |
| **Együttműködés**         | Több fejlesztő külön komponenseken dolgozhat       |

---

# 15. A komponensalapú fejlesztés lényege Vue-ban

Vue esetén tehát:

```text
             Vue alkalmazás
                    │
                    ▼
             Komponensek
                    │
        ┌───────────┼───────────┐
        ▼           ▼           ▼
     Header        Main        Footer
                    │
              ┌─────┴─────┐
              ▼           ▼
          ProductList   Sidebar
              │
              ▼
           Product
```

Az egyes komponensek:

- saját template-tel rendelkezhetnek,
- saját logikát tartalmazhatnak,
- saját reaktív state-et kezelhetnek,
- propsokat fogadhatnak,
- eseményeket bocsáthatnak ki,
- más komponenseket használhatnak.

---

## Összefoglalás

A **komponensalapú fejlesztés Vue.js esetén** azt jelenti, hogy:

> **A teljes frontend alkalmazást kisebb, önálló, jól meghatározott feladatot ellátó és újrafelhasználható Vue komponensekből építjük fel.**

Egy Vue komponens tipikusan:

```text
        Component
            │
     ┌──────┼──────┐
     ▼      ▼      ▼
 Template  Script  Style
     │      │
     │      └── state, logika
     │
     └────────── UI
```

A komponensek **egymásba ágyazhatók**, **propsokon keresztül adatokat kaphatnak**, **eseményeken keresztül kommunikálhatnak**, és saját **reaktív állapotot** is kezelhetnek.

**Röviden:** a Vue alkalmazásokat úgy építjük fel, mint egy építőkockákból álló rendszert: a kisebb, jól megtervezett komponensekből áll össze a teljes frontend.
