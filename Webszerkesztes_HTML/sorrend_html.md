Természetesen. A HTML-t érdemes **az alapvető szintaxistól a szemantikus HTML-en, űrlapokon és multimédián át az akadálymentességig és a modern webes alkalmazásokig** felépítve tanulni.

## HTML ajánlott tanulási sorrend

### 1. Mi a HTML?

* Mi a HTML?
* A HTML története
* HTML és HTML5
* HTML és CSS kapcsolata
* HTML és JavaScript kapcsolata
* HTML szerepe a frontendben
* HTML nem programozási nyelv, hanem jelölőnyelv

---

### 2. HTML dokumentum alapstruktúrája

Meg kell érteni egy HTML dokumentum alapvető felépítését:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Oldal</title>
</head>
<body>
    Tartalom
</body>
</html>
```

Tanuld meg:

* `<!DOCTYPE html>`
* `<html>`
* `<head>`
* `<body>`
* `<title>`
* metaadatok alapjai

---

### 3. HTML elemek és tagek

* HTML element
* opening tag
* closing tag
* tartalom
* önzáró/void elemek
* beágyazás
* szülő- és gyermekelemek

Például:

```html
<p>Ez egy bekezdés.</p>
```

---

### 4. Attribútumok

* attribútum fogalma
* attribútum értéke
* globális attribútumok
* `id`
* `class`
* `title`
* `lang`
* `data-*`

Például:

```html
<p id="intro" class="szoveg">
    Hello!
</p>
```

---

### 5. Szöveges elemek

* `<h1>` – `<h6>`
* `<p>`
* `<br>`
* `<hr>`
* `<strong>`
* `<em>`
* `<b>`
* `<i>`
* `<mark>`
* `<small>`
* `<del>`
* `<ins>`
* `<sub>`
* `<sup>`

Itt érdemes megtanulni a **szemantikus és pusztán vizuális formázás közötti különbséget**.

---

### 6. Linkek

* `<a>`
* `href`
* abszolút URL
* relatív URL
* belső link
* külső link
* oldalrészekre ugrás
* `target`
* `rel`
* email link
* telefonos link

Például:

```html
<a href="/kapcsolat.html">Kapcsolat</a>
```

---

### 7. Képek

* `<img>`
* `src`
* `alt`
* `width`
* `height`
* képek relatív és abszolút elérési útjai
* képfájlok formátumai
* reszponzív képek alapjai

Különösen fontos:

```html
<img src="book.jpg" alt="Egy könyv">
```

Az `alt` nem pusztán „opcionális leírás”, hanem az akadálymentesség fontos része.

---

### 8. Listák

* `<ul>`
* `<ol>`
* `<li>`
* `<dl>`
* `<dt>`
* `<dd>`
* egymásba ágyazott listák

---

### 9. Táblázatok

* `<table>`
* `<tr>`
* `<th>`
* `<td>`
* `<thead>`
* `<tbody>`
* `<tfoot>`
* `colspan`
* `rowspan`
* táblázatok szemantikus használata
* táblázatok és CSS kapcsolata

---

### 10. Konténerek

* `<div>`
* `<span>`
* blokk és inline jelleg alapjai
* mikor használjuk őket?
* miért nem célszerű mindent `<div>` elemekkel felépíteni?

---

### 11. Szemantikus HTML

Ez az egyik legfontosabb HTML-téma.

* `<header>`
* `<nav>`
* `<main>`
* `<section>`
* `<article>`
* `<aside>`
* `<footer>`

Például:

```text
<header>
    <nav>
</header>

<main>
    <section>
        <article>
        </article>
    </section>

    <aside>
    </aside>
</main>

<footer>
</footer>
```

Meg kell tanulni, **mikor melyik elemnek van szemantikai jelentése**.

---

### 12. Űrlapok

* `<form>`
* `<input>`
* `<label>`
* `<button>`
* `<textarea>`
* `<select>`
* `<option>`
* `<fieldset>`
* `<legend>`

---

### 13. Input típusok

* `text`
* `password`
* `email`
* `number`
* `tel`
* `url`
* `date`
* `time`
* `datetime-local`
* `month`
* `week`
* `color`
* `file`
* `checkbox`
* `radio`
* `range`
* `search`
* `hidden`
* `submit`
* `reset`
* `button`

---

### 14. Űrlap attribútumok és validáció

* `name`
* `value`
* `placeholder`
* `required`
* `disabled`
* `readonly`
* `checked`
* `selected`
* `min`
* `max`
* `step`
* `minlength`
* `maxlength`
* `pattern`
* `autocomplete`

---

### 15. Form és HTTP kapcsolata

Fontos megérteni:

```text
HTML form
    ↓
submit
    ↓
HTTP request
    ↓
Backend
```

Tanuld meg:

* `action`
* `method`
* GET
* POST
* form adatok
* `name` attribútum szerepe
* URL-ben továbbított adatok

---

### 16. Hang és videó

* `<audio>`
* `<video>`
* `<source>`
* `controls`
* `autoplay`
* `muted`
* `loop`
* `poster`

---

### 17. Beágyazott tartalmak

* `<iframe>`
* külső weboldalak beágyazása
* YouTube-videó
* PDF beágyazása
* `sandbox`
* biztonsági szempontok

---

### 18. Metaadatok és `<head>`

* `<meta>`
* karakterkódolás
* viewport
* description
* robots
* favicon
* `<link>`
* stylesheet
* canonical URL alapjai

Például:

```html
<meta charset="UTF-8">
<meta name="viewport"
      content="width=device-width, initial-scale=1.0">
```

---

### 19. HTML és CSS kapcsolata

* inline CSS
* `<style>`
* külső CSS
* `<link>`
* `class`
* `id`
* CSS selectorok alapjai
* HTML struktúra és CSS megjelenítés kapcsolata

Itt már érdemes áttérni a CSS részletes tanulására.

---

### 20. HTML és JavaScript kapcsolata

* `<script>`
* külső JavaScript
* `defer`
* `async`
* DOM
* események
* JavaScript és HTML elemek kapcsolata

Például:

```html
<script src="app.js" defer></script>
```

---

### 21. DOM és HTML kapcsolata

* HTML forráskód
* DOM
* DOM tree
* elem kiválasztása
* elem módosítása
* elem létrehozása
* elem törlése

Fontos megérteni:

> A böngésző a HTML dokumentumból DOM-fát épít.

---

### 22. Szemantikus és akadálymentes HTML

* accessibility (a11y)
* `alt`
* megfelelő heading-hierarchia
* `<label>`
* billentyűzetes navigáció
* fókusz
* szemantikus elemek
* ARIA alapjai
* `aria-label`
* `aria-labelledby`
* `aria-describedby`
* `role`

Fontos alapelv:

> Először mindig a megfelelő natív HTML-elemet válaszd, és csak szükség esetén használj ARIA-t.

---

### 23. Reszponzív HTML

* viewport
* reszponzív képek
* `<picture>`
* `srcset`
* `sizes`
* mobil eszközök
* HTML és CSS együttműködése

Például:

```html
<picture>
    <source media="(max-width: 600px)"
            srcset="small.jpg">

    <img src="large.jpg" alt="Tájkép">
</picture>
```

---

### 24. Modern HTML elemek

Érdemes megismerni:

* `<details>`
* `<summary>`
* `<dialog>`
* `<template>`
* `<slot>`
* `<progress>`
* `<meter>`
* `<time>`
* `<data>`
* `<figure>`
* `<figcaption>`

---

### 25. Tárolás és böngésző API-k

Ez már részben JavaScript-téma, de HTML-alkalmazásoknál fontos:

* `localStorage`
* `sessionStorage`
* cookie alapok
* Web Storage
* HTML és Web API-k kapcsolata

---

### 26. HTML biztonsági alapok

* XSS alapjai
* veszélyes `innerHTML` használat
* iframe biztonság
* `sandbox`
* külső erőforrások
* `rel="noopener"`
* formok biztonsága

---

### 27. SEO alapok

* megfelelő `<title>`
* `meta description`
* heading-hierarchia
* szemantikus HTML
* linkek
* képek `alt` attribútuma
* canonical URL
* strukturált adatok alapjai

---

### 28. HTML validálás és hibakeresés

* böngésző Developer Tools
* Elements panel
* HTML hibák felismerése
* HTML Validator
* hibás nesting
* hiányzó attribútumok
* accessibility ellenőrzés

---

### 29. HTML és frontend frameworkök

Ha a HTML már biztos:

```text
HTML
 │
 ├── CSS
 │
 └── JavaScript
       │
       ├── React
       ├── Vue
       └── Angular
```

A React, Vue és Angular használatakor is folyamatosan HTML-szerű template-ekkel fogsz dolgozni.

---

# Rövidített tanulási útvonal

```text
1.  HTML alapfogalmak
        ↓
2.  Dokumentumstruktúra
        ↓
3.  Elemek és tagek
        ↓
4.  Attribútumok
        ↓
5.  Szöveges elemek
        ↓
6.  Linkek
        ↓
7.  Képek
        ↓
8.  Listák
        ↓
9.  Táblázatok
        ↓
10. div / span
        ↓
11. Szemantikus HTML
        ↓
12. Űrlapok
        ↓
13. Input típusok
        ↓
14. Form validáció
        ↓
15. Form + HTTP
        ↓
16. Audio / Video
        ↓
17. iframe
        ↓
18. head + metaadatok
        ↓
19. HTML + CSS
        ↓
20. HTML + JavaScript
        ↓
21. DOM
        ↓
22. Accessibility
        ↓
23. Reszponzív HTML
        ↓
24. Modern HTML elemek
        ↓
25. Web Storage + Web API-k
        ↓
26. Biztonsági alapok
        ↓
27. SEO
        ↓
28. Validálás + hibakeresés
        ↓
29. React / Vue / Angular
```

### Ha frontend fejlesztés a cél

A **legfontosabb útvonalat** én így rövidíteném:

**HTML alapok → dokumentumstruktúra → elemek/attribútumok → szövegek → linkek → képek → listák → táblázatok → szemantikus HTML → űrlapok → form validáció → HTML + CSS → HTML + JavaScript → DOM → események → accessibility → reszponzív HTML → React/Vue/Angular.**

Ezzel a sorrenddel a HTML nem önálló, elszigetelt tudás lesz, hanem szépen felépül a korábban tárgyalt **DOM → CSSOM → render tree → JavaScript → frontend framework** rendszerbe.
