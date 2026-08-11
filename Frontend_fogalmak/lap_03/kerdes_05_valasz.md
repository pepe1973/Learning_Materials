# Mit értünk `inicializálás` alatt `frontend` esetén?

A **frontend inicializálás (initialization)** az a folyamat, amelynek során a frontend alkalmazás **elindulásakor létrehozzuk és beállítjuk azokat az állapotokat, adatokat, konfigurációkat és erőforrásokat, amelyekre az alkalmazás működéséhez szükség van**.

Egyszerűen:

> **Az inicializálás során a frontend alkalmazás előkészíti magát a működésre.**

---

## 1. Mikor történik az inicializálás?

Amikor a felhasználó megnyitja a webalkalmazást:

```text
Böngésző
   │
   ▼
HTML betöltése
   │
   ▼
JavaScript betöltése
   │
   ▼
Frontend alkalmazás indítása
   │
   ▼
Inicializálás
   │
   ▼
Alkalmazás működése
```

Az inicializálás tehát jellemzően az alkalmazás **indulási szakaszában** történik.

---

# 2. Mit inicializálhatunk?

Nagyon sokféle dolgot.

Például:

- kezdeti state-et,
- konfigurációkat,
- felhasználói adatokat,
- API-kapcsolatokat,
- routingot,
- globális állapotot,
- eseménykezelőket,
- külső könyvtárakat,
- autentikációs állapotot.

---

# 3. State inicializálása

Reactben például:

```jsx
const [count, setCount] = useState(0);
```

Itt a:

```text
0
```

a `count` kezdeti értéke.

Vagyis:

```text
useState(0)
     │
     ▼
count = 0
```

Ezt nevezzük a state **inicializálásának**.

---

# 4. Másik példa

Egy bejelentkezési állapot:

```jsx
const [isLoggedIn, setIsLoggedIn] = useState(false);
```

Induláskor:

```text
isLoggedIn = false
```

Tehát az alkalmazás kezdetben úgy indul, hogy a felhasználó nincs bejelentkezve.

Később:

```text
false → true
```

amikor a bejelentkezés sikeres.

---

# 5. Objektum inicializálása

Nemcsak egyszerű értéket inicializálhatunk.

Például:

```jsx
const [user, setUser] = useState({
    name: '',
    email: '',
    role: '',
});
```

Az alkalmazás indulásakor:

```text
user
├── name: ""
├── email: ""
└── role: ""
```

Ez a `user` state kezdeti állapota.

---

# 6. Tömb inicializálása

Például egy könyvlista:

```jsx
const [books, setBooks] = useState([]);
```

Kezdetben:

```text
books = []
```

Később API-hívás után:

```text
books = [
    { id: 1, title: "C#" },
    { id: 2, title: "JavaScript" }
]
```

A folyamat:

```text
Inicializálás
     │
     ▼
books = []
     │
     ▼
API-kérés
     │
     ▼
Adatok megérkeznek
     │
     ▼
books frissítése
```

---

# 7. Globális állapot inicializálása

A központi állapotkezelésnél is szükség van inicializálásra.

Például:

```text
Global State
│
├── user = null
├── cart = []
├── theme = "light"
└── language = "hu"
```

Ezek az alkalmazás **kezdeti globális állapotai**.

---

# 8. Konfiguráció inicializálása

A frontendnek lehetnek konfigurációs adatai is.

Például:

```javascript
const config = {
    apiUrl: 'https://example.com/api',
    language: 'hu',
    theme: 'light',
};
```

Az alkalmazás indulásakor ezt a konfigurációt betöltheti és felhasználhatja.

Például:

```text
config
  │
  ├── apiUrl
  ├── language
  └── theme
       │
       ▼
Frontend alkalmazás
```

---

# 9. API-adatok inicializálása

Gyakori, hogy az alkalmazás indulásakor adatokat kérünk le a backendtől.

Például:

```text
Frontend indul
      │
      ▼
Inicializálás
      │
      ▼
GET /api/books
      │
      ▼
Backend
      │
      ▼
JSON adatok
      │
      ▼
books state
```

Például:

```javascript
const [books, setBooks] = useState([]);
```

majd:

```javascript
const response = await fetch('/api/books');
const data = await response.json();

setBooks(data);
```

---

# 10. Inicializálás és `useEffect`

Reactben bizonyos induláskor végrehajtandó műveleteket `useEffect` segítségével kezelhetünk.

Például:

```jsx
useEffect(() => {
    loadBooks();
}, []);
```

Az üres dependency tömb:

```javascript
[];
```

azt jelzi, hogy az effect nem függ változó komponensállapottól, így tipikusan a komponens első megjelenítése után fut le.

Egyszerűsítve:

```text
Komponens indul
      │
      ▼
Render
      │
      ▼
useEffect
      │
      ▼
API-kérés
      │
      ▼
State frissítése
```

---

# 11. Fontos különbség: inicializálás és frissítés

Az inicializálás a **kezdeti állapot létrehozása**.

Például:

```javascript
const [count, setCount] = useState(0);
```

Kezdet:

```text
count = 0
```

A későbbi változás már nem inicializálás:

```javascript
setCount(10);
```

Ez:

```text
0 → 10
```

**állapotfrissítés**.

Tehát:

```text
Inicializálás
    ↓
kezdeti érték

Frissítés
    ↓
kezdeti érték → új érték
```

---

# 12. Inicializálás és renderelés

A két fogalom nem ugyanaz.

### Inicializálás

Az alkalmazás előkészítése:

```text
State
Config
Router
Context
API
   │
   ▼
Inicializálás
```

### Renderelés

A felhasználói felület létrehozása/frissítése:

```text
State + Props
      │
      ▼
Component
      │
      ▼
UI
```

Ezek egymással összefüggnek, de külön fogalmak.

---

# 13. Inicializálás és hydration

Az előző témához is kapcsolódik.

SSR esetén:

```text
Szerver
   │
   ▼
HTML
   │
   ▼
Böngésző
   │
   ▼
JavaScript
   │
   ▼
Hydration
   │
   ▼
Interaktív alkalmazás
```

A frontend alkalmazásnak eközben különböző állapotokat és erőforrásokat is inicializálnia kell.

Ezért az inicializálás a hydration környezetében is fontos lehet.

---

# 14. Példa egy teljes frontend indulására

Egy egyszerű alkalmazás indulása például:

```text
             Böngésző
                 │
                 ▼
              HTML
                 │
                 ▼
          JavaScript betöltése
                 │
                 ▼
         Frontend inicializálása
                 │
       ┌─────────┼─────────┐
       ▼         ▼         ▼
    Config     State     Router
       │         │         │
       └─────────┼─────────┘
                 ▼
            API-kérések
                 │
                 ▼
          Adatok betöltése
                 │
                 ▼
             Renderelés
                 │
                 ▼
           Interaktív UI
```

---

# 15. Példa könyves alkalmazással

Egy könyves frontend indulásakor:

### 1. Kezdeti state

```javascript
const [books, setBooks] = useState([]);
```

### 2. Felhasználói állapot

```javascript
const [user, setUser] = useState(null);
```

### 3. Konfiguráció

```text
apiUrl = "/api"
language = "hu"
```

### 4. Könyvek betöltése

```text
GET /api/books
```

### 5. State frissítése

```text
books = [...]
```

### 6. Renderelés

```text
┌────────────────────────┐
│ Könyvek                │
│                        │
│ C#                     │
│ JavaScript             │
│ Django                 │
└────────────────────────┘
```

Ez az egész indulási folyamat az alkalmazás inicializálásának része lehet.

---

# 16. Inicializálás röviden

Érdemes ezt a három fogalmat megkülönböztetni:

| Fogalom           | Jelentése                                |
| ----------------- | ---------------------------------------- |
| **Inicializálás** | Kezdeti állapot és környezet létrehozása |
| **Frissítés**     | A már meglévő állapot módosítása         |
| **Renderelés**    | A UI előállítása vagy frissítése         |

Például:

```text
Inicializálás
      ↓
count = 0
      ↓
Renderelés
      ↓
0 megjelenik
      ↓
Felhasználó kattint
      ↓
Frissítés
      ↓
count = 1
      ↓
Új renderelés
      ↓
1 megjelenik
```

---

## Összefoglalás

A **frontend inicializálása** az alkalmazás indulásakor végzett előkészítő folyamat.

Ide tartozhat például:

- a kezdeti state létrehozása,
- a globális állapot beállítása,
- konfigurációk betöltése,
- API-adatok lekérése,
- routing előkészítése,
- felhasználói munkamenet ellenőrzése,
- szükséges könyvtárak és szolgáltatások elindítása.

A legfontosabb gondolat:

> **Inicializálás = az alkalmazás indulásakor létrehozzuk és beállítjuk azt a kezdeti állapotot és környezetet, amelyből a frontend működése elindulhat.**
