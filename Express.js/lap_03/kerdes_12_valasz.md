# Mit lehet tudni a `res objektumról`, és milyen adattagjai vannak?

A **`res`** (Response) objektum az **Express.js** egyik legfontosabb objektuma. Feladata, hogy **a szerver válaszát elküldje a kliensnek** (böngészőnek, mobilalkalmazásnak vagy más HTTP kliensnek).

Egyszerűen megfogalmazva:

> A **`res` objektum** a HTTP válasz reprezentációja, amelynek segítségével beállíthatjuk a státuszkódot, a fejléceket, a cookie-kat, valamint elküldhetünk HTML-t, JSON-t, fájlokat vagy egyéb tartalmat.

---

# Hol találkozunk vele?

A `res` objektum a request handler függvény **második paramétere**.

```javascript
app.get('/', (req, res) => {
    res.send('Hello Express!');
});
```

---

# A `res` objektum felépítése

```text
HTTP kérés
      │
      ▼
Express
      │
      ▼
res objektum
│
├── status()
├── send()
├── json()
├── sendFile()
├── download()
├── redirect()
├── render()
├── set()
├── cookie()
├── clearCookie()
├── end()
└── ...
```

**Fontos megjegyzés:** A `res` objektumban elsősorban **metódusokat** használunk. Bár vannak tulajdonságai (például `statusCode` vagy `headersSent`), a mindennapi Express fejlesztés során szinte mindig a metódusait hívjuk meg.

---

# A legfontosabb metódusok

## `res.send()`

Tetszőleges választ küld.

```javascript
res.send('Hello!');
```

Válasz:

```text
Hello!
```

Objektum esetén:

```javascript
res.send({
    title: 'Node.js',
});
```

Az Express ezt automatikusan JSON formátumban küldi el.

---

## `res.json()`

JSON választ küld.

```javascript
res.json({
    title: 'Express',

    author: 'Péter',
});
```

Válasz:

```json
{
    "title": "Express",
    "author": "Péter"
}
```

Automatikusan beállítja:

```text
Content-Type: application/json
```

---

## `res.status()`

HTTP státuszkód beállítása.

```javascript
res.status(404);
```

Általában más metódussal együtt használjuk:

```javascript
res.status(404).send('Nem található');
```

vagy

```javascript
res.status(500).json({
    error: 'Szerverhiba',
});
```

---

## `res.sendStatus()`

Csak státuszkódot küld.

```javascript
res.sendStatus(404);
```

vagy

```javascript
res.sendStatus(204);
```

---

## `res.end()`

Lezárja a választ.

```javascript
res.end();
```

Ritkábban használjuk, mert a `send()` és a `json()` automatikusan lezárja a választ.

---

## `res.set()`

HTTP fejléc beállítása.

```javascript
res.set(
    'Content-Type',

    'text/plain',
);
```

Több fejléc:

```javascript
res.set({
    'Cache-Control': 'no-cache',

    'X-Version': '1.0',
});
```

---

## `res.get()`

Egy korábban beállított fejléc lekérdezése.

```javascript
res.get('Content-Type');
```

---

## `res.type()`

A válasz MIME-típusának beállítása.

```javascript
res.type('html');
```

vagy

```javascript
res.type('json');
```

---

## `res.redirect()`

Átirányítás.

```javascript
res.redirect('/login');
```

Vagy külső oldalra:

```javascript
res.redirect('https://example.com');
```

---

## `res.sendFile()`

Fájl küldése.

```javascript
import path from 'node:path';

res.sendFile(path.resolve('public/index.html'));
```

Használható HTML, CSS, JavaScript vagy képfájlok kiszolgálására is.

---

## `res.download()`

Fájl letöltésének kezdeményezése.

```javascript
res.download('files/manual.pdf');
```

---

## `res.render()`

Sablonmotor használata esetén HTML oldal generálása.

Például EJS-sel:

```javascript
res.render('books', {
    books,
});
```

---

## `res.cookie()`

Cookie létrehozása.

```javascript
res.cookie(
    'user',

    'Peter',
);
```

Lejárati idővel:

```javascript
res.cookie(
    'token',

    'abc123',

    {
        maxAge: 3600000,
    },
);
```

---

## `res.clearCookie()`

Cookie törlése.

```javascript
res.clearCookie('token');
```

---

# A legfontosabb tulajdonságok

## `res.statusCode`

Az aktuális HTTP státuszkód.

```javascript
console.log(res.statusCode);
```

Példa:

```text
200
```

---

## `res.headersSent`

Igaz, ha a válasz fejlécei már elküldésre kerültek.

```javascript
if (!res.headersSent) {
    res.send('OK');
}
```

---

## `res.locals`

Ideiglenes adatok tárolására szolgál egy kérés élettartama alatt.

```javascript
res.locals.user = {
    name: 'Péter',
};
```

Később middleware-ek vagy sablonok is elérhetik ezt az adatot.

---

# Gyakori példák

## HTML küldése

```javascript
app.get('/', (req, res) => {
    res.send('<h1>Hello</h1>');
});
```

---

## JSON küldése

```javascript
app.get('/books', (req, res) => {
    res.json([
        {
            id: 1,

            title: 'Node.js',
        },
    ]);
});
```

---

## 404-es hiba

```javascript
app.use((req, res) => {
    res.status(404).send('Az oldal nem található.');
});
```

---

## JSON hiba

```javascript
res.status(400).json({
    error: 'Hibás kérés.',
});
```

---

## Átirányítás

```javascript
app.get('/admin', (req, res) => {
    res.redirect('/login');
});
```

---

# A `res` objektum és a HTTP válasz kapcsolata

```text
Request Handler

      │

      ▼

res objektum

      │

      ├── status()

      ├── json()

      ├── send()

      ├── redirect()

      ├── sendFile()

      └── cookie()

      │

      ▼

HTTP Response

      │

      ▼

Böngésző
```

---

# A legfontosabb metódusok összefoglalása

| Metódus             | Feladat                    |
| ------------------- | -------------------------- |
| `res.send()`        | Tetszőleges válasz küldése |
| `res.json()`        | JSON válasz küldése        |
| `res.status()`      | HTTP státuszkód beállítása |
| `res.sendStatus()`  | Csak státuszkód küldése    |
| `res.end()`         | A válasz lezárása          |
| `res.set()`         | HTTP fejléc beállítása     |
| `res.get()`         | HTTP fejléc lekérdezése    |
| `res.type()`        | MIME-típus beállítása      |
| `res.sendFile()`    | Fájl küldése               |
| `res.download()`    | Fájl letöltése             |
| `res.redirect()`    | Átirányítás                |
| `res.render()`      | HTML generálása sablonból  |
| `res.cookie()`      | Cookie létrehozása         |
| `res.clearCookie()` | Cookie törlése             |

---

# A legfontosabb tulajdonságok

| Tulajdonság       | Leírás                                   |
| ----------------- | ---------------------------------------- |
| `res.statusCode`  | Az aktuális HTTP státuszkód              |
| `res.headersSent` | A fejlécek elküldésre kerültek-e         |
| `res.locals`      | Ideiglenes adatok tárolása a kérés során |

---

# Összefoglalás

A **`res` (Response)** objektum az Express.js-ben a szerver HTTP válaszát képviseli. Segítségével küldhetünk egyszerű szöveget (`res.send()`), JSON adatot (`res.json()`), HTML fájlokat (`res.sendFile()`), átirányítást (`res.redirect()`), valamint beállíthatjuk a HTTP státuszkódot (`res.status()`), a válasz fejléceit (`res.set()`), vagy cookie-kat (`res.cookie()`). A `res` objektum elsősorban **metódusokat** biztosít, amelyek a HTTP válasz felépítését és elküldését végzik. Emellett rendelkezik néhány fontos tulajdonsággal is, például a `statusCode`, a `headersSent` és a `locals`, amelyek a válasz állapotáról és a kérés feldolgozása során használt ideiglenes adatokról adnak információt.
