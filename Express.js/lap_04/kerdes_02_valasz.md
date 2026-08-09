# Mi a különbség az `app.use();` és az `app.set();` utasítás között?

Bár az **`app.use()`** és az **`app.set()`** metódusok neve hasonló, teljesen más célra szolgálnak az Express.js-ben.

- Az **`app.use()`** middleware-ek és route-ok regisztrálására szolgál.
- Az **`app.set()`** az alkalmazás konfigurációs beállításainak megadására szolgál.

---

# Az `app.use()` feladata

Az `app.use()` segítségével middleware-eket kapcsolhatunk az alkalmazáshoz.

## Szintaxis

```javascript
app.use([path], middleware);
```

---

## Példa: JSON feldolgozása

```javascript
app.use(express.json());
```

Jelentése:

> Minden beérkező kérés előtt fusson le az `express.json()` middleware.

---

## Példa: Statikus fájlok

```javascript
app.use(express.static('public'));
```

A `public` mappában található fájlok elérhetők lesznek a böngészőből.

---

## Saját middleware

```javascript
app.use((req, res, next) => {
    console.log(req.method);

    next();
});
```

Minden kérés előtt kiírja a HTTP metódust.

---

## Csak egy adott útvonalra

```javascript
app.use('/admin', authMiddleware);
```

Ez a middleware csak az `/admin` útvonalra érkező kéréseknél fut le.

---

# Az `app.set()` feladata

Az `app.set()` az Express alkalmazás **beállításait (settings)** módosítja.

## Szintaxis

```javascript
app.set(name, value);
```

---

# Példa: Port beállítása

```javascript
app.set('port', 3000);
```

Lekérés:

```javascript
console.log(app.get('port'));
```

---

# Példa: View engine

```javascript
app.set('view engine', 'ejs');
```

Ezután használható:

```javascript
res.render('index');
```

---

# Példa: A nézetek mappája

```javascript
app.set('views', './views');
```

---

# Példa: JSON formázása

```javascript
app.set('json spaces', 2);
```

Ezután a JSON válaszok szépen formázva jelennek meg.

---

# Hogyan működik?

## `app.use()`

```text
HTTP Request
      │
      ▼
app.use()
      │
      ▼
Middleware
      │
      ▼
Route Handler
```

---

## `app.set()`

```text
Alkalmazás indulása
        │
        ▼
app.set()
        │
        ▼
Express konfiguráció
        │
        ▼
Az alkalmazás működése
```

---

# Gyakori `app.set()` beállítások

| Beállítás       | Jelentése                         |
| --------------- | --------------------------------- |
| `"port"`        | Az alkalmazás portszáma           |
| `"view engine"` | A sablonmotor neve (pl. EJS, Pug) |
| `"views"`       | A sablonfájlok mappája            |
| `"json spaces"` | A JSON válaszok behúzása          |
| `"trust proxy"` | Proxy szerver használata          |
| `"etag"`        | ETag kezelés beállítása           |

---

# Gyakori `app.use()` használatok

| Middleware             | Feladata                     |
| ---------------------- | ---------------------------- |
| `express.json()`       | JSON feldolgozása            |
| `express.urlencoded()` | Űrlapadatok feldolgozása     |
| `express.static()`     | Statikus fájlok kiszolgálása |
| `cors()`               | CORS engedélyezése           |
| `helmet()`             | Biztonsági HTTP fejlécek     |
| `morgan()`             | Naplózás                     |

---

# Együtt használva

```javascript
import express from 'express';

const app = express();

// Beállítások
app.set('port', 3000);
app.set('view engine', 'ejs');

// Middleware-ek
app.use(express.json());
app.use(express.static('public'));

app.get('/', (req, res) => {
    res.render('index');
});

app.listen(app.get('port'));
```

Ebben a példában:

- az `app.set()` konfigurálja az alkalmazást;
- az `app.use()` middleware-eket regisztrál;
- a `listen()` az `app.set("port")` értékét használja.

---

# Összehasonlítás

| Tulajdonság                          | `app.use()` | `app.set()` |
| ------------------------------------ | ----------- | ----------- |
| Middleware regisztrálása             | ✔️          | ❌          |
| Route-ok előtti feldolgozás          | ✔️          | ❌          |
| Kérések kezelése                     | ✔️          | ❌          |
| Konfiguráció beállítása              | ❌          | ✔️          |
| Alkalmazás működésének testreszabása | ❌          | ✔️          |
| Kérésenként lefut                    | ✔️          | ❌          |
| Általában induláskor hívjuk meg      | ✔️          | ✔️          |

---

# Mikor melyiket használjuk?

**`app.use()`**, ha:

- middleware-t szeretnénk regisztrálni;
- statikus fájlokat szolgálunk ki;
- JSON vagy űrlapadatokat dolgozunk fel;
- naplózást, hitelesítést vagy más közös logikát szeretnénk futtatni minden vagy bizonyos kéréseknél.

**`app.set()`**, ha:

- az Express alkalmazás konfigurációját szeretnénk beállítani;
- megadjuk a sablonmotort (`view engine`);
- beállítjuk a nézetek mappáját (`views`);
- egyéb Express-beállításokat szeretnénk módosítani.

---

# Összefoglalás

Az **`app.use()`** és az **`app.set()`** különböző szerepet töltenek be az Express.js-ben. Az **`app.use()`** a HTTP kérések feldolgozási láncába kapcsol middleware-eket, amelyek minden vagy meghatározott útvonalakra érkező kérés előtt futnak le. Ezzel szemben az **`app.set()`** az Express alkalmazás konfigurációs beállításait kezeli, például a portszámot, a sablonmotort vagy a nézetek könyvtárát. Röviden: **`app.use()` a kérések feldolgozására, `app.set()` pedig az alkalmazás konfigurálására szolgál.**
