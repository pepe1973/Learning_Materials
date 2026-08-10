# Mit lehet tudni a `Response objektumról`?

A **Response objektum** a backend oldalon a kliensnek küldendő **HTTP-válasz összeállítására és elküldésére** szolgál.

Express.js esetén a Response objektumot általában **`res`** változónévvel használjuk:

```javascript
app.get('/api/books', (req, res) => {
    // res → Response objektum
});
```

Egyszerűen:

> **A Request (`req`) a kliens kérését tartalmazza, a Response (`res`) pedig segítségével a szerver elkészíti és elküldi a választ.**

---

# 1. Request és Response kapcsolata

Egy HTTP-kommunikációban:

```text
KLIENS
   │
   │ HTTP Request
   ▼
SZERVER
   │
   │ HTTP Response
   ▼
KLIENS
```

Expressben:

```text
Request  → req
Response → res
```

Egy route-ban általában mindkettő rendelkezésünkre áll:

```javascript
app.get('/api/books', (req, res) => {
    // req → beérkező kérés
    // res → válasz küldése
});
```

---

# 2. Egy egyszerű Response

A legegyszerűbb válasz például:

```javascript
app.get('/', (req, res) => {
    res.send('Hello World!');
});
```

Ha a kliens meghívja:

```text
GET /
```

akkor a szerver:

```text
Hello World!
```

tartalmú választ küld.

A `res.send()` tehát elküldi a választ a kliensnek.

---

# 3. `res.send()`

A `res.send()` általános célú válasz küldésére használható.

Például:

```javascript
app.get('/hello', (req, res) => {
    res.send('Üdvözöllek!');
});
```

HTML-t is küldhetünk:

```javascript
app.get('/page', (req, res) => {
    res.send('<h1>Üdvözöllek!</h1>');
});
```

---

# 4. `res.json()`

REST API-k esetében az egyik legfontosabb metódus a:

```javascript
res.json();
```

Segítségével JSON formátumú választ küldhetünk.

Például:

```javascript
app.get('/api/books', (req, res) => {
    res.json({
        id: 15,
        title: 'Egri csillagok',
        author: 'Gárdonyi Géza',
    });
});
```

A kliens JSON-adatot kap:

```json
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

Több objektumot is küldhetünk:

```javascript
res.json([
    {
        id: 1,
        title: 'Egri csillagok',
    },
    {
        id: 2,
        title: 'Tüskevár',
    },
]);
```

---

# 5. `res.status()`

A HTTP-válasz **státuszkódját** a:

```javascript
res.status();
```

metódussal állíthatjuk be.

Például:

```javascript
res.status(200);
```

A `200` jelentése:

> A kérés sikeresen feldolgozva.

Gyakran összekapcsoljuk más metódussal:

```javascript
res.status(200).json({
    message: 'Sikeres lekérdezés',
});
```

---

# 6. Gyakori státuszkódok

Például:

```javascript
res.status(200);
```

→ sikeres kérés

```javascript
res.status(201);
```

→ sikeres erőforrás-létrehozás

```javascript
res.status(400);
```

→ hibás klienskérés

```javascript
res.status(401);
```

→ nincs megfelelő hitelesítés

```javascript
res.status(403);
```

→ hozzáférés megtagadva

```javascript
res.status(404);
```

→ az erőforrás nem található

```javascript
res.status(500);
```

→ szerveroldali hiba

---

# 7. `res.status().json()`

REST API-kban nagyon gyakori forma:

```javascript
res.status(200).json({
    message: 'Sikeres lekérdezés',
});
```

Vagy létrehozáskor:

```javascript
res.status(201).json({
    message: 'A könyv létrejött',
    book: newBook,
});
```

Hiba esetén:

```javascript
res.status(404).json({
    message: 'A könyv nem található',
});
```

---

# 8. `res.sendStatus()`

Egyszerű esetben használhatjuk a:

```javascript
res.sendStatus();
```

metódust is.

Például:

```javascript
res.sendStatus(404);
```

Ez egy `404` státuszkódot küld vissza.

Hasonlóan:

```javascript
res.sendStatus(200);
```

vagy:

```javascript
res.sendStatus(201);
```

Ha azonban saját JSON-hibaüzenetet szeretnénk küldeni, akkor inkább:

```javascript
res.status(404).json({
    message: 'A könyv nem található',
});
```

---

# 9. `res.set()`

HTTP-fejléceket is beállíthatunk.

Például:

```javascript
res.set('X-Custom-Header', 'Hello');
```

Több fejlécet:

```javascript
res.set({
    'X-App-Version': '1.0',
    'X-Author': 'Peter',
});
```

Ez akkor hasznos, amikor a válaszhoz saját vagy speciális HTTP-fejléceket szeretnénk hozzáadni.

---

# 10. `res.header()`

A:

```javascript
res.header();
```

szintén használható fejléc beállítására.

Például:

```javascript
res.header('X-Custom-Header', 'Hello');
```

Gyakorlatilag az Expressben a `res.set()` egyik megfelelője.

---

# 11. `res.type()`

A válasz tartalomtípusát is beállíthatjuk:

```javascript
res.type('json');
```

vagy:

```javascript
res.type('html');
```

Például:

```javascript
app.get('/data', (req, res) => {
    res.type('json');

    res.send({
        name: 'Péter',
    });
});
```

A `Content-Type` fejléc beállítását az Express sok esetben automatikusan kezeli, például `res.json()` használatakor.

---

# 12. `res.redirect()`

A szerver egy másik URL-re is átirányíthatja a klienst.

```javascript
res.redirect('/login');
```

Például:

```javascript
app.get('/old-page', (req, res) => {
    res.redirect('/new-page');
});
```

A böngésző ezután a `/new-page` címet fogja megnyitni.

---

# 13. `res.sendFile()`

Fájlt is küldhetünk a kliensnek:

```javascript
res.sendFile('/path/to/file.pdf');
```

Például egy HTML-fájlt:

```javascript
res.sendFile('/path/to/index.html');
```

Gyakran használják statikus fájlok vagy letölthető dokumentumok kiszolgálására.

---

# 14. `res.download()`

Fájl letöltését is kezdeményezhetjük:

```javascript
res.download('/files/book.pdf');
```

A böngésző ezt letöltendő fájlként kezelheti.

---

# 15. `res.end()`

A:

```javascript
res.end();
```

lezárja a HTTP-választ.

Például:

```javascript
app.get('/test', (req, res) => {
    res.end();
});
```

Ez üres választ küldhet.

A legtöbb egyszerű Express alkalmazásban inkább:

```javascript
res.send();
```

vagy:

```javascript
res.json();
```

használata jellemző.

---

# 16. Cookie küldése

Cookie-t is beállíthatunk:

```javascript
res.cookie('username', 'Peter');
```

Ehhez Expressben nincs szükség feltétlenül `cookie-parser` middleware-re a cookie **küldéséhez**.

Például:

```javascript
app.get('/login', (req, res) => {
    res.cookie('userId', '15');

    res.json({
        message: 'Cookie beállítva',
    });
});
```

A cookie a HTTP-válasz fejlécében kerül továbbításra.

---

# 17. Cookie törlése

Cookie törlésére:

```javascript
res.clearCookie('userId');
```

Például:

```javascript
app.get('/logout', (req, res) => {
    res.clearCookie('userId');

    res.json({
        message: 'Kijelentkezés sikeres',
    });
});
```

---

# 18. `res.render()`

Ha template engine-t használunk, például **EJS**-t, akkor HTML-oldalt is renderelhetünk:

```javascript
res.render('books', {
    books: books,
});
```

Például:

```javascript
app.get('/books', (req, res) => {
    const books = [
        {
            title: 'Egri csillagok',
        },
        {
            title: 'Tüskevár',
        },
    ];

    res.render('books', {
        books: books,
    });
});
```

Ilyenkor az EJS sablonból generált HTML kerül vissza a klienshez.

---

# 19. Egy Response többféle tartalmat küldhet

A Response objektum segítségével különböző tartalmakat küldhetünk.

```text
Response
   │
   ├── szöveg
   │     └── res.send()
   │
   ├── JSON
   │     └── res.json()
   │
   ├── HTML
   │     └── res.send() / res.render()
   │
   ├── fájl
   │     └── res.sendFile()
   │
   └── átirányítás
         └── res.redirect()
```

---

# 20. Egy teljes REST API példa

Nézzük meg egy könyv API esetén:

```javascript
app.get('/api/books', (req, res) => {
    const books = [
        {
            id: 1,
            title: 'Egri csillagok',
        },
        {
            id: 2,
            title: 'Tüskevár',
        },
    ];

    res.status(200).json(books);
});
```

Egy konkrét könyvnél:

```javascript
app.get('/api/books/:id', (req, res) => {
    const id = req.params.id;

    const book = {
        id: id,
        title: 'Egri csillagok',
    };

    res.status(200).json(book);
});
```

Ha nem találjuk:

```javascript
app.get('/api/books/:id', (req, res) => {
    const book = null;

    if (!book) {
        return res.status(404).json({
            message: 'A könyv nem található',
        });
    }

    res.json(book);
});
```

Itt jól látható a Response objektum egyik legfontosabb szerepe:

```text
Adat + HTTP státuszkód + esetleg HTTP-fejlécek
                    ↓
                Response
                    ↓
                  Kliens
```

---

# 21. Fontos: a választ általában egyszer küldjük el

Egy HTTP-kéréshez egy HTTP-válasz tartozik.

Ezért például helytelen:

```javascript
app.get('/', (req, res) => {
    res.send('Hello');

    res.json({
        message: 'World',
    });
});
```

Az első `res.send()` már elküldi a választ.

Helyesen például:

```javascript
app.get('/', (req, res) => {
    res.json({
        message: 'Hello World',
    });
});
```

Hibakezelésnél ezért gyakran használjuk a `return`-t:

```javascript
if (!book) {
    return res.status(404).json({
        message: 'A könyv nem található',
    });
}
```

A `return` itt megakadályozza, hogy a függvény további része is lefusson.

---

# 22. Request és Response együtt

Egy Express route tipikusan így néz ki:

```javascript
app.get('/api/books/:id', (req, res) => {
    const id = req.params.id;

    const book = {
        id: id,
        title: 'Egri csillagok',
    };

    res.status(200).json(book);
});
```

A folyamat:

```text
                 KLIENS
                    │
                    │ GET /api/books/15
                    ▼
                  req
                    │
                    ▼
                  ROUTE
                    │
                    ▼
               Feldolgozás
                    │
                    ▼
                  res
                    │
                    │ 200 + JSON
                    ▼
                 KLIENS
```

---

# 23. A legfontosabb Response metódusok

Érdemes elsősorban ezeket megjegyezni:

| Metódus             | Feladat                              |
| ------------------- | ------------------------------------ |
| `res.send()`        | általános válasz küldése             |
| `res.json()`        | JSON-válasz küldése                  |
| `res.status()`      | HTTP-státuszkód beállítása           |
| `res.sendStatus()`  | státuszkód elküldése                 |
| `res.set()`         | HTTP-fejléc beállítása               |
| `res.get()`         | válasz fejlécének lekérdezése        |
| `res.redirect()`    | átirányítás                          |
| `res.sendFile()`    | fájl küldése                         |
| `res.download()`    | fájl letöltése                       |
| `res.render()`      | HTML renderelése template engine-nel |
| `res.cookie()`      | cookie beállítása                    |
| `res.clearCookie()` | cookie törlése                       |
| `res.end()`         | válasz lezárása                      |

---

# Összefoglalás

A **Response (`res`) objektum** segítségével a backend elkészíti és elküldi a HTTP-választ a kliensnek.

A legfontosabb műveletek:

```javascript
res.send();
res.json();
res.status();
res.sendStatus();
res.set();
res.redirect();
res.sendFile();
res.download();
res.render();
res.cookie();
res.clearCookie();
res.end();
```

REST API fejlesztésnél különösen fontos ez a kombináció:

```javascript
res.status(200).json(data);
```

vagy például:

```javascript
res.status(404).json({
    message: 'Az erőforrás nem található',
});
```

A **Request és Response objektumok együtt** alkotják az Express route-ok egyik legfontosabb alapját:

```text
HTTP Request
     ↓
   req
     ↓
  Route
     ↓
Controller / Service
     ↓
   res
     ↓
HTTP Response
     ↓
   Kliens
```

**Röviden:** `req` → _amit a kliens küld_, `res` → _amit a szerver visszaküld_.
