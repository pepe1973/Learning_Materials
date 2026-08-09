# Hogyan tudunk csatlakoztatni egy `MongoDB adatbázist` az `Express.js alkalmazáshoz`?

A **MongoDB** csatlakoztatása egy **Express.js** alkalmazáshoz általában a **Mongoose** könyvtár segítségével történik. A Mongoose egy **ODM (Object Document Mapper)**, amely megkönnyíti a MongoDB adatbázis kezelését JavaScript objektumokon keresztül.

Egyszerűen megfogalmazva:

> Az Express.js önmagában nem tud MongoDB adatbázishoz csatlakozni, ezért ehhez általában a **Mongoose** könyvtárat használjuk.

---

# A csatlakozás lépései

1. MongoDB telepítése vagy MongoDB Atlas fiók létrehozása.
2. Express.js projekt létrehozása.
3. A Mongoose telepítése.
4. A kapcsolati adatok (.env) megadása.
5. Kapcsolódás az adatbázishoz.
6. Modellek létrehozása.
7. Az adatbázis használata.

---

# 1. A Mongoose telepítése

```bash
npm install mongoose
```

---

# 2. A projekt felépítése

```text
projekt/
│
├── app.js
├── server.js
├── .env
│
├── config/
│   └── db.js
│
├── models/
│   └── Book.js
│
├── routes/
│   └── books.js
│
└── package.json
```

---

# 3. A `.env` fájl

A kapcsolati adatokat célszerű környezeti változókban tárolni.

```text
PORT=3000

MONGO_URI=mongodb://127.0.0.1:27017/bookstore
```

Ha MongoDB Atlas-t használunk:

```text
MONGO_URI=mongodb+srv://felhasznalo:jelszo@cluster.mongodb.net/bookstore
```

---

# 4. A dotenv telepítése

```bash
npm install dotenv
```

---

# 5. A konfiguráció betöltése

```javascript
import dotenv from 'dotenv';

dotenv.config();
```

---

# 6. Kapcsolódás az adatbázishoz

`config/db.js`

```javascript
import mongoose from 'mongoose';

export async function connectDB() {
    try {
        await mongoose.connect(process.env.MONGO_URI);

        console.log('MongoDB kapcsolat létrejött.');
    } catch (error) {
        console.error(error);

        process.exit(1);
    }
}
```

---

# 7. A kapcsolat használata

`server.js`

```javascript
import express from 'express';
import dotenv from 'dotenv';
import { connectDB } from './config/db.js';

dotenv.config();

const app = express();

app.use(express.json());

await connectDB();

app.listen(process.env.PORT, () => {
    console.log('A szerver elindult.');
});
```

---

# Mi történik?

```text
Express indul

      │

      ▼

dotenv betölti a .env fájlt

      │

      ▼

connectDB()

      │

      ▼

mongoose.connect()

      │

      ▼

MongoDB
```

---

# 8. Modell létrehozása

`models/Book.js`

```javascript
import mongoose from 'mongoose';

const bookSchema = new mongoose.Schema({
    title: {
        type: String,

        required: true,
    },

    author: {
        type: String,

        required: true,
    },

    year: Number,
});

export default mongoose.model('Book', bookSchema);
```

---

# 9. Dokumentum mentése

```javascript
import Book from './models/Book.js';

const book = new Book({
    title: 'Node.js',

    author: 'John',

    year: 2026,
});

await book.save();
```

MongoDB:

```json
{
    "_id": "...",
    "title": "Node.js",
    "author": "John",
    "year": 2026
}
```

---

# 10. Adatok lekérdezése

```javascript
const books = await Book.find();

console.log(books);
```

---

# 11. Egy dokumentum keresése

```javascript
const book = await Book.findById(id);
```

vagy

```javascript
const book = await Book.findOne({
    title: 'Node.js',
});
```

---

# 12. Módosítás

```javascript
await Book.findByIdAndUpdate(
    id,

    {
        year: 2027,
    },
);
```

---

# 13. Törlés

```javascript
await Book.findByIdAndDelete(id);
```

---

# A kapcsolat működése

```text
Express

      │

HTTP Request

      │

      ▼

Route

      │

      ▼

Model (Book)

      │

      ▼

Mongoose

      │

      ▼

MongoDB
```

---

# Kapcsolat állapotának ellenőrzése

```javascript
import mongoose from 'mongoose';

console.log(mongoose.connection.readyState);
```

A `readyState` értékei:

| Érték | Jelentés                      |
| ----: | ----------------------------- |
|     0 | Nincs kapcsolat               |
|     1 | Kapcsolódva                   |
|     2 | Kapcsolódás folyamatban       |
|     3 | Kapcsolat bontása folyamatban |

---

# Gyakori Mongoose műveletek

| Művelet                    | Metódus               |
| -------------------------- | --------------------- |
| Új dokumentum              | `new Book()`          |
| Mentés                     | `save()`              |
| Összes lekérdezése         | `find()`              |
| Egy keresése               | `findOne()`           |
| Azonosító szerinti keresés | `findById()`          |
| Módosítás                  | `findByIdAndUpdate()` |
| Törlés                     | `findByIdAndDelete()` |

---

# Ajánlott könyvtárszerkezet

```text
projekt/
│
├── config/
│   └── db.js
│
├── models/
│
├── controllers/
│
├── routes/
│
├── middleware/
│
├── public/
│
├── app.js
├── server.js
└── .env
```

A `db.js` kizárólag az adatbázis-kapcsolat létrehozásáért felel, míg a modellek a `models` mappában, a végpontok pedig a `routes` és `controllers` mappákban helyezkednek el.

---

# Összefoglalás

Az Express.js alkalmazás és a MongoDB adatbázis összekapcsolásának legelterjedtebb módja a **Mongoose** használata. A folyamat során telepítjük a `mongoose` és a `dotenv` csomagokat, a kapcsolati adatokat a `.env` fájlban tároljuk, majd a `mongoose.connect()` metódussal létrehozzuk az adatbázis-kapcsolatot. Ezután Mongoose modellek segítségével egyszerű JavaScript objektumokként kezelhetjük a MongoDB dokumentumait, és könnyen végrehajthatjuk a CRUD (Create, Read, Update, Delete) műveleteket. Ez a megközelítés jól strukturált, biztonságos és a legtöbb Express.js alkalmazásban bevált gyakorlat.
