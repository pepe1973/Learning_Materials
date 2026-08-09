# Mi a feladata a `const router.route('/').get();` utasításnak?

A

```javascript
const router = express.Router();

router.route("/").get(...);
```

utasítás feladata, hogy **egy adott útvonalhoz (route-hoz) több HTTP metódust kapcsoljunk egyetlen helyen**.

Másképpen fogalmazva:

> **A `router.route()` egy útvonalat hoz létre, amelyhez láncolva (`chaining`) több HTTP metódus (`GET`, `POST`, `PUT`, `DELETE`, stb.) is hozzárendelhető.**

Ez különösen akkor hasznos, ha ugyanazt az URL-t többféle HTTP metódussal is szeretnénk kezelni.

---

# A szintaxis

```javascript
router.route(path);
```

Ez egy **Route objektumot** ad vissza.

Erre a Route objektumra ezután láncolhatók a különböző HTTP metódusok:

```javascript
router
    .route("/")
    .get(...)
    .post(...)
    .put(...)
    .delete(...);
```

---

# Mi történik a háttérben?

Amikor ezt írjuk:

```javascript
router.route('/').get(handler);
```

az gyakorlatilag ugyanaz, mint:

```javascript
router.get('/', handler);
```

A két megoldás működésében nincs különbség.

---

# Egyszerű példa

```javascript
router.route('/').get((req, res) => {
    res.send('Könyvek listája');
});
```

Ez ugyanaz, mint:

```javascript
router.get('/', (req, res) => {
    res.send('Könyvek listája');
});
```

---

# Miért használjuk mégis a `route()` metódust?

Mert ugyanahhoz az URL-hez gyakran több HTTP metódus is tartozik.

Például:

| HTTP metódus | URL      | Feladat              |
| ------------ | -------- | -------------------- |
| GET          | `/books` | Könyvek listája      |
| POST         | `/books` | Új könyv létrehozása |

A `route()` segítségével ezek egy helyen maradhatnak.

---

# Példa

```javascript
router
    .route('/')
    .get((req, res) => {
        res.send('Könyvek listája');
    })
    .post((req, res) => {
        res.send('Új könyv');
    });
```

---

# Ennek megfelelő külön írt változata

```javascript
router.get('/', (req, res) => {
    res.send('Könyvek listája');
});

router.post('/', (req, res) => {
    res.send('Új könyv');
});
```

A működés ugyanaz.

---

# Még több metódus

```javascript
router
    .route('/:id')
    .get((req, res) => {
        res.send('Egy könyv');
    })
    .put((req, res) => {
        res.send('Könyv módosítva');
    })
    .delete((req, res) => {
        res.send('Könyv törölve');
    });
```

---

# Mi történik?

```text
GET /books/15
        │
        ▼
route("/:id")
        │
        ▼
.get()
```

---

```text
PUT /books/15
        │
        ▼
route("/:id")
        │
        ▼
.put()
```

---

```text
DELETE /books/15
        │
        ▼
route("/:id")
        │
        ▼
.delete()
```

Ugyanaz az útvonal (`/:id`) különböző HTTP metódusokkal más-más kezelőfüggvényt hív meg.

---

# REST API-ban ez különösen hasznos

Egy tipikus `books` erőforrás esetén:

```javascript
router.route('/').get(getAllBooks).post(createBook);

router.route('/:id').get(getBook).put(updateBook).delete(deleteBook);
```

Ez jól tükrözi a CRUD műveleteket.

| HTTP   | CRUD   | Route        |
| ------ | ------ | ------------ |
| GET    | Read   | `/books`     |
| POST   | Create | `/books`     |
| GET    | Read   | `/books/:id` |
| PUT    | Update | `/books/:id` |
| DELETE | Delete | `/books/:id` |

---

# `route()` és `Router()` kapcsolata

```text
express.Router()

        │

        ▼

router

        │

        ▼

route("/")

        │

        ▼

GET
POST
PUT
DELETE
```

A `Router` kezeli az útvonalakat, a `route()` pedig egy adott útvonalhoz tartozó HTTP metódusokat fogja össze.

---

# Mikor érdemes használni?

### Jó választás

Ha ugyanahhoz az URL-hez több HTTP metódus tartozik:

```javascript
router
    .route("/users")
    .get(...)
    .post(...);
```

---

### Kevésbé hasznos

Ha csak egyetlen metódus van:

```javascript
router.get("/about", ...);
```

Ebben az esetben a `route()` használata nem ad különösebb előnyt.

---

# `router.get()` vagy `router.route()`?

| `router.get()`           | `router.route()`        |
| ------------------------ | ----------------------- |
| Egyszerűbb               | Strukturáltabb          |
| Egy metódushoz ideális   | Több metódushoz ideális |
| Rövidebb                 | Jobban csoportosít      |
| Kis projektekben gyakori | REST API-kban gyakori   |

---

# Ajánlott REST API példa

```javascript
import express from 'express';

const router = express.Router();

router
    .route('/')
    .get((req, res) => {
        res.send('Összes könyv');
    })
    .post((req, res) => {
        res.send('Új könyv');
    });

router
    .route('/:id')
    .get((req, res) => {
        res.send('Egy könyv');
    })
    .put((req, res) => {
        res.send('Könyv módosítva');
    })
    .delete((req, res) => {
        res.send('Könyv törölve');
    });

export default router;
```

---

# Összefoglalás

A `router.route()` metódus egy **Route objektumot** hoz létre egy adott útvonalhoz, amelyre láncolva több HTTP metódus (`get()`, `post()`, `put()`, `patch()`, `delete()`) is definiálható. Funkcionálisan ugyanazt tudja, mint a külön-külön meghívott `router.get()` vagy `router.post()` metódusok, de áttekinthetőbbé teszi a kódot, mert egy URL-hez tartozó összes művelet egy helyen szerepel. Ezért a `router.route()` különösen ajánlott **REST API-k** fejlesztésekor, ahol ugyanazt az erőforrást több különböző HTTP metódussal kezeljük.
