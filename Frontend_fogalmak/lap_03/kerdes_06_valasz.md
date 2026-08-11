# Mit értünk `frissítés` alatt `frontend` esetén?

A **frissítés (update)** frontend esetén azt jelenti, hogy az alkalmazás **már meglévő állapota, adata, felhasználói felülete vagy konfigurációja megváltozik**, általában valamilyen esemény vagy új adat hatására.

Egyszerűen:

> **Frissítéskor egy már létező érték vagy állapot a korábbi értékről egy új értékre változik, és ennek megfelelően a frontend szükség esetén frissíti a felhasználói felületet.**

Fontos, hogy a **frissítés nem ugyanaz, mint az inicializálás**.

---

# 1. Inicializálás és frissítés

Az előző témához kapcsolódva:

### Inicializálás

Az alkalmazás kezdeti állapotának létrehozása:

```text
Alkalmazás indul
      │
      ▼
count = 0
```

### Frissítés

A már meglévő állapot megváltoztatása:

```text
count = 0
      │
      ▼
count = 1
```

Tehát:

```text
Inicializálás → kezdeti érték
Frissítés     → új érték
```

---

# 2. Egyszerű példa

Egy számláló kezdetben:

```text
count = 0
```

A felhasználó megnyomja:

```text
[ +1 ]
```

Az állapot:

```text
0 → 1
```

Újabb kattintás:

```text
1 → 2
```

Ez **állapotfrissítés**.

---

# 3. Reactben

Reactben például:

```jsx
const [count, setCount] = useState(0);
```

Inicializálás:

```text
count = 0
```

Frissítés:

```jsx
setCount(1);
```

Ekkor:

```text
0 → 1
```

A React érzékeli az állapot változását, és az érintett komponens újrarenderelését ütemezi.

---

# 4. A frissítés teljes folyamata

Egyszerűsítve:

```text
Felhasználói esemény
        │
        ▼
   Állapotmódosítás
        │
        ▼
    State változik
        │
        ▼
  Új renderelés
        │
        ▼
      Új UI
```

Például:

```text
[Kosárba]
    │
    ▼
addToCart()
    │
    ▼
cart state frissítése
    │
    ▼
új renderelés
    │
    ▼
Kosár (3)
```

---

# 5. Nem csak a state frissülhet

Frontend esetén többféle frissítéssel találkozhatunk.

## State frissítése

```text
count: 0 → 1
```

## Props változása

```text
name: "Péter" → "János"
```

## UI frissítése

```text
"Kosár (2)"
      ↓
"Kosár (3)"
```

## API-adatok frissítése

```text
GET /api/books
      ↓
új könyvlista
```

## Globális állapot frissítése

```text
theme = "light"
      ↓
theme = "dark"
```

---

# 6. Felhasználói művelet miatt történő frissítés

Nagyon gyakori, hogy a felhasználó okozza a változást.

Például egy checkbox:

```text
☐ Értesítések
```

A felhasználó rákattint:

```text
☑ Értesítések
```

Az állapot:

```text
enabled = false
        ↓
enabled = true
```

A UI ennek megfelelően frissül.

---

# 7. API miatt történő frissítés

A frontend adatai a backendből is frissülhetnek.

Például kezdetben:

```text
books = []
```

A frontend lekéri:

```text
GET /api/books
```

A szerver válasza:

```text
[
    "C#",
    "JavaScript",
    "Python"
]
```

A state frissül:

```text
books = []
      ↓
books = [
    "C#",
    "JavaScript",
    "Python"
]
```

Ezután a frontend újra megjelenítheti a könyveket.

---

# 8. Automatikus frissítés

Nem mindig a felhasználó kezdeményezi.

Például egy időzítő:

```text
10:00:00
   ↓
10:00:01
   ↓
10:00:02
   ↓
10:00:03
```

A frontend másodpercenként frissítheti a megjelenített időt.

Hasonló példák:

- valós idejű üzenetek,
- értesítések,
- tőzsdei adatok,
- sporteredmények,
- online játékok állapota.

---

# 9. Frissítés és renderelés

A két fogalom nem azonos.

**Frissítés:**

```text
state
0 → 1
```

**Renderelés:**

```text
state = 1
   ↓
UI
<p>1</p>
```

A folyamat:

```text
State változás
      │
      ▼
Renderelés szükségessége
      │
      ▼
Komponens újrarenderelése
      │
      ▼
Frissített UI
```

Tehát:

> **A frissítés az adat vagy állapot változása, a renderelés pedig a felület ennek megfelelő újra-előállítása.**

---

# 10. Fontos: az egész oldal újratöltése nem feltétlenül szükséges

Hagyományos weboldalnál egy változás gyakran teljes oldalbetöltéssel járhat:

```text
Böngésző
   │
   ▼
Új HTTP kérés
   │
   ▼
Teljes HTML
   │
   ▼
Oldal újratöltése
```

Modern frontend alkalmazásoknál viszont gyakran csak a szükséges UI-rész változik:

```text
Állapot változik
      │
      ▼
Komponens újrarenderelése
      │
      ▼
Szükséges UI-rész frissül
```

Ez különösen fontos a SPA-k és komponensalapú frontend keretrendszerek esetében.

---

# 11. Példa egy könyves alkalmazásban

Tegyük fel, hogy van:

```text
BookList
```

és a könyvek:

```text
[
    C#,
    JavaScript
]
```

A backendhez bekerül egy új könyv:

```text
Django
```

A frontend lekéri az új adatokat:

```text
[
    C#,
    JavaScript,
    Django
]
```

A state frissül:

```text
régi state
   ↓
[C#, JavaScript]

új state
   ↓
[C#, JavaScript, Django]
```

A UI:

```text
C#
JavaScript
Django
```

lesz.

---

# 12. Frissítés PUT/PATCH esetén

A frontend–backend kapcsolatban a **frissítés** adatbázisban tárolt adatok módosítását is jelentheti.

Például:

```http
PATCH /api/books/15
```

A frontend ezt küldi:

```json
{
    "title": "Új cím"
}
```

A backend módosítja az adatot.

Ezután a frontend is frissítheti a saját állapotát:

```text
Backend
   │
   ▼
Adat módosul
   │
   ▼
API válasz
   │
   ▼
Frontend state frissül
   │
   ▼
UI frissül
```

---

# 13. Globális állapot frissítése

Ha például a központi state tartalmazza:

```text
cart = []
```

a felhasználó hozzáad egy könyvet:

```text
cart = []
   ↓
cart = [C# könyv]
```

A változásra több komponens is reagálhat:

```text
             Global State
                  │
             cart változik
                  │
        ┌─────────┼─────────┐
        ▼         ▼         ▼
      Header     Cart     Checkout
```

Például:

```text
Header:
Kosár (1)

Cart:
C# könyv

Checkout:
Végösszeg: 5000 Ft
```

---

# 14. Frissítés egyirányú adatfolyam esetén

Az előző témához kapcsolódva:

```text
Felhasználói esemény
        │
        ▼
State módosítása
        │
        ▼
Új state
        │
        ▼
Props
        │
        ▼
Gyermek komponensek
        │
        ▼
UI
```

Ez jól mutatja, hogy a frissítés hogyan illeszkedik az **egyirányú adatfolyamba**.

---

# 15. Inicializálás → frissítés → renderelés

A három fogalmat érdemes együtt látni:

```text
          INICIALIZÁLÁS
                │
                ▼
          kezdeti state
                │
                ▼
             RENDER
                │
                ▼
               UI
                │
                │ felhasználói esemény
                ▼
            FRISSÍTÉS
                │
                ▼
          új state
                │
                ▼
         ÚJRARENDERELÉS
                │
                ▼
           frissített UI
```

Például:

```text
useState(0)
    │
    ▼
count = 0
    │
    ▼
<p>0</p>
    │
    │ kattintás
    ▼
setCount(1)
    │
    ▼
count = 1
    │
    ▼
<p>1</p>
```

---

## Összefoglalás

Frontend esetén **frissítésnek** nevezzük, amikor az alkalmazás már meglévő adata vagy állapota **egy új értékre változik**, és a változás következtében szükség esetén a felhasználói felület is módosul.

Például:

```text
Inicializálás:
count = 0

Frissítés:
count = 0 → 1

Újrarenderelés:
UI: 0 → 1
```

A legfontosabb különbség:

> **Inicializálás = létrehozzuk a kezdeti állapotot.**

> **Frissítés = megváltoztatjuk a már létező állapotot vagy adatot.**

> **Renderelés = az aktuális állapot alapján előállítjuk vagy frissítjük a felhasználói felületet.**
