# Mi a különbség az `nodemon sever.js` és a `node --watch server.js` script között?

A **`nodemon server.js`** és a **`node --watch server.js`** ugyanazt az alapvető célt szolgálja: **fejlesztés közben automatikusan újraindítják az alkalmazást, ha a forráskód megváltozik**.

A különbség az, hogy a **Nodemon egy külső csomag**, míg a **`--watch` a Node.js beépített funkciója**.

---

# Rövid összehasonlítás

| Tulajdonság               | `nodemon server.js`     | `node --watch server.js` |
| ------------------------- | ----------------------- | ------------------------ |
| Beépített Node.js funkció | ❌ Nem                  | ✔️ Igen                  |
| Telepítés szükséges       | ✔️ Igen                 | ❌ Nem                   |
| Automatikus újraindítás   | ✔️                      | ✔️                       |
| Konfigurálható            | ✔️ Nagyon               | ⚠️ Korlátozottabban      |
| Fájlok figyelése          | ✔️ Testreszabható       | ✔️ Alapértelmezett       |
| Érettség                  | Régebbi, sok funkcióval | Újabb, egyszerűbb        |

---

# 1. `nodemon`

A Nodemon egy külön telepíthető fejlesztői eszköz.

Telepítés:

```bash
npm install --save-dev nodemon
```

Indítás:

```bash
nodemon server.js
```

vagy:

```bash
npx nodemon server.js
```

Ha módosítod a `server.js` fájlt:

```text
Mentés
    │
    ▼
Nodemon érzékeli
    │
    ▼
Leállítja a régi folyamatot
    │
    ▼
Újraindítja az alkalmazást
```

---

# 2. `node --watch`

A Node.js újabb verzióiban (stabilan a Node.js 22-től) már beépített fájlfigyelő érhető el.

Indítás:

```bash
node --watch server.js
```

A működése hasonló:

```text
Mentés
    │
    ▼
Node.js figyelő
    │
    ▼
Újraindítás
```

Nincs szükség külön csomag telepítésére.

---

# Fő különbségek

## Telepítés

### Nodemon

```bash
npm install --save-dev nodemon
```

### Node

```bash
node --watch server.js
```

Semmit sem kell telepíteni.

---

## Konfigurálhatóság

A Nodemon sokkal több lehetőséget kínál.

Például:

```json
{
    "watch": ["src"],
    "ext": "js,json",
    "ignore": ["logs"]
}
```

Megadható:

- mely mappákat figyelje;
- mely fájltípusokat figyelje;
- mely fájlokat hagyja figyelmen kívül;
- milyen parancsot futtasson újraindításkor.

A `node --watch` ezzel szemben egyszerűbb, kevesebb beállítást kínál.

---

## Fájltípusok

A Nodemon például figyelhet:

- `.js`
- `.json`
- `.mjs`
- `.ts` (megfelelő beállításokkal)
- `.env`
- és sok más fájlt.

A `--watch` elsősorban a Node.js által betöltött fájlok változásaira koncentrál.

---

## Naplózás

A Nodemon részletes üzeneteket jelenít meg:

```text
[nodemon] restarting due to changes...
```

A `--watch` kimenete egyszerűbb és visszafogottabb.

---

## Egyedi parancsok

A Nodemon képes más programokat is indítani.

Például:

```bash
nodemon --exec ts-node app.ts
```

vagy:

```bash
nodemon --exec python app.py
```

A `node --watch` kizárólag Node.js alkalmazásokhoz használható.

---

# Teljesítmény

A `node --watch`:

- kevesebb függőséget igényel;
- gyorsan indul;
- egyszerű projektekhez kiváló.

A Nodemon:

- valamivel nagyobb erőforrást használ;
- cserébe több funkciót biztosít.

---

# Mikor melyiket érdemes használni?

## `node --watch`

Ajánlott, ha:

- modern Node.js verziót használsz;
- egyszerű Express vagy Node.js projekted van;
- nincs szükséged speciális konfigurációra;
- nem szeretnél külön fejlesztői csomagot telepíteni.

---

## Nodemon

Ajánlott, ha:

- összetettebb projekted van;
- részletes konfigurációra van szükséged;
- TypeScripttel vagy más futtatókörnyezettel dolgozol;
- egyedi újraindítási szabályokat szeretnél.

---

# Példa `package.json`

### `node --watch`

```json
{
    "scripts": {
        "dev": "node --watch server.js"
    }
}
```

Indítás:

```bash
npm run dev
```

---

### Nodemon

```json
{
    "scripts": {
        "dev": "nodemon server.js"
    }
}
```

Indítás:

```bash
npm run dev
```

---

# Összefoglalás

A **`nodemon server.js`** és a **`node --watch server.js`** egyaránt automatikusan újraindítja a Node.js alkalmazást a forráskód módosításakor. A legfontosabb különbség, hogy a **Nodemon egy külön telepíthető, sokoldalú fejlesztői eszköz**, amely részletes konfigurációs lehetőségeket és szélesebb körű támogatást nyújt, míg a **`node --watch` a Node.js beépített funkciója**, amely egyszerűbb használatot kínál telepítés nélkül. Új, kisebb vagy közepes Node.js és Express.js projektekhez ma már a `node --watch` gyakran elegendő, míg összetettebb fejlesztési környezetekben a Nodemon továbbra is hasznos választás lehet.
