# Mit értünk `deklaratív programozás` alatt?

A **deklaratív programozás** olyan programozási megközelítés, amelyben elsősorban azt írjuk le, hogy **mit szeretnénk elérni**, nem pedig azt, hogy **pontosan milyen lépéseken keresztül** kell elérni.

Ezzel szemben az **imperatív programozás** azt mondja meg, hogy **hogyan hajtsa végre** a program a feladatot.

---

## Egyszerű példa

Tegyük fel, hogy egy listából csak a 10 000 Ft-nál olcsóbb termékeket szeretnénk megkapni.

### Imperatív megközelítés

Megmondjuk a programnak a végrehajtás lépéseit:

```javascript
const result = [];

for (let i = 0; i < products.length; i++) {
    if (products[i].price < 10000) {
        result.push(products[i]);
    }
}
```

Itt részletesen meghatározzuk:

1. hozz létre egy tömböt,
2. járd végig a termékeket,
3. vizsgáld meg az árat,
4. ha megfelelő, tedd bele az eredménybe.

---

### Deklaratív megközelítés

Azt mondjuk meg, hogy **milyen eredményt szeretnénk**:

```javascript
const result = products.filter((product) => product.price < 10000);
```

Itt nem foglalkozunk azzal, hogy a `filter()` **hogyan** járja végig a tömböt.

Azt mondjuk:

> „Add vissza azokat a termékeket, amelyek megfelelnek ennek a feltételnek.”

---

# Deklaratív programozás Reactben

A React egyik fontos alapelve a deklaratív UI.

Imperatív gondolkodással azt mondanánk:

```text
1. keresd meg a gombot
2. keresd meg a számlálót
3. változtasd meg a szöveget
4. frissítsd a DOM-ot
```

Reactben inkább azt írjuk le:

```jsx
function Counter({ count }) {
    return <h1>{count}</h1>;
}
```

Vagyis:

> **Ha `count` értéke ez, akkor a felület ezen része így nézzen ki.**

A React gondoskodik arról, hogy a szükséges DOM-módosítások megtörténjenek.

```text
State
  ↓
UI leírása
  ↓
React
  ↓
DOM frissítése
```

---

# Deklaratív vs. imperatív

| Imperatív                     | Deklaratív                  |
| ----------------------------- | --------------------------- |
| Hogyan csináljuk?             | Mit szeretnénk?             |
| Lépéseket írunk le            | Eredményt írunk le          |
| Folyamatközpontú              | Eredményközpontú            |
| Több vezérlési részlet        | Kevesebb vezérlési részlet  |
| Közvetlen DOM-kezelés gyakori | UI állapotból származtatott |
| `appendChild()`               | JSX/template                |
| DOM utasítások                | UI deklaráció               |

---

## HTML is részben deklaratív

A HTML-ben például:

```html
<button>Mentés</button>
```

azt deklaráljuk, hogy **legyen egy Mentés feliratú gomb**.

Nem azt írjuk le, hogy a böngésző:

1. foglaljon memóriát,
2. hozzon létre egy objektumot,
3. helyezze el a DOM-ban,
4. számítsa ki a megjelenítését,
5. rajzolja ki a képernyőre.

Ezeket a böngésző végzi el.

---

## Fontos: a deklaratív nem azt jelenti, hogy nincs benne imperatív kód

A React alkalmazásban is írhatunk imperatív JavaScriptet:

```javascript
document.querySelector('#title');
```

vagy:

```javascript
element.focus();
```

A lényeg az, hogy **az alkalmazás fő UI-logikáját deklaratív módon írjuk le**.

### Röviden

> **A deklaratív programozás során azt írjuk le, hogy milyen eredményt vagy állapotot szeretnénk, és a rendszerre bízzuk, hogy ezt milyen lépésekkel valósítja meg.**

Ezért különösen fontos fogalom a **React, Vue és más modern frontend technológiák** megértéséhez.
