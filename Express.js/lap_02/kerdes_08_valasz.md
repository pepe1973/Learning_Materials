# Mi a szerepe a `.env` és a `.gitignore` állománynak az webszerver működésében?

A **`.env`** és a **`.gitignore`** fájlok **nem közvetlenül a webszerver működését vezérlik**, hanem a projekt **konfigurálását**, **biztonságát** és **verziókezelését** segítik.

- A **`.env`** fájl a konfigurációs adatokat (például portszám, adatbázis-elérés, API-kulcsok) tárolja.
- A **`.gitignore`** fájl azt mondja meg a Gitnek, hogy mely fájlokat és mappákat **ne** kövesse nyomon.

---

# A `.env` fájl szerepe

A `.env` (environment) fájl **környezeti változókat** tartalmaz.

Ezek olyan beállítások, amelyek:

- gépenként eltérhetnek;
- fejlesztői és éles környezetben különbözhetnek;
- bizalmas adatokat is tartalmazhatnak.

Példa:

```text
PORT=3000
DB_HOST=localhost
DB_PORT=3306
DB_NAME=konyvtar
DB_USER=root
DB_PASSWORD=jelszo123
JWT_SECRET=egy_nagyon_hosszu_titkos_kulcs
```

---

# Miért jó a `.env`?

Ahelyett, hogy a kódba írnánk:

```javascript
const PORT = 3000;
```

inkább:

```javascript
const PORT = process.env.PORT || 3000;
```

Így a portszám módosításához nem kell átírni a programot.

---

# A `.env` betöltése

Ehhez általában a **dotenv** csomagot használjuk.

Telepítés:

```bash
npm install dotenv
```

A program elején:

```javascript
import dotenv from 'dotenv';

dotenv.config();
```

Ez betölti a `.env` fájlt, és elérhetővé teszi az értékeit a `process.env` objektumban.

---

# Példa használatra

`.env`

```text
PORT=8080
```

`server.js`

```javascript
import dotenv from 'dotenv';
import app from './app.js';

dotenv.config();

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`A szerver a ${PORT} porton fut.`);
});
```

Ha a `.env` fájlban a `PORT=8080`, akkor a szerver a **8080-as porton** indul el.

---

# Mit szokás a `.env` fájlban tárolni?

- Portszám
- Adatbázis-kapcsolat adatai
- API-kulcsok
- Titkos kulcsok (JWT)
- SMTP beállítások
- Külső szolgáltatások URL-jei

Példa:

```text
PORT=3000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=TitkosJelszo
JWT_SECRET=NagyonTitkosKulcs
EMAIL_USER=admin@example.com
EMAIL_PASSWORD=TitkosEmailJelszo
```

---

# Mit nem szabad a `.env` fájlba tenni?

Általában nem érdemes ide tenni:

- alkalmazáslogikát;
- JavaScript kódot;
- HTML-t;
- CSS-t.

A `.env` kizárólag **kulcs–érték párokat** tartalmaz.

---

# A `.gitignore` szerepe

A `.gitignore` a Git verziókezelő rendszernek ad utasítást.

Megmondja, hogy mely fájlokat **ne mentse el a Git tárhelyre**.

Példa:

```text
node_modules/
.env
logs/
uploads/
```

---

# Miért fontos?

Ha a `.env` fájl felkerülne egy nyilvános GitHub tárhelyre, akkor mindenki láthatná:

- az adatbázis jelszavát;
- az API-kulcsokat;
- a JWT titkos kulcsot;
- egyéb bizalmas adatokat.

Ez komoly biztonsági kockázatot jelent.

Ezért a `.env` fájlt szinte mindig hozzáadjuk a `.gitignore`-hoz.

---

# Tipikus `.gitignore`

```text
node_modules/
.env
logs/
uploads/
coverage/
dist/
```

---

# A `node_modules` miért kerül ide?

A `node_modules` mappa gyakran több száz vagy több ezer fájlt tartalmaz.

Mivel a szükséges csomagok újratelepíthetők:

```bash
npm install
```

ezért nincs szükség arra, hogy a Git is tárolja őket.

---

# Kapcsolat a webszerverrel

```text
              .env
                │
                ▼
         process.env
                │
                ▼
           server.js
                │
                ▼
         app.listen(PORT)
                │
                ▼
        Express alkalmazás
```

A `.env` tehát **befolyásolhatja a webszerver működését**, például a használt portot vagy az adatbázis-kapcsolatot.

---

# Kapcsolat a Git-tel

```text
Projekt

   │

   ▼

.gitignore

   │

   ▼

Git eldönti

   │

   ├──────────────┐
   ▼              ▼

Követi       Figyelmen kívül hagyja
```

---

# Példa projekt

```text
express-app/
│
├── app.js
├── server.js
├── package.json
├── package-lock.json
├── .env
├── .gitignore
├── node_modules/
├── routes/
├── controllers/
├── models/
└── public/
```

---

# `.env.example`

Sok projektben találkozhatsz egy **`.env.example`** fájllal is.

Ez **nem tartalmaz valódi titkos adatokat**, csak azt mutatja meg, milyen változókra van szükség.

Példa:

```text
PORT=
DB_HOST=
DB_USER=
DB_PASSWORD=
JWT_SECRET=
```

Az új fejlesztők ezt másolhatják `.env` néven, majd kitölthetik a saját értékeikkel.

---

# Összefoglalás

A **`.env`** fájl feladata a webszerver és az alkalmazás konfigurációs adatainak tárolása, például a portszám, az adatbázis-kapcsolat vagy a titkos kulcsok megadása. Ezeket az Express alkalmazás a `process.env` objektumon keresztül éri el, így a beállítások a forráskód módosítása nélkül változtathatók. A **`.gitignore`** fájl ezzel szemben nem vesz részt a webszerver futásában: azt szabályozza, hogy a Git mely fájlokat és mappákat hagyja figyelmen kívül. Gyakori, hogy a `.gitignore` tartalmazza a `.env` fájlt és a `node_modules` mappát is, így elkerülhető a bizalmas adatok véletlen közzététele és a felesleges fájlok verziókezelése.
