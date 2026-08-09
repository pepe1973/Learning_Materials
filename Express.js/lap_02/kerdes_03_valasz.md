# Mi a `const app = express();` utasítás feladata?

A

```javascript
const app = express();
```

utasítás feladata, hogy **létrehozzon egy új Express alkalmazást**, amely a webalkalmazás központi objektuma lesz.

Ez az `app` objektum kezeli:

- a HTTP kéréseket;
- az útvonalakat (route-okat);
- a middleware-eket;
- a válaszok küldését;
- a szerver indítását.

Egyszerűen megfogalmazva:

> Az **`app`** az Express alkalmazás "vezérlőközpontja".

---

# Mit jelent pontosan?

Az utasítás három részből áll:

```javascript
const app = express();
```

## 1. `const`

Konstans változót hoz létre.

```javascript
const app = ...;
```

Az `app` változó később nem kaphat más értéket.

---

## 2. `express`

Ez az előzőleg importált Express modul.

```javascript
import express from 'express';
```

---

## 3. `express()`

Az `express()` egy **gyári függvény (factory function)**, amely létrehoz és visszaad egy új Express alkalmazást.

```javascript
const app = express();
```

Az eredmény egy alkalmazásobjektum.

---

# Mi történik a háttérben?

```text
import express
        │
        ▼
Express modul
        │
        ▼
express()
        │
        ▼
Express alkalmazás
        │
        ▼
app objektum
```

Az `app` objektum lesz az egész webalkalmazás alapja.

---

# Miért van rá szükség?

Express alkalmazás nélkül nem tudunk:

- útvonalakat létrehozni;
- middleware-eket használni;
- statikus fájlokat kiszolgálni;
- szervert indítani.

Például:

```javascript
app.get(...)

app.use(...)

app.listen(...)
```

Mindegyik az `app` objektum metódusa.

---

# Egyszerű példa

```javascript
import express from 'express';

const app = express();

app.get('/', (req, res) => {
    res.send('Hello!');
});

app.listen(3000);
```

Ebben a példában:

1. létrejön az alkalmazás;
2. regisztrálunk egy útvonalat;
3. elindítjuk a szervert.

---

# Az `app` objektum szerepe

```text
             app
              │
   ┌──────────┼──────────┐
   ▼          ▼          ▼
Route     Middleware   Listen
   │          │          │
   ▼          ▼          ▼
HTTP kérés feldolgozása
```

Minden fontos Express funkció az `app` objektumon keresztül érhető el.

---

# Az `app` legfontosabb metódusai

## Útvonalak

```javascript
app.get(...);

app.post(...);

app.put(...);

app.delete(...);
```

---

## Middleware

```javascript
app.use(...);
```

---

## Szerver indítása

```javascript
app.listen(...);
```

---

## Beállítások

```javascript
app.set(...);

app.get(...);
```

_(Itt a `get()` a beállítások lekérdezésére is használható, nem csak útvonalak létrehozására.)_

---

# Több útvonal

```javascript
const app = express();

app.get('/', (req, res) => {
    res.send('Főoldal');
});

app.get('/about', (req, res) => {
    res.send('Rólunk');
});

app.get('/contact', (req, res) => {
    res.send('Kapcsolat');
});
```

Mindegyik ugyanahhoz az alkalmazáshoz tartozik.

---

# Middleware hozzáadása

```javascript
const app = express();

app.use((req, res, next) => {
    console.log('Új kérés.');

    next();
});
```

A middleware is az `app` objektumhoz kerül regisztrálásra.

---

# Statikus fájlok

```javascript
app.use(express.static('public'));
```

Ezután a `public` mappa fájljai automatikusan kiszolgálhatók.

---

# Szerver indítása

```javascript
app.listen(3000);
```

Ez is az `app` objektum egyik metódusa.

---

# Mi történik, ha nem hozzuk létre?

Ha ezt kihagyjuk:

```javascript
app.get("/", ...);
```

akkor hiba keletkezik:

```text
ReferenceError: app is not defined
```

Mivel nem létezik Express alkalmazás.

---

# Kapcsolata a Node.js HTTP szerverével

Az Express a háttérben továbbra is a Node.js HTTP szerverét használja.

```text
JavaScript

      │

      ▼

Node.js

      │

      ▼

node:http

      │

      ▼

Express

      │

      ▼

app
```

Az `app` tehát egy magasabb szintű réteg, amely leegyszerűsíti a `node:http` használatát.

---

# Összefoglalás

A

```javascript
const app = express();
```

utasítás létrehoz egy új **Express alkalmazást**, amely a webalkalmazás központi objektuma. Az `app` objektumon keresztül definiálhatók az útvonalak (`app.get()`, `app.post()`), regisztrálhatók a middleware-ek (`app.use()`), beállíthatók az alkalmazás konfigurációi, valamint elindítható a szerver (`app.listen()`). A háttérben az Express továbbra is a Node.js `node:http` modulját használja, de az `app` objektum egy sokkal egyszerűbb és kényelmesebb programozási felületet biztosít a webalkalmazások fejlesztéséhez.
