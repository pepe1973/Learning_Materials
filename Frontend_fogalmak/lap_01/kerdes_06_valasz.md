# Mit értünk `CSSOM` alatt?

A **CSSOM (CSS Object Model)** a böngésző által létrehozott **objektummodell, amely a dokumentum CSS-stílusait reprezentálja**.

Egyszerűen:

> **A DOM a HTML dokumentum szerkezetét, a CSSOM pedig a CSS szabályokat és stílusokat reprezentálja objektumok formájában.**

A böngésző a DOM és a CSSOM felhasználásával tudja meghatározni, **hogyan jelenjenek meg a HTML elemek a képernyőn**.

---

# 1. DOM, CSSOM és BOM

Az előzőekben megismert fogalmakat érdemes együtt látni:

```text
                    BÖNGÉSZŐ
                       │
          ┌────────────┼────────────┐
          │            │            │
         DOM          CSSOM        BOM
          │            │            │
       HTML           CSS        Böngésző
       elemek       szabályok    környezete
```

### DOM

```text
HTML
 ↓
DOM
 ↓
HTML elemek
```

### CSSOM

```text
CSS
 ↓
CSSOM
 ↓
CSS szabályok és stílusok
```

### BOM

```text
Böngésző
 ↓
BOM
 ↓
window, location, history, navigator...
```

---

# 2. Miért van szükség a CSSOM-ra?

Tegyük fel, hogy van egy HTML elemünk:

```html
<h1 id="cim">Könyvesbolt</h1>
```

és hozzá egy CSS szabály:

```css
h1 {
    color: blue;
    font-size: 40px;
}
```

A böngészőnek tudnia kell:

- melyik elemre vonatkozik a szabály,
- milyen színű legyen,
- milyen méretű legyen,
- milyen betűtípust használjon,
- milyen margókat és egyéb tulajdonságokat kapjon.

A CSSOM a CSS szabályok **programozható reprezentációját** biztosítja.

---

# 3. A CSSOM felépítése

A CSSOM leegyszerűsítve egy fa struktúraként képzelhető el:

```text
CSSOM
 │
 └── StyleSheet
      │
      ├── CSS Rule
      │     └── h1
      │          ├── color: blue
      │          └── font-size: 40px
      │
      └── CSS Rule
            └── p
                 └── color: gray
```

A CSSOM-ban többek között:

- stíluslapok,
- CSS szabályok,
- deklarációk,
- CSS tulajdonságok

jelennek meg objektumokként.

---

# 4. CSSOM létrehozása

Tegyük fel, hogy a HTML-ben van:

```html
<style>
    h1 {
        color: blue;
        font-size: 40px;
    }
</style>
```

A böngésző feldolgozza a CSS-t:

```text
CSS
 ↓
CSS feldolgozása
 ↓
CSSOM
```

Hasonlóan ahhoz, ahogy:

```text
HTML
 ↓
DOM
```

---

# 5. CSSOM elérése JavaScriptből

A CSSOM egyik fontos része a:

```javascript
document.styleSheets;
```

Ez a dokumentumhoz tartozó stíluslapokat tartalmazó gyűjtemény.

Például:

```javascript
console.log(document.styleSheets);
```

Ha az oldalnak több stíluslapja van:

```html
<link
    rel="stylesheet"
    href="style.css"
/>
<link
    rel="stylesheet"
    href="theme.css"
/>
```

akkor a `document.styleSheets` ezekhez tartozó stíluslapokat is tartalmazhat.

---

# 6. A `CSSStyleSheet` objektum

Egy stíluslapot a CSSOM-ban például egy:

```text
CSSStyleSheet
```

objektum reprezentál.

Például:

```javascript
const sheet = document.styleSheets[0];

console.log(sheet);
```

Egy stíluslap szabályaihoz a:

```javascript
sheet.cssRules;
```

segítségével férhetünk hozzá.

Például:

```javascript
const sheet = document.styleSheets[0];

console.log(sheet.cssRules);
```

---

# 7. CSS szabályok elérése

Tegyük fel:

```css
h1 {
    color: blue;
    font-size: 40px;
}

p {
    color: gray;
}
```

JavaScriptből a szabályokat például így vizsgálhatjuk:

```javascript
const sheet = document.styleSheets[0];

for (const rule of sheet.cssRules) {
    console.log(rule);
}
```

A CSSOM így lehetővé teszi, hogy programból **hozzáférjünk a stíluslap szabályaihoz**.

---

# 8. CSS tulajdonság módosítása JavaScriptből

A gyakorlatban azonban sokkal gyakrabban használjuk az elemek:

```javascript
element.style;
```

tulajdonságát.

HTML:

```html
<h1 id="cim">Könyvesbolt</h1>
```

JavaScript:

```javascript
const cim = document.querySelector('#cim');

cim.style.color = 'red';
cim.style.fontSize = '50px';
```

Ezzel módosítjuk az elemhez tartozó stílusdeklarációkat.

---

# 9. `style` és CSSOM

A:

```javascript
element.style;
```

egy **`CSSStyleDeclaration`** objektumot biztosít.

Például:

```javascript
const cim = document.querySelector('#cim');

console.log(cim.style);
```

Ezen keresztül CSS-tulajdonságokat olvashatunk és módosíthatunk.

Például:

```javascript
cim.style.color = 'red';
```

vagy:

```javascript
cim.style.backgroundColor = 'yellow';
```

---

# 10. Fontos különbség: `style` és ténylegesen érvényes stílus

Ez egy nagyon fontos rész.

Legyen:

```html
<h1 id="cim">Könyvesbolt</h1>
```

és:

```css
h1 {
    color: blue;
}
```

Ha JavaScriptben:

```javascript
const cim = document.querySelector('#cim');

console.log(cim.style.color);
```

akkor nem feltétlenül kapjuk meg:

```text
blue
```

mert a `color: blue` egy külső vagy `<style>` stíluslapból származik, nem az elem inline `style` attribútumából.

Az elem ténylegesen érvényes stílusának lekérdezésére használhatjuk:

```javascript
const style = getComputedStyle(cim);

console.log(style.color);
```

Ez már a böngésző által **kiszámított (computed) stílust** adja vissza.

---

# 11. `getComputedStyle()`

Például:

```css
h1 {
    color: blue;
    font-size: 40px;
}
```

JavaScript:

```javascript
const cim = document.querySelector('h1');

const style = getComputedStyle(cim);

console.log(style.color);
console.log(style.fontSize);
```

Ez a böngésző által végül alkalmazott stílusértékek lekérdezésére használható.

Ez azért fontos, mert egy elem stílusát több helyről is megkaphatja:

```text
inline style
    +
CSS szabályok
    +
öröklés
    +
alapértelmezett böngészőstílusok
    ↓
computed style
```

---

# 12. CSSOM és DOM együtt

A böngészőnek a megjelenítéshez mindkettőre szüksége van.

```text
HTML
 │
 ▼
DOM
 │
 │
 ├──────────────┐
 │              │
 ▼              ▼
CSS          CSSOM
 │              │
 └──────┬───────┘
        ▼
   Renderelési folyamat
        │
        ▼
    Megjelenítés
```

Egyszerűsítve:

> **DOM → mit jelenítsünk meg?**

> **CSSOM → hogyan jelenítsük meg?**

---

# 13. DOM + CSSOM → Render Tree

A böngésző a DOM és a CSSOM alapján létrehoz egy úgynevezett **Render Tree-t**.

Leegyszerűsítve:

```text
HTML
 │
 ▼
DOM ─────────┐
             │
CSS          ▼
 │        Render Tree
 ▼            │
CSSOM ────────┘
              │
              ▼
          Layout
              │
              ▼
           Paint
              │
              ▼
           Képernyő
```

A Render Tree már azt reprezentálja, hogy a böngésző mely elemeket és milyen megjelenítési információkkal fogja kirajzolni.

---

# 14. Mi történik egy weboldal betöltésekor?

Nagyon leegyszerűsítve:

```text
HTML letöltése
      ↓
HTML feldolgozása
      ↓
DOM létrehozása
      ↓
CSS letöltése
      ↓
CSS feldolgozása
      ↓
CSSOM létrehozása
      ↓
DOM + CSSOM
      ↓
Render Tree
      ↓
Layout
      ↓
Paint
      ↓
Megjelenített oldal
```

Ezért fontos a CSSOM a böngésző renderelési folyamatában.

---

# 15. CSSOM módosítása

A JavaScript nemcsak lekérdezheti, hanem módosíthatja is a CSS-t.

Például létrehozhatunk egy új `<style>` elemet:

```javascript
const style = document.createElement('style');

style.textContent = `
    h1 {
        color: red;
        font-size: 50px;
    }
`;

document.head.appendChild(style);
```

Ezzel JavaScriptből új CSS szabályt adunk a dokumentumhoz.

---

# 16. CSS szabály dinamikus létrehozása

A CSSOM API-val közvetlenül is dolgozhatunk.

Például:

```javascript
const sheet = document.styleSheets[0];

sheet.insertRule('p { color: red; }');
```

Ezzel egy új CSS szabály kerül a stíluslapba.

Törölhetünk is szabályt:

```javascript
sheet.deleteRule(0);
```

A konkrét használatnál azonban figyelni kell arra, hogy egy külső stylesheet módosítása böngésző-biztonsági korlátozásokba ütközhet, például más originről betöltött stíluslapok esetén.

---

# 17. CSSOM és JavaScript kapcsolata

Fontos megérteni, hogy a CSSOM **nem maga a CSS nyelv**.

```text
CSS
 ↓
stíluslapok / szabályok
 ↓
böngésző feldolgozza
 ↓
CSSOM
 ↓
JavaScript hozzáférhet
```

A CSS egy **stílusleíró nyelv**.

A CSSOM pedig a böngésző által biztosított **programozási modell/API**, amelyen keresztül JavaScriptből a CSS-sel kapcsolatos objektumokat kezelhetjük.

---

# 18. CSSOM és DOM összehasonlítása

| DOM                           | CSSOM                     |
| ----------------------------- | ------------------------- |
| Document Object Model         | CSS Object Model          |
| HTML dokumentumot reprezentál | CSS-t reprezentál         |
| HTML elemekkel dolgozik       | CSS szabályokkal dolgozik |
| `document`                    | `document.styleSheets`    |
| `querySelector()`             | `cssRules`                |
| `createElement()`             | `insertRule()`            |
| `textContent`                 | `style`                   |
| `classList`                   | `CSSStyleDeclaration`     |

Például:

### DOM:

```javascript
const h1 = document.querySelector('h1');

h1.textContent = 'Új cím';
```

### CSSOM/stíluskezelés:

```javascript
h1.style.color = 'red';
```

---

# 19. Egy fontos gyakorlati példa

HTML:

```html
<h1 id="cim">Könyvesbolt</h1>
```

CSS:

```css
h1 {
    color: blue;
    font-size: 40px;
}
```

JavaScript:

```javascript
const cim = document.querySelector('#cim');

console.log(cim.textContent);

console.log(getComputedStyle(cim).color);

cim.style.color = 'red';
```

Itt több különböző technológiát használunk:

```text
HTML
 ↓
DOM
 ↓
"h1" elem
```

és:

```text
CSS
 ↓
CSSOM
 ↓
color: blue
font-size: 40px
```

majd JavaScriptből:

```text
DOM elem
   +
CSSOM / style
   ↓
módosított megjelenés
```

---

# 20. DOM, CSSOM, BOM – együtt

Az eddig tanult fogalmakat így érdemes megjegyezni:

```text
                         BÖNGÉSZŐ
                            │
          ┌─────────────────┼─────────────────┐
          │                 │                 │
         DOM              CSSOM              BOM
          │                 │                 │
        HTML                CSS            böngésző
          │                 │              környezete
          │                 │                 │
     ┌────┴────┐       ┌────┴────┐       ┌────┴─────┐
     │         │       │         │       │          │
  elemek   tartalom  szabályok  stílus  location  history
```

Nagyon röviden:

> **DOM = dokumentum**

> **CSSOM = stílus**

> **BOM = böngésző**

---

# Összefoglalás

A **CSSOM (CSS Object Model)** a böngésző által létrehozott objektummodell, amely a dokumentumhoz tartozó **CSS-stílusokat, stíluslapokat és CSS-szabályokat** reprezentálja.

A legfontosabb objektumok és API-k például:

```javascript
document.styleSheets;
```

```javascript
styleSheet.cssRules;
```

```javascript
element.style;
```

```javascript
getComputedStyle(element);
```

```javascript
styleSheet.insertRule();
```

```javascript
styleSheet.deleteRule();
```

A legfontosabb összefüggés:

```text
HTML → DOM
CSS  → CSSOM
```

majd:

```text
DOM + CSSOM
      ↓
Render Tree
      ↓
Layout
      ↓
Paint
      ↓
Képernyő
```

**Vagyis a DOM azt írja le, hogy milyen elemekből áll a weboldal, a CSSOM pedig azt, hogy ezekhez milyen CSS-stílusok és szabályok tartoznak.**
