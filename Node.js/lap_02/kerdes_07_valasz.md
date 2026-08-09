# Mi a feladata a `package.json` és a `package-lock.json` állományoknak és a `node_modules` mappának?

A **`package.json`**, a **`package-lock.json`** és a **`node_modules`** mappa egy Node.js projekt három legfontosabb eleme. Együtt biztosítják, hogy a projekt függőségei (külső csomagjai) kezelhetők, telepíthetők és reprodukálhatók legyenek.

---

# 1. A `package.json`

A **`package.json`** a projekt **konfigurációs fájlja**. Ebben találhatók a projekt legfontosabb adatai és a szükséges függőségek listája.

## Mire szolgál?

- a projekt nevének tárolása;
- a projekt verziójának tárolása;
- a projekt leírása;
- a belépési pont (`main`) megadása;
- a függőségek (`dependencies`) nyilvántartása;
- a fejlesztői függőségek (`devDependencies`) nyilvántartása;
- futtatható parancsok (`scripts`) definiálása;
- licenc és szerző adatainak tárolása.

---

## Példa

```json
{
    "name": "konyvesbolt",
    "version": "1.0.0",
    "description": "Könyvesbolt alkalmazás",
    "main": "index.js",
    "scripts": {
        "start": "node index.js",
        "dev": "nodemon index.js"
    },
    "dependencies": {
        "express": "^5.1.0"
    },
    "devDependencies": {
        "nodemon": "^3.1.10"
    }
}
```

---

## Fontos mezők

| Mező              | Feladata                              |
| ----------------- | ------------------------------------- |
| `name`            | A projekt neve                        |
| `version`         | A projekt verziója                    |
| `description`     | Rövid leírás                          |
| `main`            | A belépési JavaScript fájl            |
| `scripts`         | Saját npm parancsok                   |
| `dependencies`    | Futáskor szükséges csomagok           |
| `devDependencies` | Csak fejlesztéshez szükséges csomagok |
| `license`         | Licenc típusa                         |

---

# 2. A `package-lock.json`

A **`package-lock.json`** fájlt az npm automatikusan hozza létre és frissíti.

Ez a fájl **nem ugyanaz**, mint a `package.json`.

Feladata, hogy **pontosan rögzítse**, milyen csomagverziók kerültek telepítésre.

---

## Mire szolgál?

- rögzíti az összes telepített csomag pontos verzióját;
- rögzíti az összes alfüggőséget (transitív függőségeket);
- gyorsítja az `npm install` folyamatát;
- biztosítja, hogy minden fejlesztő ugyanazokat a verziókat használja.

---

## Példa

A `package.json` tartalmazhatja ezt:

```json
{
    "dependencies": {
        "express": "^5.1.0"
    }
}
```

A `^5.1.0` azt jelenti, hogy az npm későbbi kompatibilis verziót is választhat (például `5.1.2`).

A `package-lock.json` viszont rögzíti a ténylegesen telepített verziót, például:

```json
{
    "packages": {
        "node_modules/express": {
            "version": "5.1.0"
        }
    }
}
```

Így minden gépen ugyanaz a verzió települ.

---

## Miért fontos?

Tegyük fel:

- Te ma telepíted az Express-t.
- Egy kollégád egy hét múlva tölti le ugyanazt a projektet.

Ha csak a `package.json` létezne, elképzelhető, hogy már egy újabb kompatibilis verzió települne.

A `package-lock.json` ezt megakadályozza: mindenki ugyanazokat a verziókat kapja.

---

# 3. A `node_modules` mappa

Ez a mappa tartalmazza **a ténylegesen telepített csomagokat**.

---

## Mire szolgál?

Amikor kiadjuk:

```bash
npm install express
```

az npm:

1. letölti az Express csomagot;
2. letölti annak összes függőségét;
3. ezeket a `node_modules` mappába helyezi.

---

## Példa

```text
projekt/
│
├── node_modules/
│   ├── express/
│   ├── body-parser/
│   ├── cookie/
│   ├── accepts/
│   └── ...
│
├── package.json
├── package-lock.json
└── index.js
```

Bár csak az `express` csomagot telepítettük, számos további csomag is bekerül a mappába, mert az Express maga is más csomagokra épül.

---

# Miért ilyen nagy a `node_modules`?

Egyetlen csomag is sok más csomagtól függhet.

Például:

```text
Express
│
├── accepts
├── body-parser
├── cookie
├── debug
├── mime-types
├── send
└── ...
```

Ezért a `node_modules` mappa gyakran több ezer fájlt tartalmaz.

---

# Miért nem kerül Git-be?

A `node_modules` mappa könnyen újragenerálható a `package.json` és a `package-lock.json` alapján, ezért általában nem tároljuk verziókezelőben.

A `.gitignore` fájl tipikusan tartalmazza:

```text
node_modules/
```

Ehelyett elegendő a projektben kiadni:

```bash
npm install
```

Ez újra letölti az összes szükséges csomagot.

---

# A három elem kapcsolata

```
                 npm install
                       │
                       ▼
               package.json
                       │
                       ▼
          package-lock.json
                       │
                       ▼
              node_modules/
```

- A `package.json` megmondja, **milyen csomagokra van szükség**.
- A `package-lock.json` megmondja, **pontosan mely verziókat kell használni**.
- A `node_modules` tartalmazza **a ténylegesen telepített csomagokat**.

---

# Mi történik az `npm install` parancs kiadásakor?

```
npm install
      │
      ▼
Beolvassa a package.json fájlt
      │
      ▼
Megnézi a package-lock.json fájlt
      │
      ▼
Letölti a hiányzó csomagokat
      │
      ▼
Létrehozza vagy frissíti a node_modules mappát
```

---

# Összehasonlítás

| Elem                | Mire szolgál?                         | Szerkesztjük kézzel? |
| ------------------- | ------------------------------------- | -------------------- |
| `package.json`      | A projekt leírása és függőségei       | Igen                 |
| `package-lock.json` | A telepített verziók pontos rögzítése | Általában nem        |
| `node_modules`      | A letöltött csomagok tárolása         | Nem                  |

---

# Gyakorlati példa

## 1. Új projekt

```bash
npm init -y
```

Létrejön:

```text
package.json
```

---

## 2. Express telepítése

```bash
npm install express
```

Létrejön:

```text
package-lock.json
node_modules/
```

A projekt szerkezete:

```text
konyvesbolt/
│
├── node_modules/
├── package.json
├── package-lock.json
└── index.js
```

---

## 3. A projekt megosztása

A Git repóba általában csak ezek kerülnek:

```text
konyvesbolt/
│
├── package.json
├── package-lock.json
├── index.js
└── .gitignore
```

A másik fejlesztőnek elég kiadnia:

```bash
npm install
```

és a `node_modules` automatikusan létrejön.

---

# Összefoglalás

A **`package.json`** a Node.js projekt központi konfigurációs fájlja: tartalmazza a projekt adatait, a függőségeket és a futtatható parancsokat. A **`package-lock.json`** automatikusan rögzíti a telepített csomagok és azok függőségeinek pontos verzióját, így biztosítja, hogy minden fejlesztő ugyanazt a környezetet kapja. A **`node_modules`** mappa pedig a ténylegesen letöltött csomagokat tárolja, amelyeket az alkalmazás futás közben használ. Együtt biztosítják a Node.js projektek megbízható és reprodukálható függőségkezelését.
