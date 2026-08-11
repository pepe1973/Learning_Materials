# Mit értünk `reflow` és `repaint` alatt?

A **reflow** és a **repaint** a böngésző renderelési folyamatához kapcsolódó fogalmak. Akkor találkozunk velük, amikor a weboldal tartalma vagy stílusa megváltozik, és a böngészőnek ennek megfelelően újra kell számolnia vagy újra kell rajzolnia valamit.

Egyszerűen:

> **Reflow = újra kell számolni az elemek elrendezését.**

> **Repaint = újra kell rajzolni az elemek megjelenését.**

---

# 1. Hol helyezkedik el a folyamatban?

Az előző témában megismert folyamat:

```text
HTML
 ↓
DOM
 ↓
CSS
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
 ↓
Képernyő
```

A **reflow** elsősorban a **Layout újraszámításához**, a **repaint** pedig a **Paint újbóli végrehajtásához** kapcsolódik.

---

# 2. Mi a reflow?

A **reflow** azt jelenti, hogy a böngészőnek újra kell számolnia az elemek **méretét és elhelyezkedését**.

A mai böngészők belső implementációja ennél összetettebb, ezért a modern dokumentációkban gyakran inkább a **layout újraszámításáról** beszélnek.

Például:

```javascript
element.style.width = '500px';
```

Ha egy elem szélessége megváltozik, az hatással lehet:

- az elem méretére,
- a mellette lévő elemekre,
- a szülőelem méretére,
- az alatta lévő elemek pozíciójára.

Ezért a böngészőnek újra kell számolnia az elrendezést.

```text
width változik
     ↓
Layout újraszámítása
     ↓
Paint
     ↓
Composite
```

---

# 3. Egyszerű reflow példa

HTML:

```html
<div id="doboz">Hello!</div>
```

CSS:

```css
#doboz {
    width: 200px;
    height: 100px;
}
```

JavaScript:

```javascript
const doboz = document.querySelector('#doboz');

doboz.style.width = '500px';
```

A böngészőnek meg kell állapítania:

```text
Régi méret:
200 × 100

       ↓

Új méret:
500 × 100
```

Ez az elrendezés újraszámítását igényelheti.

---

# 4. Milyen változások okozhatnak reflow-t?

Tipikusan olyan változtatások, amelyek az elem **geometriáját vagy a dokumentum elrendezését** érintik.

Például:

```javascript
element.style.width = '500px';
element.style.height = '300px';
element.style.margin = '20px';
element.style.padding = '30px';
element.style.fontSize = '24px';
```

Vagy:

```javascript
element.style.display = 'none';
```

illetve:

```javascript
element.style.display = 'block';
```

A DOM szerkezetének módosítása is okozhat layout újraszámítást:

```javascript
const p = document.createElement('p');

p.textContent = 'Új bekezdés';

document.body.appendChild(p);
```

---

# 5. Mi a repaint?

A **repaint** azt jelenti, hogy a böngészőnek egy elem megjelenését **újra kell rajzolnia**, miközben az elrendezés nem feltétlenül változik.

Például:

```javascript
element.style.color = 'red';
```

Az elem helye és mérete változatlan maradhat:

```text
┌─────────────────┐
│     Hello!      │
└─────────────────┘
       ↓
   szín változik
       ↓
    újrarajzolás
```

Nem kell feltétlenül újra kiszámítani az egész layoutot, de a megváltozott részt újra kell festeni.

---

# 6. Egyszerű repaint példa

HTML:

```html
<h1 id="cim">Könyvesbolt</h1>
```

JavaScript:

```javascript
const cim = document.querySelector('#cim');

cim.style.color = 'red';
```

A:

```text
Könyvesbolt
```

felirat helye és mérete nem feltétlenül változik.

Csak a színe változik:

```text
kék
 ↓
piros
```

Ez repaintet igényelhet.

---

# 7. Mi okozhat repaintet?

Tipikusan olyan CSS-tulajdonságok változtatása, amelyek a **vizuális megjelenést**, de nem feltétlenül a layoutot változtatják.

Például:

```javascript
element.style.color = 'red';
element.style.backgroundColor = 'yellow';
element.style.borderColor = 'black';
```

Bizonyos esetekben:

```javascript
element.style.boxShadow = '0 0 10px gray';
```

is újrafestést igényelhet.

---

# 8. Reflow és repaint kapcsolata

Fontos:

> **Egy reflow általában repainthez is vezet.**

Ha megváltoztatjuk egy elem méretét:

```javascript
element.style.width = '500px';
```

akkor a böngészőnek:

1. újra kell számolnia az elrendezést,
2. majd az érintett területeket újra kell festenie.

Leegyszerűsítve:

```text
Reflow
  ↓
Repaint
  ↓
Composite
```

Viszont egy repainthez **nem feltétlenül szükséges reflow**.

Például:

```javascript
element.style.color = 'red';
```

esetén elegendő lehet:

```text
Repaint
```

---

# 9. A két fogalom összehasonlítása

|                         | Reflow               | Repaint           |
| ----------------------- | -------------------- | ----------------- |
| Mit jelent?             | Layout újraszámítása | Újrarajzolás      |
| Méret változhat?        | Igen                 | Nem feltétlenül   |
| Pozíció változhat?      | Igen                 | Nem               |
| Szín változhat?         | Nem szükséges        | Igen              |
| Általában költségesebb? | Igen                 | Általában kevésbé |
| Követheti repaint?      | Igen                 | Nem feltétlenül   |

---

# 10. Egy szemléletes példa

Képzeljünk el egy weboldalt:

```text
┌───────────────────────────────┐
│          WEBOLDAL             │
│                               │
│  ┌─────────────────────────┐  │
│  │       KÖNYVESBOLT        │  │
│  └─────────────────────────┘  │
│                               │
│  Ez egy bekezdés.             │
│                               │
└───────────────────────────────┘
```

Ha ezt módosítjuk:

```javascript
h1.style.color = 'red';
```

akkor:

```text
elrendezés: változatlan
szín:       változik
```

→ **repaint**

Ha ezt módosítjuk:

```javascript
h1.style.width = '600px';
```

akkor:

```text
méret:      változik
elrendezés: változhat
megjelenés: változik
```

→ **layout újraszámítás + repaint**

---

# 11. Miért probléma a túl sok reflow?

A reflow viszonylag költséges művelet lehet, különösen nagy DOM esetén.

Tegyük fel, hogy egy oldalon több ezer elem található:

```text
DOM
 │
 ├── elem
 ├── elem
 ├── elem
 ├── ...
 └── több ezer elem
```

Ha egy elem méretének módosítása sok más elem pozíciójára hatással van, a böngészőnek sok mindent újra kell számolnia.

Ezért a sok layout-változtatás ronthatja a teljesítményt.

---

# 12. Rosszabb megoldás

Például:

```javascript
for (let i = 0; i < 1000; i++) {
    const elem = document.createElement('div');

    elem.textContent = i;

    document.body.appendChild(elem);
}
```

Ez sok különálló DOM-módosítást eredményezhet.

---

# 13. Jobb megoldás: `DocumentFragment`

Gyakran célszerű először egy `DocumentFragment`-be felépíteni a tartalmat:

```javascript
const fragment = document.createDocumentFragment();

for (let i = 0; i < 1000; i++) {
    const elem = document.createElement('div');

    elem.textContent = i;

    fragment.appendChild(elem);
}

document.body.appendChild(fragment);
```

Így kevesebb közvetlen DOM-módosítással dolgozhatunk.

---

# 14. Egy másik fontos probléma: Layout Thrashing

Különösen problémás lehet, ha folyamatosan váltogatjuk a DOM módosítását és a layout információinak lekérdezését.

Például:

```javascript
element.style.width = '500px';

console.log(element.offsetWidth);

element.style.width = '600px';

console.log(element.offsetWidth);
```

Az olyan értékek lekérdezése, mint például:

```javascript
element.offsetWidth;
element.offsetHeight;
element.offsetTop;
element.offsetLeft;
```

bizonyos helyzetekben arra kényszerítheti a böngészőt, hogy az aktuális layoutot előbb kiszámítsa.

Ha ezt módosításokkal felváltva, ciklusban tesszük, **layout thrashing** alakulhat ki.

---

# 15. Hogyan lehet elkerülni?

Érdemes lehet csoportosítani a DOM-módosításokat.

Kevésbé szerencsés:

```javascript
element.style.width = '500px';
console.log(element.offsetWidth);

element.style.height = '300px';
console.log(element.offsetHeight);
```

Jobb lehet először elvégezni a módosításokat:

```javascript
element.style.width = '500px';
element.style.height = '300px';
```

majd utána lekérdezni a szükséges értékeket:

```javascript
console.log(element.offsetWidth);
console.log(element.offsetHeight);
```

---

# 16. `transform` és `opacity`

Animációknál gyakran előnyös olyan CSS-tulajdonságokat használni, amelyek bizonyos esetekben hatékonyabban kezelhetők, például:

```css
transform
opacity
```

Például:

```css
.box {
    transform: translateX(100px);
}
```

vagy:

```css
.box {
    opacity: 0.5;
}
```

Ezek megfelelő körülmények között lehetővé tehetik, hogy a böngésző a változást főként a **compositing** fázisában kezelje.

Ezért animációknál gyakran előnyösebbek lehetnek, mint például a folyamatos:

```css
left
top
width
height
```

változtatása.

---

# 17. Reflow → Repaint → Composite

A teljes folyamatot egy egyszerű példával:

```javascript
element.style.width = '500px';
```

így képzelhetjük el:

```text
CSS változik
   ↓
Layout újraszámítása
   ↓
Reflow
   ↓
Paint
   ↓
Repaint
   ↓
Composite
   ↓
Képernyő
```

Míg:

```javascript
element.style.color = 'red';
```

esetén bizonyos esetekben:

```text
CSS változik
   ↓
Repaint
   ↓
Composite
   ↓
Képernyő
```

---

# 18. Fontos megjegyzés a modern böngészőkről

A **reflow** és **repaint** nagyon hasznos fogalmak a böngésző működésének megértéséhez, de a modern böngészők belső renderelő motorjai ennél összetettebbek.

Ezért nem minden CSS-változásnál lehet egyszerűen azt mondani, hogy:

```text
reflow → repaint → composite
```

A tényleges folyamat függ többek között:

- a CSS-tulajdonságtól,
- az elemektől,
- a böngésző renderelő motorjától,
- a rétegektől,
- az animációtól,
- a hardveres gyorsítástól.

A fogalmakat ezért elsősorban a **teljesítmény és a renderelési folyamat megértésére** használjuk.

---

# 19. Kapcsolat a korábbi fogalmakkal

Az eddig tanult témákat most már össze tudjuk kapcsolni:

```text
HTML
 ↓
DOM
        +
CSS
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
        ↓
     Képernyő
```

Ha a weboldal futása közben módosítunk valamit:

```text
DOM/CSS változás
       ↓
   szükséges számítások
       ↓
 ┌─────┴─────┐
 │           │
 ▼           ▼
Reflow     Repaint
 │           │
 └─────┬─────┘
       ▼
   Composite
       ↓
    Képernyő
```

---

# Összefoglalás

### Reflow

> **A weboldal elrendezésének (layoutjának) újraszámítása.**

Olyankor lehet rá szükség, amikor például egy elem:

- mérete,
- pozíciója,
- margója,
- paddingje,
- betűmérete,
- megjelenítési módja

megváltozik.

### Repaint

> **A weboldal vizuális megjelenésének újrarajzolása.**

Például:

```javascript
element.style.color = 'red';
```

esetén az elem színe megváltozik, ezért újra kell festeni.

### A legfontosabb különbség:

```text
REFlOW
   ↓
"Hol legyen és mekkora legyen?"

REPAINT
   ↓
"Mit és hogyan rajzoljunk ki?"
```

És még egy fontos szabály:

> **A reflow általában repaintet is maga után vonhat, de repainthez nem feltétlenül szükséges reflow.**
