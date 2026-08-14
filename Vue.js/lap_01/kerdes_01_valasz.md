# Mi a `Vue.js` és mire használható? (Rövid történelmi áttekintéssel)

A **Vue.js** egy **nyílt forráskódú, komponensalapú JavaScript frontend keretrendszer**, amelynek segítségével interaktív és dinamikus webes felületeket lehet készíteni.

A Vue elsősorban a **felhasználói felület (UI) felépítésére** szolgál, de a hozzá kapcsolódó eszközökkel teljes értékű frontend alkalmazások, például **SPA-k (Single Page Application)** is készíthetők.

---

## 1. Mire használható a Vue.js?

A Vue segítségével például:

- dinamikus weboldalakat készíthetünk,
- interaktív felhasználói felületeket hozhatunk létre,
- komponensekből építhetünk alkalmazásokat,
- űrlapokat kezelhetünk,
- adatokat jeleníthetünk meg API-kból,
- kliensoldali navigációt valósíthatunk meg,
- SPA alkalmazásokat készíthetünk,
- nagyobb frontend alkalmazásokat építhetünk.

Egy egyszerű Vue alkalmazás például reagálhat arra, ha a felhasználó megnyom egy gombot:

```text
Felhasználó
     │
     │ kattintás
     ▼
  Vue.js
     │
     │ állapot módosítása
     ▼
  UI frissítése
```

---

# 2. A Vue.js főbb jellemzői

A Vue több fontos frontend-programozási elvet támogat.

### Komponensalapú fejlesztés

Az alkalmazást kisebb, újrafelhasználható komponensekre bonthatjuk.

```text
              App
               │
       ┌───────┼───────┐
       ▼       ▼       ▼
    Header   Content  Footer
                │
          ┌─────┴─────┐
          ▼           ▼
       Product      Button
```

Egy komponens általában tartalmazhatja:

- a megjelenítését,
- a hozzá tartozó logikát,
- az állapotot,
- az eseménykezelést.

---

### Reaktív adatkezelés

A Vue egyik legfontosabb tulajdonsága a **reaktivitás**.

Ha egy adat megváltozik, a Vue automatikusan frissíti azokat a felületelemeket, amelyek ettől az adattól függenek.

Például:

```text
state
  │
  │ változik
  ▼
Vue reactivity
  │
  ▼
UI frissül
```

---

### Deklaratív felület

A Vue lehetővé teszi, hogy elsősorban azt írjuk le, **mit szeretnénk látni**, és ne minden esetben azt, hogy a DOM-ot hogyan kell manuálisan módosítani.

Például:

```vue
<template>
    <h1>{{ message }}</h1>
</template>
```

Ha:

```text
message = "Hello Vue!"
```

akkor a felületen:

```text
Hello Vue!
```

jelenik meg.

---

# 3. A Vue és a HTML, CSS, JavaScript kapcsolata

A Vue nem helyettesíti a HTML-t, CSS-t és JavaScriptet.

Ezekre épül:

```text
        Vue.js
          │
    ┌─────┼─────┐
    ▼     ▼     ▼
  HTML   CSS   JavaScript
```

Egy Vue komponensben gyakran együtt találjuk őket.

Például:

```vue
<template>
    <button @click="count++">
        {{ count }}
    </button>
</template>

<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>

<style>
button {
    padding: 10px;
}
</style>
```

Ebben:

- `<template>` → a felület,
- `<script>` → a JavaScript logika,
- `<style>` → a CSS.

---

# 4. Mi az a Single-File Component?

A Vue egyik jellegzetes megoldása a **Single-File Component (SFC)**.

Egy `.vue` fájlban egy komponens több része is együtt lehet:

```text
Button.vue
```

például:

```vue
<template>
    <button>Kattintás</button>
</template>

<script setup>
// JavaScript
</script>

<style>
/* CSS */
</style>
```

Ez különösen nagyobb alkalmazásoknál teszi átláthatóvá a komponensek szerkezetét.

---

# 5. Vue Router és állapotkezelés

A Vue önmagában elsősorban a felhasználói felület felépítésére koncentrál.

Nagyobb alkalmazásokban további hivatalos vagy ökoszisztémabeli eszközöket használhatunk.

### Vue Router

Kliensoldali routinghoz használható.

```text
/              → Főoldal
/books         → Könyvek
/books/12      → Egy könyv
/about         → Rólunk
```

### Pinia

Összetettebb vagy több komponens által használt állapot kezelésére használható.

```text
Komponens A ──┐
              │
Komponens B ──┼──► Pinia store
              │
Komponens C ──┘
```

---

# 6. Mire használható a gyakorlatban?

Vue-val készíthetünk például:

**Egyszerű weboldalt**

```text
Bemutatkozó oldal
       ↓
Vue komponensek
```

**Adminisztrációs felületet**

```text
Dashboard
 ├── menü
 ├── táblázatok
 ├── űrlapok
 └── grafikonok
```

**Webáruházat**

```text
Terméklista
    ↓
Termék részletei
    ↓
Kosár
    ↓
Rendelés
```

**SPA alkalmazást**

```text
         Vue alkalmazás
               │
     ┌─────────┼─────────┐
     ▼         ▼         ▼
   Home      Products   Profile
```

---

# 7. A Vue.js története röviden

A Vue története **Evan You** nevéhez kötődik.

Evan You korábban az AngularJS-sel is dolgozott, és egy olyan eszközt szeretett volna létrehozni, amely megtart néhány hasznos ötletet, de egyszerűbb és rugalmasabb.

### 2013

Evan You elkezdte fejleszteni a Vue-t.

### 2014

A Vue.js első nyilvános verziója megjelent.

A projekt fokozatosan egyre népszerűbbé vált.

### 2016 – Vue 2

Megjelent a **Vue 2**, amely jelentős szerepet játszott abban, hogy a Vue széles körben elterjedjen.

Ebben az időszakban vált a Vue az egyik legfontosabb JavaScript frontend technológiává.

### 2020 – Vue 3

Megjelent a **Vue 3**, amely számos fontos változást hozott.

Többek között megjelent a **Composition API**, amely lehetővé teszi, hogy a komponensek logikáját rugalmasabban szervezzük.

Például:

```vue
<script setup>
import { ref } from 'vue';

const count = ref(0);
</script>
```

A Vue 3 lett a modern Vue fejlesztés alapja.

---

# 8. Vue 2 és Vue 3

A Vue történetében fontos mérföldkő a Vue 3.

| Vue 2                          | Vue 3                                     |
| ------------------------------ | ----------------------------------------- |
| Régebbi főverzió               | Modern főverzió                           |
| Options API                    | Options API továbbra is használható       |
| —                              | Composition API                           |
| Régebbi architektúra           | Modernizált belső felépítés               |
| Régebbi projektekben található | Új projektekhez jellemzően ezt használjuk |

A **Vue 3 nem szüntette meg az Options API-t**. A fejlesztők továbbra is használhatják.

---

# 9. Vue és React

A Vue és a React hasonló problémát próbál megoldani: **modern, komponensalapú frontendek készítését**.

| Vue                    | React                              |
| ---------------------- | ---------------------------------- |
| Frontend framework     | UI library / frontend ökoszisztéma |
| Vue template rendszer  | JSX gyakori                        |
| Reactivitás beépítve   | React state rendszer               |
| Single-File Components | Komponensfájlok                    |
| Vue Router             | React Router és más megoldások     |
| Pinia                  | Redux, Zustand stb.                |
| Composition API        | React Hooks                        |

Mindkettővel készíthetünk például:

```text
komponenseket
SPA alkalmazásokat
űrlapokat
webáruházakat
adminisztrációs felületeket
API-alapú frontendeket
```

---

# 10. Vue a frontend architektúrában

A Vue jól illeszkedik egy modern frontend architektúrába:

```text
                    Vue alkalmazás
                         │
        ┌────────────────┼────────────────┐
        ▼                ▼                ▼
   Components          State           Routing
        │                │                │
        ▼                ▼                ▼
      UI              Pinia         Vue Router
        │
        ▼
     Browser
        │
        ▼
      API
        │
        ▼
     Backend
```

Tehát például egy Django-, Node.js- vagy más backenddel is együtt használható.

---

## Összefoglalás

A **Vue.js** egy modern, nyílt forráskódú **JavaScript frontend framework**, amely elsősorban dinamikus és interaktív felhasználói felületek készítésére szolgál.

Legfontosabb jellemzői:

- **komponensalapú fejlesztés**,
- **reaktív adatkezelés**,
- **deklaratív UI**,
- **Single-File Components**,
- **Composition API**,
- **kliensoldali routing lehetősége**,
- **állapotkezelési lehetőségek**,
- SPA-k készítésének támogatása.

Rövid története:

```text
2013
 │
 ▼
Vue fejlesztésének kezdete
 │
 ▼
2014
Vue.js első nyilvános verzió
 │
 ▼
2016
Vue 2
 │
 ▼
2020
Vue 3
 │
 ▼
Composition API
 │
 ▼
Modern Vue alkalmazások
```

**Lényegében:** a Vue segítségével a HTML, CSS és JavaScript használatára építve **komponensekből felépített, reaktív és interaktív frontend alkalmazásokat** készíthetünk.
