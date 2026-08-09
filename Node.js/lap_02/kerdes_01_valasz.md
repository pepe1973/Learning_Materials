# Hogyan kell telepíteni a `Node.js`-t?

A **Node.js telepítése** egyszerű folyamat. A telepítő automatikusan feltelepíti a **Node.js futtatókörnyezetet** és az **npm** (Node Package Manager) csomagkezelőt is.

Az alábbi útmutató a leggyakoribb operációs rendszerekre mutatja be a telepítést.

---

# 1. A Node.js letöltése

Nyisd meg a Node.js hivatalos weboldalát:

**[Node.js hivatalos letöltési oldala](https://nodejs.org?utm_source=chatgpt.com)**

Itt általában két fő verzió közül választhatsz:

- **LTS (Long Term Support)** – hosszú távon támogatott, stabil verzió. Ezt ajánlott használni tanuláshoz és a legtöbb projekthez.
- **Current** – a legújabb funkciókat tartalmazó verzió. Fejlesztőknek vagy teszteléshez ajánlott.

**Kezdőknek az LTS verzió telepítése javasolt.**

---

# 2. Telepítés Windows rendszeren

1. Töltsd le az **LTS** telepítőt (`.msi`).
2. Indítsd el a telepítőt.
3. Kattints a **Next** gombra.
4. Fogadd el a licencfeltételeket.
5. Hagyd meg az alapértelmezett telepítési helyet.
6. Hagyd bekapcsolva az összes alapértelmezett összetevőt.
7. Kattints az **Install** gombra.
8. A telepítés végén kattints a **Finish** gombra.

A telepítő automatikusan:

- telepíti a Node.js-t,
- telepíti az npm-et,
- hozzáadja a Node.js-t a rendszer `PATH` környezeti változójához.

---

# 3. Telepítés Linux rendszeren

Debian és Ubuntu alapú rendszereken:

```bash
sudo apt update
sudo apt install nodejs npm
```

A disztribúció csomagkezelőjében elérhető verzió azonban gyakran régebbi.

Ha mindig a legfrissebb LTS vagy Current verziót szeretnéd használni, érdemes a Node.js hivatalos csomagforrását vagy egy verziókezelőt (például `nvm`) használni.

---

# 4. Telepítés macOS rendszeren

Homebrew használatával:

```bash
brew install node
```

Vagy töltsd le a telepítőt a hivatalos weboldalról.

---

# 5. A telepítés ellenőrzése

Nyiss egy terminált vagy parancssort, majd írd be:

```bash
node -v
```

Példa:

```text
v24.8.0
```

Ez jelzi, hogy a Node.js megfelelően települt.

---

# 6. Az npm ellenőrzése

```bash
npm -v
```

Példa:

```text
11.6.0
```

Ez mutatja az npm verzióját.

---

# 7. Az npx ellenőrzése

Az `npx` a modern Node.js telepítések része.

```bash
npx -v
```

Példa:

```text
11.6.0
```

---

# 8. Az első Node.js program

Hozz létre egy `hello.js` nevű fájlt:

```javascript
console.log('Hello Node.js!');
```

Futtasd:

```bash
node hello.js
```

Kimenet:

```text
Hello Node.js!
```

---

# 9. A Node.js REPL használata

Indítsd el:

```bash
node
```

Ezután közvetlenül JavaScript utasításokat írhatsz:

```javascript
> 10 + 20
30

> "Hello".toUpperCase()
'HELLO'
```

Kilépés:

```text
.exit
```

vagy

```text
Ctrl + C
```

(kétszer egymás után).

---

# 10. Telepített verziók ellenőrzése

```bash
node -v
npm -v
npx -v
```

Példa:

```text
v24.8.0
11.6.0
11.6.0
```

---

# 11. Gyakori hibák

### `'node' is not recognized as an internal or external command`

**Ok:** A Node.js nincs telepítve, vagy nem került be a `PATH` környezeti változóba.

**Megoldás:**

- telepítsd újra a Node.js-t;
- ellenőrizd, hogy a telepítő hozzáadta-e a `PATH`-hoz;
- indítsd újra a terminált vagy a számítógépet.

---

### `npm: command not found`

**Ok:** Az npm nincs telepítve, vagy nem található a `PATH`-ban.

**Megoldás:**

- telepítsd újra a Node.js-t;
- ellenőrizd a `PATH` beállításait.

---

# 12. Verziókezelő használata (haladó)

Ha több Node.js verzióval dolgozol, érdemes verziókezelőt használni.

A legnépszerűbb:

- **nvm (Node Version Manager)** – Linux és macOS rendszerekhez.
- **nvm-windows** – Windows rendszerekhez.

Ezekkel egyszerűen válthatsz különböző Node.js verziók között, ami különösen hasznos több projekt esetén.

---

# Összefoglalás

A Node.js telepítése során a futtatókörnyezet és az npm csomagkezelő is felkerül a gépre. A legtöbb felhasználó számára a **hivatalos LTS verzió** telepítése a legjobb választás, mert stabil és hosszú távon támogatott.

A sikeres telepítés után a következő parancsokkal ellenőrizheted a rendszert:

```bash
node -v
npm -v
npx -v
```

Ha ezek verziószámot írnak ki, akkor a Node.js használatra kész, és elkezdheted a JavaScript programok futtatását vagy új projektek létrehozását.
