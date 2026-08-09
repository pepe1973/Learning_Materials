# Mi a különbség a `querystring` library és a `qs` library között? Hol használhatjuk őket?

Mind a **`querystring`**, mind a **`qs`** könyvtár arra szolgál, hogy **URL-ek lekérdezési paramétereit (query string) JavaScript objektummá alakítsa, illetve objektumból query stringet készítsen**.

Például az alábbi URL-ben:

```text
https://example.com/products?category=phone&page=2&sort=price
```

a query string:

```text
category=phone&page=2&sort=price
```

Ezt a két könyvtár képes feldolgozni.

---

# Mi az a query string?

A query string az URL azon része, amely a `?` karakter után található.

Példa:

```text
/products?brand=BMW&year=2024
```

Itt:

* `brand=BMW`
* `year=2024`

a lekérdezési paraméterek.

---

# Mire használjuk ezeket a könyvtárakat?

Feladataik:

* Query string → JavaScript objektum
* JavaScript objektum → Query string

---

# A `querystring` library

A **`querystring`** a Node.js egyik **régi, beépített modulja**.

Importálása:

```javascript
import querystring from "querystring";
```

vagy CommonJS esetén:

```javascript
const querystring = require("querystring");
```

---

## Query string feldolgozása

```javascript
import querystring from "querystring";

const obj = querystring.parse("brand=BMW&year=2024");

console.log(obj);
```

Eredmény:

```javascript
{
  brand: "BMW",
  year: "2024"
}
```

---

## Objektumból query string

```javascript
const obj = {

    brand: "BMW",

    year: 2024

};

console.log(querystring.stringify(obj));
```

Eredmény:

```text
brand=BMW&year=2024
```

---

# A `qs` library

A **`qs`** egy külső npm csomag.

Telepítés:

```bash
npm install qs
```

Importálás:

```javascript
import qs from "qs";
```

---

## Parse

```javascript
const obj = qs.parse("brand=BMW&year=2024");

console.log(obj);
```

↓

```javascript
{
  brand: "BMW",
  year: "2024"
}
```

---

## Stringify

```javascript
const obj = {

    brand: "BMW",

    year: 2024

};

console.log(qs.stringify(obj));
```

↓

```text
brand=BMW&year=2024
```

---

# Első pillantásra ugyanazt tudják…

Egyszerű adatok esetén valóban.

Például:

```text
name=John&age=20
```

Mindkettő ugyanazt az objektumot állítja elő.

---

# A különbség a bonyolult objektumoknál jelenik meg

## `querystring`

Nem támogatja jól a beágyazott objektumokat.

Példa:

```javascript
const obj = {

    car: {

        brand: "BMW"

    }

};
```

Stringify:

```javascript
querystring.stringify(obj)
```

Eredmény:

```text
car=
```

vagy

```text
car=[object Object]
```

Ez nem használható hatékonyan.

---

## `qs`

Ugyanez:

```javascript
const obj = {

    car: {

        brand: "BMW"

    }

};
```

```javascript
qs.stringify(obj);
```

Eredmény:

```text
car[brand]=BMW
```

Majd:

```javascript
qs.parse("car[brand]=BMW");
```

↓

```javascript
{
  car: {

    brand: "BMW"

  }
}
```

Ez óriási különbség.

---

# Tömbök kezelése

## querystring

```javascript
querystring.stringify({

    colors: ["red", "blue"]

});
```

↓

```text
colors=red&colors=blue
```

---

## qs

```javascript
qs.stringify({

    colors: ["red", "blue"]

});
```

↓

```text
colors[0]=red&colors[1]=blue
```

vagy megfelelő beállításokkal:

```text
colors[]=red&colors[]=blue
```

A `qs` többféle formátumot is támogat.

---

# Mélyen beágyazott objektumok

```javascript
{
  car: {
    engine: {
      power: 250
    }
  }
}
```

`qs.stringify()`:

```text
car[engine][power]=250
```

Majd:

```javascript
qs.parse(...)
```

visszaadja ugyanazt a struktúrát.

A `querystring` erre nem képes.

---

# Melyiket használja az Express?

Az Express képes a `qs` könyvtár használatára az URL-kódolt (`application/x-www-form-urlencoded`) adatok feldolgozásakor.

Példa:

```javascript
app.use(express.urlencoded({

    extended: true

}));
```

Az `extended: true` azt jelenti, hogy az Express a **`qs`** könyvtárat használja, így támogatja a beágyazott objektumokat és tömböket.

Ha:

```javascript
extended: false
```

akkor egy egyszerűbb feldolgozót használ, amely nem kezeli ilyen részletességgel az összetett struktúrákat.

---

# Hol használjuk őket?

## querystring

Régebbi Node.js alkalmazásokban.

Például:

```javascript
const params = querystring.parse(url);
```

Ma már új fejlesztéseknél ritkán használják.

---

## qs

Modern Node.js projektekben:

* Express
* NestJS
* Koa
* Hapi

és más backend keretrendszerekben.

---

# Van modernebb megoldás is

Napjainkban a legtöbb esetben a **`URLSearchParams`** használata ajánlott, amely a JavaScript és a Node.js szabványos API-jának része.

Példa:

```javascript
const params = new URLSearchParams("brand=BMW&year=2024");

console.log(params.get("brand"));
```

↓

```text
BMW
```

Objektumból:

```javascript
const params = new URLSearchParams({

    brand: "BMW",

    year: 2024

});

console.log(params.toString());
```

↓

```text
brand=BMW&year=2024
```

Egyszerű esetekben ez a legkorszerűbb megoldás.

---

# Összehasonlítás

| Tulajdonság                         | `querystring` | `qs`           |
| ----------------------------------- | ------------- | -------------- |
| Beépített Node.js modul             | ✔             | ✖ (npm csomag) |
| Egyszerű kulcs–érték párok          | ✔             | ✔              |
| Beágyazott objektumok               | ✖             | ✔              |
| Tömbök támogatása                   | Korlátozott   | ✔              |
| Mély objektumok                     | ✖             | ✔              |
| Modern projektekben ajánlott        | ✖             | ✔              |
| Express `extended: true` támogatása | ✖             | ✔              |

---

# Mikor melyiket érdemes használni?

* **`URLSearchParams`**: ha egyszerű query stringeket szeretnénk kezelni, és nincs szükség összetett objektumokra.
* **`qs`**: ha beágyazott objektumokat, tömböket vagy összetett űrlapadatokat kell feldolgozni (például Express alkalmazásokban).
* **`querystring`**: régebbi Node.js kódokban még előfordulhat, de új projektekhez már nem ajánlott.

---

# Összefoglalás

A **`querystring`** és a **`qs`** könyvtárak egyaránt a query stringek és JavaScript objektumok közötti átalakítást végzik. A fő különbség, hogy a **`querystring`** egy régi, beépített Node.js modul, amely elsősorban egyszerű kulcs–érték párokat kezel, míg a **`qs`** egy külső npm csomag, amely támogatja a beágyazott objektumokat, tömböket és összetett adatstruktúrákat is. Modern Node.js és Express alkalmazásokban ezért általában a **`qs`** használata javasolt, míg egyszerű URL-paraméterek kezelésére gyakran elegendő a szabványos **`URLSearchParams`** API.
