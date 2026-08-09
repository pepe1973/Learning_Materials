# Mi a `scripts` feladata a `package.json` állományban?

A **`scripts`** a `package.json` állomány egyik legfontosabb része. Segítségével **saját parancsokat (szkripteket)** definiálhatunk, amelyeket az `npm` segítségével egyszerűen futtathatunk.

Röviden:

> A **`scripts`** mező feladata, hogy **gyakran használt parancsokat névvel lásson el**, így nem kell minden alkalommal hosszú parancsokat begépelni.

---

# A `scripts` helye a `package.json` fájlban

Példa:

```json
{
    "name": "elso-projekt",
    "version": "1.0.0",
    "scripts": {
        "start": "node index.js",
        "dev": "nodemon index.js",
        "test": "node test.js"
    }
}
```

Ebben a példában három saját parancsot definiáltunk:

- `start`
- `dev`
- `test`

---

# A `start` script

```json
{
    "scripts": {
        "start": "node index.js"
    }
}
```

Futtatás:

```bash
npm start
```

Ez ugyanazt jelenti, mint:

```bash
node index.js
```

> **Megjegyzés:** A `start` egy különleges script, ezért a `run` kulcsszó elhagyható.

---

# A `dev` script

```json
{
    "scripts": {
        "dev": "nodemon index.js"
    }
}
```

Futtatás:

```bash
npm run dev
```

Ez ugyanaz, mint:

```bash
nodemon index.js
```

A `nodemon` figyeli a fájlok változását, és módosításkor automatikusan újraindítja az alkalmazást.

---

# A `test` script

```json
{
    "scripts": {
        "test": "node test.js"
    }
}
```

Futtatás:

```bash
npm test
```

Ez ugyanaz, mint:

```bash
node test.js
```

A `test` szintén egy különleges script, ezért nem szükséges a `run` kulcsszó.

---

# Saját script létrehozása

Tetszőleges nevű scriptet készíthetünk.

```json
{
    "scripts": {
        "hello": "node hello.js"
    }
}
```

Futtatás:

```bash
npm run hello
```

---

# Több parancs végrehajtása

Linux/macOS rendszeren:

```json
{
    "scripts": {
        "build": "echo Fordítás && node index.js"
    }
}
```

Windows rendszeren a parancsok összefűzése eltérhet (például `&&` használatával), de az alapelv ugyanaz: egy script több parancsot is végrehajthat.

---

# Gyakran használt scriptek

```json
{
    "scripts": {
        "start": "node index.js",
        "dev": "nodemon index.js",
        "test": "jest",
        "lint": "eslint .",
        "format": "prettier --write ."
    }
}
```

Futtatásuk:

```bash
npm start
```

```bash
npm run dev
```

```bash
npm test
```

```bash
npm run lint
```

```bash
npm run format
```

---

# Miért hasznos a `scripts`?

Tegyük fel, hogy az alkalmazást így kellene indítani:

```bash
node --watch --experimental-loader loader.js server.js
```

Ez hosszú és könnyen elgépelhető.

Helyette:

```json
{
    "scripts": {
        "dev": "node --watch --experimental-loader loader.js server.js"
    }
}
```

Ezután elég ennyi:

```bash
npm run dev
```

---

# Helyi csomagok futtatása

Ha egy csomag lokálisan van telepítve:

```bash
npm install eslint
```

A `scripts` mezőből közvetlenül használható:

```json
{
    "scripts": {
        "lint": "eslint ."
    }
}
```

Futtatás:

```bash
npm run lint
```

Az npm automatikusan megtalálja a projekt `node_modules/.bin` mappájában lévő `eslint` programot, ezért nem kell megadni annak teljes elérési útját.

---

# Különleges scriptek

Néhány script neve különleges jelentéssel bír:

| Script    | Futtatás      |
| --------- | ------------- |
| `start`   | `npm start`   |
| `test`    | `npm test`    |
| `restart` | `npm restart` |
| `stop`    | `npm stop`    |

Ezeknél nem kell a `run` kulcsszót használni.

Minden más script esetén:

```bash
npm run script-neve
```

---

# Példa egy valós `package.json` fájlra

```json
{
    "name": "konyvesbolt",
    "version": "1.0.0",
    "scripts": {
        "start": "node index.js",
        "dev": "nodemon index.js",
        "test": "jest",
        "lint": "eslint .",
        "format": "prettier --write ."
    },
    "dependencies": {
        "express": "^5.1.0"
    },
    "devDependencies": {
        "eslint": "^9.0.0",
        "jest": "^30.0.0",
        "nodemon": "^3.0.0",
        "prettier": "^3.0.0"
    }
}
```

---

# Összehasonlítás

| `scripts` bejegyzés              | Futtatási parancs | Mit hajt végre?          |
| -------------------------------- | ----------------- | ------------------------ |
| `"start": "node index.js"`       | `npm start`       | Elindítja az alkalmazást |
| `"dev": "nodemon index.js"`      | `npm run dev`     | Fejlesztői módban futtat |
| `"test": "jest"`                 | `npm test`        | Teszteket futtat         |
| `"lint": "eslint ."`             | `npm run lint`    | Kódellenőrzést végez     |
| `"format": "prettier --write ."` | `npm run format`  | Formázza a kódot         |

---

# Összefoglalás

A **`scripts`** mező a `package.json` fájlban olyan **névvel ellátott parancsokat** tartalmaz, amelyek egyszerűen futtathatók az npm segítségével. Ez megkönnyíti a gyakori feladatok – például az alkalmazás indítása, fejlesztői mód használata, tesztelés, kódellenőrzés vagy formázás – végrehajtását.

A `scripts` használata egységesebbé teszi a fejlesztési folyamatot, mivel a projekt minden fejlesztője ugyanazokat a parancsokat használhatja, függetlenül attól, hogy milyen operációs rendszeren dolgozik.
