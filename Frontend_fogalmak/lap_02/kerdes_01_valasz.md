# Mik a `frontend architektúra` alapjai?

A **frontend architektúra** azt határozza meg, hogy egy webalkalmazás kliensoldali része **hogyan épül fel, hogyan működnek együtt az egyes részei, és hogyan kommunikál a backenddel**.

Egyszerűen:

> **A frontend architektúra a frontend alkalmazás szerkezetének és működésének megtervezése.**

Egy egyszerű webalkalmazás esetén a következő fő elemekkel találkozunk:

```text
                    FRONTEND
                       │
       ┌───────────────┼───────────────┐
       │               │               │
      HTML            CSS         JavaScript
       │               │               │
   szerkezet       megjelenés      működés
                                       │
                     ┌─────────────────┼──────────────┐
                     │                 │              │
                    DOM             Events          State
                     │                 │              │
                     └─────────────────┼──────────────┘
                                       │
                                      API
                                       │
                                       ▼
                                    BACKEND
```

## 1. HTML – a struktúra

A **HTML** határozza meg az oldal szerkezetét.

Például:

```html
<header>
    <h1>Könyvesbolt</h1>
</header>

<main>
    <article>
        <h2>JavaScript</h2>
        <p>JavaScript programozás kezdőknek.</p>
    </article>
</main>
```

A HTML-lel megadjuk:

- milyen elemek vannak az oldalon,
- hogyan épülnek egymásba,
- milyen tartalmat tartalmaznak.

---

# 2. CSS – a megjelenés

A **CSS** felelős az alkalmazás vizuális megjelenéséért.

Például:

```css
h1 {
    color: blue;
    font-size: 32px;
}

article {
    width: 400px;
    padding: 20px;
}
```

A CSS kezeli többek között:

- színeket,
- betűket,
- méreteket,
- térközöket,
- elrendezést,
- animációkat,
- reszponzív megjelenést.

---

# 3. JavaScript – a működés

A **JavaScript** teszi interaktívvá a frontend alkalmazást.

Például:

```javascript
const gomb = document.querySelector('#gomb');

gomb.addEventListener('click', () => {
    console.log('Kattintás történt!');
});
```

A JavaScript feladata lehet:

- DOM módosítása,
- események kezelése,
- adatok feldolgozása,
- űrlapok kezelése,
- API-k meghívása,
- állapot kezelése,
- navigáció,
- dinamikus tartalom létrehozása.

---

# 4. DOM

A böngésző a HTML dokumentumból létrehozza a **DOM-ot (Document Object Model)**.

Például:

```html
<h1>Könyvesbolt</h1>
```

a DOM-ban egy objektumként jelenik meg, amelyet JavaScriptből elérhetünk:

```javascript
const cim = document.querySelector('h1');

cim.textContent = 'Webáruház';
```

A frontend egyik fontos feladata tehát:

```text
HTML
 ↓
DOM
 ↓
JavaScript
 ↓
DOM módosítása
 ↓
Böngésző újrarenderel
```

---

# 5. Eseménykezelés

A frontendnek reagálnia kell a felhasználó tevékenységére.

Például:

```javascript
button.addEventListener('click', () => {
    // művelet
});
```

Az eseménykezeléshez tartozhat:

- `click`,
- `input`,
- `change`,
- `submit`,
- `keydown`,
- `mouseover`,
- `scroll` stb.

Ezek teszik lehetővé az interaktivitást.

---

# 6. State – állapot

A modern frontend egyik legfontosabb fogalma a **state (állapot)**.

Az állapot az alkalmazás aktuális adatait jelenti.

Például egy webshopban:

```text
kosár:
    ├── JavaScript könyv × 1
    ├── C# könyv × 2
    └── HTML könyv × 1
```

A state tartalmazhatja például:

```javascript
const state = {
    user: null,
    cart: [],
    products: [],
    loading: false,
};
```

Ha a state megváltozik, az alkalmazásnak gyakran ennek megfelelően kell frissítenie a felületet.

---

# 7. Komponensek

Nagyobb frontend alkalmazásoknál nem célszerű mindent egyetlen HTML- és JavaScript-fájlban elhelyezni.

Az alkalmazást **komponensekre** bontjuk.

Például egy webshop:

```text
App
│
├── Header
│
├── Navigation
│
├── ProductList
│   ├── ProductCard
│   ├── ProductCard
│   └── ProductCard
│
├── ShoppingCart
│
└── Footer
```

Egy komponens általában egy jól körülhatárolható felületi vagy funkcionális egység.

A komponensalapú fejlesztés különösen fontos például a:

- React,
- Vue,
- Angular

világában.

---

# 8. Modulok

A komponenseket és funkciókat **modulokra** is bonthatjuk.

Például:

```text
src/
│
├── components/
│   ├── Header.js
│   ├── ProductList.js
│   └── ProductCard.js
│
├── services/
│   └── api.js
│
├── utils/
│   └── validation.js
│
└── main.js
```

Egy modul egy adott feladatért felel.

Például:

```javascript
// api.js

export async function getBooks() {
    // API kérés
}
```

Másik modulban:

```javascript
import { getBooks } from './api.js';
```

Ez segít az alkalmazás rendszerezésében.

---

# 9. API-kommunikáció

A frontend általában nem önmagában működik, hanem egy backenddel kommunikál.

Például:

```text
Frontend
   │
   │ HTTP kérés
   ▼
Backend API
   │
   ▼
Adatbázis
```

JavaScriptből például:

```javascript
const response = await fetch('/api/books');

const books = await response.json();
```

A frontend lekérheti például:

- a könyveket,
- a felhasználói adatokat,
- a rendeléseket,
- a termékeket.

---

# 10. Routing

Egy nagyobb frontend alkalmazásban több oldal vagy nézet is lehet:

```text
/
/books
/books/15
/cart
/login
/profile
```

A **routing** határozza meg, hogy egy adott URL-hez milyen frontend nézet tartozik.

Például:

```text
/books
   ↓
BooksPage

/books/15
   ↓
BookDetailsPage

/cart
   ↓
CartPage
```

Hagyományos weboldalakon ezt gyakran a szerver kezeli, SPA-k esetén viszont a frontend alkalmazás is kezelheti.

---

# 11. Adatkezelés

A frontendnek gyakran adatokat kell:

- lekérdeznie,
- tárolnia,
- módosítania,
- megjelenítenie.

Például:

```text
API
 ↓
JSON
 ↓
JavaScript objektum
 ↓
State
 ↓
Komponens
 ↓
Felhasználói felület
```

Egy API például ezt küldheti:

```json
[
    {
        "id": 1,
        "title": "JavaScript"
    },
    {
        "id": 2,
        "title": "C#"
    }
]
```

A frontend ezt feldolgozza és megjeleníti.

---

# 12. Felhasználói felület és prezentációs réteg

A frontend egyik része közvetlenül a megjelenítéssel foglalkozik.

Például:

```text
Presentation
│
├── Header
├── Navigation
├── ProductList
├── ProductCard
└── Footer
```

Ennek feladata elsősorban:

> **Az alkalmazás adatainak és funkcióinak megjelenítése a felhasználó számára.**

---

# 13. Üzleti logika

A frontendben is lehet **üzleti logika**.

Például:

```javascript
function calculateTotal(products) {
    return products.reduce((sum, product) => sum + product.price, 0);
}
```

Ez már nem pusztán megjelenítés, hanem az alkalmazás működéséhez kapcsolódó logika.

Fontos azonban, hogy a kritikus üzleti szabályokat általában a backendnek is ellenőriznie kell, mert a frontend kódja a felhasználó gépén fut.

---

# 14. Validáció

A frontend gyakran ellenőrzi a felhasználó által megadott adatokat.

Például:

```javascript
if (email === '') {
    console.log('Az email kötelező!');
}
```

Vagy:

```javascript
if (password.length < 8) {
    console.log('A jelszó túl rövid.');
}
```

A frontend-validáció javítja a felhasználói élményt, de **biztonsági szempontból nem helyettesíti a backend validációját**.

---

# 15. Hibakezelés

A frontendnek fel kell készülnie hibákra is.

Például ha az API nem érhető el:

```javascript
try {
    const response = await fetch('/api/books');

    if (!response.ok) {
        throw new Error('API hiba');
    }

    const books = await response.json();
} catch (error) {
    console.error(error);
}
```

A felhasználónak pedig célszerű valamilyen értelmes visszajelzést adni:

```text
Nem sikerült betölteni a könyveket.
Próbáld újra később!
```

---

# 16. A frontend architektúra egy lehetséges felépítése

Egy nagyobb alkalmazás például így nézhet ki:

```text
src/
│
├── components/
│   ├── Header/
│   ├── Footer/
│   ├── ProductCard/
│   └── Button/
│
├── pages/
│   ├── Home/
│   ├── Products/
│   ├── ProductDetails/
│   └── Cart/
│
├── services/
│   └── api.js
│
├── state/
│   └── store.js
│
├── utils/
│   ├── validation.js
│   └── formatting.js
│
├── styles/
│   └── main.css
│
└── main.js
```

Ez természetesen csak egy lehetséges struktúra. A konkrét felépítés a projekt méretétől és az alkalmazott technológiától függ.

---

# 17. A frontend fő rétegei

Egy leegyszerűsített architektúrát így képzelhetünk el:

```text
┌──────────────────────────────┐
│       User Interface         │
│      HTML / Components       │
├──────────────────────────────┤
│       Presentation Logic     │
│    Events / UI interaction   │
├──────────────────────────────┤
│        State Management      │
│        Application State     │
├──────────────────────────────┤
│        Business Logic        │
│       Client-side logic      │
├──────────────────────────────┤
│        Data / API Layer      │
│      fetch / HTTP / JSON     │
└──────────────┬───────────────┘
               │
               ▼
           Backend API
```

Ez nem egy kötelező szabvány, hanem egy jól használható szemléltetési modell.

---

# 18. Frontend frameworkök

Egyszerű alkalmazásokhoz elegendő lehet:

```text
HTML
CSS
JavaScript
```

Nagyobb alkalmazásoknál azonban használhatunk frontend frameworköt vagy libraryt.

Például:

- **React**
- **Angular**
- **Vue**

Ezek többek között megkönnyítik:

- komponensek kezelését,
- state kezelését,
- routingot,
- UI frissítését,
- nagyobb alkalmazások szervezését.

---

# 19. Build eszközök

Modern frontend projektekben gyakran találkozunk build eszközökkel is.

Például:

```text
forráskód
   ↓
npm
   ↓
bundler / build tool
   ↓
optimalizált fájlok
   ↓
böngésző
```

Ide tartozhat például:

- Vite,
- Webpack,
- Rollup,
- esbuild.

Ezek segíthetnek például:

- modulok összeállításában,
- kódoptimalizálásban,
- TypeScript feldolgozásában,
- CSS feldolgozásában,
- fejlesztői szerver biztosításában.

---

# 20. A frontend architektúra legfontosabb elemei

Érdemes ezt a listát megjegyezni:

| Terület            | Feladat                                |
| ------------------ | -------------------------------------- |
| **HTML**           | struktúra                              |
| **CSS**            | megjelenés                             |
| **JavaScript**     | működés                                |
| **DOM**            | HTML dokumentum programozható modellje |
| **Event kezelés**  | felhasználói interakciók kezelése      |
| **Componentek**    | UI részek szervezése                   |
| **State**          | aktuális alkalmazási adatok            |
| **Routing**        | oldalak/nézetek kezelése               |
| **API layer**      | backenddel való kommunikáció           |
| **Business logic** | alkalmazási szabályok                  |
| **Validation**     | adatok ellenőrzése                     |
| **Error handling** | hibák kezelése                         |
| **Modules**        | kód szervezése                         |
| **Build tools**    | fejlesztés és optimalizálás            |

---

# Összefoglalva

A frontend architektúra alapját a következő gondolatmenetben érdemes látni:

```text
                  FELHASZNÁLÓ
                       │
                       ▼
                ┌─────────────┐
                │     UI      │
                │ HTML/CSS    │
                │ Components  │
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │ JavaScript  │
                │   Events    │
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │    State    │
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │ Business    │
                │   Logic     │
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │ API / HTTP  │
                └──────┬──────┘
                       │
                       ▼
                    BACKEND
```

A legfontosabb alapelv pedig:

> **A jól megtervezett frontend nem egyetlen nagy JavaScript-fájl, hanem egymástól jól elkülönített, felelősségi körök szerint szervezett részekből áll.**

A következő logikus lépés a témában a **frontend architektúra rétegeinek részletesebb vizsgálata**, például a **UI/presentation, state management, business logic és API/data access réteg** külön-külön.
