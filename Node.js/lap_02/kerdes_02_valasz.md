# Mi az a `REPL` és hogyan használható `Node.js` esetén?

A **REPL** a Node.js egyik beépített, interaktív parancssori környezete, amely lehetővé teszi JavaScript kódok azonnali végrehajtását fájl létrehozása nélkül. Kiváló eszköz tanulásra, kísérletezésre és hibakeresésre.

---

# Mit jelent a REPL?

A **REPL** az alábbi angol szavak rövidítése:

- **R** (**Read**) – Beolvassa a beírt utasítást.
- **E** (**Eval**) – Kiértékeli (végrehajtja) a JavaScript kódot.
- **P** (**Print**) – Kiírja az eredményt.
- **L** (**Loop**) – Visszatér a várakozó állapotba, és újabb utasításra vár.

Ez a folyamat folyamatosan ismétlődik:

```text
Beolvasás
    │
    ▼
Kiértékelés
    │
    ▼
Eredmény kiírása
    │
    ▼
Újabb utasítás várása
```

---

# A REPL indítása

Nyiss egy terminált vagy parancssort, majd írd be:

```bash
node
```

Ha a Node.js megfelelően telepítve van, megjelenik a REPL promptja:

```text
Welcome to Node.js v24.x.x.
Type ".help" for more information.
>
```

A `>` jel mutatja, hogy a REPL várja a következő JavaScript utasítást.

---

# 1. Egyszerű számítások

```javascript
> 10 + 5
```

Kimenet:

```text
15
```

---

```javascript
> 12 * 8
```

Kimenet:

```text
96
```

---

```javascript
> Math.sqrt(81)
```

Kimenet:

```text
9
```

---

# 2. Szövegek kezelése

```javascript
> "Hello Node.js"
```

Kimenet:

```text
'Hello Node.js'
```

---

```javascript
> "alma".toUpperCase()
```

Kimenet:

```text
'ALMA'
```

---

```javascript
> "Node".repeat(3)
```

Kimenet:

```text
'NodeNodeNode'
```

---

# 3. Változók használata

```javascript
> let nev = "Péter"
```

Kimenet:

```text
undefined
```

Ezután:

```javascript
> nev
```

Kimenet:

```text
'Péter'
```

---

```javascript
> let kor = 25
```

```javascript
> kor + 5
```

Kimenet:

```text
30
```

---

# 4. Objektumok létrehozása

```javascript
> const ember = {
... nev: "Anna",
... kor: 30
... }
```

Kimenet:

```javascript
{ nev: 'Anna', kor: 30 }
```

---

Tulajdonság lekérdezése:

```javascript
> ember.nev
```

Kimenet:

```text
'Anna'
```

---

# 5. Tömbök használata

```javascript
> const szamok = [10,20,30]
```

```javascript
> szamok
```

Kimenet:

```javascript
[10, 20, 30];
```

---

```javascript
> szamok.push(40)
```

Kimenet:

```text
4
```

---

```javascript
> szamok
```

Kimenet:

```javascript
[10, 20, 30, 40];
```

---

# 6. Függvények létrehozása

```javascript
> function koszon(nev) {
... return `Szia ${nev}!`;
... }
```

Használata:

```javascript
> koszon("Péter")
```

Kimenet:

```text
'Szia Péter!'
```

---

# 7. Beépített objektumok használata

```javascript
> Date.now()
```

Példa:

```text
1754290000000
```

---

```javascript
> Math.PI
```

Kimenet:

```text
3.141592653589793
```

---

```javascript
> process.version
```

Példa:

```text
'v24.8.0'
```

---

# 8. Modulok betöltése

CommonJS környezetben:

```javascript
> const os = require("node:os")
```

Majd:

```javascript
> os.platform()
```

Példa:

```text
'win32'
```

---

Másik példa:

```javascript
> const path = require("node:path")
```

```javascript
> path.basename("C:\\projekt\\index.js")
```

Kimenet:

```text
'index.js'
```

---

# 9. Aszinkron műveletek

A modern Node.js REPL támogatja a **top-level `await`** használatát.

```javascript
> const fs = await import("node:fs/promises")
```

```javascript
> const szoveg = await fs.readFile("adat.txt", "utf8")
```

```javascript
> console.log(szoveg)
```

---

# 10. Többsoros kód

Ha egy utasítás több sorból áll, a REPL automatikusan folytatást kér:

```javascript
> for (let i = 1; i <= 3; i++) {
... console.log(i);
... }
```

Kimenet:

```text
1
2
3
```

---

# Hasznos REPL parancsok

A REPL-ben a ponttal (`.`) kezdődő utasítások speciális parancsok.

## Súgó

```text
.help
```

Megjeleníti az összes elérhető REPL parancsot.

---

## Kilépés

```text
.exit
```

vagy:

```text
Ctrl + C
```

(kétszer egymás után).

---

## A képernyő törlése

```text
.clear
```

---

## A munkakörnyezet törlése

```text
.clear
```

Ez nemcsak a képernyőt törli, hanem a korábban létrehozott változókat és függvényeket is eltávolítja a REPL aktuális környezetéből.

---

## Utolsó kifejezés megismétlése

```text
.editor
```

Szerkesztő módba lép, ahol hosszabb JavaScript kódot írhatunk be.

Kilépés:

```text
Ctrl + D
```

---

# REPL és JavaScript fájl összehasonlítása

| REPL                 | JavaScript fájl                   |
| -------------------- | --------------------------------- |
| Azonnali végrehajtás | Fájlból fut                       |
| Nem kell menteni     | Menteni kell                      |
| Gyors kísérletezés   | Programok fejlesztése             |
| Tanulásra kiváló     | Alkalmazások készítésére alkalmas |
| Interaktív           | Nem interaktív                    |

---

# Mikor érdemes használni?

A REPL különösen hasznos:

- JavaScript nyelv tanulásakor;
- Node.js API-k kipróbálásakor;
- matematikai számításokhoz;
- reguláris kifejezések teszteléséhez;
- hibakereséshez;
- kisebb kódrészletek gyors kipróbálásához;
- beépített modulok működésének megismeréséhez.

---

# Összefoglalás

A **REPL (Read–Eval–Print–Loop)** a Node.js interaktív parancssori környezete, amely lehetővé teszi JavaScript kódok azonnali végrehajtását. A `node` parancs kiadásával indítható, és ideális tanulásra, kísérletezésre, hibakeresésre és a Node.js beépített moduljainak gyors kipróbálására.

A REPL egyik legnagyobb előnye, hogy **nem kell külön `.js` fájlt létrehozni**: a beírt utasítások azonnal lefutnak, az eredményük pedig rögtön megjelenik a terminálban. Ez jelentősen felgyorsítja a fejlesztést és az új nyelvi elemek vagy API-k megismerését.
