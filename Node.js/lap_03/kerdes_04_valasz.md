# Mire használható a `node:os` beépített `Node.js` modul?

A **`node:os`** modul a Node.js egyik beépített modulja, amely **az operációs rendszerről és a számítógép hardveréről szolgáltat információkat**. Segítségével lekérdezhetjük például a platform típusát, a processzorok számát, a memória méretét, a felhasználó saját könyvtárát vagy az ideiglenes fájlok könyvtárát.

A `node:os` modul **nem módosítja az operációs rendszert**, csak információkat olvas ki róla.

---

# A modul importálása

## CommonJS

```javascript
const os = require('os');
```

## ECMAScript Modules (ESM)

```javascript
import os from 'node:os';
```

---

# Mire használható a `node:os`?

A leggyakoribb feladatai:

- operációs rendszer típusának lekérdezése;
- platform azonosítása;
- processzorok adatainak lekérdezése;
- memória méretének meghatározása;
- szabad memória lekérdezése;
- felhasználó saját könyvtárának lekérdezése;
- ideiglenes könyvtár elérési útjának meghatározása;
- gép nevének lekérdezése;
- rendszer üzemidejének meghatározása;
- hálózati interfészek adatainak lekérdezése.

---

# 1. Operációs rendszer neve (`type()`)

```javascript
import os from 'node:os';

console.log(os.type());
```

Lehetséges eredmények:

Windows:

```text
Windows_NT
```

Linux:

```text
Linux
```

macOS:

```text
Darwin
```

---

# 2. Platform neve (`platform()`)

```javascript
import os from 'node:os';

console.log(os.platform());
```

Lehetséges eredmények:

```text
win32
linux
darwin
```

A `platform()` eredményét gyakran használják platformfüggő kód írásakor.

---

# 3. Processzor architektúrája (`arch()`)

```javascript
import os from 'node:os';

console.log(os.arch());
```

Például:

```text
x64
arm64
ia32
```

---

# 4. CPU-k adatainak lekérdezése (`cpus()`)

```javascript
import os from 'node:os';

console.log(os.cpus());
```

Egy elem például:

```javascript
{
  model: "Intel(R) Core(TM) i7-12700",
  speed: 2500,
  times: {
    user: 125640,
    nice: 0,
    sys: 41250,
    idle: 987654,
    irq: 0
  }
}
```

A processzorok száma:

```javascript
console.log(os.cpus().length);
```

Például:

```text
12
```

---

# 5. Teljes memória (`totalmem()`)

```javascript
import os from 'node:os';

console.log(os.totalmem());
```

Lehetséges eredmény:

```text
17179869184
```

Ez bájtban értendő.

Gigabájtban:

```javascript
const memoria = os.totalmem() / 1024 / 1024 / 1024;

console.log(memoria.toFixed(2), 'GB');
```

Kimenet:

```text
16.00 GB
```

---

# 6. Szabad memória (`freemem()`)

```javascript
import os from 'node:os';

const szabad = os.freemem();

console.log(szabad);
```

Gigabájtban:

```javascript
console.log((os.freemem() / 1024 / 1024 / 1024).toFixed(2), 'GB');
```

---

# 7. A felhasználó saját könyvtára (`homedir()`)

```javascript
import os from 'node:os';

console.log(os.homedir());
```

Windows:

```text
C:\Users\Peter
```

Linux:

```text
/home/peter
```

---

# 8. Ideiglenes könyvtár (`tmpdir()`)

```javascript
import os from 'node:os';

console.log(os.tmpdir());
```

Windows:

```text
C:\Users\Peter\AppData\Local\Temp
```

Linux:

```text
/tmp
```

---

# 9. Gép neve (`hostname()`)

```javascript
import os from 'node:os';

console.log(os.hostname());
```

Például:

```text
DESKTOP-7A91B2
```

---

# 10. Rendszer üzemideje (`uptime()`)

```javascript
import os from 'node:os';

console.log(os.uptime());
```

Kimenet:

```text
86400
```

Ez másodpercben értendő.

Órában:

```javascript
const orak = os.uptime() / 3600;

console.log(orak.toFixed(2));
```

---

# 11. Hálózati interfészek (`networkInterfaces()`)

```javascript
import os from 'node:os';

console.log(os.networkInterfaces());
```

Példa (rövidítve):

```javascript
{
    Ethernet: [
        {
            address: '192.168.1.100',
            family: 'IPv4',
        },
    ];
}
```

---

# 12. Alapértelmezett sorvégjel (`EOL`)

A különböző operációs rendszerek eltérő sortörést használnak:

- Windows: `\r\n`
- Linux/macOS: `\n`

A `node:os` ezt egységesen biztosítja.

```javascript
import os from 'node:os';

console.log(os.EOL);
```

Szöveg létrehozása:

```javascript
const szoveg = 'Első sor' + os.EOL + 'Második sor';

console.log(szoveg);
```

---

# 13. Felhasználói információk (`userInfo()`)

```javascript
import os from 'node:os';

console.log(os.userInfo());
```

Példa:

```javascript
{
  username: "Peter",
  homedir: "C:\\Users\\Peter",
  shell: null
}
```

---

# Gyakorlati példa

Egy egyszerű rendszerinformációs program:

```javascript
import os from 'node:os';

console.log('Platform:', os.platform());
console.log('Architektúra:', os.arch());
console.log('CPU-k:', os.cpus().length);
console.log('RAM:', (os.totalmem() / 1024 ** 3).toFixed(2), 'GB');
console.log('Szabad RAM:', (os.freemem() / 1024 ** 3).toFixed(2), 'GB');
console.log('Gép neve:', os.hostname());
```

Lehetséges kimenet:

```text
Platform: win32
Architektúra: x64
CPU-k: 12
RAM: 16.00 GB
Szabad RAM: 8.42 GB
Gép neve: DESKTOP-7A91B2
```

---

# A legfontosabb függvények

| Függvény              | Feladata                             |
| --------------------- | ------------------------------------ |
| `type()`              | Operációs rendszer neve              |
| `platform()`          | Platform azonosító                   |
| `arch()`              | Processzor architektúrája            |
| `cpus()`              | CPU-k adatai                         |
| `totalmem()`          | Teljes memória                       |
| `freemem()`           | Szabad memória                       |
| `homedir()`           | Felhasználó saját könyvtára          |
| `tmpdir()`            | Ideiglenes könyvtár                  |
| `hostname()`          | Gép neve                             |
| `uptime()`            | Rendszer üzemideje                   |
| `networkInterfaces()` | Hálózati interfészek                 |
| `userInfo()`          | Felhasználói adatok                  |
| `EOL`                 | Operációs rendszer szerinti sortörés |

---

# Mikor érdemes használni?

A `node:os` modul különösen hasznos, ha:

- platformfüggő alkalmazást fejlesztesz;
- rendszerinformációkat szeretnél megjeleníteni;
- naplózó (logging) alkalmazást készítesz;
- diagnosztikai vagy monitorozó eszközt írsz;
- a program működését az elérhető memória vagy CPU-k száma alapján szeretnéd optimalizálni.

---

# Összefoglalás

A **`node:os`** modul segítségével a Node.js alkalmazások könnyen lekérdezhetik az operációs rendszer és a hardver legfontosabb jellemzőit. Nem végez rendszerszintű módosításokat, kizárólag információkat szolgáltat, amelyek hasznosak lehetnek konfigurációk, naplózás, monitorozás vagy platformfüggő működés megvalósításakor.

Mivel beépített modul, külön telepítést nem igényel, és minden Node.js telepítésben rendelkezésre áll.
