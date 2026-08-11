# Mit értünk `eltávolítás` alatt `frontend` esetén?

Frontend esetén az **eltávolítás (removal / deletion)** azt jelenti, hogy egy már meglévő **adatot, állapotot, DOM-elemet, komponenst vagy más erőforrást megszüntetünk, törlünk vagy kivonunk az alkalmazásból**.

Egyszerűen:

> **Eltávolításkor egy korábban létező elem megszűnik az adott frontend környezetben.**

Az eltávolítás többféle dolgot jelenthet, attól függően, hogy éppen mit távolítunk el.

---

# 1. Eltávolítás a frontend életciklusában

Az előző három fogalommal együtt:

```text
Inicializálás
      ↓
Frissítés
      ↓
Eltávolítás
```

Például egy komponens esetében:

```text
Komponens létrejön
      ↓
Komponens frissül
      ↓
Komponens eltávolításra kerül
```

Ezt gyakran **lifecycle-nak**, vagyis életciklusnak nevezzük.

---

# 2. DOM-elem eltávolítása

A frontend egyik legalapvetőbb eltávolítási művelete, amikor egy HTML-elemet eltávolítunk a DOM-ból.

Például:

```html
<div id="message">Üdvözöllek!</div>
```

JavaScriptből:

```javascript
const message = document.getElementById('message');

message.remove();
```

A DOM:

```text
Eltávolítás előtt:

body
 └── div#message
       └── "Üdvözöllek!"
```

Eltávolítás után:

```text
body
```

A `div` már nem része a DOM-nak.

---

# 3. Elem eltávolítása egy tömbből

Frontend alkalmazásokban az adatok gyakran tömbökben vannak.

Például:

```javascript
const books = [
    { id: 1, title: 'C#' },
    { id: 2, title: 'JavaScript' },
    { id: 3, title: 'Django' },
];
```

Ha eltávolítjuk a `JavaScript` könyvet, akkor az új állapot:

```text
[
    C#,
    Django
]
```

Reactben például:

```jsx
setBooks(books.filter((book) => book.id !== 2));
```

Itt nem közvetlenül a DOM-ból töröljük a könyvet.

Először az **állapotot módosítjuk**, majd a React az új állapot alapján frissíti a felhasználói felületet.

---

# 4. Komponens eltávolítása

Komponensalapú frontend rendszereknél egy komponens is eltűnhet a komponensfából.

Például:

```jsx
{
    isVisible && <Message />;
}
```

Ha:

```text
isVisible = true
```

akkor:

```text
App
 └── Message
```

Ha:

```text
isVisible = false
```

akkor:

```text
App
```

A `Message` komponens eltávolításra kerül a renderelt komponensfából.

---

# 5. React komponens unmountolása

Reactben a komponens eltávolítására gyakran az **unmount** kifejezést használjuk.

Az életciklus leegyszerűsítve:

```text
Mount
  ↓
Update
  ↓
Unmount
```

Vagy:

```text
Létrehozás
    ↓
Frissítés
    ↓
Eltávolítás
```

Például:

```text
             App
              │
              ▼
           Modal
              │
              │ bezárás
              ▼
           Modal
          eltűnik
```

A `Modal` komponens unmountolódik.

---

# 6. Miért fontos a komponens eltávolítása?

Az eltávolításkor bizonyos erőforrásokat is meg kell szüntetni.

Például egy komponens létrehozott:

- időzítőt,
- eseményfigyelőt,
- WebSocket-kapcsolatot,
- előfizetést.

Ezeket eltávolításkor célszerű megtisztítani.

Például Reactben:

```jsx
useEffect(() => {
    const timer = setInterval(() => {
        console.log('tick');
    }, 1000);

    return () => {
        clearInterval(timer);
    };
}, []);
```

A folyamat:

```text
Komponens létrejön
      │
      ▼
Timer létrehozása
      │
      ▼
Komponens működik
      │
      ▼
Komponens eltávolítása
      │
      ▼
Timer törlése
```

Ezt **cleanupnak**, vagyis takarításnak nevezzük.

---

# 7. Eseménykezelő eltávolítása

JavaScriptben eseményfigyelőt is hozzáadhatunk:

```javascript
button.addEventListener('click', handleClick);
```

Ha már nincs rá szükség, eltávolíthatjuk:

```javascript
button.removeEventListener('click', handleClick);
```

Tehát:

```text
addEventListener()
       ↓
eseményfigyelő működik
       ↓
removeEventListener()
       ↓
eseményfigyelő eltávolítva
```

Ez különösen fontos dinamikusan létrehozott komponenseknél.

---

# 8. Adat eltávolítása a frontend state-ből

Például van egy kosár:

```javascript
cart = [
    { id: 1, name: 'C# könyv' },
    { id: 2, name: 'JavaScript könyv' },
];
```

A felhasználó törli a JavaScript könyvet.

Az új állapot:

```javascript
cart = [{ id: 1, name: 'C# könyv' }];
```

Reactben például:

```jsx
setCart(cart.filter((item) => item.id !== 2));
```

Az adat eltávolítása után a React az új state alapján frissíti a UI-t.

---

# 9. Adat eltávolítása a backendből

Fontos megkülönböztetni a frontend állapotából való eltávolítást és az adatbázisból való törlést.

Például:

```text
Frontend
   │
   │ DELETE /api/books/2
   ▼
Backend
   │
   ▼
Adatbázis
```

A backend törli az adatot az adatbázisból.

Ezután:

```text
Backend
   │
   │ sikeres válasz
   ▼
Frontend
   │
   ▼
State frissítése
   │
   ▼
UI frissítése
```

Tehát egy törlés akár több lépésből is állhat.

---

# 10. DELETE HTTP metódus

REST API esetén az erőforrás törlésére általában a:

```http
DELETE
```

HTTP metódust használjuk.

Például:

```http
DELETE /api/books/15
```

Ez azt jelenti:

> A `15` azonosítójú könyv erőforrás eltávolítását kérjük.

A frontend például:

```javascript
await fetch('/api/books/15', {
    method: 'DELETE',
});
```

Ezután a frontend state-jéből is eltávolíthatjuk:

```javascript
setBooks(books.filter((book) => book.id !== 15));
```

---

# 11. Frontend eltávolítás és adatbázisból való törlés nem ugyanaz

Ez nagyon fontos.

Ha ezt csináljuk:

```javascript
setBooks(books.filter((book) => book.id !== 15));
```

akkor csak a **frontend state-ből** távolítottuk el az adatot.

Az adatbázisban még megmaradhat.

```text
Frontend state
   ❌ könyv törölve

Adatbázis
   ✅ könyv még létezik
```

Ha ténylegesen az adatbázisból is törölni szeretnénk:

```text
Frontend
   │
   │ DELETE
   ▼
Backend
   │
   │ DELETE
   ▼
Adatbázis
```

---

# 12. DOM eltávolítás és state eltávolítás

Modern frontend alkalmazásokban fontos különbséget tenni.

Hagyományos JavaScript:

```text
State / adat
      │
      ▼
DOM közvetlen módosítása
```

Például:

```javascript
element.remove();
```

Reactben inkább:

```text
State
  │
  ▼
Renderelés
  │
  ▼
DOM
```

Ha az állapotból eltávolítjuk az elemet:

```text
books
 ↓
könyv törlése
 ↓
új state
 ↓
React renderel
 ↓
könyv eltűnik a DOM-ból
```

Tehát Reactben általában **nem közvetlenül a DOM-ot manipuláljuk**.

---

# 13. Példa: könyv törlése

Legyen:

```text
books
│
├── C#
├── JavaScript
└── Django
```

A felhasználó megnyomja:

```text
JavaScript [Törlés]
```

A folyamat:

```text
1. Kattintás
      ↓
2. DELETE /api/books/2
      ↓
3. Backend törli az adatot
      ↓
4. Sikeres válasz
      ↓
5. Frontend state frissítése
      ↓
6. React újrarenderel
      ↓
7. JavaScript könyv eltűnik
```

Az eredmény:

```text
books
│
├── C#
└── Django
```

---

# 14. Eltávolítás és memória

Az eltávolításnak a **memóriakezelésben** is van jelentősége.

Ha egy már nem használt erőforrásra továbbra is hivatkozunk, akkor problémát okozhat.

Például egy komponenshez tartozó:

```text
timer
event listener
subscription
WebSocket
```

akkor is működhet, amikor a komponens már nincs a képernyőn.

Ez felesleges erőforrás-használathoz, szélsőséges esetben **memory leakhez (memóriaszivárgáshoz)** vezethet.

Ezért fontos a cleanup:

```text
Létrehozás
   ↓
Erőforrás használata
   ↓
Komponens eltávolítása
   ↓
Cleanup
   ↓
Erőforrás felszabadítása
```

---

# 15. Az eltávolítás főbb típusai

| Eltávolítás típusa          | Példa                   |
| --------------------------- | ----------------------- |
| DOM-elem eltávolítása       | `element.remove()`      |
| State-ből eltávolítás       | `filter()`              |
| Komponens eltávolítása      | React `unmount`         |
| Eseményfigyelő eltávolítása | `removeEventListener()` |
| Timer megszüntetése         | `clearInterval()`       |
| API-erőforrás törlése       | `DELETE /api/books/15`  |
| Előfizetés megszüntetése    | `unsubscribe()`         |
| Kapcsolat lezárása          | WebSocket bezárása      |

---

# 16. Az alkalmazás életciklusa

Az eddigi fogalmakat együtt így érdemes elképzelni:

```text
           INICIALIZÁLÁS
                 │
                 ▼
             LÉTREJÖN
                 │
                 ▼
              RENDER
                 │
                 ▼
              MŰKÖDIK
                 │
                 ▼
             FRISSÍTÉS
                 │
                 ▼
              RENDER
                 │
                 ▼
              MŰKÖDIK
                 │
                 ▼
            ELTÁVOLÍTÁS
                 │
                 ▼
              CLEANUP
                 │
                 ▼
             MEGSZŰNIK
```

Ez különösen jól alkalmazható a komponensek életciklusának megértésére.

---

## Összefoglalás

Frontend esetén az **eltávolítás** azt jelenti, hogy egy már meglévő elemet vagy erőforrást **megszüntetünk, törlünk vagy kivonunk a használatból**.

Ez lehet például:

```text
DOM elem
   ↓
eltávolítás
```

vagy:

```text
State
   ↓
adat törlése
```

vagy:

```text
Komponens
   ↓
unmount
   ↓
cleanup
```

vagy:

```text
Frontend
   ↓
DELETE
   ↓
Backend
   ↓
Adatbázis
```

A három eddig tárgyalt fogalom együtt:

> **Inicializálás:** létrehozzuk és beállítjuk a kezdeti állapotot.

> **Frissítés:** megváltoztatjuk a már meglévő állapotot vagy adatot.

> **Eltávolítás:** megszüntetjük vagy töröljük a már meglévő elemet, adatot vagy erőforrást.
