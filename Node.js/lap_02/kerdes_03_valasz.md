# Mi az `npm` (`Node Package Manager`) és mire használható?

Az **npm (Node Package Manager)** a Node.js hivatalos **csomagkezelője (package manager)**. Segítségével külső JavaScript csomagokat (könyvtárakat, modulokat, keretrendszereket) telepíthetünk, frissíthetünk, eltávolíthatunk és kezelhetünk.

Az npm a Node.js telepítőjével együtt automatikusan felkerül a számítógépre, ezért külön telepítést általában nem igényel.

---

# Mi az a csomag (package)?

Egy **csomag** egy újra felhasználható JavaScript kódot tartalmazó egység, amelyet más fejlesztők készítettek, és amelyet a saját projektünkben is használhatunk.

Néhány ismert npm csomag:

- **Express** – webszerverek és REST API-k készítésére.
- **React** – felhasználói felületek fejlesztésére.
- **Axios** – HTTP kérések küldésére.
- **Lodash** – segédfüggvények gyűjteménye.
- **Mongoose** – MongoDB adatbázis kezelésére.

---

# Mire használható az npm?

Az npm legfontosabb feladatai:

- csomagok telepítése;
- csomagok eltávolítása;
- csomagok frissítése;
- projektfüggőségek kezelése;
- projekt inicializálása;
- saját parancsfájlok (scripts) futtatása;
- verziókezelés támogatása;
- csomagok közzététele az npm Registry-ben.

---

# Az npm verziójának ellenőrzése

```bash
npm -v
```

Példa:

```text
11.6.0
```

---

# Az npm Registry

Az npm egy központi csomagtárral (Registry) dolgozik, amely több millió nyílt forráskódú csomagot tartalmaz.

Például:

- Express
- React
- Vue
- Angular
- TypeScript
- Jest
- Bootstrap

Amikor kiadjuk a `npm install` parancsot, az npm innen tölti le a szükséges csomagokat.

---

# Új projekt létrehozása

Egy új projekt inicializálása:

```bash
npm init
```

Az npm több kérdést tesz fel:

```text
package name:
version:
description:
author:
license:
```

A végén létrejön egy `package.json` állomány.

---

## Gyors inicializálás

```bash
npm init -y
```

A `-y` kapcsoló minden kérdésre az alapértelmezett választ adja.

---

# A `package.json`

A projekt legfontosabb konfigurációs fájlja.

Példa:

```json
{
    "name": "elso-projekt",
    "version": "1.0.0",
    "description": "Node.js példa",
    "main": "index.js",
    "scripts": {
        "start": "node index.js"
    }
}
```

Ebben tárolódnak többek között:

- a projekt neve;
- verziója;
- függőségei;
- futtatható parancsfájljai (`scripts`);
- licencinformációk.

---

# Csomag telepítése

Például az Express telepítése:

```bash
npm install express
```

vagy röviden:

```bash
npm i express
```

Az npm:

- letölti a csomagot;
- létrehozza a `node_modules` mappát (ha még nem létezik);
- frissíti a `package.json` fájlt;
- létrehozza vagy frissíti a `package-lock.json` fájlt.

---

# Több csomag telepítése

```bash
npm install express axios cors
```

---

# Fejlesztői függőség telepítése

Ezekre csak fejlesztés közben van szükség.

```bash
npm install --save-dev nodemon
```

Rövidebben:

```bash
npm i -D nodemon
```

A `package.json` fájlban a `devDependencies` szakaszba kerülnek.

---

# Csomag eltávolítása

```bash
npm uninstall express
```

vagy

```bash
npm remove express
```

---

# Csomag frissítése

```bash
npm update
```

Egy adott csomag frissítése:

```bash
npm update express
```

---

# Telepített csomagok megtekintése

```bash
npm list
```

Globális csomagok:

```bash
npm list -g
```

---

# Csomag keresése

```bash
npm search express
```

---

# Projekt függőségeinek telepítése

Ha letöltöttünk egy projektet, amely tartalmaz `package.json` fájlt:

```bash
npm install
```

Az npm automatikusan telepíti az összes szükséges függőséget.

---

# Saját parancsfájlok (Scripts)

A `package.json` fájlban:

```json
{
    "scripts": {
        "start": "node index.js",
        "dev": "node app.js"
    }
}
```

Futtatás:

```bash
npm run dev
```

A `start` parancs különleges, ezért ezt rövidebben is futtathatjuk:

```bash
npm start
```

---

# Globális telepítés

Bizonyos eszközöket érdemes globálisan telepíteni.

```bash
npm install -g nodemon
```

Ezután bármelyik projektből használható:

```bash
nodemon app.js
```

---

# A `node_modules` mappa

Minden telepített csomag ide kerül.

```text
projekt/
│
├── node_modules/
├── package.json
├── package-lock.json
└── index.js
```

Ez a mappa gyakran több száz vagy több ezer fájlt tartalmaz, ezért általában **nem kerül verziókezelésbe** (például Git esetén a `.gitignore` fájlban szerepel).

---

# A `package-lock.json`

Az npm automatikusan létrehozza.

Feladata:

- rögzíti a telepített csomagok pontos verzióját;
- biztosítja, hogy minden fejlesztő ugyanazokat a verziókat használja;
- gyorsabbá teszi a telepítést.

---

# Gyakran használt npm parancsok

| Parancs                  | Jelentése                     |
| ------------------------ | ----------------------------- |
| `npm init`               | Új projekt létrehozása        |
| `npm init -y`            | Gyors inicializálás           |
| `npm install`            | Függőségek telepítése         |
| `npm install <csomag>`   | Csomag telepítése             |
| `npm uninstall <csomag>` | Csomag eltávolítása           |
| `npm update`             | Csomagok frissítése           |
| `npm list`               | Telepített csomagok listázása |
| `npm search`             | Csomag keresése               |
| `npm run <script>`       | Saját script futtatása        |
| `npm start`              | A `start` script futtatása    |
| `npm test`               | A `test` script futtatása     |

---

# npm, npx és Node.js kapcsolata

| Eszköz      | Feladata                                                                                                |
| ----------- | ------------------------------------------------------------------------------------------------------- |
| **Node.js** | JavaScript futtatókörnyezet szerveroldalon.                                                             |
| **npm**     | Csomagok telepítése és projektek kezelése.                                                              |
| **npx**     | Csomagok egyszeri futtatása telepítés nélkül, vagy a projektben telepített eszközök közvetlen indítása. |

Például:

```bash
npx create-react-app my-app
```

Az `npx` letölti (ha szükséges), futtatja az eszközt, majd kilép, anélkül hogy azt globálisan telepítenénk.

---

# Mikor használjuk az npm-et?

Az npm-et szinte minden Node.js projektben használjuk:

- új projekt létrehozásakor;
- külső könyvtárak telepítésekor;
- függőségek frissítésekor;
- fejlesztői eszközök (például `nodemon`, `eslint`, `prettier`) telepítésekor;
- saját parancsfájlok futtatásakor;
- projektek megosztásakor.

---

# Összefoglalás

Az **npm (Node Package Manager)** a Node.js hivatalos csomagkezelője, amely lehetővé teszi JavaScript csomagok telepítését, frissítését, eltávolítását és kezelését. Emellett gondoskodik a projekt függőségeinek nyilvántartásáról a `package.json` és `package-lock.json` fájlok segítségével, valamint támogatja saját parancsfájlok (`scripts`) futtatását.

Az npm a modern JavaScript-fejlesztés egyik alapvető eszköze: nélküle a legtöbb Node.js, React, Angular, Vue vagy más JavaScript-alapú projekt fejlesztése jelentősen nehezebb lenne.
