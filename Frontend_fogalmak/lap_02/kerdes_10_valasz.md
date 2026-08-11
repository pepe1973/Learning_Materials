# Mit értünk `Client Side Rendering` (`CLS`) alatt?

A **Client Side Rendering**, magyarul **kliensoldali renderelés**, azt jelenti, hogy a weboldal HTML-tartalmának jelentős részét **a kliens, vagyis a böngészőben futó JavaScript alkalmazás állítja elő**.

Egyszerűen:

> **CSR esetén a szerver elküldi a frontend alkalmazás alapvető erőforrásait, a böngésző pedig a JavaScript segítségével létrehozza és megjeleníti az oldal tartalmát.**

---

## 1. Hagyományos szerveroldali renderelés

Szerveroldali renderelésnél (SSR) a folyamat leegyszerűsítve:

```text
Böngésző
   │
   │ HTTP kérés
   ▼
Szerver
   │
   │ HTML előállítása
   ▼
HTML
   │
   ▼
Böngésző
   │
   ▼
Megjelenített oldal
```

A szerver állítja elő az oldal HTML-jét.

---

## 2. Client Side Rendering

CSR esetén a folyamat inkább:

```text
Böngésző
   │
   │ HTTP kérés
   ▼
Szerver
   │
   │ HTML + JavaScript
   ▼
Böngésző
   │
   ▼
JavaScript alkalmazás
   │
   ▼
DOM létrehozása/frissítése
   │
   ▼
Megjelenített oldal
```

A böngészőben futó JavaScript végzi a renderelés jelentős részét.

---

# 3. Egyszerű példa

Egy CSR-alapú alkalmazás kezdeti HTML-je lehet nagyon egyszerű:

```html
<body>
    <div id="root"></div>

    <script src="/app.js"></script>
</body>
```

Kezdetben gyakorlatilag csak egy üres `div` található:

```text
<body>
    <div id="root"></div>
</body>
```

Ezután betöltődik:

```text
app.js
```

A JavaScript létrehozza az alkalmazás felületét:

```text
<div id="root">
    <h1>Könyvek</h1>
    <ul>
        ...
    </ul>
</div>
```

---

# 4. React és CSR

A React alkalmazások klasszikus példái lehetnek a kliensoldali renderelésnek.

Például:

```jsx
function App() {
    return (
        <div>
            <h1>Könyvesbolt</h1>
            <p>Üdvözöljük!</p>
        </div>
    );
}
```

Majd:

```jsx
const root = ReactDOM.createRoot(document.getElementById('root'));

root.render(<App />);
```

A:

```javascript
root.render(<App />);
```

utasítás hatására a React a komponensből létrehozza/frissíti a felhasználói felületet.

---

# 5. Mi történik egy CSR alkalmazás betöltésekor?

Egyszerűsítve:

```text
1. Böngésző
      │
      ▼
2. HTML betöltése
      │
      ▼
3. JavaScript letöltése
      │
      ▼
4. JavaScript futtatása
      │
      ▼
5. Frontend alkalmazás inicializálása
      │
      ▼
6. Adatok lekérése API-ból
      │
      ▼
7. UI renderelése
```

Például:

```text
GET /
   ↓
index.html
   ↓
app.js
   ↓
React alkalmazás
   ↓
GET /api/books
   ↓
könyvek adatai
   ↓
BooksPage
```

---

# 6. CSR és API kapcsolata

CSR alkalmazásnál gyakori, hogy a frontend külön API-rétegen keresztül szerzi be az adatokat.

```text
             Böngésző
                 │
        ┌────────┴────────┐
        │                 │
        ▼                 ▼
    Frontend            API-kérés
    alkalmazás              │
        │                   ▼
        │                Backend
        │                   │
        │                   ▼
        │                Adatbázis
        │                   │
        │◄────── JSON ──────┘
        │
        ▼
      Render
```

Például:

```http
GET /api/books
```

válasza:

```json
[
    {
        "id": 1,
        "title": "C# programozás"
    },
    {
        "id": 2,
        "title": "JavaScript"
    }
]
```

A frontend ezeket az adatokat felhasználja az oldal megjelenítéséhez.

---

# 7. CSR és DOM

A CSR szorosan kapcsolódik a **DOM-hoz**.

A folyamat:

```text
JavaScript
    │
    ▼
Komponensek / UI
    │
    ▼
DOM
    │
    ▼
Böngésző renderelése
    │
    ▼
Képernyő
```

Például egy React alkalmazásban:

```text
React komponens
       ↓
React feldolgozza
       ↓
DOM frissítése
       ↓
Böngésző renderel
```

---

# 8. CSR és kliensoldali navigáció

A két fogalom nem ugyanaz, de gyakran együtt fordulnak elő.

### CSR

Azt határozza meg, hogy **hol történik a renderelés**:

```text
Böngésző → renderelés
```

### Kliensoldali navigáció

Azt jelenti, hogy **a navigációt a frontend alkalmazás kezeli**, általában teljes oldalbetöltés nélkül:

```text
/books
   ↓
/cart
```

A kettő együtt egy SPA-ban:

```text
                 SPA
                  │
        ┌─────────┴─────────┐
        ▼                   ▼
       CSR            Client-side
                      navigation
        │                   │
        └─────────┬─────────┘
                  ▼
             Dinamikus UI
```

---

# 9. CSR és SPA kapcsolata

A **Single Page Application (SPA)** gyakran CSR-t használ.

Például:

```text
index.html
    │
    ▼
Frontend alkalmazás
    │
    ├── HomePage
    ├── BooksPage
    ├── CartPage
    └── ProfilePage
```

Navigációkor:

```text
/books
   ↓
BooksPage

/cart
   ↓
CartPage
```

A frontend alkalmazás ugyanazon dokumentumon belül váltja a megjelenített nézeteket.

---

# 10. CSR előnyei

### Interaktív alkalmazásokhoz kiváló

A JavaScript alkalmazás folyamatosan fut a böngészőben, ezért könnyen kezelhető:

- gombkattintás,
- űrlap,
- modal ablak,
- szűrés,
- keresés,
- kosár,
- dinamikus adatok.

### Kliensoldali navigáció

A navigáció gyors és folyamatos lehet.

### Kevesebb teljes oldalbetöltés

Az alkalmazás működése közben nem feltétlenül kell minden navigációnál teljes HTML-dokumentumot betölteni.

### Backend és frontend szétválasztása

Gyakori architektúra:

```text
Frontend
   │
   │ REST API / JSON
   ▼
Backend
   │
   ▼
Database
```

---

# 11. CSR hátrányai

### Kezdeti betöltés

A böngészőnek először le kell töltenie és futtatnia a JavaScript alkalmazást.

```text
HTML
 ↓
JS letöltés
 ↓
JS futtatás
 ↓
API-kérés
 ↓
Renderelés
```

Ez bizonyos esetekben hosszabb kezdeti betöltést eredményezhet.

### JavaScript-függőség

A működés jelentős része JavaScriptre támaszkodik.

### SEO

A modern keresőmotorok sok JavaScriptet képesek feldolgozni, de a **tiszta CSR** bizonyos esetekben SEO szempontból kedvezőtlenebb lehet, mint a szerveroldali vagy előre generált HTML.

### Kezdeti üres/Loading állapot

Előfordulhat, hogy először:

```text
Betöltés...
```

látható, majd csak később jelenik meg a tényleges tartalom.

---

# 12. CSR és SSR összehasonlítása

| CSR                                              | SSR                                      |
| ------------------------------------------------ | ---------------------------------------- |
| Böngészőben történik a renderelés jelentős része | Szerveren történik a HTML előállítása    |
| JavaScript fontos szerepet kap                   | A szerver kész HTML-t küld               |
| Gyakori SPA-k esetén                             | Gyakori szerveroldali webalkalmazásoknál |
| Jó interaktív alkalmazásokhoz                    | Jó kezdeti HTML-tartalomhoz              |
| Kezdeti JS-betöltés szükséges                    | A szerver generálja az első HTML-t       |
| SEO bizonyos esetekben nehezebb lehet            | Általában kedvezőbb kiindulópont SEO-hoz |

---

# 13. CSR, SSR és SSG

A modern frontendben három fontos renderelési stratégia:

```text
Rendering
│
├── CSR
│   └── Client Side Rendering
│
├── SSR
│   └── Server Side Rendering
│
└── SSG
    └── Static Site Generation
```

### CSR

```text
Szerver → alap HTML + JS
Böngésző → renderelés
```

### SSR

```text
Szerver → HTML előállítása
Böngésző → HTML megjelenítése
```

### SSG

```text
Build időben
      ↓
HTML generálása
      ↓
Statikus fájl
      ↓
Böngésző
```

---

# 14. Fontos pontosítás: CSR ≠ CLS

A kérdésben szereplő **CLS** rövidítés könnyen összekeverhető a CSR-rel.

### CSR

**Client Side Rendering**

→ kliensoldali renderelés.

### CLS

**Cumulative Layout Shift**

→ egy **Core Web Vitals** teljesítménymetrika, amely azt méri, mennyire mozdulnak el váratlanul az oldal elemei betöltés közben.

Tehát:

```text
CSR → renderelési stratégia

CLS → webes teljesítménymetrika
```

---

# Összefoglalás

A **Client Side Rendering (CSR)** olyan renderelési stratégia, amelynél a frontend felületének jelentős részét **a böngészőben futó JavaScript állítja elő**.

A folyamat:

```text
                Szerver
                   │
                   │ HTML + JS
                   ▼
                Böngésző
                   │
                   ▼
             JavaScript
                   │
                   ▼
              Frontend
              alkalmazás
                   │
                   ▼
                 DOM
                   │
                   ▼
              Renderelés
                   │
                   ▼
                Képernyő
```

A modern **React, Angular és Vue** alkalmazások gyakran használhatnak CSR-t, különösen SPA-k esetében.

**Fontos:** a CSR azt mondja meg, **hol történik a renderelés**; a routing azt, **melyik nézet tartozik az URL-hez**; a kliensoldali navigáció pedig azt, **hogyan váltunk ezek között az oldalak között teljes oldalbetöltés nélkül**.
