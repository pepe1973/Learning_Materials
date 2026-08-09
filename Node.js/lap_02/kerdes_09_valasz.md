# Mi azok a `parancssori argumentumok` és a `környezeti változók`?

A **parancssori argumentumok (Command Line Arguments)** és a **környezeti változók (Environment Variables)** két különböző módot biztosítanak arra, hogy egy program külső adatokat kapjon futás közben. Mindkettő gyakran használt Node.js alkalmazásokban, de eltérő célra szolgálnak.

---

# Mi az a parancssori argumentum?

A **parancssori argumentum** olyan érték, amelyet a program indításakor adunk meg a parancs után.

Például:

```bash
node app.js Péter 25
```

Ebben az esetben:

- `node` → a Node.js futtatókörnyezet,
- `app.js` → a futtatandó program,
- `Péter` és `25` → parancssori argumentumok.

---

# A parancssori argumentumok elérése

Node.js-ben a `process.argv` tömb tartalmazza őket.

```javascript
console.log(process.argv);
```

Ha a programot így indítjuk:

```bash
node app.js Péter 25
```

A kimenet például:

```javascript
['C:\\Program Files\\nodejs\\node.exe', 'C:\\projekt\\app.js', 'Péter', '25'];
```

A tömb elemei:

| Index | Jelentése                                      |
| ----: | ---------------------------------------------- |
|   `0` | A Node.js futtatható állományának elérési útja |
|   `1` | A futtatott JavaScript fájl elérési útja       |
|   `2` | Első felhasználói argumentum                   |
|   `3` | Második felhasználói argumentum                |
|   ... | További argumentumok                           |

---

# Példa: Név kiírása

```javascript
const nev = process.argv[2];

console.log(`Szia ${nev}!`);
```

Futtatás:

```bash
node app.js Anna
```

Kimenet:

```text
Szia Anna!
```

---

# Példa: Két szám összeadása

```javascript
const a = Number(process.argv[2]);
const b = Number(process.argv[3]);

console.log(a + b);
```

Futtatás:

```bash
node app.js 15 8
```

Kimenet:

```text
23
```

---

# Mi az a környezeti változó?

A **környezeti változó** egy **név–érték pár**, amelyet az operációs rendszer vagy a futtatási környezet biztosít a program számára.

Példák:

- felhasználónév;
- ideiglenes mappa;
- futtatási környezet (`development`, `production`);
- adatbázis jelszó;
- API kulcs.

---

# A környezeti változók elérése

Node.js-ben a `process.env` objektumon keresztül érhetők el.

```javascript
console.log(process.env);
```

---

# Egy változó kiolvasása

```javascript
console.log(process.env.USERNAME);
```

Windows rendszeren például:

```text
Péter
```

Linux/macOS rendszeren gyakran:

```javascript
console.log(process.env.USER);
```

---

# Saját környezeti változó használata

## Windows (Parancssor)

```cmd
set NEV=Péter
node app.js
```

## Windows (PowerShell)

```powershell
$env:NEV="Péter"
node app.js
```

## Linux/macOS

```bash
NEV=Péter node app.js
```

JavaScript:

```javascript
console.log(process.env.NEV);
```

Kimenet:

```text
Péter
```

---

# Mire használjuk a környezeti változókat?

Leggyakrabban:

- adatbázis kapcsolat;
- API kulcsok;
- portszám;
- fejlesztői vagy éles környezet kiválasztása;
- titkos adatok tárolása.

Példa:

```javascript
const PORT = process.env.PORT || 3000;

console.log(PORT);
```

Ha nincs `PORT` változó beállítva, akkor a program a `3000` portot használja.

---

# Gyakori környezeti változók

| Változó                | Jelentése                                                 |
| ---------------------- | --------------------------------------------------------- |
| `PORT`                 | A szerver portszáma                                       |
| `NODE_ENV`             | Futtatási környezet (`development`, `production`, `test`) |
| `PATH`                 | A végrehajtható programok keresési útvonala               |
| `HOME` / `USERPROFILE` | A felhasználó saját mappája                               |
| `TEMP` / `TMP`         | Ideiglenes fájlok mappája                                 |

---

# Parancssori argumentum vagy környezeti változó?

## Parancssori argumentum

```bash
node app.js input.txt output.txt
```

A fájlnevek közvetlenül a program futtatásakor változnak.

---

## Környezeti változó

```bash
PORT=5000 node app.js
```

A program működési környezetét állítjuk be.

---

# Együtt használva

```javascript
const fajl = process.argv[2];
const port = process.env.PORT || 3000;

console.log('Fájl:', fajl);
console.log('Port:', port);
```

Futtatás Linux/macOS rendszeren:

```bash
PORT=8080 node app.js adat.txt
```

Kimenet:

```text
Fájl: adat.txt
Port: 8080
```

---

# Melyiket mikor használjuk?

## Parancssori argumentum

Akkor célszerű használni, ha:

- a felhasználó minden futtatáskor más adatot ad meg;
- fájlneveket kell megadni;
- számokat vagy egyéb paramétereket szeretnénk átadni.

Példák:

```bash
node app.js input.txt
node app.js 15 20
node app.js --verbose
```

---

## Környezeti változó

Akkor célszerű használni, ha:

- konfigurációs adatokat kell átadni;
- érzékeny adatokat (például jelszavakat vagy API kulcsokat) szeretnénk a forráskódon kívül tárolni;
- ugyanazt a beállítást több futtatás során is használjuk.

Példák:

```text
PORT=3000
DB_HOST=localhost
API_KEY=...
NODE_ENV=production
```

---

# Összehasonlítás

| Tulajdonság                         | Parancssori argumentum            | Környezeti változó                            |
| ----------------------------------- | --------------------------------- | --------------------------------------------- |
| Elérés                              | `process.argv`                    | `process.env`                                 |
| Megadás                             | A parancs után                    | Az operációs rendszer vagy a shell biztosítja |
| Tipikus használat                   | Fájlnevek, kapcsolók, paraméterek | Konfiguráció, portok, jelszavak, API kulcsok  |
| Minden futtatáskor változhat        | Igen                              | Általában ritkábban                           |
| Érzékeny adatok tárolására alkalmas | Nem ajánlott                      | Igen                                          |

---

# Összefoglalás

A **parancssori argumentumok** a program indításakor átadott paraméterek, amelyeket a Node.js a `process.argv` tömbben tesz elérhetővé. Elsősorban olyan adatok átadására használjuk őket, amelyek futtatásonként változhatnak, például fájlnevek vagy egyéb bemeneti értékek.

A **környezeti változók** ezzel szemben a program működési környezetét írják le, és a `process.env` objektumon keresztül érhetők el. Ideálisak konfigurációs és érzékeny adatok – például portszámok, adatbázis-kapcsolati adatok vagy API kulcsok – kezelésére, mert nem szükséges őket a forráskódban tárolni.
