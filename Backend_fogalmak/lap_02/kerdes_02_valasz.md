# Mi a `kliens` (`frontend`) feladata?

A **kliens**, illetve webalkalmazások esetén a **frontend** az alkalmazásnak az a része, amely **a felhasználó eszközén fut, és közvetlenül kapcsolatban áll a felhasználóval**.

Egyszerűen:

```text
┌──────────────┐
│    KLIENS    │
│   FRONTEND   │
│              │
│ HTML         │
│ CSS          │
│ JavaScript   │
└──────┬───────┘
       │
       │ HTTP / HTTPS
       ▼
┌──────────────┐
│   SZERVER     │
│   BACKEND     │
└──────────────┘
```

A frontend legfontosabb feladata, hogy **megjelenítse az alkalmazást a felhasználónak, fogadja a felhasználói műveleteket, és kommunikáljon a backenddel**.

---

## 1. A felhasználói felület megjelenítése

A frontend jeleníti meg például:

- a szövegeket,
- gombokat,
- menüket,
- képeket,
- űrlapokat,
- táblázatokat,
- kártyákat,
- navigációs elemeket.

Például egy könyvesbolt esetén:

```text
┌─────────────────────────────────┐
│         KÖNYVESBOLT             │
├─────────────────────────────────┤
│                                 │
│  Egri csillagok                 │
│  Gárdonyi Géza                  │
│  3 990 Ft                       │
│                                 │
│       [ Kosárba ]               │
│                                 │
└─────────────────────────────────┘
```

Ennek a megjelenítését a frontend végzi.

---

# 2. A felhasználói műveletek kezelése

A frontend figyeli, hogy a felhasználó mit csinál.

Például:

```text
felhasználó
     │
     ├── gombra kattint
     ├── szöveget ír be
     ├── űrlapot küld el
     ├── menüt nyit meg
     └── oldalt vált
```

JavaScript segítségével reagálhatunk ezekre az eseményekre.

Például:

```javascript
button.addEventListener('click', () => {
    console.log('A gombra kattintottak.');
});
```

---

# 3. Adatok bekérése a felhasználótól

A frontend segítségével a felhasználó adatokat adhat meg.

Például:

```html
<form>
    <input
        type="text"
        placeholder="Név"
    />
    <input
        type="email"
        placeholder="E-mail"
    />
    <button>Regisztráció</button>
</form>
```

A frontend feladata lehet az adatok összegyűjtése és ellenőrzése.

---

# 4. Kliensoldali validáció

A frontend már a szerverhez küldés előtt ellenőrizhet bizonyos adatokat.

Például:

```text
Életkor: -15
```

A frontend jelezheti:

```text
Az életkor nem lehet negatív!
```

Ez javítja a felhasználói élményt.

**Fontos:** a kliensoldali ellenőrzés önmagában nem elegendő biztonsági védelem. A backendnek is ellenőriznie kell az adatokat.

---

# 5. Kommunikáció a backenddel

Ez az egyik legfontosabb feladata.

A frontend HTTP/HTTPS segítségével kéréseket küldhet a backendnek.

Például JavaScriptből:

```javascript
fetch('/api/books')
    .then((response) => response.json())
    .then((books) => {
        console.log(books);
    });
```

A folyamat:

```text
Frontend
   │
   │ GET /api/books
   ▼
Backend
   │
   │ JSON
   ▼
Frontend
```

---

# 6. A szervertől kapott adatok megjelenítése

A frontend nemcsak adatokat küldhet, hanem fogadhat is.

A backend például ezt küldi:

```json
[
    {
        "title": "Egri csillagok",
        "price": 3990
    },
    {
        "title": "A Pál utcai fiúk",
        "price": 2990
    }
]
```

A frontend ebből létrehozhat egy ilyen megjelenítést:

```text
Egri csillagok
3 990 Ft

A Pál utcai fiúk
2 990 Ft
```

---

# 7. Az alkalmazás állapotának kezelése

A frontendnek gyakran meg kell jegyeznie bizonyos állapotokat.

Például egy webáruházban:

```text
Kosár:

Egri csillagok × 2
A Pál utcai fiúk × 1
```

A frontendnek tudnia kell például:

- mi van a kosárban,
- be van-e jelentkezve a felhasználó,
- melyik oldal van megnyitva,
- milyen szűrő van beállítva,
- melyik menü van megnyitva.

React esetén például erre használhatunk state-et:

```javascript
const [count, setCount] = useState(0);
```

---

# 8. Navigáció

A frontend feladata lehet az oldalak közötti navigáció kezelése is.

Például:

```text
Főoldal
   │
   ├── Könyvek
   │      │
   │      └── Könyv részletei
   │
   ├── Kosár
   │
   └── Profil
```

Hagyományos weboldalnál ezt a böngésző és a szerver együtt is kezelheti, SPA-k esetén pedig gyakran egy frontend routing könyvtár végzi.

---

# 9. Dinamikus tartalom létrehozása

A frontend JavaScript segítségével módosíthatja az oldal tartalmát.

Például:

```javascript
document.querySelector('#message').textContent = 'Sikeres mentés!';
```

Így nem feltétlenül kell az egész oldalt újratölteni.

Ez különösen fontos a modern frontend alkalmazásokban.

---

# 10. A felhasználói élmény biztosítása

A frontend felelős az alkalmazás jelentős részének **UX/UI megvalósításáért**.

Például:

```text
[ Mentés ]
     │
     ▼
[ Mentés folyamatban... ]
     │
     ▼
[ Sikeresen mentve! ]
```

A frontend megjelenítheti:

- betöltési animációkat,
- hibaüzeneteket,
- sikeres műveleteket,
- modális ablakokat,
- figyelmeztetéseket,
- navigációs elemeket.

---

# 11. Reszponzív megjelenítés

A frontend feladata lehet az is, hogy az alkalmazás különböző képernyőméreteken megfelelően jelenjen meg.

Például:

```text
         Asztali gép

┌──────────────────────────────┐
│ Menü │ Könyvek │ Kosár       │
│                              │
│ [könyv] [könyv] [könyv]      │
└──────────────────────────────┘


         Mobiltelefon

┌──────────────┐
│ ☰  Könyvek   │
│              │
│   [könyv]    │
│              │
│   [könyv]    │
└──────────────┘
```

Ebben főként a HTML, CSS és JavaScript játszik szerepet.

---

# 12. Hitelesítés kezelése

A frontend részt vesz a bejelentkezési folyamatban.

Például:

```text
Felhasználó
    │
    │ email + jelszó
    ▼
Frontend
    │
    │ POST /api/login
    ▼
Backend
    │
    │ ellenőrzés
    ▼
Frontend
```

A frontend ezután például megjelenítheti:

```text
Üdvözlünk, Péter!
```

**Fontos:** a hitelesítés és jogosultság valódi ellenőrzését a backendnek kell elvégeznie. A frontend önmagában nem tekinthető megbízható biztonsági határnak.

---

# 13. A frontend és backend feladatai

Érdemes a kettőt összehasonlítani:

| Frontend               | Backend                    |
| ---------------------- | -------------------------- |
| Felhasználói felület   | Üzleti logika              |
| HTML/CSS/JS            | Szerveroldali program      |
| Felhasználói események | HTTP-kérések feldolgozása  |
| Adatok megjelenítése   | Adatok feldolgozása        |
| Űrlapok kezelése       | Adatok validálása          |
| Kliensoldali validáció | Szerveroldali validáció    |
| API-kérések küldése    | API-k kiszolgálása         |
| Válaszok megjelenítése | Adatbázis kezelése         |
| Navigáció              | Hitelesítés és jogosultság |

---

# 14. Frontend technológiák

A frontend alapját általában:

```text
HTML
CSS
JavaScript
```

alkotja.

Erre épülhetnek különböző frontend könyvtárak és keretrendszerek:

```text
React
Angular
Vue
Svelte
```

Például React esetén:

```text
React alkalmazás
      │
      ├── komponensek
      ├── state
      ├── eseménykezelés
      └── API-kérések
              │
              ▼
          Backend API
```

---

# 15. A frontend nem azonos a böngészővel

Fontos különbség:

```text
Frontend
   ↓
az alkalmazás kliensoldali része

Böngésző
   ↓
az a program, amely többek között futtatja/megjeleníti a frontend alkalmazást
```

Például a Chrome, Firefox vagy Edge lehet a frontend alkalmazás futtatási környezete.

---

# Összefoglalás

A **kliens (frontend)** legfontosabb feladatai:

```text
                    FRONTEND
                       │
       ┌───────────────┼────────────────┐
       │               │                │
       ▼               ▼                ▼
  Felület         Felhasználói      Adatok
  megjelenítése    események       kezelése
       │               │                │
       └───────────────┼────────────────┘
                       │
                       ▼
                 HTTP / HTTPS
                       │
                       ▼
                    BACKEND
```

Vagyis a frontend **kapcsolatot teremt a felhasználó és a backend között**: megjeleníti a felületet, kezeli a felhasználói műveleteket, adatokat gyűjt és jelenít meg, valamint HTTP/HTTPS kérésekkel kommunikál a szerverrel.
