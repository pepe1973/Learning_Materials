# Mit értünk `BOM` alatt?

A **BOM (Browser Object Model)**, vagyis **Böngésző Objektummodell** a böngésző által biztosított objektumok és API-k összessége, amelyek segítségével a JavaScript **magával a böngészőablakkal és a böngésző környezetével** tud kommunikálni.

Egyszerűen:

> **A DOM a weboldallal, a BOM pedig a böngésző környezetével foglalkozik.**

---

# 1. DOM és BOM különbsége

A két fogalom könnyen összekeverhető.

### DOM

A weboldal dokumentumát kezeli:

```text
HTML
  ↓
DOM
  ↓
HTML elemek
```

Például:

```javascript
document.querySelector('h1');
```

### BOM

A böngésző környezetét kezeli:

```text
Böngésző
  ↓
BOM
  ├── window
  ├── location
  ├── history
  ├── navigator
  └── screen
```

Tehát:

```text
DOM → Mit tartalmaz a weboldal?

BOM → Milyen a böngésző környezete, és hogyan kezeljük?
```

---

# 2. A BOM központi objektuma: `window`

A BOM legfontosabb objektuma a:

```javascript
window;
```

A `window` a böngészőablakot, illetve a JavaScript futási környezetének globális ablakobjektumát reprezentálja.

Például:

```javascript
window.innerWidth;
```

megadja a böngészőablak belső szélességét.

```javascript
window.innerHeight;
```

pedig a belső magasságát.

---

# 3. A `window` sok esetben elhagyható

A böngészőben például:

```javascript
window.alert('Hello!');
```

helyett írhatjuk:

```javascript
alert('Hello!');
```

Hasonlóan:

```javascript
window.setTimeout(() => {
    console.log('Hello!');
}, 1000);
```

helyett:

```javascript
setTimeout(() => {
    console.log('Hello!');
}, 1000);
```

A `window` ugyanis sok globális objektum és függvény számára implicit környezetet biztosít.

---

# 4. `window.location`

A `location` objektum az aktuális URL-lel kapcsolatos információkat tartalmazza.

Például:

```javascript
console.log(window.location.href);
```

Egy ilyen URL esetén:

```text
https://example.com/books?id=15
```

a `location` segítségével különböző részeket is elérhetünk.

Például:

```javascript
location.protocol;
```

→

```text
https:
```

```javascript
location.hostname;
```

→

```text
example.com
```

```javascript
location.pathname;
```

→

```text
/books
```

```javascript
location.search;
```

→

```text
?id=15
```

---

# 5. Oldal átirányítása

A `location` segítségével másik URL-re navigálhatunk:

```javascript
location.href = 'https://example.com';
```

vagy:

```javascript
location.assign('https://example.com');
```

Az aktuális oldal újratöltésére:

```javascript
location.reload();
```

is használható.

---

# 6. `window.history`

A `history` objektum a böngésző **előzmények kezelésére** szolgál.

Például:

```javascript
history.back();
```

visszalép az előző oldalra.

```javascript
history.forward();
```

előrelép.

A böngésző előzményeinek kezelésére további metódusok is léteznek, például:

```javascript
history.pushState();
history.replaceState();
```

Ezek különösen fontosak a **Single Page Application (SPA)** alkalmazásokban.

Például React alkalmazásoknál a kliensoldali útvonal-kezeléshez kapcsolódóan is találkozhatunk velük.

---

# 7. `window.navigator`

A `navigator` objektum a böngészővel és a kliens környezetével kapcsolatos információkat szolgáltat.

Például:

```javascript
console.log(navigator.userAgent);
```

információkat ad a böngésző által küldött User-Agent értékről.

További példák:

```javascript
navigator.language;
```

→ a böngésző preferált nyelve.

```javascript
navigator.onLine;
```

→ jelzi, hogy a böngésző online állapotúnak érzékeli-e a kapcsolatot.

A `navigator` számos böngésző API elérését is biztosítja.

---

# 8. `window.screen`

A `screen` objektum a felhasználó kijelzőjével kapcsolatos adatokat tartalmaz.

Például:

```javascript
console.log(screen.width);
console.log(screen.height);
```

megadhatja a képernyő felbontásának megfelelő szélességet és magasságot.

Fontos különbség:

```javascript
window.innerWidth;
```

→ a böngészőablak belső szélessége.

```javascript
screen.width;
```

→ a képernyő szélessége.

Tehát a kettő nem ugyanaz.

---

# 9. Időzítők

A BOM-hoz kapcsolódó gyakori böngésző API-k az időzítők.

### `setTimeout()`

Egy függvényt meghatározott idő elteltével hajt végre:

```javascript
setTimeout(() => {
    console.log('2 másodperc eltelt.');
}, 2000);
```

### `setInterval()`

Egy függvényt meghatározott időközönként ismételten végrehajt:

```javascript
const id = setInterval(() => {
    console.log('Üzenet');
}, 1000);
```

Leállítása:

```javascript
clearInterval(id);
```

A `setTimeout()` és `setInterval()` használatával JavaScriptben időzített műveleteket végezhetünk.

---

# 10. `alert()`, `confirm()`, `prompt()`

A böngésző egyszerű párbeszédablakokat is biztosít.

### `alert()`

```javascript
alert('Sikeres mentés!');
```

### `confirm()`

```javascript
const eredmeny = confirm('Biztosan törölni szeretnéd?');
```

Az eredmény:

```text
true
```

vagy:

```text
false
```

### `prompt()`

```javascript
const nev = prompt('Mi a neved?');
```

A felhasználótól szöveges adatot kér.

Ezeket gyakran a `window` objektum metódusainak tekinthetjük:

```javascript
window.alert();
window.confirm();
window.prompt();
```

de a `window` elhagyható.

---

# 11. A BOM és a DOM kapcsolata

A BOM és a DOM nem teljesen független egymástól.

A böngésző környezete leegyszerűsítve:

```text
                    window
                       │
          ┌────────────┼────────────┐
          │            │            │
       document     location     history
          │
          ▼
         DOM
```

A `document` objektum a DOM-hoz kapcsolódik.

Például:

```javascript
window.document;
```

ugyanarra a dokumentumobjektumra hivatkozik, mint:

```javascript
document;
```

Ezért:

```javascript
document.querySelector('h1');
```

és:

```javascript
window.document.querySelector('h1');
```

ugyanazt a `document` objektumot éri el.

---

# 12. BOM és DOM összehasonlítása

| DOM                            | BOM                                 |
| ------------------------------ | ----------------------------------- |
| Document Object Model          | Browser Object Model                |
| HTML dokumentummal foglalkozik | Böngésző környezetével foglalkozik  |
| `document`                     | `window`                            |
| HTML elemek                    | Böngészőablak, URL, előzmények stb. |
| `querySelector()`              | `location`                          |
| `createElement()`              | `history`                           |
| `textContent`                  | `navigator`                         |
| `classList`                    | `screen`                            |
| DOM események                  | Böngésző API-k                      |

---

# 13. Egy gyakorlati példa

Tegyük fel, hogy van:

```html
<h1 id="cim">Könyvesbolt</h1>

<button id="gomb">Új oldal</button>
```

JavaScript:

```javascript
const cim = document.querySelector('#cim');
const gomb = document.querySelector('#gomb');

gomb.addEventListener('click', () => {
    cim.textContent = 'Új oldal';

    console.log(window.innerWidth);

    console.log(location.href);
});
```

Ebben egyszerre használjuk a DOM-ot és a BOM-ot.

### DOM:

```javascript
document.querySelector('#cim');
cim.textContent = 'Új oldal';
```

A weboldal tartalmát módosítja.

### BOM:

```javascript
window.innerWidth;
location.href;
```

A böngésző környezetéről ad információt.

---

# 14. BOM és a webalkalmazások

A BOM különösen fontos olyan alkalmazásokban, ahol a JavaScriptnek reagálnia kell a böngésző állapotára.

Például:

```text
Felhasználó
    │
    ▼
Böngésző
    │
    ├── aktuális URL
    ├── előzmények
    ├── ablakméret
    ├── böngészőinformációk
    └── online/offline állapot
            │
            ▼
        JavaScript
```

Egy modern frontend alkalmazásban például figyelhetjük az ablak méretének változását:

```javascript
window.addEventListener('resize', () => {
    console.log(window.innerWidth);
});
```

Vagy figyelhetjük a hálózati állapot változását:

```javascript
window.addEventListener('online', () => {
    console.log('Online');
});

window.addEventListener('offline', () => {
    console.log('Offline');
});
```

---

# 15. Fontos: a BOM nem egy olyan szigorúan szabványosított fogalom, mint a DOM

A **DOM** egy szabványosított webes API-modell.

A **BOM** kifejezést inkább összefoglaló fogalomként használjuk a böngésző által biztosított, a dokumentumon túlmutató API-kra.

Ezért amikor BOM-ról beszélünk, általában olyan objektumokra gondolunk, mint:

```text
window
location
history
navigator
screen
```

és az ezekhez kapcsolódó böngésző API-kra.

---

# Összefoglalás

A **BOM (Browser Object Model)** a böngésző környezetének programozására szolgáló objektumok és API-k összessége.

Legfontosabb elemei:

```text
window
 ├── document
 ├── location
 ├── history
 ├── navigator
 ├── screen
 ├── setTimeout()
 ├── setInterval()
 └── egyéb böngésző API-k
```

A legfontosabb különbséget így érdemes megjegyezni:

> **DOM → a weboldal dokumentumát kezeljük.**

> **BOM → a böngésző környezetét kezeljük.**

Például:

```javascript
// DOM
document.querySelector('h1');

// BOM
window.innerWidth;
location.href;
history.back();
navigator.language;
screen.width;
```

Vagy egyetlen mondatban:

> **A BOM lehetővé teszi, hogy a JavaScript a HTML dokumentumon túl a böngészőablakot, az URL-t, az előzményeket, a böngésző környezetét és számos egyéb böngészőfunkciót is programozottan kezelje.**
