# Mit értünk `virtuális DOM` alatt `Vue.js` esetén?

A **virtuális DOM (Virtual DOM)** a Vue által használt, **JavaScript objektumokból álló reprezentációja a valódi DOM-nak**.

> **A Vue nem minden állapotváltozáskor közvetlenül és teljes egészében a böngésző DOM-ját módosítja, hanem először egy virtuális DOM-struktúrát készít és hasonlít össze, majd csak a szükséges változtatásokat alkalmazza a valódi DOM-on.**

---

## 1. Mi a valódi DOM?

A böngésző a HTML-ből DOM-fát készít.

Például:

```html
<div id="app">
    <h1>Hello Vue!</h1>
    <p>Üdvözöllek!</p>
</div>
```

A DOM leegyszerűsítve:

```text
div
├── h1
│   └── "Hello Vue!"
│
└── p
    └── "Üdvözöllek!"
```

Ez a **valódi DOM**, amelyet a böngésző kezel és megjelenít.

---

# 2. Mi a virtuális DOM?

A Vue a felület struktúráját egy JavaScript-alapú reprezentációban is kezeli.

Leegyszerűsítve:

```text
Virtual DOM
│
└── div
    ├── h1
    │   └── "Hello Vue!"
    │
    └── p
        └── "Üdvözöllek!"
```

A tényleges megvalósítás ennél összetettebb, de a lényeg:

> A Virtual DOM a UI aktuális szerkezetének egy programozható reprezentációja.

---

# 3. Miért van rá szükség?

Tegyük fel, hogy van egy számláló:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<template>
    <div>
        <h1>Számláló</h1>
        <p>{{ count }}</p>
    </div>
</template>
```

Kezdetben:

```text
count = 0
```

A UI:

```text
Számláló
0
```

Ha a felhasználó megnyom egy gombot:

```text
count = 1
```

akkor nem lenne célszerű az egész DOM-ot újra létrehozni.

A Vue célja, hogy megállapítsa:

> **Mi változott ténylegesen?**

Ebben segít a Virtual DOM.

---

# 4. A frissítés leegyszerűsített folyamata

Kezdetben:

```text
State
 │
 ▼
Virtual DOM
 │
 ▼
Valódi DOM
```

Az állapot megváltozik:

```text
count: 0 → 1
```

Vue létrehozza az új UI-reprezentációt:

```text
Régi Virtual DOM
        │
        │ összehasonlítás
        │
        ▼
Új Virtual DOM
        │
        ▼
   különbségek
        │
        ▼
   Valódi DOM
```

Ebben az egyszerű példában lényegében csak ez változott:

```html
<p>0</p>
```

→

```html
<p>1</p>
```

Így nincs szükség az egész DOM újraépítésére.

---

# 5. A folyamat neve: diffing

A régi és az új Virtual DOM közötti különbség meghatározását gyakran **diffingnek** nevezzük.

Egyszerűsítve:

```text
Régi Virtual DOM
       │
       │
       ▼
    összevetés
       ▲
       │
       │
Új Virtual DOM
       │
       ▼
különbségek meghatározása
       │
       ▼
Valódi DOM frissítése
```

A Vue ez alapján végzi el a szükséges DOM-módosításokat.

---

# 6. Egy egyszerű példa

Legyen:

```vue
<template>
    <h1>{{ name }}</h1>
</template>
```

és:

```javascript
const name = ref('Péter');
```

A Virtual DOM reprezentációja leegyszerűsítve:

```text
h1
└── "Péter"
```

Ha:

```javascript
name.value = 'Anna';
```

akkor az új állapot:

```text
h1
└── "Anna"
```

A Vue észleli:

```text
"Péter"
   ↓
"Anna"
```

és a valódi DOM-ban ennek megfelelően módosítja a szöveget.

---

# 7. A Virtual DOM nem egy második böngésző-DOM

Fontos különbség:

```text
Valódi DOM
→ a böngésző által kezelt objektumstruktúra

Virtual DOM
→ JavaScript-alapú reprezentáció
```

Tehát nem úgy kell elképzelni, hogy a Vue létrehoz egy második teljes böngészőt.

A Virtual DOM egy **köztes absztrakció**, amely segít a UI frissítésének kezelésében.

---

# 8. Hogyan kapcsolódik a Vue deklaratív működéséhez?

Ez nagyon fontos kapcsolat.

Vue-ban ezt írjuk:

```vue
<h1>{{ count }}</h1>
```

Ez deklaratívan azt mondja:

> A `<h1>` tartalma mindig legyen az aktuális `count` értéke.

Ha:

```text
count = 10
```

akkor:

```html
<h1>10</h1>
```

Ha:

```text
count = 20
```

akkor:

```html
<h1>20</h1>
```

Nem nekünk kell megmondanunk:

```javascript
document.querySelector('h1').textContent = count;
```

A Vue kezeli a változás és a DOM közötti kapcsolatot.

---

# 9. Virtual DOM és reaktivitás

A **reaktivitás** és a **Virtual DOM** szorosan együttműködik, de nem ugyanaz.

### Reaktivitás

Figyeli, hogy az alkalmazás adatai megváltoztak-e.

```text
count: 0 → 1
```

### Virtual DOM

Segít meghatározni, hogy az UI reprezentációja hogyan változott.

```text
<h1>0</h1>
      ↓
<h1>1</h1>
```

### Valódi DOM

Végül a tényleges böngészőbeli UI frissül.

```text
<h1>0</h1>
      ↓
<h1>1</h1>
```

Egyszerűsítve:

```text
       Reaktivitás
            │
            ▼
      State változás
            │
            ▼
       Virtual DOM
            │
            ▼
      változások keresése
            │
            ▼
        Valódi DOM
```

---

# 10. Fontos: a Virtual DOM nem mindig jelent teljesítményelőnyt

A Virtual DOM-ot gyakran úgy mutatják be, mint ami „gyorsabbá teszi a DOM-ot”. Ez leegyszerűsítés.

A Virtual DOM-nak **saját számítási költsége van**, hiszen a Vue-nak létre kell hoznia és össze kell hasonlítania a UI reprezentációkat.

A valódi előnye inkább az, hogy:

- elrejti a DOM-kezelés részleteit,
- deklaratív UI-fejlesztést tesz lehetővé,
- hatékonyan kezeli a sok komponensből álló UI frissítését,
- a Vue optimalizálhatja, hogy mely DOM-részeket kell ténylegesen módosítani.

Ráadásul a Vue nem kizárólag a Virtual DOM-ra támaszkodik: a **reaktivitási rendszer és a fordítási (compiler) optimalizációk** is fontos szerepet játszanak.

---

# 11. A Vue fordítója is segít

Vue Single-File Component esetén például:

```vue
<template>
    <h1>{{ name }}</h1>
    <p>Ez mindig ugyanaz.</p>
</template>
```

A Vue fordítója ismer bizonyos statikus és dinamikus részeket.

```text
Template
   │
   ▼
Vue Compiler
   │
   ▼
optimalizált renderelési kód
   │
   ▼
Virtual DOM / DOM frissítés
```

Ez lehetővé teszi, hogy Vue ne kezeljen minden DOM-elemet azonos módon minden frissítéskor.

---

# 12. Virtual DOM és közvetlen DOM-manipuláció

### Közvetlen JavaScript

```javascript
const element = document.querySelector('#title');

element.textContent = 'Új cím';
```

A fejlesztő közvetlenül manipulálja a DOM-ot.

### Vue

```vue
<h1>{{ title }}</h1>
```

A fejlesztő az adat és a UI közötti kapcsolatot írja le.

```text
title
  │
  ▼
Vue
  │
  ▼
UI reprezentáció
  │
  ▼
DOM
```

---

## Összefoglalás

A **Virtual DOM Vue.js esetén** egy JavaScript-alapú reprezentáció a felhasználói felület DOM-struktúrájáról.

A működés leegyszerűsítve:

```text
       State
         │
         ▼
    Vue template
         │
         ▼
    Virtual DOM
         │
         │ diffing
         ▼
  szükséges változások
         │
         ▼
     Valódi DOM
         │
         ▼
     Megjelenített UI
```

**A legfontosabb:**

> **A Virtual DOM lehetővé teszi, hogy Vue deklaratív módon kezelje a felhasználói felületet, miközben a Vue a szükséges változtatásokat alkalmazza a valódi DOM-on.**

És érdemes megjegyezni: **a Virtual DOM nem azonos a reaktivitással**. A reaktivitás azt érzékeli, hogy az adatok változtak, míg a Virtual DOM a UI változásának kezelésében játszik szerepet.
