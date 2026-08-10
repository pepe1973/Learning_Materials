# Mit lehet tudni a `query paraméterekről`?

A **query paraméterek** olyan, az URL végén található **név–érték párok**, amelyekkel a kliens további információkat adhat át a szervernek.

Egyszerűen:

> **A query paramétereket elsősorban egy erőforrás lekérdezésének, szűrésének, rendezésének, keresésének vagy lapozásának befolyásolására használjuk.**

Express.js esetén a query paramétereket a **Request objektum `req.query` tulajdonságán** keresztül érjük el.

---

# 1. Egy egyszerű példa

Tegyük fel, hogy a könyveket szeretnénk lekérni:

```text
/api/books
```

Ha csak bizonyos szerző könyveit szeretnénk:

```text
/api/books?author=Gárdonyi
```

Itt:

```text
author=Gárdonyi
```

egy **query paraméter**.

Expressben:

```javascript
app.get('/api/books', (req, res) => {
    console.log(req.query.author);
});
```

eredménye:

```text
Gárdonyi
```

---

# 2. Hol helyezkednek el a query paraméterek?

A query paraméterek az URL **`?` karaktere után** kezdődnek.

Például:

```text
https://example.com/api/books?author=Gárdonyi
                              ↑
                         query kezdete
```

Az URL részei:

```text
https://example.com/api/books?author=Gárdonyi
│                       │       │       │
│                       │       │       └── érték
│                       │       └────────── név
│                       └────────────────── query string
└────────────────────────────────────────── URL
```

---

# 3. Név és érték

Egy query paraméter alapvető formája:

```text
név=érték
```

Például:

```text
author=Gárdonyi
```

ahol:

```text
author
```

a paraméter neve, és:

```text
Gárdonyi
```

az értéke.

Expressben:

```javascript
req.query.author;
```

---

# 4. Több query paraméter

Egyszerre több paramétert is átadhatunk.

Például:

```text
/api/books?author=Gárdonyi&year=1899
```

A paramétereket az `&` választja el.

```text
author=Gárdonyi
        &
year=1899
```

Expressben:

```javascript
app.get('/api/books', (req, res) => {
    console.log(req.query.author);
    console.log(req.query.year);
});
```

A `req.query` értéke például:

```javascript
{
    author: "Gárdonyi",
    year: "1899"
}
```

---

# 5. A `req.query` objektum

A query paraméterek tehát az Express Request objektumának:

```javascript
req.query;
```

tulajdonságában találhatók.

Például:

```javascript
app.get('/api/books', (req, res) => {
    console.log(req.query);
});
```

Ha a kérés:

```text
/api/books?author=Gárdonyi&year=1899
```

akkor:

```javascript
{
    author: "Gárdonyi",
    year: "1899"
}
```

érkezhet.

---

# 6. Query paraméterek típusai

Fontos:

> **A query paraméterek értékei alapvetően stringként érkeznek.**

Például:

```text
/api/books?page=2
```

esetén:

```javascript
req.query.page;
```

értéke:

```text
"2"
```

nem pedig:

```text
2
```

Ezért ha számként szeretnénk használni:

```javascript
const page = Number(req.query.page);
```

---

# 7. Query paraméterek és route paraméterek

Ez az egyik legfontosabb különbség.

### Route paraméter

```text
/api/books/15
```

Definíció:

```javascript
app.get("/api/books/:id", ...);
```

Kiolvasás:

```javascript
req.params.id;
```

---

### Query paraméter

```text
/api/books?id=15
```

Definíció:

```javascript
app.get("/api/books", ...);
```

Kiolvasás:

```javascript
req.query.id;
```

Tehát:

```text
Route paraméter
────────────────────────
/api/books/15
          ↑
       req.params.id
```

és:

```text
Query paraméter
────────────────────────
/api/books?id=15
           ↑
       req.query.id
```

---

# 8. Mikor használjunk query paramétert?

A query paraméterek különösen hasznosak, ha egy **kollekcióból szeretnénk bizonyos adatokat kiválasztani**.

Például könyvek esetén:

### Szűrés

```text
/api/books?author=Gárdonyi
```

### Keresés

```text
/api/books?search=csillagok
```

### Rendezés

```text
/api/books?sort=title
```

### Lapozás

```text
/api/books?page=2
```

### Elemek számának meghatározása

```text
/api/books?limit=10
```

---

# 9. Szűrés

Tegyük fel, hogy csak egy adott szerző könyveit szeretnénk.

Kérés:

```text
GET /api/books?author=Gárdonyi
```

Express:

```javascript
app.get('/api/books', (req, res) => {
    const author = req.query.author;

    console.log(author);

    // adatbázis lekérdezése
});
```

A backend ez alapján például:

```text
WHERE author = 'Gárdonyi'
```

feltételt alkalmazhat az adatbázisban.

---

# 10. Keresés

Például:

```text
GET /api/books?search=Egri
```

Expressben:

```javascript
app.get('/api/books', (req, res) => {
    const search = req.query.search;

    // keresés a könyvek között
});
```

A `search` értéke:

```text
Egri
```

---

# 11. Lapozás – pagination

Nagy adathalmaz esetén nem célszerű egyszerre több ezer rekordot visszaküldeni.

Használhatunk például:

```text
/api/books?page=2&limit=10
```

Ez jelentheti:

```text
page  = 2
limit = 10
```

Express:

```javascript
app.get('/api/books', (req, res) => {
    const page = Number(req.query.page);
    const limit = Number(req.query.limit);

    console.log(page);
    console.log(limit);
});
```

A backend ezután például a 2. oldal 10 elemét kérheti le az adatbázisból.

---

# 12. Rendezés

Például:

```text
/api/books?sort=title
```

vagy:

```text
/api/books?sort=price
```

Expressben:

```javascript
app.get('/api/books', (req, res) => {
    const sort = req.query.sort;

    // rendezés sort alapján
});
```

Akár az irányt is megadhatjuk:

```text
/api/books?sort=price&order=desc
```

Ekkor:

```javascript
req.query.sort;
```

értéke:

```text
price
```

és:

```javascript
req.query.order;
```

értéke:

```text
desc
```

---

# 13. Többféle szűrés együtt

Például:

```text
/api/books?author=Gárdonyi&year=1899&sort=title
```

Három query paraméterünk van:

```text
author = Gárdonyi
year   = 1899
sort   = title
```

Express:

```javascript
app.get('/api/books', (req, res) => {
    const author = req.query.author;
    const year = Number(req.query.year);
    const sort = req.query.sort;
});
```

---

# 14. Query paraméterek opcionálisak

A query paraméterek általában **nem kötelezőek**.

Például ugyanaz az endpoint működhet így:

```text
/api/books
```

vagy:

```text
/api/books?author=Gárdonyi
```

vagy:

```text
/api/books?author=Gárdonyi&sort=title
```

Ezért a kódban gyakran ellenőrizni kell, hogy érkezett-e paraméter.

```javascript
app.get('/api/books', (req, res) => {
    const author = req.query.author;

    if (author) {
        // szűrés szerző szerint
    } else {
        // összes könyv
    }
});
```

---

# 15. Alapértelmezett érték

Használhatunk alapértelmezett értéket is.

Például:

```javascript
app.get('/api/books', (req, res) => {
    const page = Number(req.query.page) || 1;
    const limit = Number(req.query.limit) || 10;
});
```

Ha a kliens nem küldi:

```text
page
```

akkor:

```text
page = 1
```

Ha nem küldi:

```text
limit
```

akkor:

```text
limit = 10
```

---

# 16. Query paraméterek és URL-kódolás

A query paraméterekben speciális karakterek is előfordulhatnak.

Például:

```text
/api/books?author=Gárdonyi Géza
```

A böngésző vagy HTTP-kliens megfelelően URL-kódolhatja ezeket.

Például szóköz helyett:

```text
%20
```

jelenhet meg.

```text
/api/books?author=G%C3%A1rdonyi%20G%C3%A9za
```

Az Express a feldolgozás során már a dekódolt értéket adja:

```javascript
req.query.author;
```

---

# 17. Query paraméterek használata `fetch` segítségével

Frontendről például:

```javascript
fetch('/api/books?author=Gárdonyi&year=1899');
```

A backend:

```javascript
app.get('/api/books', (req, res) => {
    const author = req.query.author;
    const year = req.query.year;

    console.log(author);
    console.log(year);
});
```

---

# 18. Query paraméterek használata URLSearchParams segítségével

JavaScriptben kényelmesebb lehet az `URLSearchParams`.

```javascript
const params = new URLSearchParams();

params.append('author', 'Gárdonyi');
params.append('year', '1899');

fetch(`/api/books?${params}`);
```

Ez létrehozza a megfelelő query stringet.

---

# 19. Query paraméterek validálása

A query paraméterek is a kliens által küldött adatok, ezért ezeket is **validálni kell**.

Például:

```javascript
app.get('/api/books', (req, res) => {
    const page = Number(req.query.page);

    if (!Number.isInteger(page) || page < 1) {
        return res.status(400).json({
            message: 'A page értéke pozitív egész szám kell legyen.',
        });
    }

    // további feldolgozás
});
```

Így például:

```text
/api/books?page=2
```

elfogadható, míg:

```text
/api/books?page=abc
```

hibás kérés lehet.

---

# 20. Query paraméterek REST API-ban

REST API esetén a query paramétereket általában nem az erőforrás azonosítására használjuk, hanem annak **lekérdezését módosítjuk velük**.

Például:

```text
GET /api/books
```

→ minden könyv.

```text
GET /api/books?author=Gárdonyi
```

→ csak Gárdonyi könyvei.

```text
GET /api/books?sort=title
```

→ könyvek cím szerint rendezve.

```text
GET /api/books?page=2&limit=10
```

→ a második oldal 10 könyve.

Ezzel szemben:

```text
GET /api/books/15
```

→ egy **konkrét könyv**.

---

# 21. Egy komplett példa

Nézzünk egy egyszerűbb könyves API-t:

```javascript
app.get('/api/books', (req, res) => {
    const search = req.query.search;
    const author = req.query.author;
    const page = Number(req.query.page) || 1;
    const limit = Number(req.query.limit) || 10;

    console.log('Keresés:', search);
    console.log('Szerző:', author);
    console.log('Oldal:', page);
    console.log('Limit:', limit);

    res.json({
        search,
        author,
        page,
        limit,
    });
});
```

Ha ezt küldjük:

```text
GET /api/books?search=Egri&author=Gárdonyi&page=2&limit=10
```

akkor:

```javascript
req.query;
```

nagyjából:

```javascript
{
    search: "Egri",
    author: "Gárdonyi",
    page: "2",
    limit: "10"
}
```

A `Number()` után:

```javascript
page;
```

értéke:

```text
2
```

és:

```javascript
limit;
```

értéke:

```text
10
```

---

# 22. Route paraméter + query paraméter együtt

A kettő természetesen együtt is használható.

Például:

```text
/api/authors/5/books?page=2&limit=10
```

Itt:

```text
5
```

egy route paraméter:

```javascript
req.params.authorId;
```

míg:

```text
page=2
limit=10
```

query paraméterek:

```javascript
req.query.page;
req.query.limit;
```

Express:

```javascript
app.get('/api/authors/:authorId/books', (req, res) => {
    const authorId = req.params.authorId;
    const page = req.query.page;
    const limit = req.query.limit;
});
```

Ez egy nagyon tipikus REST API-s megoldás.

---

# 23. A legfontosabb különbség

Érdemes ezt megjegyezni:

```text
                 URL
                  │
        ┌─────────┴──────────┐
        │                    │
        ▼                    ▼
Route paraméter         Query paraméter
        │                    │
        ▼                    ▼
 /books/15          /books?page=2
        │                    │
        ▼                    ▼
req.params           req.query
```

### Route paraméter

Általában:

> **Melyik erőforrásról van szó?**

```text
/api/books/15
```

### Query paraméter

Általában:

> **Hogyan szeretném lekérni az erőforrást vagy a kollekciót?**

```text
/api/books?author=Gárdonyi&sort=title
```

---

# Összefoglalás

A **query paraméterek** az URL `?` karaktere után található név–érték párok:

```text
/api/books?author=Gárdonyi&sort=title&page=2
```

Expressben a:

```javascript
req.query;
```

objektumból érhetők el.

Például:

```javascript
const author = req.query.author;
const sort = req.query.sort;
const page = Number(req.query.page);
```

A leggyakoribb felhasználási területeik:

- **keresés:** `?search=Egri`
- **szűrés:** `?author=Gárdonyi`
- **rendezés:** `?sort=title`
- **lapozás:** `?page=2`
- **rekordszám korlátozása:** `?limit=10`
- **több feltétel kombinálása:** `?author=Gárdonyi&sort=title&page=2`

A legfontosabb gondolat:

> **A route paraméter általában egy konkrét erőforrást azonosít, a query paraméter pedig azt szabályozza, hogy hogyan szeretnénk az erőforrásokat lekérni.**
