# Mi a különbség az `npm init` és az `npm init -y` utasítások között?

Az **`npm init`** és az **`npm init -y`** parancsok egy új Node.js projekt inicializálására szolgálnak. Mindkettő létrehoz egy **`package.json`** fájlt, de eltérő módon.

- **`npm init`** → interaktív módon kérdéseket tesz fel.
- **`npm init -y`** → automatikusan létrehozza a `package.json` fájlt az alapértelmezett értékekkel.

---

# Az `npm init`

Ha kiadjuk a következő parancsot:

```bash
npm init
```

az npm egymás után kérdéseket tesz fel.

Például:

```text
package name: (elso-projekt)
version: (1.0.0)
description:
entry point: (index.js)
test command:
git repository:
keywords:
author:
license: (ISC)
```

A válaszok alapján elkészíti a `package.json` fájlt.

Például:

```json
{
    "name": "elso-projekt",
    "version": "1.0.0",
    "description": "Első Node.js projektem",
    "main": "index.js",
    "scripts": {
        "test": "echo \"Error: no test specified\" && exit 1"
    },
    "author": "Péter",
    "license": "ISC"
}
```

---

# Az `npm init -y`

A `-y` kapcsoló jelentése:

```text
--yes
```

Ez azt jelenti:

> **Minden kérdésre automatikusan az alapértelmezett választ adja.**

Parancs:

```bash
npm init -y
```

Nincs kérdéssorozat.

Az npm azonnal elkészíti a `package.json` fájlt.

Például:

```json
{
    "name": "projekt",
    "version": "1.0.0",
    "description": "",
    "main": "index.js",
    "scripts": {
        "test": "echo \"Error: no test specified\" && exit 1"
    },
    "keywords": [],
    "author": "",
    "license": "ISC"
}
```

---

# Mi történik a háttérben?

Mindkét parancs ugyanazt a műveletet végzi:

1. létrehozza a `package.json` fájlt;
2. kitölti annak mezőit.

A különbség csak az, hogy **ki adja meg az értékeket**:

- `npm init` → a felhasználó.
- `npm init -y` → az npm alapértelmezett értékei.

---

# Összehasonlítás

| Tulajdonság                       | `npm init` | `npm init -y` |
| --------------------------------- | ---------- | ------------- |
| Kérdéseket tesz fel               | ✔          | ✖             |
| Automatikus                       | ✖          | ✔             |
| Személyre szabható                | ✔          | Csak utólag   |
| Gyors                             | ✖          | ✔             |
| Létrehozza a `package.json` fájlt | ✔          | ✔             |

---

# Mikor melyiket használjuk?

## `npm init`

Akkor célszerű használni, ha:

- fontos, hogy a projekt adatai rögtön helyesen kerüljenek be;
- nyílt forráskódú (open source) csomagot készítesz;
- azonnal szeretnéd megadni a szerzőt, licencet, leírást vagy a Git repository címét.

---

## `npm init -y`

Ez a leggyakrabban használt változat.

Akkor ajánlott, ha:

- gyorsan szeretnél új projektet létrehozni;
- tanulási célból dolgozol;
- a hiányzó adatokat később is be tudod írni a `package.json` fájlba.

---

# Példa

## 1. Projekt létrehozása

```bash
mkdir elso-projekt
cd elso-projekt
```

---

## 2. Inicializálás

```bash
npm init -y
```

---

## 3. A létrejött mappaszerkezet

```text
elso-projekt/
│
└── package.json
```

---

## 4. Express telepítése

```bash
npm install express
```

A projekt ezután így nézhet ki:

```text
elso-projekt/
│
├── node_modules/
├── package.json
├── package-lock.json
└── index.js
```

---

# Az alapértelmezett értékek módosítása

Az `npm init -y` által használt alapértékek testre szabhatók az npm konfigurációjával.

Például:

```bash
npm config set init-author-name "Péter"
npm config set init-license MIT
```

Ezután az `npm init -y` már ezeket az értékeket használja.

Az aktuális beállítások megtekintése:

```bash
npm config list
```

---

# Összefoglalás

Az **`npm init`** és az **`npm init -y`** ugyanazt a célt szolgálja: létrehozzák a projekt **`package.json`** fájlját. A különbség az, hogy az **`npm init`** interaktív módon kérdéseket tesz fel, míg az **`npm init -y`** automatikusan, az alapértelmezett értékekkel hozza létre a fájlt.

A gyakorlatban a fejlesztők többsége az **`npm init -y`** parancsot használja, mert gyorsabb, és a `package.json` később bármikor egyszerűen szerkeszthető.
