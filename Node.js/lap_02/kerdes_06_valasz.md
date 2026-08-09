# Mi a különbség a `lokális` és a `globális csomagok` között?

A **lokális (local)** és **globális (global)** csomagok közötti különbség az, hogy **hová települnek**, illetve **milyen körből érhetők el**.

- **Lokális csomag** → csak az adott projekt használja.
- **Globális csomag** → a számítógép bármelyik projektjéből használható.

---

# 1. Lokális csomagok (Local Packages)

A **lokális csomag** egy adott projekt mappájába települ.

Telepítés:

```bash
npm install express
```

vagy

```bash
npm i express
```

A csomag a projekt `node_modules` mappájába kerül.

Például:

```text
konyvesbolt/
│
├── node_modules/
│   └── express/
│
├── package.json
├── package-lock.json
└── index.js
```

A csomag **csak ebben a projektben** használható.

---

## Mire használjuk?

A legtöbb könyvtárat lokálisan telepítjük, például:

- Express
- Axios
- Mongoose
- React
- Vue
- Lodash

Példa:

```javascript
import express from 'express';
```

---

# Miért ez az ajánlott?

Minden projekt saját verziót használhat.

Példa:

```text
Projekt A
Express 5.1

Projekt B
Express 4.18
```

A két projekt nem zavarja egymást.

---

# 2. Globális csomagok (Global Packages)

A globális csomagokat nem egy projekthez telepítjük.

Telepítés:

```bash
npm install -g nodemon
```

vagy

```bash
npm i -g nodemon
```

A `-g` jelentése:

```text
global
```

A csomag a Node.js globális könyvtárába kerül.

Ezután bármelyik projektből futtatható.

---

## Példa

```bash
nodemon app.js
```

Nincs szükség arra, hogy minden projektbe külön telepítsük.

---

# Hol találhatók?

## Lokális

```text
projekt/
│
└── node_modules/
```

---

## Globális

Windows például:

```text
C:\Users\<felhasználó>\AppData\Roaming\npm\
```

Linux/macOS például:

```text
/usr/local/lib/node_modules/
```

A pontos hely rendszerfüggő.

---

# Melyik mikor használható?

## Lokális

Csak az adott projektben.

Példa:

```bash
npm install eslint
```

Majd:

```bash
npx eslint .
```

---

## Globális

Bárhonnan.

```bash
eslint .
```

---

# Telepített globális csomagok listázása

```bash
npm list -g
```

vagy

```bash
npm ls -g
```

Példa:

```text
npm
typescript
nodemon
```

---

# Lokális csomagok listázása

```bash
npm list
```

---

# Globális csomag eltávolítása

```bash
npm uninstall -g nodemon
```

---

# Lokális csomag eltávolítása

```bash
npm uninstall express
```

---

# Miért nem ajánlott mindent globálisan telepíteni?

Tegyük fel, hogy globálisan telepíted:

```bash
npm install -g eslint
```

Egy év múlva:

- az egyik projekt ESLint 8-at használ,
- a másik ESLint 9-et.

A globális telepítés miatt verzióütközés alakulhat ki.

Ezért a legtöbb fejlesztő **lokálisan** telepíti a projektfüggőségeket.

---

# Miket szokás globálisan telepíteni?

Jellemzően olyan **parancssori eszközöket (CLI-ket)**, amelyeket sok különböző projektben használsz.

Például:

- `npm`
- `nodemon`
- `typescript` (`tsc`)
- `pnpm` vagy `yarn` (ha ezeket használod)

Sok modern CLI azonban már **`npx`** segítségével telepítés nélkül is futtatható, ezért egyre ritkábban van szükség globális telepítésre.

---

# Lokális csomag futtatása

Tegyük fel, hogy telepítettük:

```bash
npm install prettier
```

A futtatás:

```bash
npx prettier .
```

Az `npx` automatikusan a projekt `node_modules/.bin` mappájában lévő `prettier` programot használja.

---

# Összehasonlítás

| Tulajdonság               | Lokális csomag           | Globális csomag                 |
| ------------------------- | ------------------------ | ------------------------------- |
| Telepítés                 | `npm install <csomag>`   | `npm install -g <csomag>`       |
| Elhelyezés                | `node_modules/`          | Globális npm könyvtár           |
| Elérhetőség               | Csak az adott projektben | A rendszer bármely projektjéből |
| Verzió                    | Projektenként eltérhet   | Egy közös verzió                |
| `package.json`-ba bekerül | Igen                     | Nem                             |
| Ajánlott felhasználás     | Projektfüggőségek        | Általános CLI eszközök          |

---

# Összefoglalás

A **lokális csomagok** egy adott projekt részei: a projekt `node_modules` mappájába települnek, bekerülnek a `package.json` fájlba, és biztosítják, hogy minden projekt a számára megfelelő csomagverziót használja.

A **globális csomagok** ezzel szemben a teljes rendszer számára elérhetők, ezért elsősorban olyan parancssori eszközök telepítésére valók, amelyeket több projektben is használni szeretnél. A mai fejlesztési gyakorlatban a projektfüggőségeket szinte mindig **lokálisan** telepítik, míg a globális telepítést csak néhány általános CLI eszköz esetében alkalmazzák.
