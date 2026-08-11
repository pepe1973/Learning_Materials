# Mit értünk `Hydration` alatt?

A **hydration** (hidratáció) egy modern frontend technika, amely főleg **SSR (Server Side Rendering)** alkalmazásoknál jelenik meg.

Lényege:

> **A szerver által előre elkészített HTML-t a böngészőben futó JavaScript „életre kelti”, vagyis hozzákapcsolja az eseménykezelőket, az állapotkezelést és a kliensoldali működést.**

Másképpen fogalmazva:

**A szerver elkészíti a megjelenést, a kliens pedig interaktívvá teszi.**

---

# 1. Miért van szükség hydrationre?

Nézzünk egy egyszerű gombot.

A szerver SSR segítségével elküldi:

```html
<button>+1</button>
```

A böngésző ezt meg tudja jeleníteni:

```text
┌──────────┐
│    +1    │
└──────────┘
```

Viszont a gomb önmagában még nem tudja, hogy kattintáskor mit kell csinálnia.

A JavaScriptnek hozzá kell kapcsolnia a működést:

```javascript
button.addEventListener('click', () => {
    // állapot módosítása
});
```

A **hydration** során a frontend framework összekapcsolja a már meglevő HTML-t a JavaScript alkalmazás működésével.

---

# 2. SSR hydration nélkül

Egyszerűsítve:

```text
Szerver
   │
   │ HTML
   ▼
Böngésző
   │
   ▼
Megjelenik az oldal
```

A HTML látható, de az interaktivitás még nincs teljesen bekapcsolva.

Például:

```text
┌──────────────────────┐
│ Könyv                │
│                      │
│ 12 990 Ft            │
│                      │
│ [ Kosárba ]          │
└──────────────────────┘
```

A gomb látható, de a JavaScript eseménykezelői még nem feltétlenül aktívak.

---

# 3. SSR + hydration

A folyamat:

```text
             Szerver
                │
                │ SSR
                ▼
              HTML
                │
                ▼
             Böngésző
                │
                ├── megjeleníti
                │
                ▼
          JavaScript betöltése
                │
                ▼
            Hydration
                │
                ▼
        Interaktív alkalmazás
```

Tehát:

```text
SSR
 ↓
HTML
 ↓
Hydration
 ↓
Interaktív UI
```

---

# 4. Mit jelent az, hogy „életre kelti”?

Tegyük fel, hogy a szerver ezt küldi:

```html
<button id="counter">0</button>
```

A felhasználó látja:

```text
┌─────┐
│  0  │
└─────┘
```

A hydration során a JavaScript felismeri:

```text
Ez a Counter komponenshez tartozó HTML.
```

Majd hozzákapcsolja a működést:

```text
Kattintás
   ↓
eseménykezelő
   ↓
state módosítása
   ↓
UI frissítése
```

Ezután:

```text
0 → 1 → 2 → 3 → ...
```

már működik a böngészőben.

---

# 5. A hydration legfontosabb feladatai

A hydration során a frontend framework többek között:

- felismeri a szerver által létrehozott HTML-t,
- összekapcsolja azt a komponensekkel,
- létrehozza a szükséges kliensoldali állapotot,
- hozzákapcsolja az eseménykezelőket,
- aktiválja az interaktív részeket.

Például:

```text
HTML
 │
 ├── <button>
 ├── <input>
 └── <form>
        │
        ▼
    Hydration
        │
        ▼
JavaScript működés
```

---

# 6. Hydration React esetén

Reactnél SSR esetén például használható:

```javascript
hydrateRoot(document.getElementById('root'), <App />);
```

A lényeges különbség:

```javascript
createRoot(...)
```

és:

```javascript
hydrateRoot(...)
```

### `createRoot()`

A React új kliensoldali UI-t épít fel:

```text
Üres DOM
   ↓
React
   ↓
UI
```

### `hydrateRoot()`

A React egy **már meglévő, szerver által generált HTML-t** vesz alapul:

```text
SSR HTML
   ↓
React
   ↓
Hydration
   ↓
Interaktív UI
```

Ezért SSR esetén a `hydrateRoot()` használata lényeges lehet.

---

# 7. Mi történik hydration előtt és után?

Tegyük fel, hogy van egy számláló:

```text
┌─────────────────┐
│    Számláló      │
│                  │
│       10         │
│                  │
│      [+1]        │
└─────────────────┘
```

### 1. SSR

A szerver elkészíti:

```html
<h1>Számláló</h1>
<p>10</p>
<button>+1</button>
```

### 2. Böngésző

A felhasználó már látja:

```text
Számláló
10
[+1]
```

### 3. JavaScript betöltődik

```text
app.js
```

### 4. Hydration

A React összekapcsolja a HTML-t a `Counter` komponenssel.

### 5. Interaktivitás

A felhasználó kattint:

```text
[+1]
```

és:

```text
10 → 11
```

---

# 8. Hydration mismatch

Nagyon fontos fogalom a **hydration mismatch**.

Ez akkor fordul elő, amikor a szerver által létrehozott HTML **nem egyezik azzal, amit a kliensoldali JavaScript vár**.

Például a szerver ezt generálja:

```text
Aktuális idő: 10:30
```

de a kliens már ezt várja:

```text
Aktuális idő: 10:31
```

A framework hibát vagy figyelmeztetést jelezhet.

```text
Server HTML
    │
    │ "10:30"
    ▼
Hydration
    ▲
    │
    │ "10:31"
    │
Client
```

Ezért SSR + hydration esetén fontos, hogy a szerver és a kliens kezdeti állapota megfelelően összehangolt legyen.

---

# 9. Hydration és teljesítmény

A hydrationnek előnye és hátránya is van.

### Előny

A felhasználó hamar megkaphatja a szerver által renderelt HTML-t:

```text
Request
  ↓
SSR
  ↓
HTML
  ↓
Megjelenítés
```

Ez javíthatja az első tartalom megjelenését.

### Hátrány

A JavaScriptet még le kell tölteni és futtatni:

```text
HTML
 ↓
JS letöltés
 ↓
JS feldolgozás
 ↓
Hydration
 ↓
Interaktivitás
```

Nagy alkalmazásoknál a hydration jelentős kliensoldali munkát jelenthet.

---

# 10. Hydration és SSR kapcsolata

A két fogalom nem ugyanaz.

### SSR

A szerver elkészíti a HTML-t:

```text
Server
   ↓
HTML
```

### Hydration

A kliens a HTML-t interaktív alkalmazássá alakítja:

```text
HTML
   ↓
JavaScript
   ↓
Hydration
   ↓
Interaktív UI
```

Tehát:

> **SSR előállítja a HTML-t, a hydration pedig kliensoldalon hozzákapcsolja a JavaScript-alapú működést.**

---

# 11. Hydration és CSR kapcsolata

CSR esetén nincs feltétlenül szükség hydrationre.

CSR:

```text
Üres HTML
   ↓
JavaScript
   ↓
React
   ↓
DOM
   ↓
UI
```

SSR + hydration:

```text
Szerver
   ↓
HTML
   ↓
Böngésző
   ↓
Hydration
   ↓
Interaktív UI
```

Ez az egyik legfontosabb különbség.

---

# 12. Hydration modern frontendben

Modern frameworkökben például:

- React
- Next.js
- Vue
- Nuxt
- Angular

különböző formában találkozhatunk hydrationnel.

Egy tipikus modern alkalmazás:

```text
             Szerver
                │
                ▼
               SSR
                │
                ▼
             HTML
                │
                ▼
            Böngésző
                │
                ▼
          JavaScript
                │
                ▼
           Hydration
                │
                ▼
         Interaktív UI
```

---

# 13. Hydration és részleges hydration

Nem feltétlenül szükséges, hogy az egész oldal egyszerre legyen hidratálva.

Például:

```text
┌─────────────────────────────┐
│ Header                      │
│                             │
│ Cikk szövege                │
│                             │
│ [Interaktív értékelés]      │ ← hydration
│                             │
│ Lábléc                      │
└─────────────────────────────┘
```

Az oldal nagy része lehet egyszerű HTML, miközben csak az interaktív részek kapnak JavaScriptet.

Ez csökkentheti a kliensoldali terhelést.

---

# 14. Hydration és az eddig tanult renderelési módszerek

Az eddig megismert fogalmak így kapcsolódnak egymáshoz:

```text
                    Rendering
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
         CSR          SSR          SSG
                       │
                       ▼
                    HTML
                       │
                       ▼
                  Hydration
                       │
                       ▼
                Interaktív UI
```

ISR esetén pedig:

```text
ISR
 │
 ├── statikus HTML előállítása
 │
 ├── HTML kiszolgálása
 │
 └── szükség esetén újragenerálás
          │
          ▼
       HTML
          │
          ▼
      Hydration
          │
          ▼
    Interaktív UI
```

---

# Összefoglalás

A **hydration** az a folyamat, amely során a böngészőben futó JavaScript egy **szerver által már előállított HTML-t interaktív frontend alkalmazássá alakít**.

A folyamat:

```text
        SSR
         │
         ▼
   Szerver által
   generált HTML
         │
         ▼
      Böngésző
         │
         ▼
   JavaScript betöltése
         │
         ▼
      Hydration
         │
         ▼
   Interaktív UI
```

A legfontosabb mondat:

> **Az SSR megadja a kezdeti HTML-t, a hydration pedig „életre kelti” ezt a HTML-t a kliensoldali JavaScript segítségével.**

Ezért a **hydration elsősorban az SSR/SSG-alapú modern frontend alkalmazásoknál fontos fogalom**, és különösen gyakran találkozhatunk vele React- és Next.js-alkalmazásokban.
