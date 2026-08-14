# Mit értünk `SPA` alatt `Vue.js` esetén?

Az **SPA (Single Page Application)**, vagyis **egylapos alkalmazás** olyan webalkalmazás, amelynek működése során a böngésző **alapvetően egyetlen HTML-dokumentumot tölt be**, és az oldal különböző részeinek tartalmát a frontend alkalmazás – Vue esetén a Vue – frissíti.

> **Vue SPA esetén az alkalmazás oldalváltáskor általában nem tölti újra az egész weboldalt, hanem a szükséges tartalmat kliensoldalon cseréli ki.**

---

## 1. Hagyományos weboldal és SPA

### Hagyományos működés

Például:

```text
Kezdőlap
    │
    ▼
böngésző → szerver
              │
              ▼
        új HTML oldal
              │
              ▼
          böngésző
```

Ha a felhasználó a **Könyvek** oldalra kattint:

```text
/              → szerver
                 ↓
             új HTML

/books         → szerver
                 ↓
             új HTML
```

Tehát minden navigációnál új dokumentum érkezhet a szervertől.

---

# 2. Vue SPA működése

SPA esetén:

```text
              Szerver
                 │
                 │ kezdeti HTML + JS
                 ▼
             Böngésző
                 │
                 ▼
            Vue alkalmazás
                 │
        ┌────────┼────────┐
        ▼        ▼        ▼
      Home    Books    Contact
```

Az alkalmazás kezdetben betöltődik, majd a további navigációt jellemzően a Vue alkalmazás kezeli.

Például:

```text
/              → Home komponens
/books         → Books komponens
/contact       → Contact komponens
```

A böngészőablak tartalma változik, de **nem feltétlenül történik teljes oldalbetöltés**.

---

# 3. Vue Router

A Vue SPA-kban a kliensoldali navigáció egyik legfontosabb eszköze a **Vue Router**.

Például:

```javascript
const routes = [
    {
        path: '/',
        component: Home,
    },
    {
        path: '/books',
        component: Books,
    },
    {
        path: '/contact',
        component: Contact,
    },
];
```

Ez lényegében azt mondja:

```text
/         → Home
/books    → Books
/contact  → Contact
```

A Vue Router figyeli az URL-t, és a megfelelő komponenst jeleníti meg.

---

# 4. Mi történik navigációkor?

Tegyük fel, hogy a felhasználó a kezdőoldalon van:

```text
http://localhost:5173/
```

és rákattint:

```text
Könyvek
```

Az URL megváltozik:

```text
http://localhost:5173/books
```

A Vue Router érzékeli a változást, majd a megfelelő komponenst jeleníti meg:

```text
URL
 │
 ▼
Vue Router
 │
 ▼
/books
 │
 ▼
Books.vue
 │
 ▼
felület frissítése
```

**Nem szükséges az egész HTML-dokumentum újratöltése.**

---

# 5. Miért „Single Page”?

A „Single Page” nem azt jelenti, hogy az alkalmazásnak csak egyetlen oldala lehet.

Lehet például:

```text
/                 → Kezdőlap
/books            → Könyvek
/books/15         → Könyv részletei
/login            → Bejelentkezés
/profile          → Profil
/cart             → Kosár
```

A felhasználó számára ezek **külön oldalaknak tűnnek**, de technikailag egy SPA-n belül különböző komponensek jelenhetnek meg.

```text
              Vue SPA
                 │
      ┌──────────┼───────────┐
      ▼          ▼           ▼
     Home       Books       Profile
      │          │
      │          ▼
      │       BookDetails
      │
      └────── Vue Router
```

---

# 6. SPA és komponensek kapcsolata

A Vue SPA-k működésében fontos szerepet játszik a **komponensalapú fejlesztés**.

Például:

```text
App
│
├── Header
│
├── RouterView
│     │
│     ├── Home
│     ├── Books
│     ├── BookDetails
│     └── Profile
│
└── Footer
```

A `<RouterView>` lényegében azt a helyet jelöli ki, ahová az aktuális útvonalhoz tartozó komponens kerül.

Például:

```vue
<template>
    <Header />

    <RouterView />

    <Footer />
</template>
```

Ha az URL:

```text
/books
```

akkor a `RouterView` helyén például:

```text
Books.vue
```

jelenik meg.

---

# 7. SPA és API

A Vue SPA gyakran egy backend API-val kommunikál.

Például egy könyves alkalmazásnál:

```text
             Vue SPA
                │
                │ HTTP kérés
                ▼
              API
                │
                ▼
           Adatbázis
```

A Vue lekérheti például:

```text
GET /api/books
```

és a kapott adatokat megjeleníti.

```text
API
 │
 │ JSON
 ▼
Vue
 │
 ▼
Books komponens
 │
 ▼
könyvek megjelenítése
```

Ez különösen gyakori Vue + Node.js/Express vagy Vue + Django alkalmazásokban.

---

# 8. A SPA előnyei

### Gyorsabb navigáció

Nem kell minden navigációnál a teljes HTML-dokumentumot újratölteni.

### Folyamatosabb felhasználói élmény

Az alkalmazás inkább egy asztali alkalmazáshoz hasonlóan működhet:

```text
Kattintás
   ↓
adat / komponens változik
   ↓
felület frissül
```

### Komponensalapú működés

Az egyes részek önálló Vue komponensek lehetnek.

### API-könnyű használata

A frontend és a backend jól elkülöníthető:

```text
Vue SPA ←→ REST API ←→ Adatbázis
```

---

# 9. A SPA hátrányai

A SPA-nak vannak hátrányai is.

### Kezdeti betöltés

A böngészőnek JavaScript kódot is be kell töltenie és futtatnia kell.

### SEO

A hagyományos SPA-k SEO szempontból problémásabbak lehetnek, bár modern megoldásokkal – például SSR-rel vagy SSG-vel – ez jelentősen javítható.

### JavaScript-függőség

A kliensoldali működés jelentős része JavaScriptre épül.

### Routing szerveroldali beállítása

Ha például közvetlenül megnyitjuk:

```text
https://pelda.hu/books
```

a szervernek megfelelően kell kezelnie ezt a kérést, hogy a Vue alkalmazás betöltődhessen.

---

# 10. SPA és SSR nem ugyanaz

Fontos különbség:

**SPA** azt írja le, **hogyan működik a navigáció és az alkalmazás kliensoldali működése**.

**SSR (Server Side Rendering)** pedig azt írja le, **hol történik a HTML kezdeti előállítása**.

Ezért a fogalmak nem feltétlenül zárják ki egymást.

Egyszerű SPA:

```text
Szerver
  ↓
HTML + JavaScript
  ↓
Vue a böngészőben renderel
```

SSR esetén:

```text
Szerver
  ↓
HTML előállítása
  ↓
Böngésző
  ↓
Vue hydration
```

---

# 11. Vue SPA felépítése

Egy tipikus Vue SPA szerkezete:

```text
Vue alkalmazás
│
├── Components
│
├── Views
│
├── Router
│
├── Stores
│
├── Assets
│
└── API kommunikáció
```

Például:

```text
src/
│
├── components/
│   ├── Header.vue
│   └── Product.vue
│
├── views/
│   ├── Home.vue
│   ├── Books.vue
│   └── Profile.vue
│
├── router/
│   └── index.js
│
├── stores/
│   └── books.js
│
└── App.vue
```

---

## Összefoglalás

A **SPA (Single Page Application) Vue.js esetén** egy olyan frontend alkalmazás, amelyben:

```text
            Böngésző
               │
               ▼
          Vue alkalmazás
               │
        ┌──────┼──────┐
        ▼      ▼      ▼
      Home   Books   Profile
        │      │
        └── Vue Router
               │
               ▼
              API
```

A felhasználó különböző URL-ek között navigálhat:

```text
/
/books
/profile
/cart
```

de a Vue alkalmazás **nem feltétlenül tölti újra a teljes weboldalt**. A Vue Router az URL alapján kiválasztja a megfelelő komponenst, a Vue pedig frissíti a felületet.

**Röviden:**

> **Vue SPA = egyetlen betöltött frontend alkalmazás + kliensoldali routing + dinamikusan cserélődő komponensek.**
