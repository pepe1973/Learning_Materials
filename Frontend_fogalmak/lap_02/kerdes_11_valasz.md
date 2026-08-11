# Mit értünk `Server Side Rendering` (`SSR`) alatt?

A **Server Side Rendering (SSR)**, magyarul **szerveroldali renderelés**, olyan webes megoldás, amelynél a weboldal HTML-tartalmának előállítása **a szerveren történik**, még mielőtt a HTML a böngészőbe kerülne.

Egyszerűen:

> **SSR esetén a szerver állítja elő az oldal HTML-kódját, majd ezt elküldi a böngészőnek, amely megjeleníti azt.**

---

# 1. A hagyományos SSR folyamat

Egyszerűsítve:

```text
Böngésző
    │
    │ HTTP kérés
    ▼
Szerver
    │
    ├── adatok lekérése
    ├── HTML előállítása
    └── HTML
         │
         ▼
      Böngésző
         │
         ▼
      Megjelenítés
```

Például a böngésző kéri:

```http
GET /books
```

A szerver:

1. fogadja a kérést,
2. lekéri az adatokat,
3. előállítja a HTML-t,
4. visszaküldi a HTML-t.

---

# 2. Konkrét példa

Tegyük fel, hogy egy könyves webáruházban a felhasználó megnyitja:

```text
/books
```

A szerver lekéri az adatbázisból:

```text
C# programozás
JavaScript
Python
Django
```

majd egy HTML-oldalt állít elő:

```html
<h1>Könyvek</h1>

<ul>
    <li>C# programozás</li>
    <li>JavaScript</li>
    <li>Python</li>
    <li>Django</li>
</ul>
```

Ezt a kész HTML-t küldi vissza a böngészőnek.

---

# 3. SSR folyamat lépésenként

```text
1. Felhasználó megnyitja:
       /books
          │
          ▼
2. Böngésző HTTP-kérést küld
          │
          ▼
3. Backend fogadja
          │
          ▼
4. Backend lekéri az adatokat
          │
          ▼
5. Template + adatok
          │
          ▼
6. HTML elkészül
          │
          ▼
7. HTML visszakerül a böngészőbe
          │
          ▼
8. Böngésző megjeleníti
```

---

# 4. SSR és template engine

Az SSR-t gyakran valamilyen **template engine** segítségével valósítják meg.

Például:

- EJS
- Pug
- Handlebars
- Django Templates
- Razor

Egy EJS példa:

```ejs
<h1>Könyvek</h1>

<ul>
    <% books.forEach(book => { %>
        <li><%= book.title %></li>
    <% }) %>
</ul>
```

A szerver megkapja a `books` adatokat, majd a template alapján elkészíti a végleges HTML-t.

---

# 5. SSR Express.js-ben

Például Express.js esetén:

```javascript
app.get('/books', async (req, res) => {
    const books = await getBooks();

    res.render('books', {
        books: books,
    });
});
```

A folyamat:

```text
GET /books
    │
    ▼
Express route
    │
    ▼
getBooks()
    │
    ▼
books adatok
    │
    ▼
EJS template
    │
    ▼
HTML
    │
    ▼
Böngésző
```

---

# 6. SSR Django esetén

A Django is kiválóan alkalmas szerveroldali renderelésre.

Például a view:

```python
def books(request):
    books = Book.objects.all()

    return render(
        request,
        "books.html",
        {"books": books}
    )
```

A template:

```html
<h1>Könyvek</h1>

<ul>
    {% for book in books %}
    <li>{{ book.title }}</li>
    {% endfor %}
</ul>
```

A Django szervere a template feldolgozása után HTML-t küld a böngészőnek.

```text
Browser
   │
   │ GET /books
   ▼
Django
   │
   ├── View
   ├── ORM
   ├── Database
   └── Template
          │
          ▼
        HTML
          │
          ▼
       Browser
```

---

# 7. SSR és CSR közötti alapvető különbség

Ez az egyik legfontosabb frontend fogalompár.

### CSR

**Client Side Rendering**

```text
Szerver
   │
   │ HTML + JavaScript
   ▼
Böngésző
   │
   ▼
JavaScript
   │
   ▼
HTML/UI
```

### SSR

**Server Side Rendering**

```text
Szerver
   │
   ├── adatok
   ├── template
   └── HTML előállítása
          │
          ▼
       Böngésző
```

A lényeg:

> **CSR-nél a böngészőben történik a renderelés jelentős része, SSR-nél a szerveren.**

---

# 8. SSR és CSR összehasonlítása

| Tulajdonság         | CSR                                   | SSR                                            |
| ------------------- | ------------------------------------- | ---------------------------------------------- |
| Renderelés fő helye | Böngésző                              | Szerver                                        |
| Első HTML           | Gyakran minimális                     | Már tartalmazhatja az oldal tartalmát          |
| JavaScript szerepe  | Nagyon fontos                         | Nem feltétlenül szükséges az első HTML-hez     |
| API-használat       | Gyakori                               | Gyakori, de a szerver is lekérheti az adatokat |
| Kezdeti megjelenés  | Lassabb lehet                         | Gyorsabbnak tűnhet                             |
| SEO                 | Megfelelő megoldást igényel           | Általában kedvező                              |
| Szerver terhelése   | Általában kisebb renderelési terhelés | Nagyobb lehet                                  |
| Interaktivitás      | Kiváló                                | JavaScript szükséges hozzá                     |

---

# 9. Miért lehet gyorsabb az SSR első megjelenítése?

CSR esetén például:

```text
HTML
 ↓
JavaScript letöltése
 ↓
JavaScript futtatása
 ↓
API-kérés
 ↓
Adatok
 ↓
Renderelés
 ↓
Tartalom
```

SSR esetén:

```text
HTTP kérés
 ↓
Szerver
 ↓
HTML előállítása
 ↓
HTML
 ↓
Böngésző
 ↓
Tartalom
```

Ezért SSR esetén a felhasználó hamarabb kaphat **érdemi HTML-tartalmat**.

---

# 10. SSR és SEO

Az SSR egyik fontos előnye lehet a **keresőoptimalizálás (SEO)**.

A szerver már olyan HTML-t küldhet:

```html
<h1>JavaScript programozás</h1>

<p>JavaScript programozási könyv kezdőknek.</p>
```

amelyben a tartalom közvetlenül megtalálható.

CSR esetén kezdetben akár csak:

```html
<div id="root"></div>
```

érkezhet, és a tartalom később JavaScript segítségével kerül bele.

A modern keresőmotorok sok JavaScriptet képesek feldolgozni, ezért a CSR **nem automatikusan rossz SEO szempontból**, de az SSR kedvező kiindulópontot adhat.

---

# 11. SSR és interaktivitás

Fontos:

> **Az SSR nem jelenti azt, hogy az oldal nem lehet interaktív.**

Például:

```text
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
Interaktív UI
```

A szerver először előállítja a HTML-t, majd JavaScript segítségével az oldal interaktívvá válhat.

---

# 12. Hydration

Modern JavaScript frontend keretrendszereknél gyakran találkozunk a **hydration** fogalmával.

A folyamat:

```text
SSR
 │
 ▼
HTML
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
Interaktív alkalmazás
```

A szerver előállítja például:

```html
<button>Kosárba</button>
```

A böngésző ezt megjeleníti, majd a JavaScript „beköti” az eseménykezelést.

Ezután:

```text
[Kosárba]
     │
     ▼
   kattintás
     │
     ▼
JavaScript eseménykezelő
```

---

# 13. SSR modern frontend keretrendszerekben

Az SSR nem csak hagyományos template engine-ekkel használható.

Modern frontend ökoszisztémában is megtalálható, például:

- Next.js
- Nuxt
- Angular Universal / Angular SSR

Ezek lehetővé teszik, hogy egy komponensalapú frontend alkalmazás bizonyos részeit vagy oldalait a szerver renderelje.

---

# 14. SSR és kliensoldali navigáció együtt

Egy modern alkalmazás akár mindkettőt használhatja.

Első betöltés:

```text
Browser
   │
   │ GET /books
   ▼
Server
   │
   │ SSR
   ▼
HTML
   │
   ▼
Browser
```

Ezután a JavaScript betöltődik, és a további navigáció már történhet kliensoldalon:

```text
/books
   │
   │ kattintás
   ▼
/books/25
   │
   ▼
Client-side navigation
```

Tehát:

```text
Első betöltés → SSR
        ↓
JavaScript
        ↓
Hydration
        ↓
További navigáció → Client Side
```

Ez a modern webalkalmazások egyik gyakori megoldása.

---

# 15. SSR és backend kapcsolata

SSR esetén a frontend és backend határa bizonyos értelemben közelebb kerül egymáshoz.

```text
             Szerver
                │
       ┌────────┼────────┐
       ▼        ▼        ▼
   Routing     Logic   Database
       │
       ▼
    Template
       │
       ▼
      HTML
       │
       ▼
    Böngésző
```

A szerver egyetlen folyamatban végezheti:

- a routingot,
- az adatlekérést,
- az üzleti logika egy részét,
- a HTML előállítását.

---

# 16. Mikor lehet előnyös az SSR?

Különösen hasznos lehet:

- tartalomközpontú weboldalaknál,
- webshopoknál,
- híroldalaknál,
- blogoknál,
- olyan oldalakon, ahol fontos a SEO,
- olyan alkalmazásoknál, ahol fontos a gyors első tartalom-megjelenítés.

Egy webshopnál például előnyös lehet, ha a termékoldal első HTML-válasza már tartalmazza:

```text
Termék neve
Ár
Leírás
Kép
Elérhetőség
```

---

# 17. SSR hátrányai

Az SSR-nek vannak hátrányai is.

### Nagyobb szerverterhelés

Minden kérésnél szükség lehet:

```text
adatlekérés
   +
template feldolgozás
   +
HTML generálás
```

### Összetettebb architektúra

A fejlesztőnek figyelembe kell vennie:

```text
Server
   +
Client
```

együttes működését.

### Hydration problémák

Modern SSR + JavaScript alkalmazásoknál előfordulhatnak olyan hibák, amikor a szerver által generált HTML és a kliens által elvárt UI nincs összhangban.

---

# 18. CSR és SSR egy teljes példán

Tegyük fel:

```text
/books/25
```

### CSR esetén

```text
Browser
   │
   ▼
index.html
   │
   ▼
JavaScript
   │
   ▼
Router
   │
   ▼
BookDetailsPage
   │
   ▼
GET /api/books/25
   │
   ▼
JSON
   │
   ▼
Render
```

### SSR esetén

```text
Browser
   │
   │ GET /books/25
   ▼
Server
   │
   ├── Router
   ├── Database/API
   ├── BookDetailsPage
   └── HTML renderelés
          │
          ▼
        HTML
          │
          ▼
       Browser
          │
          ▼
       Hydration
```

---

# Összefoglalás

A **Server Side Rendering (SSR)** során a weboldal HTML-tartalmának előállítása **a szerveren történik**, és a böngésző már egy kész, tartalommal rendelkező HTML-dokumentumot kap.

A folyamat:

```text
Böngésző
    │
    │ HTTP kérés
    ▼
Szerver
    │
    ├── adatok lekérése
    ├── template / komponensek
    └── HTML renderelése
            │
            ▼
        HTML válasz
            │
            ▼
         Böngésző
            │
            ▼
        Megjelenítés
```

A legfontosabb különbség:

> **CSR-nél a renderelés jelentős része a böngészőben történik, SSR-nél a szerver állítja elő a HTML-t, mielőtt azt elküldi a böngészőnek.**

És egy modern alkalmazásban a kettő **nem feltétlenül kizárja egymást**: az első oldal betöltődhet SSR-rel, majd a JavaScript betöltése után az alkalmazás kliensoldali navigációval és kliensoldali frissítésekkel folytathatja a működését.
