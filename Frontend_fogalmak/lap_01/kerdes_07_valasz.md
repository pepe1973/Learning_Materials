# Mit értünk `URL-kezelés` alatt `frontend` esetén?

A **frontend URL-kezelése** azt jelenti, hogy a frontend alkalmazás **figyeli, értelmezi, módosítja és felhasználja a böngészőben található URL-t**.

Egyszerűen:

> **Az URL-kezelés biztosítja, hogy a frontend tudja, milyen URL-en vagyunk, mit jelentsen az az URL, és hogyan változzon az URL az alkalmazás használata közben.**

Ez szorosan kapcsolódik a korábban tárgyalt **routinghoz**, de a két fogalom nem teljesen ugyanaz.

---

# 1. Az URL felépítése

Nézzünk egy példát:

```text
https://www.pelda.hu/books/25?category=programming&page=2#reviews
```

Az URL több részből áll:

```text
https://www.pelda.hu/books/25?category=programming&page=2#reviews
│      │                │        │                          │
│      │                │        │                          └─ fragment
│      │                │        └─ query string
│      │                └─ path
│      └─ domain
└─ protocol
```

Frontend szempontból különösen fontos:

- **path**
- **route paraméter**
- **query paraméter**
- **fragment**

---

# 2. Path

A path az URL útvonalrésze:

```text
/books/25
```

Például:

```text
/                  → kezdőoldal
/books             → könyvek
/books/25          → 25-ös könyv
/cart              → kosár
/profile           → profil
```

A frontend router ezt használhatja annak meghatározására, hogy melyik oldal jelenjen meg.

---

# 3. Route paraméter

A dinamikus URL-ekben gyakran használunk **route paramétert**.

Például:

```text
/books/25
```

A route definíciója lehet:

```text
/books/:id
```

Ebben:

```text
:id
```

a paraméter neve.

A konkrét URL-ben:

```text
/books/25
       └─ id = 25
```

A frontend ez alapján például lekérheti:

```text
GET /api/books/25
```

---

# 4. Query paraméter

Az URL `?` utáni részét **query stringnek** nevezzük.

Például:

```text
/books?category=programming&page=2
```

Itt:

```text
category=programming
page=2
```

query paraméterek.

Gyakran használjuk:

- kereséshez,
- szűréshez,
- rendezéshez,
- lapozáshoz.

Például:

```text
/products?search=javascript
```

vagy:

```text
/products?category=books&sort=price&page=3
```

---

# 5. Route paraméter vs. query paraméter

Fontos különbség:

### Route paraméter

```text
/books/25
```

A `25` általában egy konkrét erőforrást azonosít.

### Query paraméter

```text
/books?category=programming
```

A `category` például szűrési feltétel.

Összefoglalva:

```text
/books/25?sort=price
        │       │
        │       └── query paraméter
        │
        └── route paraméter
```

---

# 6. Fragment

Az URL végén található:

```text
#reviews
```

a **fragment**.

Például:

```text
/books/25#reviews
```

Ez gyakran egy adott oldalrészhez való ugrást jelent:

```html
<section id="reviews">
    <h2>Értékelések</h2>
</section>
```

A böngésző a `reviews` azonosítójú elemhez tud ugrani.

---

# 7. Az aktuális URL lekérdezése

A böngésző JavaScriptből a `window.location` objektumon keresztül biztosít információkat az aktuális URL-ről.

Például:

```javascript
console.log(window.location.href);
```

Ez kiírja a teljes URL-t.

Ha például ez az URL:

```text
https://example.com/books/25?page=2
```

akkor:

```javascript
window.location.href;
```

ezt adja vissza:

```text
https://example.com/books/25?page=2
```

---

# 8. A `window.location` fontosabb tulajdonságai

A `location` objektum több részt külön-külön is elérhetővé tesz.

Például:

```javascript
console.log(location.protocol);
console.log(location.hostname);
console.log(location.pathname);
console.log(location.search);
console.log(location.hash);
```

Egy URL esetén:

```text
https://example.com/books/25?page=2#reviews
```

az eredmény nagyjából:

```text
protocol  → https:
hostname  → example.com
pathname  → /books/25
search    → ?page=2
hash      → #reviews
```

---

# 9. Query paraméterek kezelése `URLSearchParams` segítségével

A modern JavaScriptben nagyon hasznos a `URLSearchParams`.

Tegyük fel:

```text
/books?category=programming&page=2
```

Lekérhetjük:

```javascript
const params = new URLSearchParams(location.search);

const category = params.get('category');
const page = params.get('page');

console.log(category);
console.log(page);
```

Eredmény:

```text
programming
2
```

Ez sokkal kényelmesebb, mint kézzel feldolgozni a query stringet.

---

# 10. Query paraméter módosítása

Például szeretnénk megváltoztatni a lapozást:

```text
/books?page=2
```

helyett:

```text
/books?page=3
```

JavaScriptben:

```javascript
const params = new URLSearchParams(location.search);

params.set('page', '3');
```

Az új query string:

```javascript
params.toString();
```

eredménye:

```text
page=3
```

---

# 11. URL létrehozása a `URL` objektummal

A JavaScript rendelkezik egy `URL` objektummal is.

```javascript
const url = new URL('https://example.com/books?page=2');

console.log(url.pathname);
console.log(url.search);
```

Ez különösen hasznos összetettebb URL-ek kezelésénél.

---

# 12. URL módosítása navigációval

A frontendnek nemcsak olvasnia kell az URL-t, hanem módosíthatja is.

Például:

```javascript
window.location.href = '/books';
```

Ez navigációt eredményez a `/books` címre.

A böngésző új URL-re navigál.

---

# 13. `location.assign()`

Ugyanez megtehető:

```javascript
location.assign('/books');
```

Ez új navigációt indít.

---

# 14. `location.replace()`

A:

```javascript
location.replace('/books');
```

szintén navigációt eredményez, de van egy fontos különbség.

A jelenlegi oldal bekerülési előzménye lecserélődik.

Ezért a felhasználó a böngésző **Vissza** gombjával nem feltétlenül tud visszatérni az előző URL-re.

Ez például bizonyos átirányítási helyzetekben lehet hasznos.

---

# 15. History API

A modern frontend alkalmazásokban nagyon fontos a böngésző **History API-ja**.

Két gyakran használt metódusa:

```javascript
history.pushState();
history.replaceState();
```

---

# 16. `pushState()`

A:

```javascript
history.pushState({}, '', '/books');
```

megváltoztatja a böngésző URL-jét anélkül, hogy teljes oldalbetöltést kezdeményezne.

Például:

```text
előtte:
/

utána:
/books
```

Ez különösen fontos SPA-k esetén.

---

# 17. `replaceState()`

A:

```javascript
history.replaceState({}, '', '/books');
```

szintén megváltoztatja az URL-t, de a jelenlegi history-bejegyzést **lecseréli**, nem új bejegyzést hoz létre.

Egyszerűen:

```text
pushState()
→ új history bejegyzés

replaceState()
→ meglévő history bejegyzés módosítása
```

---

# 18. Böngésző előzményei

A History API működését így képzelhetjük el:

```text
/
/books
/books/25
/cart
```

Ha `pushState()` segítségével haladtunk:

```text
history
│
├── /
├── /books
├── /books/25
└── /cart
```

A felhasználó a böngésző **Vissza** gombjával visszafelé haladhat.

---

# 19. `popstate` esemény

A frontendnek tudnia kell reagálni arra is, ha a felhasználó a böngésző Vissza vagy Előre gombját használja.

Erre szolgál a `popstate` esemény:

```javascript
window.addEventListener('popstate', () => {
    console.log('Megváltozott a navigáció.');
});
```

Ez a routing rendszerek működésének egyik fontos része.

---

# 20. Routing és URL-kezelés kapcsolata

A két fogalom között szoros kapcsolat van.

### URL-kezelés

Az URL:

- lekérdezése,
- feldolgozása,
- módosítása,
- navigáció kezelése.

### Routing

Annak meghatározása, hogy:

```text
URL
 ↓
melyik Page / View jelenjen meg?
```

Például:

```text
URL-kezelés
     │
     ▼
/books/25?tab=reviews
     │
     ▼
Routing
     │
     ▼
BookDetailsPage
     │
     ├── id = 25
     └── tab = reviews
```

---

# 21. URL-kezelés Reactben

React önmagában nem biztosít teljes routing rendszert. Erre gyakran a React Router könyvtárat használják.

Egy router például képes kezelni:

```text
/books
/books/:id
/cart
/profile
```

és a route paramétereket, query paramétereket, navigációt, nested route-okat stb.

A fejlesztőnek így nem kell minden URL-kezelési feladatot saját maga megírnia.

---

# 22. URL-kezelés egy webshopban

Tegyük fel, hogy egy könyves webáruházban vagyunk.

### Terméklista

```text
/books
```

### Keresés

```text
/books?search=javascript
```

### Szűrés

```text
/books?category=programming
```

### Konkrét könyv

```text
/books/25
```

### Könyv értékelései

```text
/books/25#reviews
```

### Lapozás

```text
/books?page=3
```

Ezek mind különböző információkat hordoznak, amelyeket a frontend fel tud használni.

---

# 23. Miért fontos, hogy az URL tartalmazza az állapotot?

Tegyük fel, hogy a felhasználó ezt látja:

```text
/books?search=javascript&page=3
```

Ha ezt az URL-t kimásolja és elküldi valakinek, a másik felhasználó is ugyanazt a keresést és lapot tudja megnyitni.

Ezért hasznos, ha bizonyos alkalmazási állapotokat az URL-ben tárolunk.

Például:

```text
/products?category=books&sort=price&page=2
```

Az URL így egyfajta **megosztható állapotot** is képviselhet.

---

# 24. URL-kezelés és frontend architektúra

A korábban tanult fogalmak most összekapcsolhatók:

```text
                    FRONTEND
                       │
                       ▼
                     URL
                       │
                       ▼
                    Router
                       │
              ┌────────┴────────┐
              ▼                 ▼
           Layout             Page
                                │
                         ┌──────┼──────┐
                         ▼      ▼      ▼
                      Component Component
                                │
                                ▼
                              State
                                │
                                ▼
                               API
```

A folyamat tehát például:

```text
/books/25?tab=reviews
        │
        ▼
      Router
        │
        ▼
BookDetailsPage
        │
        ├── id = 25
        └── tab = reviews
```

---

# 25. URL-kezelés legfontosabb eszközei

| Eszköz                   | Feladat                                       |
| ------------------------ | --------------------------------------------- |
| `window.location`        | Aktuális URL információinak elérése           |
| `URL`                    | URL-ek feldolgozása                           |
| `URLSearchParams`        | Query paraméterek kezelése                    |
| `location.href`          | Navigáció / URL elérése                       |
| `location.assign()`      | Navigáció                                     |
| `location.replace()`     | Navigáció history-csere mellett               |
| `history.pushState()`    | URL módosítása új history bejegyzéssel        |
| `history.replaceState()` | URL módosítása meglévő history bejegyzésben   |
| `popstate`               | Böngésző előre/vissza navigációjának kezelése |
| Router                   | URL-ek és oldalak összekapcsolása             |

---

# Összefoglalás

A **frontend URL-kezelés** az URL-ekkel kapcsolatos feladatok összessége:

```text
URL
 │
 ├── lekérdezés
 ├── értelmezés
 ├── route paraméterek kezelése
 ├── query paraméterek kezelése
 ├── módosítás
 ├── navigáció
 └── history kezelése
```

A routing ehhez kapcsolódik:

```text
URL
 │
 ▼
Router
 │
 ▼
Page
 │
 ▼
Components
```

A legfontosabb különbség:

> **Az URL-kezelés magával az URL-lel foglalkozik, a routing pedig elsősorban azt határozza meg, hogy az adott URL-hez melyik frontend oldal vagy nézet tartozik.**

Egy modern SPA-ban a kettő szorosan együttműködik: a router az URL alapján kiválasztja a megfelelő oldalt, a History API pedig lehetővé teszi, hogy a navigáció az URL és a böngésző előzményeinek frissítésével, teljes oldalbetöltés nélkül történjen.
