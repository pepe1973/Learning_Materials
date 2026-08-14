# Hogyan használhatjuk a `Cleanup` függvényt?

A **cleanup függvény** a `useEffect()` által létrehozott mellékhatások **megszüntetésére és az erőforrások felszabadítására** szolgál.

A `useEffect()`-ből úgy adunk vissza cleanup függvényt, hogy a callback végén egy függvényt `return`-ölünk:

```jsx
useEffect(() => {
    // mellékhatás létrehozása

    return () => {
        // mellékhatás megszüntetése
    };
}, []);
```

---

## 1. Miért van szükség cleanupra?

Tegyük fel, hogy egy komponens létrehoz egy időzítőt:

```jsx
useEffect(() => {
    const timer = setInterval(() => {
        console.log('Tick');
    }, 1000);
}, []);
```

Ha a komponens később eltűnik, az időzítő ettől még tovább futhat.

Ez felesleges erőforrás-használathoz vezethet.

Ezért meg kell szüntetnünk:

```jsx
useEffect(() => {
    const timer = setInterval(() => {
        console.log('Tick');
    }, 1000);

    return () => {
        clearInterval(timer);
    };
}, []);
```

A:

```jsx
return () => {
    clearInterval(timer);
};
```

a **cleanup függvény**.

---

# 2. Mikor fut le a cleanup?

A cleanup alapvetően két fontos esetben fut le:

### 1. Az effect következő futása előtt

Ha vannak dependency-k:

```jsx
useEffect(() => {
    // effect

    return () => {
        // cleanup
    };
}, [id]);
```

és az `id` megváltozik:

```text
id megváltozik
      ↓
régi effect cleanup
      ↓
új effect
```

---

### 2. A komponens eltávolításakor

Ha a komponens megszűnik:

```text
komponens eltávolítása
        ↓
cleanup
```

Ez különösen fontos eseményfigyelők, időzítők, feliratkozások stb. esetén.

---

# 3. Eseményfigyelő eltávolítása

Például figyeljük a böngészőablak átméretezését:

```jsx
useEffect(() => {
    function handleResize() {
        console.log(window.innerWidth);
    }

    window.addEventListener('resize', handleResize);

    return () => {
        window.removeEventListener('resize', handleResize);
    };
}, []);
```

Itt:

```jsx
window.addEventListener('resize', handleResize);
```

**feliratkozik** az eseményre.

A cleanup:

```jsx
window.removeEventListener('resize', handleResize);
```

**leiratkozik** róla.

Ez egy tipikus cleanup-minta.

---

# 4. `setTimeout()` megszüntetése

Cleanup segítségével egy `setTimeout()` is törölhető:

```jsx
useEffect(() => {
    const timer = setTimeout(() => {
        console.log('Lejárt az idő.');
    }, 5000);

    return () => {
        clearTimeout(timer);
    };
}, []);
```

Ha a komponens 5 másodpercen belül eltűnik, a timeout törlődik.

---

# 5. `setInterval()` megszüntetése

```jsx
useEffect(() => {
    const interval = setInterval(() => {
        console.log('Egy másodperc eltelt.');
    }, 1000);

    return () => {
        clearInterval(interval);
    };
}, []);
```

A `setInterval()` létrehozza az ismétlődő időzítőt:

```text
setInterval()
     ↓
  fut...
  fut...
  fut...
```

A cleanup pedig:

```jsx
clearInterval(interval);
```

megszünteti.

---

# 6. Feliratkozás és leiratkozás

A cleanup különösen fontos **subscription** esetén.

Például:

```jsx
useEffect(() => {
    const unsubscribe = subscribeToMessages((message) => {
        console.log(message);
    });

    return () => {
        unsubscribe();
    };
}, []);
```

A folyamat:

```text
useEffect
   ↓
feliratkozás
   ↓
üzenetek fogadása
   ↓
...
   ↓
cleanup
   ↓
leiratkozás
```

---

# 7. API-kérés megszakítása

API-kéréseknél is szükség lehet cleanupra.

A `fetch()` kérés például `AbortController` segítségével megszakítható:

```jsx
useEffect(() => {
    const controller = new AbortController();

    fetch('/api/books', {
        signal: controller.signal,
    })
        .then((response) => response.json())
        .then((data) => {
            console.log(data);
        })
        .catch((error) => {
            if (error.name !== 'AbortError') {
                console.error(error);
            }
        });

    return () => {
        controller.abort();
    };
}, []);
```

Ha a komponens megszűnik, a cleanup:

```jsx
controller.abort();
```

megszakítja a még folyamatban lévő kérést.

---

# 8. Cleanup dependency esetén

Nézzünk egy fontosabb példát:

```jsx
useEffect(() => {
    console.log(`Feliratkozás: ${userId}`);

    const unsubscribe = subscribe(userId);

    return () => {
        console.log(`Leiratkozás: ${userId}`);
        unsubscribe();
    };
}, [userId]);
```

Ha:

```text
userId = 1
```

majd:

```text
userId = 2
```

akkor a React lényegében ezt a sorrendet követi:

```text
1. régi effect cleanup
          ↓
2. új effect
```

Vagyis:

```text
subscribe(1)
     ↓
userId változik
     ↓
unsubscribe(1)
     ↓
subscribe(2)
```

Ez nagyon fontos minta, amikor egy effect egy aktuális értékhez kapcsolódó erőforrást kezel.

---

# 9. Cleanup nélkül könnyen problémát okozhatunk

Például:

```jsx
useEffect(() => {
    window.addEventListener('resize', handleResize);
}, []);
```

Itt feliratkozunk:

```text
resize → handleResize
```

de nem iratkozunk le.

Helyesebb:

```jsx
useEffect(() => {
    window.addEventListener('resize', handleResize);

    return () => {
        window.removeEventListener('resize', handleResize);
    };
}, []);
```

Így:

```text
Feliratkozás
     ↓
   működés
     ↓
Komponens megszűnik
     ↓
Leiratkozás
```

---

# 10. Mit szoktunk cleanup segítségével felszabadítani?

Leggyakrabban:

- `setTimeout()` → `clearTimeout()`
- `setInterval()` → `clearInterval()`
- eseményfigyelő → `removeEventListener()`
- subscription → `unsubscribe()`
- WebSocket → kapcsolat lezárása
- API-kérés → `AbortController.abort()`
- egyéb külső erőforrás → megfelelő megszüntető művelet

---

# 11. A cleanup nem minden `useEffect()` esetén szükséges

Ha az effect egyszerűen módosítja például a dokumentum címét:

```jsx
useEffect(() => {
    document.title = `Számláló: ${count}`;
}, [count]);
```

akkor általában nincs mit felszabadítani.

Nem kell például:

```jsx
return () => {
    // nincs mit törölni
};
```

Cleanupra akkor van szükség, **ha az effect valamit létrehoz, elindít vagy feliratkozik valamire, amit később meg kell szüntetni**.

---

# 12. A legfontosabb minta

Érdemes ezt a szerkezetet megjegyezni:

```jsx
useEffect(() => {
    // 1. erőforrás létrehozása
    const resource = createResource();

    // 2. cleanup
    return () => {
        destroyResource(resource);
    };
}, []);
```

Vagyis:

```text
        useEffect()
            │
            ▼
     erőforrás létrehozása
            │
            ▼
          használat
            │
            ▼
         cleanup
            │
            ▼
     erőforrás felszabadítása
```

## Röviden

> **A cleanup függvény a `useEffect()` által létrehozott mellékhatás megszüntetésére szolgál.**

Alakja:

```jsx
useEffect(() => {
    // effect

    return () => {
        // cleanup
    };
}, []);
```

A legfontosabb gondolat:

**amit az effect létrehoz vagy elindít, azt szükség esetén a cleanupban szüntessük meg.**
