# Hogyan tudunk `DOM elemeket` kiválasztani?

A **DOM elemek kiválasztása** azt jelenti, hogy JavaScript segítségével megkeresünk egy vagy több HTML elemet a dokumentumban, hogy aztán módosítani, törölni, vizsgálni vagy eseménykezelővel ellátni tudjuk őket.

Például:

```html
<h1 id="cim">Könyvesbolt</h1>
```

JavaScriptből kiválaszthatjuk:

```javascript
const cim = document.getElementById('cim');
```

Ezután a `cim` változón keresztül dolgozhatunk az elemmel.

---

# 1. `getElementById()`

Az egyik legegyszerűbb módszer.

HTML:

```html
<p id="szoveg">Üdvözöllek!</p>
```

JavaScript:

```javascript
const elem = document.getElementById('szoveg');
```

Az `id` alapján választja ki az elemet.

### Fontos

Az `id`-nak egy dokumentumon belül egyedinek kell lennie.

```html
<p id="szoveg">Első</p>
<p id="szoveg">Második</p>
```

ilyen HTML nem megfelelő, mert ugyanaz az `id` többször szerepel.

---

# 2. `querySelector()`

A modern JavaScriptben az egyik legfontosabb kiválasztási módszer.

```javascript
const elem = document.querySelector('p');
```

Az első `<p>` elemet adja vissza.

A `querySelector()` **CSS-szelektort** használ.

---

## ID alapján

HTML:

```html
<p id="szoveg">Üdvözöllek!</p>
```

JavaScript:

```javascript
const elem = document.querySelector('#szoveg');
```

A `#` az ID-szelektort jelenti.

---

## Class alapján

HTML:

```html
<p class="kiemelt">Első</p>
<p class="kiemelt">Második</p>
```

JavaScript:

```javascript
const elem = document.querySelector('.kiemelt');
```

Az első `.kiemelt` osztályú elemet kapjuk.

A `.` a CSS-ben az osztály kiválasztására szolgál.

---

## Tag alapján

```javascript
const elem = document.querySelector('p');
```

Az első `<p>` elemet választja ki.

---

# 3. Összetett szelektorok

Mivel a `querySelector()` CSS-szelektort használ, összetett szelektorokat is írhatunk.

Például:

```javascript
const elem = document.querySelector('div p');
```

Az első olyan `<p>` elemet keresi, amely egy `<div>` leszármazottja.

Másik példa:

```javascript
const elem = document.querySelector('div.kiemelt');
```

Ez az első olyan `<div>` elemet keresi, amelynek `kiemelt` osztálya van.

---

# 4. `querySelectorAll()`

Ha nem csak az első, hanem **az összes megfelelő elemet** szeretnénk kiválasztani:

```javascript
const elemek = document.querySelectorAll('p');
```

Például:

```html
<p>Első</p>
<p>Második</p>
<p>Harmadik</p>
```

akkor:

```javascript
const elemek = document.querySelectorAll('p');
```

eredménye egy **NodeList**, amely tartalmazza mindhárom `<p>` elemet.

---

# 5. A `querySelector()` és `querySelectorAll()` különbsége

| Metódus              | Eredmény              |
| -------------------- | --------------------- |
| `querySelector()`    | első megfelelő elem   |
| `querySelectorAll()` | összes megfelelő elem |

Például:

```javascript
const elem = document.querySelector('.termek');
```

→ első `.termek`

```javascript
const elemek = document.querySelectorAll('.termek');
```

→ az összes `.termek`

---

# 6. `getElementsByClassName()`

Egy adott class alapján is kiválaszthatunk elemeket:

```javascript
const elemek = document.getElementsByClassName('termek');
```

HTML:

```html
<div class="termek">Könyv</div>
<div class="termek">Újság</div>
<div class="termek">Füzet</div>
```

Mindhárom elemet megkapjuk.

Az eredmény egy **HTMLCollection**.

---

# 7. `getElementsByTagName()`

HTML tag alapján is kiválaszthatunk elemeket:

```javascript
const elemek = document.getElementsByTagName('p');
```

Ez az összes `<p>` elemet kiválasztja.

Például:

```html
<p>Első</p>
<p>Második</p>
```

eredménye:

```text
p
p
```

---

# 8. `getElementsByName()`

A `name` attribútum alapján is kereshetünk.

Ez elsősorban űrlapoknál lehet hasznos.

HTML:

```html
<input
    type="text"
    name="nev"
/>
<input
    type="email"
    name="email"
/>
```

JavaScript:

```javascript
const elemek = document.getElementsByName('nev');
```

Megkeresi a `name="nev"` attribútummal rendelkező elemeket.

---

# 9. `querySelector()` attribútum alapján

Mivel CSS-szelektort használ, attribútum alapján is kereshetünk.

HTML:

```html
<input type="text" /> <input type="email" />
```

JavaScript:

```javascript
const input = document.querySelector('input[type="email"]');
```

Ez az email típusú inputot választja ki.

Másik példa:

```javascript
const elem = document.querySelector('[data-id="15"]');
```

HTML:

```html
<div data-id="15">Könyv</div>
```

---

# 10. Több feltétel megadása

A CSS-szelektorok segítségével több feltételt is megadhatunk.

Például:

```html
<div class="termek kiemelt">Könyv</div>
```

Kiválasztás:

```javascript
const elem = document.querySelector('.termek.kiemelt');
```

Ez olyan elemet keres, amelynek **mindkét** osztálya megvan.

---

# 11. Leszármazott elem kiválasztása

HTML:

```html
<div class="konyvek">
    <p>JavaScript</p>
    <p>C#</p>
</div>
```

JavaScript:

```javascript
const elem = document.querySelector('.konyvek p');
```

Ez a `.konyvek` elem alatt található első `<p>` elemet választja ki.

---

# 12. Közvetlen gyermek kiválasztása

A `>` CSS-szelektorral közvetlen gyermeket kereshetünk.

```javascript
const elem = document.querySelector('.konyvek > p');
```

Ez csak akkor találja meg a `<p>` elemet, ha az közvetlen gyermeke a `.konyvek` elemnek.

---

# 13. `querySelectorAll()` használata ciklussal

Ha több elemet választunk ki:

```javascript
const elemek = document.querySelectorAll('p');
```

végig is járhatjuk őket:

```javascript
elemek.forEach((elem) => {
    console.log(elem.textContent);
});
```

Például:

```html
<p>JavaScript</p>
<p>C#</p>
<p>Python</p>
```

eredmény:

```text
JavaScript
C#
Python
```

---

# 14. Egy elem kiválasztása egy másik elemen belül

Nem csak a `document` objektumon kereshetünk.

Például:

```javascript
const container = document.querySelector('.container');

const elem = container.querySelector('p');
```

Itt nem az egész dokumentumban keresünk `<p>` elemet, hanem csak a:

```text
.container
```

elemen belül.

Hasonlóan:

```javascript
const elemek = container.querySelectorAll('p');
```

az adott konténer összes `<p>` elemét kiválasztja.

---

# 15. `closest()`

Egy elemhez tartozó legközelebbi megfelelő szülőt kereshetjük meg.

HTML:

```html
<div class="termek">
    <button id="gomb">Vásárlás</button>
</div>
```

JavaScript:

```javascript
const gomb = document.querySelector('#gomb');

const termek = gomb.closest('.termek');
```

A `closest()` felfelé halad a DOM-fában, és megkeresi a legközelebbi `.termek` elemet.

Ez különösen hasznos eseménykezelésnél.

---

# 16. `matches()`

Azt ellenőrizhetjük, hogy egy elem megfelel-e egy CSS-szelektornak.

```javascript
const elem = document.querySelector('p');

if (elem.matches('.kiemelt')) {
    console.log('Az elem kiemelt.');
}
```

Tehát:

```text
matches()
   ↓
"Ez az elem megfelel ennek a CSS-szelektornak?"
```

---

# 17. `children`

Egy elem közvetlen HTML gyermekelemeit is lekérdezhetjük.

HTML:

```html
<div id="lista">
    <p>Első</p>
    <p>Második</p>
    <p>Harmadik</p>
</div>
```

JavaScript:

```javascript
const lista = document.getElementById('lista');

console.log(lista.children);
```

A `children` csak az **elem típusú gyermekeket** adja vissza.

---

# 18. `firstElementChild` és `lastElementChild`

Az első gyermek:

```javascript
const elso = lista.firstElementChild;
```

Az utolsó:

```javascript
const utolso = lista.lastElementChild;
```

Például:

```text
<div>
 ├── p → Első
 ├── p → Második
 └── p → Harmadik
```

akkor:

```javascript
lista.firstElementChild;
```

→ Első

```javascript
lista.lastElementChild;
```

→ Harmadik

---

# 19. `parentElement`

Egy elem szülőelemét is lekérdezhetjük.

HTML:

```html
<div class="container">
    <p id="szoveg">Hello!</p>
</div>
```

JavaScript:

```javascript
const p = document.getElementById('szoveg');

const szulo = p.parentElement;
```

A `szulo` a:

```html
<div class="container"></div>
```

elem lesz.

---

# 20. Melyik módszert érdemes használni?

A modern JavaScriptben a legfontosabbak:

### Egy elem kiválasztása

```javascript
document.querySelector();
```

### Több elem kiválasztása

```javascript
document.querySelectorAll();
```

Ezek nagyon rugalmasak, mert CSS-szelektorokat használhatunk.

Például:

```javascript
document.querySelector('#cim');

document.querySelector('.termek');

document.querySelector('div');

document.querySelector('div p');

document.querySelector('input[type="email"]');
```

és:

```javascript
document.querySelectorAll('.termek');

document.querySelectorAll('p');

document.querySelectorAll('div p');
```

---

# 21. A legfontosabb kiválasztási módszerek

| Metódus                    | Mire használható?                    | Eredmény              |
| -------------------------- | ------------------------------------ | --------------------- |
| `getElementById()`         | ID alapján                           | egy elem              |
| `querySelector()`          | CSS-szelektor alapján                | első megfelelő elem   |
| `querySelectorAll()`       | CSS-szelektor alapján                | összes megfelelő elem |
| `getElementsByClassName()` | class alapján                        | HTMLCollection        |
| `getElementsByTagName()`   | tag alapján                          | HTMLCollection        |
| `getElementsByName()`      | `name` alapján                       | NodeList              |
| `closest()`                | legközelebbi megfelelő őselem        | egy elem              |
| `matches()`                | szelektor illeszkedésének vizsgálata | `true`/`false`        |

---

# 22. Gyakorlati példa

Legyen egy egyszerű könyvesbolt:

```html
<div id="konyvek">
    <div class="konyv">
        <h2>JavaScript</h2>
        <button>Megveszem</button>
    </div>

    <div class="konyv">
        <h2>C#</h2>
        <button>Megveszem</button>
    </div>
</div>
```

Az összes könyv:

```javascript
const konyvek = document.querySelectorAll('.konyv');
```

Az első könyv:

```javascript
const konyv = document.querySelector('.konyv');
```

Az összes gomb:

```javascript
const gombok = document.querySelectorAll('.konyv button');
```

A könyvek címei:

```javascript
const cimek = document.querySelectorAll('.konyv h2');
```

A `#konyvek` konténer:

```javascript
const lista = document.querySelector('#konyvek');
```

---

# Összefoglalás

A DOM elemek kiválasztásának két legfontosabb modern módszere:

```javascript
document.querySelector();
```

és:

```javascript
document.querySelectorAll();
```

A `querySelector()` **az első megfelelő elemet**, a `querySelectorAll()` pedig **az összes megfelelő elemet** adja vissza.

Mivel CSS-szelektorokat használnak, nagyon rugalmasak:

```javascript
document.querySelector('#cim');
document.querySelector('.konyv');
document.querySelector('p');
document.querySelector('div p');
document.querySelector('input[type="email"]');
```

A teljes gondolatmenet:

```text
HTML
 ↓
DOM
 ↓
JavaScript
 ↓
DOM elem kiválasztása
 ↓
elem módosítása / törlése / eseménykezelése
```

**A legfontosabb megjegyezni:** ha modern JavaScriptben DOM-elemek kiválasztásával találkozol, elsőként általában a **`querySelector()`** és **`querySelectorAll()`** metódusokra gondolj.
