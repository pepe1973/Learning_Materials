# Mit értünk `modulok` alatt `frontend` esetén?

A **modul (module)** a frontendben egy **önálló, jól elkülönített kódrész**, amely egy meghatározott feladatot lát el, és amelyből bizonyos elemeket más modulok számára is elérhetővé tehetünk.

Egyszerűen:

> **A modul a kód rendszerezésének egyik eszköze: segítségével egy nagy frontend alkalmazást kisebb, kezelhető fájlokra és funkcionális egységekre bonthatunk.**

A modern JavaScriptben ennek alapját az **ES modulrendszer (ESM)** adja, vagyis az `export` és `import`.

---

# 1. Miért van szükség modulokra?

Egy kisebb JavaScript program esetén akár egyetlen fájl is elegendő lehet:

```text
app.js
```

Egy nagyobb alkalmazásnál viszont könnyen kialakulhat egy több ezer soros fájl:

```text
app.js
├── felhasználókezelés
├── termékkezelés
├── kosárkezelés
├── validáció
├── API kommunikáció
├── számítások
├── eseménykezelés
└── ...
```

Ez nehezen átlátható és karbantartható.

Modulokkal például:

```text
src/
│
├── main.js
├── api.js
├── products.js
├── cart.js
├── validation.js
└── utils.js
```

Így minden fájl egy meghatározott területért felelhet.

---

# 2. Egy modul lehet egy JavaScript-fájl

Például készítünk egy:

```text
math.js
```

állományt:

```javascript
export function osszead(a, b) {
    return a + b;
}

export function kivon(a, b) {
    return a - b;
}
```

Ez egy JavaScript modul.

Egy másik fájlban felhasználhatjuk:

```javascript
import { osszead, kivon } from './math.js';

console.log(osszead(10, 5));
console.log(kivon(10, 5));
```

A kapcsolat:

```text
math.js
   │
   │ export
   ▼
main.js
   │
   │ import
   ▼
felhasználja
```

---

# 3. `export`

Az `export` segítségével mondhatjuk meg, hogy egy modul mely elemei legyenek más modulokból elérhetők.

Például:

```javascript
export function kosarbaTeszi(termek) {
    // ...
}
```

Vagy:

```javascript
function kosarbaTeszi(termek) {
    // ...
}

export { kosarbaTeszi };
```

Mindkettő azt eredményezi, hogy a függvény exportálhatóvá válik.

---

# 4. `import`

Az `import` segítségével egy másik modulból használhatunk exportált elemeket.

```javascript
import { kosarbaTeszi } from './cart.js';
```

Ezután:

```javascript
kosarbaTeszi(termek);
```

használhatjuk az importált függvényt.

---

# 5. Named export

Egy modulból több elemet is exportálhatunk.

```javascript
export function osszead(a, b) {
    return a + b;
}

export function kivon(a, b) {
    return a - b;
}

export const PI = 3.14159;
```

Importálás:

```javascript
import { osszead, kivon, PI } from './math.js';
```

A `{ }` jelzi, hogy **named exportokról** van szó.

---

# 6. `default export`

Egy modulnak lehet egy alapértelmezett exportja is.

Például:

```javascript
export default function kosarbaTeszi(termek) {
    // ...
}
```

Importáláskor:

```javascript
import kosarbaTeszi from './cart.js';
```

Itt nincs `{ }`.

A név akár meg is változtatható:

```javascript
import addToCart from './cart.js';
```

A `default export` és a `named export` tehát különböző módon működik.

---

# 7. Modulok egymásra épülése

Egy nagyobb alkalmazásban sok modul kapcsolódhat egymáshoz.

Például:

```text
                 main.js
                    │
          ┌─────────┼─────────┐
          ▼         ▼         ▼
       api.js    cart.js   products.js
                    │
                    ▼
              validation.js
```

A `main.js` használhatja az `api.js`, `cart.js` és `products.js` modulokat.

A `cart.js` pedig használhatja a `validation.js` modult.

---

# 8. Modulok frontend alkalmazásban

Egy könyves webáruház például így épülhet fel:

```text
src/
│
├── main.js
│
├── components/
│   ├── Header.js
│   ├── ProductCard.js
│   └── Cart.js
│
├── services/
│   └── api.js
│
├── state/
│   └── store.js
│
├── utils/
│   ├── validation.js
│   └── formatting.js
│
└── pages/
    ├── Home.js
    └── Products.js
```

Itt fontos különbséget tenni a **modul** és a **komponens** között.

---

# 9. Modul és komponens nem ugyanaz

A két fogalom szorosan kapcsolódik egymáshoz, de nem azonos.

### Modul

Elsősorban a **kód szervezésére és elkülönítésére** szolgál.

Például:

```text
api.js
validation.js
formatting.js
```

### Komponens

Elsősorban a **felhasználói felület egy önálló részét** jelenti.

Például:

```text
Header
ProductCard
LoginForm
ShoppingCart
```

Egy komponens ugyanakkor gyakran egy JavaScript-modulban van megvalósítva.

Például:

```text
ProductCard.js
```

tartalmazhat egy:

```text
ProductCard
```

nevű komponenst.

Ezért:

> **Minden komponens lehet modulban megvalósítva, de nem minden modul komponens.**

---

# 10. Példa a különbségre

Legyen egy:

```text
validation.js
```

modulunk:

```javascript
export function isValidEmail(email) {
    return email.includes('@');
}
```

Ez egy modul, de nem UI-komponens.

Másik példa:

```text
ProductCard.js
```

```javascript
export function ProductCard(product) {
    // UI létrehozása
}
```

Ez lehet egy UI-komponens, amelyet egy modulban definiáltunk.

---

# 11. Modulok és DOM

A modulok természetesen DOM-elemekkel is dolgozhatnak.

Például:

```javascript
export function megjelenitTermeket(termek) {
    const container = document.querySelector('#products');

    container.innerHTML += `
        <article>
            <h2>${termek.name}</h2>
        </article>
    `;
}
```

Másik fájl:

```javascript
import { megjelenitTermeket } from './products.js';
```

A modul tehát tartalmazhat DOM-manipulációt is.

---

# 12. Modulok és eseménykezelés

Egy modul eseménykezeléssel is foglalkozhat.

```javascript
export function initMenu() {
    const button = document.querySelector('#menuButton');

    button.addEventListener('click', () => {
        console.log('Menü megnyitva.');
    });
}
```

Másik modul:

```javascript
import { initMenu } from './menu.js';

initMenu();
```

Ez egy nagyon hasznos szervezési módszer.

---

# 13. Modulok és API-kommunikáció

Érdemes az API-kommunikációt külön modulba szervezni.

Például:

```text
services/
└── api.js
```

```javascript
export async function getBooks() {
    const response = await fetch('/api/books');

    return await response.json();
}
```

Egy másik modul:

```javascript
import { getBooks } from './services/api.js';

const books = await getBooks();
```

Így nem kell mindenhol újra megírni a `fetch()` kódot.

---

# 14. Modulok és state

A state kezelését is külön modulba szervezhetjük.

Például:

```text
state/
└── store.js
```

```javascript
export const state = {
    books: [],
    cart: [],
    user: null,
};
```

Másik modul:

```javascript
import { state } from './state/store.js';

console.log(state.books);
```

Nagyobb alkalmazásokban természetesen ennél összetettebb state management rendszerek is használhatók.

---

# 15. Modulok és függőségek

Ha egy modul egy másik modult importál, akkor **függőség** jön létre.

Például:

```text
cart.js
   │
   └── függ → validation.js
```

Ha:

```javascript
import { validateProduct } from './validation.js';
```

akkor a `cart.js` függ a `validation.js` modultól.

Nagyobb alkalmazásoknál fontos, hogy a függőségek rendszere átlátható maradjon.

---

# 16. Modulok a böngészőben

A böngészőben JavaScript-modult a következőképpen tölthetünk be:

```html
<script
    type="module"
    src="./main.js"
></script>
```

A `type="module"` nagyon fontos.

Ez mondja meg a böngészőnek, hogy a `main.js` **ES modulként** kezelendő.

Ezután használhatjuk:

```javascript
import ...
export ...
```

utasításokat.

---

# 17. A modulok előnyei

## Átláthatóság

A kód kisebb részekre bontható.

## Újrahasznosíthatóság

Egy funkció több helyről is importálható.

## Karbantarthatóság

Egy adott funkcióhoz tartozó kód egy helyen található.

## Függőségek kezelése

Egyértelműen látható, hogy egy modul mire támaszkodik.

## Névtér elkülönítése

A modulok saját hatókörrel rendelkeznek, ezért nem kerül minden változó automatikusan a globális hatókörbe.

---

# 18. Modulok nélkül és modulokkal

### Modulok nélkül

```text
app.js
│
├── 500 sor
├── 800 sor
├── 600 sor
└── 1000 sor
```

### Modulokkal

```text
src/
│
├── main.js
├── api.js
├── cart.js
├── products.js
├── validation.js
├── user.js
└── utils.js
```

A második megoldás egy nagyobb projektben általában sokkal könnyebben kezelhető.

---

# 19. Modulok a modern frontend architektúrában

A modulok a frontend architektúra több területén is megjelennek:

```text
Frontend
│
├── UI
│   └── komponensek
│
├── State
│   └── state modulok
│
├── Services
│   └── API modulok
│
├── Utils
│   └── segédfüggvények
│
├── Pages
│   └── oldalmodulok
│
└── Config
    └── konfigurációs modulok
```

A modulok tehát **nem feltétlenül egy konkrét architektúrális réteget jelentenek**. Inkább egy olyan mechanizmust biztosítanak, amellyel a különböző rétegek kódját elkülöníthetjük.

---

# Modul vs. komponens

| Modul                                   | Komponens                                     |
| --------------------------------------- | --------------------------------------------- |
| Kódszervezési egység                    | UI-szervezési egység                          |
| Elsősorban a kód elkülönítésére szolgál | Elsősorban a felület egy részét valósítja meg |
| Lehet UI-hoz nem kapcsolódó             | Általában UI-hoz kapcsolódik                  |
| `api.js` lehet modul                    | `ProductCard` lehet komponens                 |
| `validation.js` lehet modul             | `LoginForm` lehet komponens                   |
| `utils.js` lehet modul                  | `Header` lehet komponens                      |

A kapcsolatot így érdemes megjegyezni:

```text
                  FRONTEND
                     │
          ┌──────────┴──────────┐
          │                     │
       MODULOK              KOMPONENSEK
          │                     │
          │                     │
    kód szervezése          UI szervezése
          │                     │
          └──────────┬──────────┘
                     │
                     ▼
              frontend alkalmazás
```

## Lényeg

> **A modul a frontend kódjának elkülönített, újrahasznosítható egysége.**

A modern JavaScriptben ezt elsősorban az **ESM (`import` / `export`)** biztosítja. A komponens pedig egy magasabb szintű fogalom, amely általában a felhasználói felület egy önálló részét jelenti. Egy komponens tipikusan egy modulban van megvalósítva, de egy modulnak egyáltalán nem kell komponensnek lennie.
