# Mit értünk `erőforrások` (`resources`) alatt?

A **REST API-k és webalkalmazások esetén az erőforrás (resource)** egy olyan **azonosítható adat vagy objektum**, amellyel az alkalmazás valamilyen műveletet tud végezni.

Egyszerűen:

> **Az erőforrás az, amit az API kezelni, lekérdezni, létrehozni, módosítani vagy törölni tud.**

---

# 1. Példa: könyvesbolt

Tegyük fel, hogy egy könyvesbolt webalkalmazást készítünk.

Az alkalmazásban különböző erőforrások lehetnek:

```text id="o0d7rs"
Könyvek
Felhasználók
Szerzők
Rendelések
Kategóriák
```

Ezeket az API-ban általában URL-ekkel azonosítjuk.

```text id="6s3xli"
/api/books
/api/users
/api/authors
/api/orders
/api/categories
```

---

# 2. Erőforrás és URL

A REST API-ban az erőforrásokat általában **URI/URL segítségével azonosítjuk**.

Például:

```text id="6v4pzw"
/api/books
```

jelentheti:

> A könyvek erőforrás-gyűjteménye.

Egy konkrét könyv:

```text id="f2v7lq"
/api/books/15
```

jelentheti:

> A 15-ös azonosítójú könyv erőforrása.

---

# 3. Gyűjtemény és egyedi erőforrás

Fontos különbséget tenni.

### Erőforrások gyűjteménye

```text id="x3j0sa"
/api/books
```

Ez a könyvek gyűjteménye.

### Egyetlen erőforrás

```text id="w6l6sh"
/api/books/15
```

Ez egy konkrét könyv.

Tehát:

```text id="v6j0cc"
/api/books
     │
     ├── /1
     ├── /2
     ├── /3
     └── /15
```

---

# 4. Mit lehet csinálni egy erőforrással?

Az erőforrásokkal különböző HTTP-műveleteket hajthatunk végre.

Például a `books` erőforrás esetén:

### Lekérdezés

```http id="2h3u9a"
GET /api/books
```

### Egy könyv lekérdezése

```http id="8a4zq1"
GET /api/books/15
```

### Új könyv létrehozása

```http id="g6a4f2"
POST /api/books
```

### Könyv módosítása

```http id="4r9xph"
PUT /api/books/15
```

### Könyv törlése

```http id="2r2s5c"
DELETE /api/books/15
```

---

# 5. Az erőforrás nem feltétlenül egy adatbázistábla

Ez egy fontos különbség.

Egy erőforrás **nem feltétlenül egyenlő egy adatbázistáblával**.

Például az adatbázisban lehet:

```text id="v4lj9r"
users
orders
products
```

A REST API viszont biztosíthat például:

```text id="6r9q1n"
/api/users
/api/orders
/api/products
/api/customers/15/orders
/api/products/15/reviews
```

Az API saját logikai nézetet alakíthat ki az adatokról.

---

# 6. Az erőforrás reprezentációja

REST esetén fontos fogalom a **reprezentáció**.

Az erőforrás például:

```text id="1jsg9p"
/api/books/15
```

A szerver ezt JSON formájában reprezentálhatja:

```json id="7v4i3k"
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza",
    "price": 4500
}
```

Tehát:

```text id="x6nt9c"
Erőforrás
    ↓
/api/books/15
    ↓
JSON reprezentáció
    ↓
{
   "id": 15,
   ...
}
```

Az erőforrás és annak reprezentációja tehát **nem feltétlenül ugyanaz**.

---

# 7. Más típusú erőforrások

Nemcsak könyvek lehetnek erőforrások.

Egy webáruházban például:

```text id="9v3k0w"
/api/products
/api/categories
/api/customers
/api/orders
/api/payments
/api/reviews
```

Egy közösségi alkalmazásban:

```text id="h3s5v2"
/api/users
/api/posts
/api/comments
/api/likes
/api/messages
```

Egy könyvtári rendszerben:

```text id="g8p6c1"
/api/books
/api/authors
/api/members
/api/loans
```

---

# 8. Az erőforrások egymással is kapcsolatban állhatnak

Az erőforrások között kapcsolat lehet.

Például:

```text id="5nq0t7"
Author
   │
   └── Books
```

API-ban például:

```text id="j8k9q4"
/api/authors/5/books
```

Ez jelentheti:

> Az 5-ös azonosítójú szerző könyvei.

Vagy:

```text id="8z9v3b"
/api/books/15/author
```

ami jelentheti:

> A 15-ös könyv szerzője.

---

# 9. Erőforrások és REST

A REST egyik alapvető gondolata:

> **Az API ne elsősorban műveleteket, hanem erőforrásokat modellezzen.**

Kevésbé REST-szerű:

```text id="u7n0m5"
/api/getBooks
/api/createBook
/api/deleteBook/15
```

REST-szerűbb:

```text id="m5u9e7"
/api/books
```

és a HTTP-metódus határozza meg a műveletet:

```text id="h6a3cv"
GET    /api/books
POST   /api/books
GET    /api/books/15
DELETE /api/books/15
```

---

# 10. Erőforrás és CRUD

Az erőforrásokhoz jól kapcsolható a **CRUD** fogalma:

| CRUD       | HTTP            | Példa                  |
| ---------- | --------------- | ---------------------- |
| **Create** | `POST`          | `POST /api/books`      |
| **Read**   | `GET`           | `GET /api/books/15`    |
| **Update** | `PUT` / `PATCH` | `PATCH /api/books/15`  |
| **Delete** | `DELETE`        | `DELETE /api/books/15` |

Ezért a REST API-kban nagyon gyakran találkozunk azzal, hogy az erőforrásokat CRUD műveletekkel kezeljük.

---

# 11. Egy teljes példa

Tegyük fel, hogy van egy `Book` erőforrásunk.

```text id="7p2xna"
/api/books
```

### Összes könyv

```http id="x9t4lm"
GET /api/books
```

### Egy könyv

```http id="t4b3k9"
GET /api/books/15
```

### Új könyv

```http id="z1m8vc"
POST /api/books
```

```json id="w2o8f4"
{
    "title": "Tüskevár",
    "author": "Fekete István"
}
```

### Könyv módosítása

```http id="q3p7da"
PATCH /api/books/15
```

### Könyv törlése

```http id="a8y6v1"
DELETE /api/books/15
```

Itt végig ugyanazzal az **erőforrással**, a `books` erőforrással dolgozunk.

A különbséget a HTTP-metódus adja.

---

# 12. Erőforrás → reprezentáció → HTTP

A REST szemléletet így is elképzelhetjük:

```text id="j7x3nq"
                ERŐFORRÁS
                    │
                    │
              /api/books/15
                    │
                    ▼
              HTTP kérés
                    │
                    ▼
              HTTP válasz
                    │
                    ▼
            REPREZENTÁCIÓ
                    │
                    ▼
                  JSON
```

Például:

```http id="s9j4k1"
GET /api/books/15
```

válasz:

```json id="v3m7y8"
{
    "id": 15,
    "title": "Egri csillagok",
    "author": "Gárdonyi Géza"
}
```

---

# Összefoglalás

Az **erőforrás (resource)** a REST API által kezelt **azonosítható adat vagy objektum**.

Például:

```text id="z2w4fs"
/api/books
/api/users
/api/orders
/api/products
```

Egy konkrét erőforrás:

```text id="2m8v7h"
/api/books/15
```

Az erőforráson különböző műveleteket hajthatunk végre:

```text id="0p1hcg"
GET       → lekérdezés
POST      → létrehozás
PUT/PATCH → módosítás
DELETE    → törlés
```

A legfontosabb gondolat:

> **REST esetén az URL elsősorban az erőforrást azonosítja, a HTTP-metódus pedig meghatározza, hogy milyen műveletet szeretnénk végrehajtani rajta.**
