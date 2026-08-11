# Mit értünk `DOM` alatt?

A **DOM (Document Object Model)** a böngésző által létrehozott **objektummodell**, amely egy HTML- vagy XML-dokumentumot **hierarchikus, fa struktúrában** reprezentál.

Egyszerűen:

> **A DOM teszi lehetővé, hogy a JavaScript programból elérjük, módosítsuk, töröljük vagy létrehozzuk a HTML dokumentum elemeit.**

---

## 1. Miért van szükség a DOM-ra?

Tegyük fel, hogy van egy HTML dokumentumunk:

```html
<!DOCTYPE html>
<html>
    <head>
        <title>Weboldal</title>
    </head>
    <body>
        <h1>Üdvözöllek!</h1>

        <p id="szoveg">Ez egy bekezdés.</p>

        <button>OK</button>
    </body>
</html>
```

A böngésző ezt nem egyszerű szövegként kezeli.

A HTML dokumentumból létrehoz egy **objektumokból álló fa struktúrát**, amelyet DOM-nak nevezünk.

---

# 2. A DOM fa struktúrája

A fenti HTML leegyszerűsítve így néz ki:

```text
Document
   │
   └── html
       │
       ├── head
       │    └── title
       │         └── "Weboldal"
       │
       └── body
            │
            ├── h1
            │    └── "Üdvözöllek!"
            │
            ├── p
            │    └── "Ez egy bekezdés."
            │
            └── button
                 └── "OK"
```

A DOM tehát egy **fa (tree)**.

Minden HTML elemhez egy DOM-objektum tartozik.

---

# 3. A DOM és a HTML kapcsolata

Fontos különbség:

```text
HTML
 ↓
forráskód
```

míg:

```text
DOM
 ↓
a böngésző által létrehozott objektumstruktúra
```

A böngésző:

```text
HTML
  ↓
HTML feldolgozása
  ↓
DOM létrehozása
  ↓
JavaScript
  ↓
DOM módosítása
  ↓
megjelenített weboldal
```

---

# 4. A JavaScript és a DOM

A JavaScript a DOM API segítségével képes módosítani a weboldalt.

Például:

```javascript
const elem = document.getElementById('szoveg');

elem.textContent = 'Megváltozott a szöveg!';
```

A JavaScript megkeresi:

```html
<p id="szoveg">Ez egy bekezdés.</p>
```

elemet, majd módosítja a tartalmát.

A böngészőben így jelenik meg:

```text
Megváltozott a szöveg!
```

---

# 5. A `document` objektum

A DOM egyik legfontosabb objektuma a:

```javascript
document;
```

A `document` az aktuális HTML dokumentumot reprezentálja.

Például:

```javascript
console.log(document);
```

segítségével a dokumentumot vizsgálhatjuk.

A `document` segítségével kereshetünk HTML elemeket:

```javascript
document.getElementById('szoveg');
```

vagy:

```javascript
document.querySelector('p');
```

---

# 6. HTML elem keresése

Az egyik legfontosabb DOM-művelet az elemek megkeresése.

### `getElementById()`

```javascript
const elem = document.getElementById('szoveg');
```

HTML:

```html
<p id="szoveg">Hello!</p>
```

---

### `querySelector()`

```javascript
const elem = document.querySelector('p');
```

vagy:

```javascript
const elem = document.querySelector('#szoveg');
```

vagy:

```javascript
const elem = document.querySelector('.kiemelt');
```

A `querySelector()` CSS-szelektorokat használ.

---

### `querySelectorAll()`

```javascript
const elemek = document.querySelectorAll('p');
```

Ez az összes `<p>` elemet megkeresi.

---

# 7. HTML tartalmának módosítása

A DOM segítségével módosíthatjuk egy elem szövegét.

```javascript
const title = document.querySelector('h1');

title.textContent = 'Új cím';
```

HTML:

```html
<h1>Eredeti cím</h1>
```

A módosítás után:

```html
<h1>Új cím</h1>
```

---

# 8. `innerHTML`

Az `innerHTML` segítségével HTML tartalmat is beállíthatunk.

```javascript
const div = document.querySelector('div');

div.innerHTML = '<strong>Hello!</strong>';
```

Ekkor a `<div>` tartalma egy `<strong>` elem lesz.

Fontos azonban, hogy az `innerHTML` használatával **nem megbízható külső adatot nem szabad ellenőrzés nélkül HTML-ként beilleszteni**, mert biztonsági problémákhoz, például XSS-hez vezethet.

Egyszerű szövegnél általában biztonságosabb:

```javascript
element.textContent = adat;
```

---

# 9. CSS módosítása

A DOM segítségével a CSS-t is módosíthatjuk.

Például:

```javascript
const title = document.querySelector('h1');

title.style.color = 'red';
title.style.fontSize = '40px';
```

A JavaScript tehát módosíthatja az elem megjelenését is.

---

# 10. HTML attribútumok módosítása

A DOM segítségével attribútumokat is kezelhetünk.

HTML:

```html
<img
    id="kep"
    src="kep1.jpg"
/>
```

JavaScript:

```javascript
const kep = document.getElementById('kep');

kep.setAttribute('src', 'kep2.jpg');
```

Az `src` attribútum megváltozik.

Lekérdezhetjük:

```javascript
kep.getAttribute('src');
```

Törölhetjük:

```javascript
kep.removeAttribute('src');
```

---

# 11. CSS osztályok kezelése

Nagyon gyakori a:

```javascript
element.classList;
```

használata.

Például:

```javascript
const elem = document.querySelector('p');

elem.classList.add('kiemelt');
```

Osztály eltávolítása:

```javascript
elem.classList.remove('kiemelt');
```

Átváltás:

```javascript
elem.classList.toggle('kiemelt');
```

Ezzel JavaScriptből dinamikusan változtathatjuk egy HTML elem CSS-osztályait.

---

# 12. Új HTML elem létrehozása

A DOM segítségével új elemeket is létrehozhatunk.

```javascript
const p = document.createElement('p');

p.textContent = 'Ez egy új bekezdés.';

document.body.appendChild(p);
```

A folyamat:

```text
createElement()
      ↓
új DOM elem
      ↓
tartalom beállítása
      ↓
appendChild()
      ↓
elem bekerül a dokumentumba
```

---

# 13. Elem törlése

Egy DOM-elemet törölhetünk is.

```javascript
const elem = document.querySelector('p');

elem.remove();
```

Így a `<p>` elem eltűnik a dokumentumból.

---

# 14. Események és a DOM

A DOM egyik legfontosabb felhasználási területe az **eseménykezelés**.

Például van:

```html
<button id="gomb">Kattints!</button>
```

JavaScript:

```javascript
const gomb = document.getElementById('gomb');

gomb.addEventListener('click', () => {
    alert('A gombra kattintottál!');
});
```

A folyamat:

```text
Felhasználó
    │
    │ kattintás
    ▼
<button>
    │
    │ click esemény
    ▼
JavaScript
    │
    ▼
DOM módosítása
```

---

# 15. A DOM nem csak HTML elemekből áll

A DOM-ban különböző típusú **node-ok (csomópontok)** találhatók.

Például:

```text
Document
   │
   └── Element
        │
        └── Text
```

Gyakori node-típusok:

- `Document`
- `Element`
- `Text`
- `Comment`

Például:

```html
<p>Hello!</p>
```

esetén:

```text
Element: p
    │
    └── Text: "Hello!"
```

---

# 16. DOM és BOM

A DOM-ot gyakran összekeverik a **BOM-mal (Browser Object Model)**.

### DOM

A dokumentummal foglalkozik:

```text
HTML dokumentum
      ↓
     DOM
      ↓
HTML elemek
```

### BOM

A böngésző környezetével foglalkozik:

```text
Böngésző
   │
   ├── window
   ├── location
   ├── history
   ├── navigator
   └── screen
```

Egyszerűen:

> **DOM → weboldal dokumentuma**

> **BOM → böngésző környezete**

---

# 17. DOM és JavaScript kapcsolata

A JavaScript önmagában nem azonos a DOM-mal.

```text
JavaScript
    │
    │ használhatja
    ▼
   DOM API
    │
    ▼
HTML dokumentum
```

A DOM egy **webes API**, amelyet a böngésző biztosít.

Ezért például a következő:

```javascript
document.querySelector('h1');
```

nem a JavaScript nyelv általános része, hanem a böngésző által biztosított DOM API része.

Ez különösen fontos, ha Node.js-szel is foglalkozunk.

A Node.js környezetben alapértelmezés szerint nincs:

```javascript
document;
```

és:

```javascript
window;
```

mert ezek a böngésző környezetéhez kapcsolódnak.

---

# 18. DOM és webalkalmazások

Egy hagyományos weboldal esetén:

```text
HTML
 ↓
Böngésző
 ↓
DOM
 ↓
JavaScript
 ↓
DOM módosítása
```

Például egy gomb megnyomása után:

```text
Kattintás
   ↓
JavaScript
   ↓
DOM módosítása
   ↓
Új tartalom jelenik meg
```

Ez a **dinamikus weboldalak** egyik alapja.

---

# 19. DOM és React

A React használatakor is fontos a DOM fogalma.

React esetén azonban általában **nem közvetlenül a DOM-ot módosítjuk**:

```javascript
document.querySelector(...)
```

helyett a React komponenseit és state-jét használjuk.

Egyszerűsítve:

```text
React komponens
      ↓
React
      ↓
Virtual DOM / React renderelési mechanizmus
      ↓
böngésző DOM
```

Ezért a DOM ismerete React tanulásakor is hasznos alapot jelent.

---

# 20. Összefoglalás

A **DOM (Document Object Model)** a böngésző által létrehozott objektum-alapú modell, amelyben a HTML dokumentum **fa struktúraként** jelenik meg.

```text
HTML
 ↓
Böngésző feldolgozza
 ↓
DOM
 ↓
JavaScript
 ↓
DOM módosítása
 ↓
megváltozott weboldal
```

A legfontosabb DOM-elemek és műveletek:

```javascript
document.getElementById();
document.querySelector();
document.querySelectorAll();

element.textContent;
element.innerHTML;

element.setAttribute();
element.getAttribute();
element.removeAttribute();

element.classList.add();
element.classList.remove();
element.classList.toggle();

document.createElement();
element.appendChild();
element.remove();

element.addEventListener();
```

### A legfontosabb mondat:

> **A DOM egy programozható objektum-modell, amely a HTML dokumentumot reprezentálja, és lehetővé teszi, hogy JavaScript segítségével a weboldal szerkezetét, tartalmát, stílusát és viselkedését dinamikusan módosítsuk.**
