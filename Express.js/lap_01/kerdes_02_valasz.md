# Miért jobb használni az `Express.js`-t, mint a `node:http` modult?

A **`node:http`** modul és az **Express.js** ugyanarra a célra használható: HTTP szerverek készítésére. A különbség az, hogy a `node:http` egy **alacsony szintű (low-level)** API, míg az Express.js egy **magas szintű (high-level) webes keretrendszer**, amely számos gyakori feladatot leegyszerűsít.

Egyszerűen fogalmazva:

- **`node:http`** → minden részletet nekünk kell megírni.
- **Express.js** → a gyakori feladatok nagy részét készen biztosítja.

---

# Összehasonlítás

| Tulajdonság                  | `node:http` | Express.js |
| ---------------------------- | ----------- | ---------- |
| HTTP szerver készítése       | ✔️          | ✔️         |
| Routing                      | Kézzel      | Beépített  |
| Middleware                   | Nincs       | ✔️         |
| Statikus fájlok kiszolgálása | Kézzel      | ✔️         |
| JSON válasz                  | Kézzel      | ✔️         |
| URL-paraméterek kezelése     | Kézzel      | ✔️         |
| Query paraméterek kezelése   | Kézzel      | ✔️         |
| Űrlapadatok kezelése         | Kézzel      | ✔️         |
| Kód mennyisége               | Több        | Kevesebb   |
| Nagy projektek támogatása    | Nehézkes    | Kiváló     |

---

# 1. Egyszerűbb routing

## `node:http`

```javascript
import http from 'node:http';

const server = http.createServer((req, res) => {
    if (req.url === '/') {
        res.end('Főoldal');
    } else if (req.url === '/books') {
        res.end('Könyvek');
    } else {
        res.statusCode = 404;

        res.end('Nem található');
    }
});

server.listen(3000);
```

Minden útvonalat kézzel kell ellenőrizni.

---

## Express.js

```javascript
app.get('/', (req, res) => {
    res.send('Főoldal');
});

app.get('/books', (req, res) => {
    res.send('Könyvek');
});
```

Sokkal olvashatóbb.

---

# 2. Kevesebb kód

Node.js:

```javascript
res.writeHead(200, {
    'Content-Type': 'text/plain',
});

res.end('Hello');
```

Express:

```javascript
res.send('Hello');
```

Ugyanaz az eredmény, jóval kevesebb kóddal.

---

# 3. Statikus fájlok kiszolgálása

## `node:http`

Külön meg kell írni:

- fájl beolvasása;
- MIME típus meghatározása;
- hibakezelés.

Akár több tucat sor kód is lehet.

---

## Express

```javascript
app.use(express.static('public'));
```

Ezzel a `public` mappa HTML, CSS, JavaScript, képek és egyéb statikus fájljai automatikusan elérhetők.

---

# 4. URL-paraméterek

## `node:http`

```javascript
/books/25
```

A `25` érték kinyerését nekünk kell megoldani.

---

## Express

```javascript
app.get('/books/:id', (req, res) => {
    console.log(req.params.id);
});
```

A paraméter automatikusan elérhető.

---

# 5. Query paraméterek

URL:

```text
/books?page=2&sort=asc
```

Node.js esetén manuálisan kell feldolgozni az URL-t.

Expressben:

```javascript
console.log(req.query.page);
```

Egyszerű és közvetlen.

---

# 6. JSON válasz

Node.js:

```javascript
res.setHeader('Content-Type', 'application/json');

res.end(JSON.stringify(book));
```

Express:

```javascript
res.json(book);
```

---

# 7. Middleware támogatás

A middleware-ek olyan függvények, amelyek a kérés feldolgozása előtt vagy után futnak.

```text
HTTP kérés

      │

      ▼

Middleware

      │

      ▼

Request Handler

      │

      ▼

HTTP válasz
```

Express:

```javascript
app.use((req, res, next) => {
    console.log('Új kérés.');

    next();
});
```

`node:http` használatával ehhez saját megoldást kellene készíteni.

---

# 8. Router

Nagy projektekben a route-ok külön fájlokba szervezhetők.

```text
routes/

    books.js

    users.js

    admin.js
```

Ez átláthatóbbá teszi az alkalmazást.

---

# 9. Hibakezelés

Expressben központi hibakezelő middleware készíthető.

```javascript
app.use((err, req, res, next) => {
    res.status(500).send('Szerverhiba');
});
```

Node.js-ben ezt nekünk kell felépíteni.

---

# 10. Bővíthetőség

Az Expresshez rengeteg middleware érhető el, például:

- hitelesítés;
- naplózás;
- fájlfeltöltés;
- cookie-kezelés;
- session-kezelés;
- biztonsági fejlécek.

Ezek gyakran néhány sorral integrálhatók.

---

# Kódméret összehasonlítása

### `node:http`

```text
Routing

↓

Statikus fájlok

↓

Body feldolgozás

↓

Hibakezelés

↓

JSON

↓

Saját kód
```

---

### Express.js

```text
Routing

↓

Middleware

↓

Router

↓

JSON

↓

Statikus fájlok

↓

Néhány sor kód
```

---

# Mikor elegendő a `node:http`?

A `node:http` jó választás lehet, ha:

- a Node.js működését szeretnéd mélyebben megérteni;
- nagyon egyszerű HTTP szervert készítesz;
- nincs szükség routingra vagy middleware-ekre;
- tanulási célból szeretnéd látni, mi történik az Express "mögött".

---

# Mikor érdemes Express.js-t használni?

Az Express.js ajánlott, ha:

- webalkalmazást fejlesztesz;
- REST API-t készítesz;
- adatbázissal dolgozol;
- sok útvonalat kezelsz;
- statikus fájlokat szolgálsz ki;
- nagyobb vagy hosszabb távon karbantartandó projektet építesz.

---

# Összefoglalás

A **`node:http`** modul a Node.js alapvető HTTP eszköze, amely teljes irányítást biztosít a szerver működése felett, ugyanakkor sok ismétlődő feladatot kézzel kell megvalósítani. Az **Express.js** erre a modulra épülő webes keretrendszer, amely beépített útvonalkezelést, middleware-rendszert, egyszerű válaszküldést, statikus fájlok kiszolgálását és számos egyéb kényelmi funkciót kínál. Ennek köszönhetően az alkalmazások rövidebb, áttekinthetőbb és könnyebben karbantartható kóddal készíthetők el, ezért a legtöbb valós webalkalmazás és REST API fejlesztéséhez az Express.js használata a praktikusabb választás.
