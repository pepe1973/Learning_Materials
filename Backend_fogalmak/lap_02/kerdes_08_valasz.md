# Mi a kapcsolat a `URI` és a `URL` között?

A **URI** és a **URL** egymáshoz nagyon szorosan kapcsolódó fogalmak. A legegyszerűbb megfogalmazás:

> **Minden URL URI, de nem minden URI URL.**

---

## 1. Mi a URI?

A **URI (Uniform Resource Identifier)** egy olyan szabványos azonosító, amely egy erőforrás **azonosítására** szolgál.

Az erőforrás lehet például:

- weboldal,
- kép,
- fájl,
- API-végpont,
- könyv,
- e-mail-cím,
- bármilyen más azonosítható erőforrás.

Például:

```text
https://example.com/books/123
```

Ez egy URI, mert azonosít egy erőforrást.

---

## 2. Mi a URL?

A **URL (Uniform Resource Locator)** a URI egy olyan formája, amely nemcsak az erőforrást azonosítja, hanem azt is megadja, **hol található és milyen módon érhető el**.

Például:

```text
https://example.com/books/123
```

Ebben:

```text
https://       → protokoll / séma
example.com    → host
/books/123     → erőforrás elérési útja
```

A URL tehát lényegében megadja:

> **Hol van az erőforrás, és hogyan lehet elérni?**

---

# 3. A kapcsolatuk

A fogalmakat így érdemes elképzelni:

```text
              URI
        ┌───────────────┐
        │               │
        │     URL       │
        │               │
        │               │
        └───────────────┘
```

Vagyis:

```text
URL ⊂ URI
```

Tehát a **URL a URI egy speciális típusa**.

---

# 4. Példa URL-re

```text
https://www.example.com/books/123
```

Ez egy URL, mert megmondja:

```text
https://
    ↓
milyen protokollal

www.example.com
    ↓
melyik szerveren

/books/123
    ↓
milyen erőforrást
```

A böngésző ennek alapján képes kapcsolatot kezdeményezni.

---

# 5. URI, ami nem URL

A URI-nak van egy másik típusa is: az **URN (Uniform Resource Name)**.

Például:

```text
urn:isbn:9780132350884
```

Ez egy URI, mert egy könyvet azonosít.

Viszont nem klasszikus URL, mert nem mondja meg, hogy **melyik szerveren vagy milyen protokollon keresztül érhető el**.

Ezért:

```text
urn:isbn:9780132350884
```

→ **URI**

de

```text
https://example.com/books/123
```

→ **URI és URL**

---

# 6. URI → URL és URN

Egyszerűsítve:

```text
                    URI
                     │
            ┌────────┴────────┐
            │                 │
           URL               URN
            │                 │
            ▼                 ▼
https://example.com     urn:isbn:...
```

A két fogalom különbsége:

|                               | URI               | URL           | URN            |
| ----------------------------- | ----------------- | ------------- | -------------- |
| Erőforrást azonosít           | ✅                | ✅            | ✅             |
| Helyet/elérési módot is megad | Nem feltétlenül   | ✅            | ❌             |
| Példa                         | általános fogalom | `https://...` | `urn:isbn:...` |

---

# 7. A gyakorlatban miért találkozunk főleg URL-lel?

A webfejlesztésben nagyon gyakran URL-ről beszélünk:

```text
https://example.com
https://example.com/products
https://example.com/api/books/15
```

Ezek mind **URL-ek**, és egyben **URI-k** is.

Például egy API esetén:

```text
https://localhost:5000/api/books/15
```

részei:

```text
https://
   │
   └── séma

localhost
   │
   └── host

:5000
   │
   └── port

/api/books/15
   │
   └── path
```

---

## 8. Fontos pontosítás

A modern webes szabványokban a **URI és URL közötti különbség technikailag kevésbé hangsúlyos**, mint ahogy sok régebbi tananyag bemutatja.

A gyakorlatban azonban a következő megkülönböztetés nagyon hasznos:

> **URI = erőforrás azonosítója**
> **URL = olyan URI, amely az erőforrás helyét és elérési módját is meghatározza**

És ezt az egy mondatot érdemes megjegyezni:

```text
Minden URL URI,
de nem minden URI URL.
```

A következő lépésként érdemes megismerni az **URL felépítését** is, vagyis a `scheme`, `host`, `port`, `path`, `query` és `fragment` szerepét.
