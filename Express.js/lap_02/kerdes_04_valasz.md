# Mi az `app.listen();` utasítás feladata? Milyen paraméterei lehetnek?

Az **`app.listen()`** metódus feladata, hogy **elindítsa az Express alkalmazást**, és megadja, hogy **melyik porton kezdjen HTTP kérések fogadásába**.

Az `app.listen()` az Express egyik legfontosabb metódusa. Enélkül az alkalmazás ugyan létrejön, de nem lesz elérhető a hálózaton.

---

# Mi történik a háttérben?

Amikor meghívjuk:

```javascript
app.listen(3000);
```

az Express a háttérben:

1. létrehoz egy Node.js HTTP szervert;
2. hozzárendeli az Express alkalmazást (request handlerként);
3. meghívja a Node.js `server.listen()` metódusát.

A háttérben nagyjából ez történik:

```javascript
import http from 'node:http';

const server = http.createServer(app);

server.listen(3000);
```

Ezért mondjuk azt, hogy az **Express a Node.js `node:http` moduljára épül**.

---

# A működés folyamata

```text
express()

      │

      ▼

Express alkalmazás (app)

      │

      ▼

app.listen()

      │

      ▼

Node.js HTTP szerver

      │

      ▼

Port megnyitása

      │

      ▼

HTTP kérések fogadása
```

---

# Alap szintaxis

```javascript
app.listen(port);
```

Példa:

```javascript
app.listen(3000);
```

A szerver ezután a következő címen érhető el:

```text
http://localhost:3000
```

---

# 1. Port megadása

```javascript
app.listen(8080);
```

Elérési cím:

```text
http://localhost:8080
```

---

# 2. Port és callback

Ez a leggyakrabban használt forma.

```javascript
app.listen(3000, () => {
    console.log('A szerver elindult.');
});
```

A callback akkor fut le, amikor a szerver sikeresen elindult.

---

# 3. Port és host

```javascript
app.listen(3000, '127.0.0.1');
```

Ebben az esetben csak a helyi gépről érhető el.

---

# 4. Port, host és callback

```javascript
app.listen(
    3000,

    '127.0.0.1',

    () => {
        console.log('Indul.');
    },
);
```

---

# Mit jelent a host?

## Csak a helyi gép

```javascript
app.listen(3000, '127.0.0.1');
```

vagy

```javascript
app.listen(3000, 'localhost');
```

Csak ugyanarról a számítógépről érhető el.

---

## Minden hálózati kapcsolat

```javascript
app.listen(3000, '0.0.0.0');
```

Más számítógépek is elérhetik (ha a hálózat és a tűzfal ezt engedi).

---

# Környezeti változó használata

Ez a leggyakoribb megoldás.

```javascript
const PORT = process.env.PORT || 3000;

app.listen(PORT);
```

Fejlesztéskor:

```text
3000
```

Éles környezetben:

```text
PORT=8080
```

A szerver automatikusan ezt használja.

---

# Teljes példa

```javascript
import express from 'express';

const app = express();

app.get('/', (req, res) => {
    res.send('Hello Express!');
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`A szerver fut a ${PORT} porton.`);
});
```

---

# A paraméterek

Az `app.listen()` metódus többféleképpen is meghívható, de a legfontosabb paraméterei a következők:

| Paraméter  | Típus      | Kötelező | Jelentése                               |
| ---------- | ---------- | -------- | --------------------------------------- |
| `port`     | `number`   | ✔        | A figyelt port száma.                   |
| `host`     | `string`   | ✖        | Az IP-cím vagy a host neve.             |
| `callback` | `function` | ✖        | A sikeres indulás után lefutó függvény. |

A gyakorlatban leggyakrabban ezt használjuk:

```javascript
app.listen(3000, () => {
    console.log('A szerver elindult.');
});
```

---

# Mit ad vissza?

Az `app.listen()` **egy Node.js `http.Server` objektumot ad vissza**.

Ez lehetővé teszi például a szerver későbbi leállítását:

```javascript
const server = app.listen(3000);

server.close();
```

---

# Mi történik, ha nem hívjuk meg?

```javascript
const app = express();

app.get('/', (req, res) => {
    res.send('Hello!');
});
```

A program lefut, de **nem indul el webszerverként**, mert nincs megnyitva egyetlen port sem.

---

# Kapcsolata a request handlerrel

```text
app.listen()

      │

      ▼

HTTP kérés érkezik

      │

      ▼

Express Router

      │

      ▼

Middleware

      │

      ▼

Route Handler

      │

      ▼

HTTP válasz
```

Az `app.listen()` csak elindítja a szervert; a beérkező kérések feldolgozását ezután az Express útvonalkezelői (route handlerei) és middleware-jei végzik.

---

# Összefoglalás

Az **`app.listen()`** metódus feladata az Express alkalmazás elindítása és annak megadása, hogy a szerver melyik porton várja a beérkező HTTP kéréseket. A háttérben létrehoz egy Node.js HTTP szervert, és meghívja annak `server.listen()` metódusát. Legfontosabb paraméterei a **`port`**, az opcionális **`host`**, valamint a sikeres indulás után lefutó **`callback`** függvény. A legtöbb Express alkalmazásban az `app.listen(PORT, callback)` forma használatos, gyakran a portszámot egy környezeti változóból (`process.env.PORT`) olvasva ki.
