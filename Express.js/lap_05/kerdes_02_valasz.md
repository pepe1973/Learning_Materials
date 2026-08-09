# Mit értünk `MongoDB modell` alatt? Hogyan hozhatjuk létre és mire használható?

# Mi az a MongoDB modell?

A **MongoDB modell** egy **Mongoose objektum**, amely egy MongoDB kollekciót (collection) reprezentál, és amelyen keresztül CRUD (Create, Read, Update, Delete) műveleteket hajthatunk végre.

A modellt egy **séma (Schema)** alapján hozzuk létre.

Egyszerűen megfogalmazva:

> A **Schema** meghatározza, hogy egy dokumentum hogyan nézzen ki, a **Model** pedig lehetővé teszi, hogy ezeket a dokumentumokat kezeljük az adatbázisban.

---

# A Schema és a Model kapcsolata

```text
Schema
(Adatszerkezet)

        │

        ▼

Model

        │

        ▼

MongoDB Collection

        │

        ▼

Documents
```

---

# Miért van szükség modellre?

A MongoDB önmagában **séma nélküli (schema-less)** adatbázis. Ez azt jelenti, hogy egy kollekció dokumentumai eltérő szerkezetűek is lehetnek.

Például ez technikailag megengedett:

```json
{
    "title": "Node.js"
}
```

```json
{
    "name": "Péter",
    "age": 42,
    "city": "Szeged"
}
```

Ez rugalmasságot biztosít, de nagy alkalmazásokban könnyen rendezetlenné válhatnak az adatok.

A **Mongoose Schema** segítségével előírhatjuk például, hogy minden könyv rendelkezzen:

- címmel,
- szerzővel,
- megjelenési évvel.

---

# A modell létrehozásának lépései

1. A Mongoose importálása.
2. Egy séma (`Schema`) létrehozása.
3. A modell (`Model`) elkészítése.
4. A modell exportálása.
5. A modell használata az alkalmazásban.

---

# 1. A Mongoose importálása

```javascript
import mongoose from 'mongoose';
```

---

# 2. Séma létrehozása

```javascript
const bookSchema = new mongoose.Schema({
    title: String,

    author: String,

    year: Number,
});
```

Ez azt mondja meg, hogy egy könyv három mezőből áll.

---

# 3. Modell létrehozása

```javascript
const Book = mongoose.model(
    'Book',

    bookSchema,
);
```

Paraméterek:

| Paraméter    | Jelentése            |
| ------------ | -------------------- |
| `"Book"`     | A modell neve        |
| `bookSchema` | A hozzá tartozó séma |

---

# 4. Exportálás

```javascript
export default Book;
```

Teljes fájl:

`models/Book.js`

```javascript
import mongoose from 'mongoose';

const bookSchema = new mongoose.Schema({
    title: String,

    author: String,

    year: Number,
});

const Book = mongoose.model(
    'Book',

    bookSchema,
);

export default Book;
```

---

# Mi történik a háttérben?

Ha a modell neve:

```javascript
mongoose.model('Book', schema);
```

akkor a MongoDB-ben automatikusan létrejön a

```text
books
```

nevű kollekció.

A Mongoose:

- kisbetűssé alakítja a nevet;
- többes számot használ.

Példák:

| Modell  | Kollekció |
| ------- | --------- |
| `Book`  | `books`   |
| `User`  | `users`   |
| `Order` | `orders`  |

---

# Dokumentum létrehozása

```javascript
const book = new Book({
    title: 'Node.js',

    author: 'John',

    year: 2026,
});
```

Ekkor még nem került az adatbázisba.

---

# Mentés

```javascript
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

# Lekérdezés

```javascript
const books = await Book.find();
```

Ez visszaadja az összes dokumentumot.

---

# Egy dokumentum keresése

```javascript
const book = await Book.findOne({
    title: 'Node.js',
});
```

vagy

```javascript
const book = await Book.findById(id);
```

---

# Módosítás

```javascript
await Book.findByIdAndUpdate(
    id,

    {
        year: 2027,
    },
);
```

---

# Törlés

```javascript
await Book.findByIdAndDelete(id);
```

---

# Kötelező mezők

```javascript
const bookSchema = new mongoose.Schema({
    title: {
        type: String,

        required: true,
    },

    author: {
        type: String,

        required: true,
    },
});
```

Ha hiányzik a `title`, a mentés hibát eredményez.

---

# Alapértelmezett érték

```javascript
year: {

    type: Number,

    default: 2026

}
```

---

# Egyedi érték

```javascript
isbn: {

    type: String,

    unique: true

}
```

---

# Validáció

```javascript
price: {

    type: Number,

    min: 0

}
```

---

# Beágyazott objektum

```javascript
const bookSchema = new mongoose.Schema({
    title: String,

    publisher: {
        name: String,

        city: String,
    },
});
```

---

# Tömb

```javascript
tags: [String];
```

Dokumentum:

```json
{
    "tags": ["Node.js", "Backend", "JavaScript"]
}
```

---

# A modell működése

```text
HTTP Request

       │

       ▼

Controller

       │

       ▼

Book Model

       │

       ▼

Mongoose

       │

       ▼

MongoDB

       │

       ▼

Documents
```

---

# Mappaelrendezés

```text
projekt/

│

├── models/

│     ├── Book.js

│     ├── User.js

│     └── Order.js

│

├── routes/

├── controllers/

├── config/

└── server.js
```

---

# A modell legfontosabb metódusai

| Metódus               | Feladata                            |
| --------------------- | ----------------------------------- |
| `new Book()`          | Új dokumentum létrehozása           |
| `save()`              | Mentés                              |
| `find()`              | Több dokumentum lekérdezése         |
| `findOne()`           | Egy dokumentum keresése             |
| `findById()`          | Keresés azonosító alapján           |
| `findByIdAndUpdate()` | Módosítás                           |
| `findByIdAndDelete()` | Törlés                              |
| `deleteMany()`        | Több dokumentum törlése             |
| `countDocuments()`    | Dokumentumok számának meghatározása |

---

# Miért használunk modelleket?

A modellek számos előnyt nyújtanak:

- egységes adatszerkezetet biztosítanak;
- automatikus adatellenőrzést (validációt) végeznek;
- egyszerűvé teszik a CRUD műveleteket;
- támogatják az alapértelmezett értékeket és az egyedi mezőket;
- jól illeszkednek az MVC (Model–View–Controller) architektúrához;
- könnyebben karbantarthatóvá és bővíthetővé teszik az alkalmazást.

---

# Összefoglalás

A **MongoDB modell** a Mongoose egyik központi eleme, amely egy MongoDB kollekció programozási megfelelője. A modellt mindig egy **Schema** alapján hozzuk létre, amely meghatározza a dokumentumok szerkezetét, adattípusait és validációs szabályait. A modell segítségével egyszerűen hozhatunk létre, kereshetünk, módosíthatunk és törölhetünk dokumentumokat (`save()`, `find()`, `findOne()`, `findByIdAndUpdate()`, `findByIdAndDelete()` stb.), miközben a Mongoose gondoskodik arról, hogy az adatok megfeleljenek a séma előírásainak. Emiatt a modellek használata a MongoDB-vel fejlesztett Express.js alkalmazások egyik legfontosabb és legelterjedtebb gyakorlata.
