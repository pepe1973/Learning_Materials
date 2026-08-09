# Mire használható a következő kódrészletben az `app.use(express.static())` middleware?

Ez a kódrészlet arra szolgál, hogy az **Express.js** alkalmazás **statikus fájlokat** (HTML, CSS, JavaScript, képek, betűtípusok stb.) szolgáljon ki a `public` mappából.

Nézzük meg soronként!

---

# A teljes kód

```javascript
import path from 'node:path';

const dir = import.meta.dirname;

app.use(express.static(path.resolve(dir, 'public')));
```

---

# 1. A `path` modul importálása

```javascript
import path from 'node:path';
```

A `node:path` beépített Node.js modul segítségével operációs rendszertől függetlenül kezelhetjük a fájl- és könyvtárútvonalakat.

Például:

```javascript
path.resolve('public');
```

Windows alatt:

```text
C:\projekt\public
```

Linux alatt:

```text
/home/peter/projekt/public
```

---

# 2. Az aktuális könyvtár meghatározása

```javascript
const dir = import.meta.dirname;
```

Az `import.meta.dirname` az **aktuális modul könyvtárának abszolút elérési útját** adja vissza.

Például, ha a projekt így néz ki:

```text
projekt/
│
├── app.js
├── public/
│   ├── index.html
│   ├── style.css
│   └── logo.png
```

akkor

```javascript
console.log(import.meta.dirname);
```

kiírhatja:

Windows:

```text
C:\Users\Peter\projekt
```

Linux:

```text
/home/peter/projekt
```

> **Megjegyzés:** Az `import.meta.dirname` a modern Node.js verziókban érhető el. Régebbi verziókban ugyanezt a `import.meta.url` és a `fileURLToPath()` segítségével kellett előállítani.

---

# 3. Az abszolút útvonal létrehozása

```javascript
path.resolve(dir, 'public');
```

Ha

```text
dir = C:\projekt
```

akkor

```javascript
path.resolve(dir, 'public');
```

eredménye:

```text
C:\projekt\public
```

Linuxon:

```text
/home/peter/projekt/public
```

---

# 4. A `express.static()` middleware

```javascript
express.static(...)
```

Ez egy beépített Express middleware, amely statikus fájlokat szolgál ki.

```javascript
app.use(express.static(path.resolve(dir, 'public')));
```

jelentése:

> "A `public` mappában található fájlok legyenek közvetlenül elérhetők HTTP-n keresztül."

---

# Példa projekt

```text
projekt/
│
├── app.js
│
└── public/
    ├── index.html
    ├── style.css
    ├── app.js
    ├── logo.png
    └── images/
        └── book.png
```

---

# Mit érhetünk el?

A böngészőből:

```text
http://localhost:3000/index.html
```

```text
http://localhost:3000/style.css
```

```text
http://localhost:3000/logo.png
```

```text
http://localhost:3000/images/book.png
```

---

# HTML példa

A `public/index.html` fájl:

```html
<!DOCTYPE html>
<html>
    <head>
        <link
            rel="stylesheet"
            href="/style.css"
        />
    </head>

    <body>
        <img src="/images/book.png" />
    </body>
</html>
```

Figyeld meg!

Nem ezt írjuk:

```html
<img src="/public/images/book.png" />
```

hanem ezt:

```html
<img src="/images/book.png" />
```

Mert a `public` mappa a webes gyökérkönyvtárrá válik.

---

# Mi történik egy kéréskor?

```
Böngésző

        │

GET /images/book.png

        │

        ▼

Express

        │

express.static()

        │

        ▼

public/images/book.png

        │

        ▼

Fájl elküldése
```

---

# Miért használunk abszolút útvonalat?

Ha ezt írnánk:

```javascript
app.use(express.static('public'));
```

akkor az működhet, de az aktuális munkakönyvtártól (`process.cwd()`) függ.

Ezzel szemben:

```javascript
app.use(express.static(path.resolve(import.meta.dirname, 'public')));
```

mindig az aktuális modul mappájában lévő `public` könyvtárat használja, ezért megbízhatóbb.

---

# Gyakorlati példa

```javascript
import express from 'express';
import path from 'node:path';

const app = express();

const dir = import.meta.dirname;

app.use(express.static(path.resolve(dir, 'public')));

app.listen(3000, () => {
    console.log('A szerver elindult.');
});
```

Projekt:

```text
projekt/
│
├── app.js
└── public/
    ├── index.html
    ├── style.css
    └── logo.png
```

Böngésző:

```text
http://localhost:3000/index.html
```

A `style.css` automatikusan betöltődik, ha az `index.html` hivatkozik rá, és a `logo.png` is közvetlenül elérhető lesz.

---

# Összefoglalás

A következő kódrészlet:

```javascript
import path from 'node:path';

const dir = import.meta.dirname;

app.use(express.static(path.resolve(dir, 'public')));
```

három fontos feladatot lát el:

1. A `node:path` modul segítségével operációs rendszertől függetlenül kezeli a fájlútvonalakat.
2. Az `import.meta.dirname` segítségével meghatározza az aktuális modul könyvtárát.
3. Az `express.static()` middleware-rel a `public` mappát statikus fájlokat kiszolgáló könyvtárrá teszi.

Ennek eredményeként a `public` mappában található HTML-, CSS-, JavaScript-, kép-, betűtípus- és egyéb statikus fájlok közvetlenül elérhetők lesznek HTTP-n keresztül, például `http://localhost:3000/style.css` vagy `http://localhost:3000/images/book.png`. Ez az egyik leggyakrabban alkalmazott megoldás Express.js alkalmazásokban a frontend erőforrások kiszolgálására.
