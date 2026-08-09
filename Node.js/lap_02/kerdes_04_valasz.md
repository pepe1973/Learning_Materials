# Mi a különbség az `npm csomagkezelő` és az `npx parancsfuttató eszköz` között?

Az **`npm`** és az **`npx`** a Node.js ökoszisztéma két fontos parancssori eszköze. Bár gyakran együtt használják őket, **eltérő feladatot látnak el**.

Egyszerűen megfogalmazva:

- **`npm`** → **csomagokat kezel** (telepít, frissít, eltávolít).
- **`npx`** → **csomagokat futtat**.

---

# Az `npm` feladata

Az `npm` (**Node Package Manager**) csomagkezelő.

Segítségével:

- csomagokat telepíthetünk;
- csomagokat törölhetünk;
- csomagokat frissíthetünk;
- projektet hozhatunk létre;
- függőségeket kezelhetünk.

Példa:

```bash
npm install express
```

Mi történik?

1. Letölti az Express csomagot.
2. Elhelyezi a `node_modules` mappában.
3. Frissíti a `package.json` fájlt.
4. Frissíti a `package-lock.json` fájlt.

---

# Az `npx` feladata

Az `npx` **egy Node.js csomagot futtat**, anélkül hogy azt feltétlenül globálisan telepítenünk kellene.

Példa:

```bash
npx cowsay "Hello"
```

Kimenet:

```text
 _______
< Hello >
 -------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```

Ha a `cowsay` nincs telepítve:

- az `npx` letölti ideiglenesen;
- lefuttatja;
- a futás után nincs szükség globális telepítésre.

---

# Az `npm install` és az `npx` különbsége

## npm

```bash
npm install eslint
```

Eredmény:

```text
projekt
│
├── node_modules
│      └── eslint
```

Az `eslint` telepítve marad.

---

## npx

```bash
npx eslint index.js
```

Ha az `eslint`:

- telepítve van a projektben → azt használja;
- nincs telepítve → letölti a futtatáshoz (ha szükséges), majd végrehajtja.

---

# Példa: React projekt létrehozása

Régebben:

```bash
npm install -g create-react-app
```

Ez globálisan telepítette a programot.

Ezután:

```bash
create-react-app my-app
```

---

Modern megoldás:

```bash
npx create-react-app my-app
```

Az `npx`:

- letölti a legfrissebb verziót (ha szükséges);
- futtatja;
- nem igényel globális telepítést.

---

# Példa: Vite projekt

```bash
npx create-vite@latest
```

vagy

```bash
npm create vite@latest
```

Mindkettő létrehozza az új projektet, de az `npx` közvetlenül futtatja a megfelelő csomagot.

---

# Mikor használjuk az `npm`-et?

Ha:

- új csomagot szeretnénk telepíteni;
- függőségeket frissítünk;
- csomagokat törlünk;
- `package.json`-t kezelünk.

Példák:

```bash
npm install express
```

```bash
npm uninstall express
```

```bash
npm update
```

---

# Mikor használjuk az `npx`-et?

Ha:

- egy programot csak egyszer szeretnénk futtatni;
- nem akarjuk globálisan telepíteni;
- egy projektben telepített CLI eszközt szeretnénk elindítani;
- mindig a legfrissebb verziót szeretnénk használni.

Példák:

```bash
npx eslint .
```

```bash
npx prettier .
```

```bash
npx jest
```

```bash
npx create-next-app
```

---

# Mi történik a háttérben?

Tegyük fel:

```bash
npx prettier index.js
```

Az `npx` a következő sorrendben keres:

1. Megnézi, hogy a projekt `node_modules/.bin` mappájában van-e `prettier`.
2. Ha igen, azt futtatja.
3. Ha nincs, letölti a szükséges csomagot (ha kell), majd végrehajtja.

Ezért nem szükséges globális telepítés.

---

# Gyakorlati példa

## npm

```bash
npm install nodemon
```

Ezután:

```text
node_modules/
    nodemon/
```

A csomag a projekt része lesz.

---

## npx

```bash
npx nodemon app.js
```

A `nodemon` azonnal elindul, és ha már telepítve van a projektben, azt a verziót használja.

---

# Előnyök és hátrányok

## npm előnyei

- tartós telepítés;
- verziókezelés;
- projektfüggőségek nyilvántartása;
- offline is használható a már telepített csomag.

### Hátránya

- telepíteni kell a csomagot;
- a `node_modules` mappa jelentősen megnőhet.

---

## npx előnyei

- nem kell globális telepítés;
- egyszeri futtatásra kiváló;
- gyakran automatikusan a legfrissebb verziót használja;
- elkerülhetők a globális verzióütközések.

### Hátránya

- első futáskor időt vehet igénybe a csomag letöltése;
- internetkapcsolat szükséges lehet, ha a csomag nincs helyben.

---

# Összehasonlítás

| Tulajdonság                  | `npm`                | `npx`                            |
| ---------------------------- | -------------------- | -------------------------------- |
| Fő feladat                   | Csomagkezelés        | Csomag futtatása                 |
| Telepít csomagot             | ✔                    | Csak szükség esetén, futtatáshoz |
| Futtat programot             | Közvetve (`npm run`) | ✔                                |
| Globális telepítés szükséges | Néha                 | Nem                              |
| `package.json` módosítása    | ✔                    | ✖                                |
| `node_modules` használata    | ✔                    | ✔ (ha van helyi telepítés)       |

---

# Tipikus parancsok

| `npm`                   | `npx`                         |
| ----------------------- | ----------------------------- |
| `npm install express`   | `npx eslint .`                |
| `npm install axios`     | `npx prettier .`              |
| `npm update`            | `npx create-react-app my-app` |
| `npm uninstall express` | `npx create-next-app`         |
| `npm run dev`           | `npx nodemon app.js`          |

---

# Összefoglalás

Az **`npm`** és az **`npx`** egymást kiegészítő eszközök. Az **`npm`** a csomagok telepítésére és kezelésére szolgál, míg az **`npx`** elsősorban csomagok futtatására használható anélkül, hogy azokat globálisan telepíteni kellene.

A modern Node.js-fejlesztésben jellemzően:

- **`npm`-et** használunk a projekt függőségeinek kezelésére és a `package.json` karbantartására.
- **`npx`-et** használunk CLI eszközök egyszeri vagy projekt-specifikus futtatására, például `eslint`, `prettier`, `vite` vagy `create-react-app` esetén.
