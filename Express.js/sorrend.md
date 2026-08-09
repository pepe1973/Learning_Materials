Ha már ismered a **Node.js alapjait** (modulok, HTTP szerver, fájlkezelés, események, aszinkronitás), akkor az **Express.js** tanulását érdemes fokozatosan felépíteni. Az alábbi sorrend logikusan épül egymásra, és a kezdő szinttől a haladó témákig vezet.

---

# Ajánlott tanulási sorrend Express.js esetén

## 1. Az Express.js bemutatása

* Mi az Express.js?
* Mire használható?
* Az Express.js története
* Az Express.js előnyei a `node:http` modulhoz képest

---

## 2. Telepítés és projekt létrehozása

* `npm init`
* Express telepítése
* Projektstruktúra
* `package.json`
* `npm start`

---

## 3. Az első Express alkalmazás

* `express()`
* `app.listen()`
* Az első weboldal
* Hello World alkalmazás

---

## 4. Routing (útvonalkezelés)

* `app.get()`
* `app.post()`
* `app.put()`
* `app.delete()`
* `app.patch()`
* `app.all()`

---

## 5. Route paraméterek

* `:id`
* Több paraméter
* Paraméterek kiolvasása (`req.params`)

---

## 6. Query paraméterek

* `req.query`
* Szűrés
* Lapozás
* Rendezés

---

## 7. Request objektum (`req`)

* `req.params`
* `req.query`
* `req.body`
* `req.headers`
* `req.method`
* `req.url`

---

## 8. Response objektum (`res`)

* `res.send()`
* `res.json()`
* `res.status()`
* `res.redirect()`
* `res.download()`
* `res.sendFile()`

---

## 9. Middleware-ek

* Mi a middleware?
* Beépített middleware-ek
* Saját middleware
* Middleware lánc
* `next()`

---

## 10. Statikus fájlok kiszolgálása

* `express.static()`
* CSS
* JavaScript
* Képek
* Betűtípusok

---

## 11. HTML oldalak készítése

* `res.sendFile()`
* Több HTML oldal
* Mappastruktúra

---

## 12. Template Engine-ek

* Miért van rájuk szükség?
* EJS
* Pug
* Handlebars
* Dinamikus HTML

---

## 13. Űrlapok kezelése

* GET űrlapok
* POST űrlapok
* `express.urlencoded()`
* Adatok feldolgozása

---

## 14. JSON API készítése

* REST API
* JSON válaszok
* CRUD műveletek

---

## 15. Router modulok

* `express.Router()`
* Útvonalak szétbontása
* Nagyobb projektek szervezése

---

## 16. Hibakezelés

* 404 oldal
* Error middleware
* `try...catch`
* Aszinkron hibakezelés

---

## 17. Fájlfeltöltés

* Multer
* Egy fájl
* Több fájl
* Képfeltöltés

---

## 18. Cookie-k és Session

* Cookie
* Session
* Bejelentkezés
* Kijelentkezés

---

## 19. Hitelesítés (Authentication)

* Bejelentkezés
* Jelszó titkosítás
* JWT
* Token alapú hitelesítés

---

## 20. Jogosultságkezelés (Authorization)

* Felhasználói szerepkörök
* Admin felület
* Middleware alapú védelem

---

## 21. Adatbázis-kezelés

* MySQL
* PostgreSQL
* SQLite
* MongoDB
* ORM/ODM használata

---

## 22. MVC architektúra

* Model
* View
* Controller
* Projektstruktúra

---

## 23. Környezeti változók

* `.env`
* API kulcsok
* Konfiguráció

---

## 24. Naplózás

* Morgan
* Saját logger
* Hibalogok

---

## 25. Biztonság

* Helmet
* CORS
* CSRF
* XSS
* Rate Limiting

---

## 26. WebSocket támogatás

* Valós idejű kommunikáció
* Socket.IO alapok

---

## 27. Tesztelés

* Unit tesztek
* Integrációs tesztek
* Supertest
* Jest

---

## 28. Deployment

* Production mód
* PM2
* Reverse Proxy
* Docker alapok
* Felhőszolgáltatások

---

# Tanulási útvonal

```text
Node.js alapok
        │
        ▼
Express telepítése
        │
        ▼
Első alkalmazás
        │
        ▼
Routing
        │
        ▼
Request / Response
        │
        ▼
Middleware
        │
        ▼
Statikus fájlok
        │
        ▼
Template Engine
        │
        ▼
Űrlapok
        │
        ▼
REST API
        │
        ▼
Router modulok
        │
        ▼
Hibakezelés
        │
        ▼
Adatbázis
        │
        ▼
Hitelesítés
        │
        ▼
MVC
        │
        ▼
Biztonság
        │
        ▼
Tesztelés
        │
        ▼
Deployment
```

# Mely témák a legfontosabbak?

Ha a célod egy jól működő Express.js alkalmazás készítése, akkor ezt a 10 témát érdemes elsőként alaposan megtanulni:

1. Express telepítése és projekt létrehozása
2. Az első Express alkalmazás
3. Routing
4. Request (`req`) objektum
5. Response (`res`) objektum
6. Middleware-ek
7. Statikus fájlok kiszolgálása
8. Űrlapok és JSON adatok kezelése
9. REST API készítése
10. Hibakezelés

Ezekre épül szinte minden későbbi Express.js alkalmazás. Az adatbázis-kezelés, a hitelesítés, a biztonság, a tesztelés és a deployment már a haladóbb témák közé tartoznak, és akkor érdemes velük foglalkozni, amikor az alapok már magabiztosan mennek.
