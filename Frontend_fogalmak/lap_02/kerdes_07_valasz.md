# Mit értünk `renderelés` és `Render Tree` alatt?

A **renderelés (rendering)** a böngészőnek az a folyamata, amelynek során a letöltött és feldolgozott webes erőforrásokból **előállítja a képernyőn megjelenő weboldalt**.

A **Render Tree** pedig egy olyan belső adatstruktúra, amelyet a böngésző a **DOM és a CSSOM alapján** állít össze, és amely a ténylegesen megjelenítendő elemeket, valamint azok megjelenítési információit tartalmazza.

Egyszerűen:

> **DOM → mit tartalmaz az oldal?**

> **CSSOM → hogyan nézzenek ki az elemek?**

> **Render Tree → mit és milyen stílusokkal kell ténylegesen megjeleníteni?**

> **Rendering → ennek a képernyőn történő megjelenítése.**

---

# 1. A böngésző renderelési folyamata

Egy weboldal betöltése leegyszerűsítve:

```text
HTML
 │
 ▼
DOM
 │
 │
CSS ──→ CSSOM
 │        │
 └───┬────┘
     ▼
 Render Tree
     │
     ▼
   Layout
     │
     ▼
   Paint
     │
     ▼
  Composite
     │
     ▼
  Képernyő
```

Ez egy nagyon fontos folyamat a frontend működésének megértéséhez.

---

# 2. DOM létrehozása

A böngésző először feldolgozza a HTML-t.

Például:

```html
<html>
    <body>
        <h1>Könyvesbolt</h1>

        <p>Üdvözöljük!</p>
    </body>
</html>
```

Ebből létrejön a DOM:

```text
Document
   │
   └── html
       │
       └── body
           │
           ├── h1
           │    └── "Könyvesbolt"
           │
           └── p
                └── "Üdvözöljük!"
```

A DOM tehát a dokumentum **szerkezetét** reprezentálja.

---

# 3. CSSOM létrehozása

Tegyük fel, hogy a HTML-hez tartozik:

```css
h1 {
    color: blue;
    font-size: 40px;
}

p {
    color: gray;
}
```

A böngésző ezt is feldolgozza, és létrehozza a CSSOM-ot.

Leegyszerűsítve:

```text
CSSOM
 │
 ├── h1
 │    ├── color: blue
 │    └── font-size: 40px
 │
 └── p
      └── color: gray
```

---

# 4. A Render Tree létrehozása

A böngésző ezután a **DOM és a CSSOM információit összekapcsolja**.

```text
DOM + CSSOM
     │
     ▼
Render Tree
```

A Render Tree azt reprezentálja, hogy **mely elemeket kell ténylegesen megjeleníteni**, és milyen megjelenítési tulajdonságokkal.

Például:

```text
Render Tree
    │
    └── body
         │
         ├── h1
         │    ├── color: blue
         │    └── font-size: 40px
         │
         └── p
              └── color: gray
```

---

# 5. Nem minden DOM elem kerül bele a Render Tree-be

Ez nagyon fontos.

Tegyük fel:

```html
<body>
    <h1>Könyvesbolt</h1>

    <p>Üdvözöljük!</p>

    <div style="display: none;">Ez nem látható.</div>
</body>
```

A DOM-ban a `<div>` természetesen szerepel:

```text
DOM
 │
 ├── h1
 ├── p
 └── div
```

Viszont a:

```css
display: none;
```

miatt a `<div>` nem kerül be a Render Tree megjelenítendő részébe.

```text
Render Tree
 │
 ├── h1
 └── p
```

Ezért:

> **A DOM és a Render Tree nem feltétlenül ugyanazt az elemlistát tartalmazza.**

---

# 6. `display: none` és `visibility: hidden`

Fontos különbség:

### `display: none`

```css
div {
    display: none;
}
```

Az elem nem jelenik meg, és a layoutban sem foglal helyet.

```text
DOM
 │
 └── div

Render Tree
 │
 └── nincs div
```

### `visibility: hidden`

```css
div {
    visibility: hidden;
}
```

Az elem nem látható, de a helyét továbbra is elfoglalja.

```text
DOM
 │
 └── div

Renderelés
 │
 └── helyet foglal, de nem látható
```

Ezért a két CSS-tulajdonság renderelési szempontból jelentősen különbözik.

---

# 7. Mi a Layout?

A Render Tree létrehozása után a böngészőnek meg kell határoznia az elemek **pontos geometriai helyzetét és méretét**.

Ezt a folyamatot **Layoutnak** nevezzük.

Például meg kell határozni:

- az elem szélességét,
- magasságát,
- x koordinátáját,
- y koordinátáját,
- margóját,
- paddingjét,
- a körülötte lévő elemek helyét.

Például:

```text
┌──────────────────────────────┐
│                              │
│  ┌────────────────────────┐  │
│  │       KÖNYVESBOLT      │  │
│  └────────────────────────┘  │
│                              │
│  Üdvözöljük!                 │
│                              │
└──────────────────────────────┘
```

A Layout számolja ki, hogy ezek az elemek **pontosan hol legyenek és mekkorák legyenek**.

---

# 8. Layout példa

Legyen:

```css
.container {
    width: 800px;
}

h1 {
    width: 400px;
}
```

A böngészőnek ki kell számítania:

```text
container
   │
   ├── szélesség: 800px
   │
   └── h1
        └── szélesség: 400px
```

Ezután meghatározza az elemek pontos pozícióját is.

---

# 9. Paint

Miután a böngésző tudja, hogy:

> **Mi hol van és mekkora?**

el kell készítenie a tényleges képi megjelenítést.

Ezt a folyamatot **Paintnek** nevezzük.

Például:

```text
Layout
  │
  ▼
┌───────────────────┐
│       KÖNYV        │
│                   │
│  [ Vásárlás ]     │
└───────────────────┘
```

A böngészőnek ekkor kell például:

- szöveget rajzolnia,
- hátteret rajzolnia,
- kereteket rajzolnia,
- képeket megjelenítenie,
- árnyékokat megrajzolnia.

---

# 10. Composite

Modern böngészőkben a megjelenítésnek van egy további fontos része, a **compositing (kompozitálás)**.

A böngésző bizonyos vizuális elemeket külön rétegekben kezelhet, majd ezeket a végén összeilleszti.

Leegyszerűsítve:

```text
Paint
 │
 ├── réteg 1
 ├── réteg 2
 ├── réteg 3
 │
 ▼
Composite
 │
 ▼
Képernyő
```

Ez különösen fontos lehet például animációknál és transzformációknál.

---

# 11. A teljes folyamat

Most rakjuk össze:

```text
             HTML
              │
              ▼
             DOM
              │
              │
             CSS
              │
              ▼
            CSSOM
              │
              │
          ┌───┴───┐
          │       │
          ▼       ▼
         DOM + CSSOM
              │
              ▼
         Render Tree
              │
              ▼
            Layout
              │
              ▼
             Paint
              │
              ▼
          Composite
              │
              ▼
           Képernyő
```

Ez a weboldal megjelenítésének leegyszerűsített modellje.

---

# 12. Mi történik JavaScript módosításakor?

Tegyük fel, hogy JavaScriptből ezt írjuk:

```javascript
document.querySelector('h1').style.width = '500px';
```

A CSS megváltozott.

Ez hatással lehet a Layout folyamatra.

Leegyszerűsítve:

```text
JavaScript
    │
    ▼
DOM/CSS módosítása
    │
    ▼
Style újraszámítása
    │
    ▼
Layout
    │
    ▼
Paint
    │
    ▼
Composite
```

Ha egy elem mérete vagy pozíciója megváltozik, a böngészőnek gyakran újra kell számolnia az érintett elemek elhelyezkedését.

---

# 13. Reflow és Repaint

Két fontos fogalommal is találkozhatunk.

## Reflow

A **reflow** akkor történik, amikor a böngészőnek újra kell számolnia a layoutot.

Például:

```javascript
element.style.width = '500px';
```

vagy:

```javascript
element.style.height = '300px';
```

Ezek megváltoztathatják az elem geometriai tulajdonságait.

```text
CSS/DOM módosítás
       ↓
     Layout
       ↓
     Paint
```

---

## Repaint

Ha csak olyan vizuális tulajdonság változik, amely nem feltétlenül módosítja az elrendezést, akkor elegendő lehet újrafesteni az elemet.

Például:

```javascript
element.style.color = 'red';
```

Leegyszerűsítve:

```text
szín változik
   ↓
Paint
```

A modern böngészők működése ennél összetettebb, ezért a **reflow/repaint** fogalmakat inkább hasznos szemléltetésként érdemes kezelni, nem teljesen pontos belső implementációs leírásként.

---

# 14. Miért fontos a renderelés sebessége?

Egy weboldalnak nem elég gyorsan letöltődnie.

A böngészőnek még:

```text
letöltés
   ↓
HTML feldolgozás
   ↓
DOM
   ↓
CSS feldolgozás
   ↓
CSSOM
   ↓
Render Tree
   ↓
Layout
   ↓
Paint
   ↓
Composite
```

folyamatokat is el kell végeznie.

Ha ezek közül valamelyik nagyon sokáig tart, a felhasználó lassúnak érzékelheti az oldalt.

Ezért a frontend fejlesztésben fontos a **renderelési teljesítmény**.

---

# 15. Render Tree és a CSS

A Render Tree létrehozásánál a böngészőnek figyelembe kell vennie a CSS szabályokat.

Például:

```html
<p class="kiemelt">Hello!</p>
```

és:

```css
.kiemelt {
    color: red;
    font-size: 20px;
}
```

A böngészőnek meg kell határoznia:

```text
<p>
  │
  ├── color → red
  └── font-size → 20px
```

A stílusok meghatározásában szerepet játszik többek között:

- CSS szelektorok,
- öröklődés,
- kaszkád,
- specifikusság,
- alapértelmezett böngészőstílusok.

---

# 16. A DOM, CSSOM és Render Tree összehasonlítása

| Fogalom         | Feladata                                              |
| --------------- | ----------------------------------------------------- |
| **DOM**         | A HTML dokumentum objektummodellje                    |
| **CSSOM**       | A CSS objektummodellje                                |
| **Render Tree** | A megjelenítendő elemek és stílusinformációk modellje |
| **Layout**      | Az elemek méretének és pozíciójának kiszámítása       |
| **Paint**       | A vizuális elemek kirajzolása                         |
| **Composite**   | A különböző rétegek összeállítása                     |

---

# 17. Egy teljes példa

HTML:

```html
<body>
    <h1>Könyvesbolt</h1>

    <p>Üdvözöljük!</p>

    <div style="display: none;">Titkos tartalom</div>
</body>
```

CSS:

```css
h1 {
    color: blue;
    font-size: 40px;
}

p {
    color: gray;
}
```

### 1. DOM

```text
body
 ├── h1
 ├── p
 └── div
```

### 2. CSSOM

```text
h1
 ├── color: blue
 └── font-size: 40px

p
 └── color: gray
```

### 3. Render Tree

A `display: none` miatt a `div` nem jelenik meg:

```text
body
 ├── h1
 └── p
```

### 4. Layout

A böngésző kiszámítja:

```text
h1 → pozíció + méret
p  → pozíció + méret
```

### 5. Paint

A böngésző kirajzolja:

```text
┌──────────────────────┐
│    Könyvesbolt       │
│                      │
│    Üdvözöljük!       │
└──────────────────────┘
```

### 6. Composite

A böngésző a különböző grafikai rétegeket összeállítja.

---

# Összefoglalás

A **renderelés** a böngészőnek az a folyamata, amelynek során a HTML, CSS és egyéb információk alapján előállítja a **képernyőn megjelenő weboldalt**.

A **Render Tree** pedig a renderelési folyamat egyik fontos köztes adatstruktúrája.

A legfontosabb folyamat:

```text
HTML
 ↓
DOM
 │
 │       CSS
 │        ↓
 │      CSSOM
 │        │
 └────┬───┘
      ▼
 Render Tree
      ↓
    Layout
      ↓
     Paint
      ↓
   Composite
      ↓
   Képernyő
```

### A legfontosabb mondat:

> **A Render Tree a DOM és a CSSOM alapján kialakított, ténylegesen megjelenítendő elemek és azok megjelenítési információinak modellje; a renderelés pedig az a folyamat, amelynek eredményeként ezekből létrejön a képernyőn látható weboldal.**
