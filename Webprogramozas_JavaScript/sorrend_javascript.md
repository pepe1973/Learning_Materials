Természetesen. A JavaScriptet érdemes **az alapvető nyelvi elemekből kiindulva, fokozatosan az aszinkron működés, a böngésző és végül a modern JavaScript-ökoszisztéma felé** haladva megtanulni.

## JavaScript ajánlott tanulási sorrend

### 1. A JavaScript alapjai

* Mi a JavaScript?
* JavaScript és ECMAScript
* JavaScript története
* JavaScript futtatási környezetek
* JavaScript engine
* V8
* böngésző és Node.js kapcsolata

---

### 2. JavaScript futtatása

* JavaScript futtatása böngészőben
* `<script>` elem
* külső `.js` fájl
* Developer Tools
* Console
* Node.js segítségével történő futtatás
* `node` parancs
* REPL

---

### 3. Változók és konstansok

* változó fogalma
* `var`
* `let`
* `const`
* deklaráció
* inicializálás
* értékadás
* újraértékadás
* hatókör (scope)

---

### 4. Adattípusok

Primitív típusok:

* `string`
* `number`
* `bigint`
* `boolean`
* `undefined`
* `null`
* `symbol`

Összetett típus:

* `object`

Fontos még:

* `typeof`
* primitív és referenciaértékek

---

### 5. Operátorok

* aritmetikai operátorok
* értékadó operátorok
* összehasonlító operátorok
* logikai operátorok
* `++`, `--`
* ternary operátor
* `typeof`
* `instanceof`
* `?.`
* `??`
* spread `...`
* rest `...`

Különösen fontos:

```javascript
===
!==
==
!=
```

és ezek használatának különbsége.

---

### 6. Vezérlési szerkezetek

* `if`
* `else`
* `else if`
* `switch`
* ternary operator

---

### 7. Ciklusok

* `for`
* `while`
* `do...while`
* `for...of`
* `for...in`
* `break`
* `continue`

---

### 8. Függvények

* függvény deklaráció
* függvényhívás
* paraméter
* argumentum
* visszatérési érték
* `return`
* default paraméter
* rest paraméter
* callback

---

### 9. Arrow function

* arrow function szintaxisa
* paraméterek
* implicit return
* arrow function és hagyományos függvény különbsége
* `this` viselkedése

```javascript
const add = (a, b) => a + b;
```

---

### 10. Scope és execution context

* globális scope
* function scope
* block scope
* lexical scope
* execution context
* scope chain
* hoisting

---

### 11. Stringek

* string létrehozása
* string indexelése
* string metódusok
* `length`
* `toUpperCase()`
* `toLowerCase()`
* `includes()`
* `startsWith()`
* `endsWith()`
* `slice()`
* `substring()`
* `replace()`
* template literal
* `${}`

---

### 12. Tömbök

* tömb létrehozása
* indexelés
* elemek módosítása
* `length`
* `push()`
* `pop()`
* `shift()`
* `unshift()`
* `slice()`
* `splice()`

---

### 13. Tömbök magasabb szintű metódusai

Ezek különösen fontosak modern JavaScriptben:

* `forEach()`
* `map()`
* `filter()`
* `find()`
* `findIndex()`
* `some()`
* `every()`
* `reduce()`
* `sort()`
* `includes()`

Frontend fejlesztésnél a következő három kiemelten fontos:

```text
map()
filter()
reduce()
```

---

### 14. Objektumok

* objektum létrehozása
* property
* method
* property elérése
* pont operátor
* szögletes zárójel
* property módosítása
* property törlése
* beágyazott objektumok
* objektumok tömbben

---

### 15. Objektumok haladóbb használata

* shorthand property
* computed property
* method shorthand
* `Object.keys()`
* `Object.values()`
* `Object.entries()`
* `Object.assign()`
* objektum másolása
* shallow copy
* deep copy alapjai

---

### 16. Destructuring

### Objektum destructuring

```javascript
const { name, age } = user;
```

### Tömb destructuring

```javascript
const [first, second] = numbers;
```

* default érték
* átnevezés
* nested destructuring

---

### 17. Spread és rest operátor

* spread tömböknél
* spread objektumoknál
* rest paramétereknél
* spread és rest különbsége
* objektumok és tömbök másolása

---

### 18. `this`

* mi a `this`?
* globális környezet
* objektum metódusa
* konstruktor
* `call()`
* `apply()`
* `bind()`
* arrow function és `this`

Ez az egyik nehezebb JavaScript-téma, ezért az alapok után érdemes alaposan megtanulni.

---

### 19. Prototípusok és öröklődés

* prototype
* `prototype` property
* prototype chain
* prototípus-alapú öröklődés
* `Object.create()`
* constructor function

---

### 20. Class

* `class`
* constructor
* példány
* metódusok
* `extends`
* `super`
* getter
* setter
* static property
* static method
* private field

Fontos megérteni:

> A JavaScript `class` szintaxisa a prototípus-alapú működés kényelmesebb szintaktikai formája.

---

### 21. Hibakezelés

* hibák fogalma
* `Error`
* `throw`
* `try`
* `catch`
* `finally`
* saját hibák
* `Error` típusok

---

### 22. Modulok

Modern JavaScriptben alapvető:

* modul fogalma
* `export`
* `import`
* named export
* default export
* alias
* modulok közötti függőség
* ES Modules

```javascript
export const add = ...
```

```javascript
import { add } from "./math.js";
```

---

### 23. Böngésző és DOM

* DOM fogalma
* HTML → DOM
* DOM fa
* elem kiválasztása
* elem létrehozása
* elem módosítása
* elem törlése
* attribútumok
* class kezelése
* `textContent`
* `innerHTML`

---

### 24. DOM-elemek kiválasztása

* `getElementById()`
* `getElementsByClassName()`
* `getElementsByTagName()`
* `querySelector()`
* `querySelectorAll()`

Különösen fontos:

```javascript
document.querySelector()
document.querySelectorAll()
```

---

### 25. DOM módosítása

* `createElement()`
* `append()`
* `appendChild()`
* `prepend()`
* `remove()`
* `removeChild()`
* `textContent`
* `innerHTML`
* attribútumok kezelése
* class kezelés

---

### 26. Eseménykezelés

* event fogalma
* `addEventListener()`
* event objektum
* event handler
* `click`
* `input`
* `change`
* `submit`
* `keydown`
* `keyup`

---

### 27. Event propagation

* bubbling
* capturing
* event propagation
* `stopPropagation()`
* event delegation

---

### 28. Böngésző API-k és BOM

* `window`
* `location`
* `history`
* `navigator`
* `screen`
* `localStorage`
* `sessionStorage`
* `setTimeout()`
* `setInterval()`

---

### 29. JSON

* JSON fogalma
* JSON és JavaScript objektum
* `JSON.stringify()`
* `JSON.parse()`
* JSON használata API-kommunikációban

---

### 30. Aszinkron JavaScript

Ez egy **nagyon fontos mérföldkő**.

* szinkron működés
* aszinkron működés
* blocking
* non-blocking
* callback
* callback hell
* event loop
* call stack
* task queue
* microtask queue

---

### 31. Promise

* Promise fogalma
* pending
* fulfilled
* rejected
* `then()`
* `catch()`
* `finally()`
* Promise láncolás

---

### 32. `async/await`

* `async`
* `await`
* Promise és `async/await`
* `try/catch`
* hibakezelés
* több aszinkron művelet
* párhuzamos műveletek

---

### 33. Fetch API

* `fetch()`
* GET
* POST
* PUT
* PATCH
* DELETE
* request body
* headers
* JSON
* response
* HTTP státuszkódok
* hibakezelés

```text
JavaScript
    │
    ▼
fetch()
    │
    ▼
HTTP
    │
    ▼
REST API
```

---

### 34. Closure

* closure fogalma
* külső változók elérése
* lexical environment
* closure használata
* private state
* callbackek és closure

Ez egy fontosabb, nehezebb JavaScript-téma.

---

### 35. Higher-order function

* függvény mint érték
* függvény paraméterként
* függvény visszatérési értékként
* callback
* higher-order function

Például:

```javascript
numbers.map(number => number * 2);
```

---

### 36. Functional programming alapjai

* pure function
* side effect
* immutability
* higher-order function
* function composition
* deklaratív programozás

---

### 37. RegExp

* reguláris kifejezések
* pattern
* flag-ek
* `test()`
* `match()`
* `replace()`
* `search()`

---

### 38. Dátum és idő

* `Date`
* dátum létrehozása
* dátum formázása
* dátum összehasonlítása
* időzónák alapjai
* `Intl`

---

### 39. Map és Set

* `Map`
* `Set`
* `WeakMap`
* `WeakSet`
* mikor használjuk őket?
* különbség az objektumhoz és tömbhöz képest

---

### 40. Iterátorok és generátorok

Haladóbb témaként:

* iterable
* iterator
* `Symbol.iterator`
* generator
* `yield`

---

### 41. Memory management

* stack
* heap
* referencia
* garbage collector
* memory leak
* erőforrás-felszabadítás
* objektumok életciklusa

---

### 42. Event Loop mélyebben

Ekkor már érdemes részletesen megérteni:

```text
Call Stack
    ↓
Web APIs
    ↓
Task Queue
    ↓
Microtask Queue
    ↓
Event Loop
```

Különösen:

* Promise callback
* `setTimeout`
* `queueMicrotask`
* execution order

---

### 43. Modern JavaScript (ES6+)

Rendszerezve:

* `let` / `const`
* arrow function
* template literal
* destructuring
* spread/rest
* default parameter
* class
* modules
* Promise
* async/await
* optional chaining
* nullish coalescing
* modern array/object metódusok

---

### 44. JavaScript és a böngésző biztonsága

* Same-Origin Policy
* Origin
* CORS
* cookie
* session
* Web Storage
* XSS alapjai
* CSRF alapjai

---

### 45. JavaScript és frontend frameworkök

Ha az alap JavaScript már biztos, jöhet:

* React
* Vue
* Angular

Ekkor már könnyebb megérteni, hogy a frameworkök milyen JavaScript-alapokra épülnek.

```text
JavaScript
    │
    ├── React
    ├── Vue
    └── Angular
```

---

### 46. Node.js és JavaScript a szerveren

Ezután érdemes megismerni a JavaScript másik fontos környezetét:

* Node.js
* npm
* Node.js modulok
* CommonJS
* ES Modules
* `fs`
* `path`
* `http`
* eseménykezelés
* Event Loop Node.js-ben
* Express.js

---

# Rövidített tanulási útvonal

Ha az egészet egy jól követhető sorrendbe sűrítjük:

```text
1.  JavaScript alapfogalmak
        ↓
2.  Futtatási környezetek
        ↓
3.  Változók
        ↓
4.  Adattípusok
        ↓
5.  Operátorok
        ↓
6.  Vezérlési szerkezetek
        ↓
7.  Ciklusok
        ↓
8.  Függvények
        ↓
9.  Arrow function
        ↓
10. Scope + hoisting
        ↓
11. Stringek
        ↓
12. Tömbök
        ↓
13. Tömbmetódusok
        ↓
14. Objektumok
        ↓
15. Objektummetódusok
        ↓
16. Destructuring
        ↓
17. Spread / Rest
        ↓
18. this
        ↓
19. Prototípusok
        ↓
20. Class
        ↓
21. Hibakezelés
        ↓
22. Modulok
        ↓
23. DOM
        ↓
24. DOM kiválasztás
        ↓
25. DOM módosítás
        ↓
26. Eseménykezelés
        ↓
27. Event propagation
        ↓
28. BOM + Web API-k
        ↓
29. JSON
        ↓
30. Aszinkron JavaScript
        ↓
31. Promise
        ↓
32. async / await
        ↓
33. Fetch + HTTP
        ↓
34. Closure
        ↓
35. Higher-order function
        ↓
36. Functional programming
        ↓
37. RegExp
        ↓
38. Date + Intl
        ↓
39. Map / Set
        ↓
40. Iterátorok / generátorok
        ↓
41. Memory management
        ↓
42. Event Loop mélyebben
        ↓
43. Modern ES
        ↓
44. Web security
        ↓
45. React / Vue / Angular
        ↓
46. Node.js / Express.js
```

### Ha kifejezetten frontend fejlesztő szeretnél lenni

Nem szükséges az összes témát egyformán mélyen megtanulnod. A **legfontosabb útvonal** inkább:

**JavaScript alapok → tömbök/objektumok → függvények → destructuring/spread → DOM → események → modulok → Promise → async/await → fetch → closure → ES6+ → TypeScript → React/Vue/Angular.**

A **prototípusok, generátorok, `WeakMap`/`WeakSet`, RegExp és a JavaScript engine belső működése** később, haladó szinten is megtanulható.
