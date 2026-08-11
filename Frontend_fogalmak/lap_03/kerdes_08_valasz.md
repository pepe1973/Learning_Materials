# Mit értünk `erőforrások felszabadítása` alatt `frontend` esetén?

Frontend esetén az **erőforrások felszabadítása (resource cleanup / cleanup)** azt jelenti, hogy amikor egy már nem használt komponensre, szolgáltatásra vagy műveletre nincs szükség, **megszüntetjük a hozzá tartozó erőforrásokat és kapcsolatokat**.

Egyszerűen:

> **Amit a frontend létrehozott és már nem használ, azt megfelelően meg kell szüntetni vagy le kell választani.**

Ez azért fontos, mert ellenkező esetben feleslegesen használhatjuk a memóriát, CPU-időt, hálózati kapcsolatokat vagy más erőforrásokat.

---

# 1. Miért van szükség felszabadításra?

Tegyük fel, hogy egy komponens létrehoz egy időzítőt:

```javascript
setInterval(() => {
    console.log('Működik');
}, 1000);
```

A komponens azonban később eltűnik a képernyőről.

Ha az időzítőt nem állítjuk le, akkor:

```text id="r8z4hp"
Komponens
   │
   ├── eltűnik
   │
   └── timer tovább működik
          │
          ▼
       felesleges
       erőforrás-használat
```

Ezért a komponenstől való eltávolításkor a timert is meg kell szüntetni.

---

# 2. Milyen erőforrásokat kell felszabadítani?

Frontendben többféle erőforrásról beszélhetünk.

Például:

- időzítők,
- eseményfigyelők,
- WebSocket-kapcsolatok,
- API-kérések,
- feliratkozások (subscriptions),
- observer-ek,
- médiafolyamok,
- külső könyvtárak által létrehozott objektumok,
- egyéb callbackek és háttérben futó műveletek.

---

# 3. Időzítő felszabadítása

### Létrehozás

```javascript
const timer = setInterval(() => {
    console.log('tick');
}, 1000);
```

A `setInterval()` visszaad egy azonosítót.

Ezt felhasználhatjuk a megszüntetéshez:

```javascript
clearInterval(timer);
```

A folyamat:

```text id="0e6d6q"
setInterval()
     │
     ▼
Timer létrejön
     │
     ▼
Komponens működik
     │
     ▼
Komponens eltűnik
     │
     ▼
clearInterval()
     │
     ▼
Timer megszűnik
```

---

# 4. `setTimeout()` felszabadítása

Egyszeri időzítőnél:

```javascript
const timer = setTimeout(() => {
    console.log('Hello');
}, 5000);
```

megszakíthatjuk:

```javascript
clearTimeout(timer);
```

Tehát:

```text id="k4i6fh"
setTimeout()
     ↓
timer
     ↓
clearTimeout()
     ↓
megszűnik
```

---

# 5. Eseményfigyelő felszabadítása

Eseményfigyelőt például így hozunk létre:

```javascript
window.addEventListener('resize', handleResize);
```

Ha már nincs rá szükség:

```javascript
window.removeEventListener('resize', handleResize);
```

Fontos, hogy ugyanazt a függvényt adjuk meg.

```javascript id="nq7v8h"
window.addEventListener('resize', handleResize);

window.removeEventListener('resize', handleResize);
```

A folyamat:

```text id="1m4y2v"
addEventListener()
       ↓
figyelő működik
       ↓
komponens eltávolítása
       ↓
removeEventListener()
       ↓
figyelő megszűnik
```

---

# 6. Reactben: `useEffect` cleanup

Reactben az erőforrások felszabadítására gyakran a `useEffect` által visszaadott függvényt használjuk.

Például:

```jsx id="3vq0f8"
useEffect(() => {
    const timer = setInterval(() => {
        console.log('tick');
    }, 1000);

    return () => {
        clearInterval(timer);
    };
}, []);
```

Itt:

```javascript id="z9x0h4"
return () => {
    clearInterval(timer);
};
```

a **cleanup függvény**.

---

# 7. Mi történik Reactben?

Egyszerűsítve:

```text id="8u8h9e"
Komponens mount
       │
       ▼
useEffect
       │
       ▼
Timer létrehozása
       │
       ▼
Komponens működik
       │
       ▼
Komponens unmount
       │
       ▼
cleanup
       │
       ▼
Timer törlése
```

Ezért kapcsolódik szorosan az előző témához:

**eltávolítás → erőforrások felszabadítása.**

---

# 8. API-kérések és megszakítás

Egy frontend alkalmazás API-kérést is indíthat:

```javascript
fetch('/api/books');
```

Előfordulhat, hogy a kérés még folyamatban van, amikor a komponens már nincs szükség rá.

Ilyenkor bizonyos esetekben érdemes a kérést megszakítani.

Erre használható az `AbortController`.

```javascript
const controller = new AbortController();

fetch('/api/books', {
    signal: controller.signal,
});
```

A kérés megszakítása:

```javascript
controller.abort();
```

A folyamat:

```text id="y9v5rb"
API-kérés
    │
    ▼
folyamatban
    │
    │ komponens eltűnik
    ▼
abort()
    │
    ▼
kérés megszakad
```

Ez különösen hasznos lehet gyorsan változó oldalaknál vagy keresőmezőknél.

---

# 9. WebSocket felszabadítása

Ha egy frontend WebSocket-kapcsolatot nyit:

```javascript
const socket = new WebSocket('wss://example.com');
```

akkor amikor már nincs szükség a kapcsolatra, lezárhatjuk:

```javascript
socket.close();
```

Például:

```text id="grz2wt"
Komponens
   │
   ▼
WebSocket megnyitása
   │
   ▼
Üzenetek fogadása
   │
   ▼
Komponens eltávolítása
   │
   ▼
socket.close()
```

---

# 10. Subscription felszabadítása

Bizonyos rendszerekben egy komponens „feliratkozik” valamilyen adatforrásra.

Például:

```text id="3h3shx"
Komponens
   │
   ▼
subscribe()
   │
   ▼
adatváltozások érkeznek
```

Amikor a komponens megszűnik:

```text id="6g1v6a"
unsubscribe()
```

Ezzel megszüntetjük a feliratkozást.

---

# 11. Observer-ek felszabadítása

A böngészőben például használhatunk `ResizeObserver`-t:

```javascript
const observer = new ResizeObserver(() => {
    console.log('méret változott');
});

observer.observe(element);
```

Ha már nincs rá szükség:

```javascript
observer.disconnect();
```

Tehát:

```text id="4b5m3s"
observe()
   ↓
figyelés
   ↓
disconnect()
   ↓
figyelés megszűnik
```

---

# 12. Mi az a memory leak?

Az **memory leak (memóriaszivárgás)** olyan helyzet, amikor a program már nem használ egy erőforrást, de az erőforrás valamilyen okból továbbra is elérhető vagy aktív marad.

Például:

```text id="d7j5w3"
Komponens
   │
   ├── eltűnik
   │
   └── event listener
          │
          ▼
       tovább él
```

Ha sokszor létrehozzuk és eltávolítjuk a komponenst:

```text id="x8j2e1"
Komponens létrejön
   ↓
listener létrejön

Komponens eltűnik
   ↓
listener megmarad

Komponens létrejön
   ↓
új listener

Komponens eltűnik
   ↓
listener megmarad
```

akkor idővel sok felesleges listener lehet jelen.

---

# 13. Nem minden memóriafelszabadítást nekünk kell elvégezni

Fontos különbség.

A JavaScript rendelkezik **garbage collectorral (szemétgyűjtővel)**.

Ha egy objektumra már semmilyen elérhető referencia nem mutat, a JavaScript motor később felszabadíthatja a hozzá tartozó memóriát.

Például:

```javascript
let user = {
    name: 'Péter',
};

user = null;
```

Ha az objektumra máshonnan sem mutat referencia, akkor a garbage collector később felszabadíthatja a memóriát.

Viszont egy aktív:

```text id="7h5l9n"
timer
event listener
WebSocket
subscription
```

továbbra is tarthat referenciákat.

Ezért ezeket nekünk kell megfelelően megszüntetni.

---

# 14. Cleanup nem ugyanaz, mint garbage collection

A kettőt érdemes megkülönböztetni.

### Cleanup

A fejlesztő megszünteti a már nem szükséges erőforrást:

```text id="m9p4w6"
clearInterval()
removeEventListener()
abort()
close()
unsubscribe()
disconnect()
```

### Garbage collection

A JavaScript motor automatikusan felszabadítja azokat a memóriaterületeket, amelyek már nem érhetők el.

```text id="x3c8v1"
Objektum
   ↓
nincs referencia
   ↓
Garbage Collector
   ↓
memória felszabadítása
```

Tehát:

> **A cleanup a fejlesztő által végzett erőforrás-megszüntetés, a garbage collection pedig a JavaScript motor automatikus memóriakezelése.**

---

# 15. Erőforrás-felszabadítás Reactben

React komponens esetén egy tipikus életciklus:

```text id="e8h2y7"
Mount
  │
  ▼
Inicializálás
  │
  ▼
Működés
  │
  ▼
Update
  │
  ▼
Működés
  │
  ▼
Unmount
  │
  ▼
Cleanup
```

A `useEffect` segítségével például:

```jsx id="j3n8p4"
useEffect(() => {
    const timer = setInterval(() => {
        console.log('tick');
    }, 1000);

    return () => {
        clearInterval(timer);
    };
}, []);
```

A lényeg:

```text id="q6s1v5"
useEffect
   │
   ├── erőforrás létrehozása
   │
   └── cleanup
          │
          └── erőforrás megszüntetése
```

---

# 16. Egy komplexebb példa

Tegyük fel, hogy egy `Chat` komponens:

- WebSocketet nyit,
- eseményfigyelőt regisztrál,
- időzítőt indít.

```text id="4w6n8m"
Chat
 │
 ├── WebSocket
 ├── Event Listener
 └── Timer
```

Amikor a felhasználó elhagyja az oldalt:

```text id="1d0x2m"
Chat eltávolítása
       │
       ├── socket.close()
       ├── removeEventListener()
       └── clearInterval()
```

Ez a megfelelő **erőforrás-felszabadítás**.

---

# 17. Miért fontos?

A megfelelő cleanup több szempontból fontos:

### Memória

Elkerülhetők a feleslegesen életben maradó objektumok és referenciák.

### Teljesítmény

Nem futnak tovább felesleges timerek, callbackek vagy figyelők.

### Hálózat

Lezárhatók a már nem szükséges kapcsolatok és kérések.

### Helyes működés

Elkerülhető például, hogy egy már eltűnt komponenshez tartozó kód tovább fusson.

### Hibák megelőzése

Nem keletkeznek felesleges események vagy többszörösen regisztrált kezelők.

---

# 18. Az eddig tanult fogalmak együtt

Az alkalmazás életciklusát így is elképzelhetjük:

```text id="r7q2x8"
       INICIALIZÁLÁS
             │
             ▼
         ERŐFORRÁSOK
          LÉTREHOZÁSA
             │
             ▼
          MŰKÖDÉS
             │
             ▼
          FRISSÍTÉS
             │
             ▼
          MŰKÖDÉS
             │
             ▼
         ELTÁVOLÍTÁS
             │
             ▼
           CLEANUP
             │
             ▼
      ERŐFORRÁSOK
       FELSZABADÍTÁSA
```

---

## Összefoglalás

Frontend esetén az **erőforrások felszabadítása** azt jelenti, hogy a már nem szükséges erőforrásokat **megszüntetjük vagy leválasztjuk**, amikor az adott komponensre vagy műveletre már nincs szükség.

Tipikus példák:

```text id="9j3r5h"
setInterval()          → clearInterval()
setTimeout()           → clearTimeout()
addEventListener()     → removeEventListener()
fetch()                → AbortController / abort()
WebSocket              → close()
subscribe()            → unsubscribe()
observe()              → disconnect()
```

A legfontosabb gondolat:

> **A frontendnek nemcsak az erőforrások létrehozására és használatára kell figyelnie, hanem arra is, hogy amikor már nincs rájuk szükség, megfelelően felszabadítsa őket.**

Ez különösen fontos **komponens eltávolításakor (unmount)**, mert a hozzájuk tartozó timerek, eseményfigyelők, kapcsolatok és előfizetések különben tovább működhetnek, és akár **memóriaszivárgást vagy teljesítményproblémát** is okozhatnak.
