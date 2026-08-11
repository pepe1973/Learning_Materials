# Mi az `Origin` és a `Same-Origin Policy`?

Az **Origin** és a **Same-Origin Policy (SOP)** a webes biztonság egyik alapvető fogalma. Különösen fontos a frontend és a backend közötti kommunikáció, az API-k és a **CORS** megértéséhez.

---

# 1. Mit jelent az Origin?

Az **origin (eredet)** egy webes erőforrás három összetevőjéből áll:

```text
scheme + host + port
```

Például:

```text
https://example.com:443
```

Ebben:

```text
https   → scheme (protokoll)
example.com → host
443      → port
```

Ezt a három elemet együtt nevezzük **originnek**.

---

# 2. Példák Originre

Nézzük meg:

```text
https://example.com
```

Az origin:

```text
https://example.com:443
```

A `443` itt az HTTPS alapértelmezett portja, ezért gyakran nem írjuk ki.

Egy másik:

```text
http://example.com:8080
```

Az origin:

```text
http://example.com:8080
```

---

# 3. Mikor azonos két Origin?

Két URL akkor tekinthető **azonos originűnek (same-origin)**, ha mindhárom összetevő megegyezik:

```text
scheme
host
port
```

Például:

```text
https://example.com/page1
https://example.com/page2
```

Mindkettő:

```text
scheme = https
host   = example.com
port   = 443
```

Ezért **same-origin**.

---

# 4. Mikor különböző az Origin?

Már egyetlen komponens eltérése is elegendő.

### Más a protokoll

```text
http://example.com
https://example.com
```

❌ Különböző origin.

---

### Más a host

```text
https://example.com
https://api.example.com
```

❌ Különböző origin.

Fontos:

```text
example.com
api.example.com
```

nem ugyanaz a host.

---

### Más a port

```text
https://example.com:443
https://example.com:8443
```

❌ Különböző origin.

---

# 5. Mi az a Same-Origin Policy?

A **Same-Origin Policy (SOP)** egy böngésző által alkalmazott biztonsági szabály.

Lényege:

> **Egy weboldal JavaScript-kódja alapértelmezés szerint nem férhet hozzá tetszőlegesen egy másik origin erőforrásaihoz.**

Ez azért fontos, mert különben egy rosszindulatú weboldal könnyen hozzáférhetne más weboldalak érzékeny adataihoz.

---

# 6. Miért van erre szükség?

Tegyük fel, hogy be vagy jelentkezve egy banki weboldalra:

```text
https://bank.example
```

A böngészőben pedig meglátogatsz egy rosszindulatú oldalt:

```text
https://evil.example
```

Ha nem lenne Same-Origin Policy, az `evil.example` JavaScriptje megpróbálhatná elérni:

```text
https://bank.example/account
```

és akár érzékeny adatokat is megszerezhetne.

A SOP ezt a fajta **origin-ek közötti jogosulatlan hozzáférést** korlátozza.

---

# 7. Példa JavaScriptre

Legyen egy frontend:

```text
https://myshop.hu
```

és egy API:

```text
https://api.myshop.hu
```

A frontend ezt szeretné végrehajtani:

```javascript
fetch('https://api.myshop.hu/products');
```

A két origin:

```text
https://myshop.hu
https://api.myshop.hu
```

❌ Nem azonosak, mert a host különbözik.

Ezért a böngésző alkalmazza a cross-origin szabályokat.

---

# 8. Mi történik ugyanazon Origin esetén?

Ha a frontend:

```text
https://myshop.hu
```

és a kérést erre küldi:

```text
https://myshop.hu/api/products
```

akkor:

```text
https://myshop.hu
        ↓
https://myshop.hu
```

same-origin kapcsolat van.

A JavaScript:

```javascript
fetch('/api/products');
```

esetén nincs cross-origin probléma.

---

# 9. A Same-Origin Policy nem azt jelenti, hogy semmilyen cross-origin kérés nem történhet

Ez nagyon fontos.

A böngésző bizonyos esetekben **engedélyezi a cross-origin kommunikációt**, de az érzékeny hozzáféréseket szabályozza.

Például egy weboldal betölthet:

- képeket,
- CSS-fájlokat,
- JavaScript-fájlokat,
- fontokat,

más originről is.

Például:

```html
<img src="https://images.example.com/book.jpg" />
```

Ez önmagában nem jelenti azt, hogy a JavaScript szabadon olvashatja is az adott erőforrás tartalmát.

---

# 10. Mi a CORS szerepe?

Itt kapcsolódik be a **CORS (Cross-Origin Resource Sharing)**.

A CORS segítségével a szerver jelezheti a böngészőnek:

> „Ezt a másik origintől érkező kérést engedélyezem.”

Például a szerver válaszában:

```http
Access-Control-Allow-Origin: https://myshop.hu
```

Ez azt jelzi a böngészőnek, hogy a:

```text
https://myshop.hu
```

origin számára engedélyezett a hozzáférés az adott erőforráshoz.

---

# 11. Origin és CORS kapcsolata

A folyamat:

```text
Frontend
https://myshop.hu
       │
       │ fetch()
       ▼
Backend
https://api.myshop.hu
       │
       │ Access-Control-Allow-Origin:
       │ https://myshop.hu
       ▼
Böngésző
       │
       ▼
JavaScript megkapja a választ
```

Ha a szerver nem engedélyezi a kérést, a böngésző blokkolhatja a JavaScript hozzáférését a válaszhoz.

---

# 12. Origin ≠ URL

Fontos különbség:

### URL

```text
https://example.com/products?id=10
```

### Origin

```text
https://example.com
```

Az URL tartalmazhat például:

```text
scheme
host
port
path
query
fragment
```

Az **origin viszont csak**:

```text
scheme + host + port
```

Tehát:

```text
https://example.com/products?id=10
│
└────────────── URL ──────────────┘

https://example.com
│
└──── Origin ────┘
```

---

# 13. Néhány példa

| URL A                     | URL B                      | Same-Origin? |
| ------------------------- | -------------------------- | ------------ |
| `https://example.com/a`   | `https://example.com/b`    | ✅           |
| `https://example.com`     | `http://example.com`       | ❌           |
| `https://example.com`     | `https://www.example.com`  | ❌           |
| `https://example.com`     | `https://api.example.com`  | ❌           |
| `https://example.com:443` | `https://example.com:443`  | ✅           |
| `https://example.com:443` | `https://example.com:8443` | ❌           |

---

# 14. Egy egyszerű webfejlesztési példa

Tegyük fel, hogy React frontendünk:

```text
http://localhost:3000
```

és Node.js/Express backendünk:

```text
http://localhost:5000
```

A két origin:

```text
http://localhost:3000
http://localhost:5000
```

❌ Nem azonosak, mert a port különbözik.

Ha a React alkalmazás ezt végrehajtja:

```javascript
fetch('http://localhost:5000/api/books');
```

akkor **cross-origin kérés** történik.

A backendnek megfelelő CORS-beállítással engedélyeznie kellhet:

```text
http://localhost:3000
```

---

# 15. A három fontos fogalom

Érdemes ezt a három fogalmat együtt megjegyezni:

```text
ORIGIN
   ↓
scheme + host + port

SAME-ORIGIN POLICY
   ↓
A böngésző biztonsági szabálya,
amely korlátozza a különböző originű
erőforrásokhoz való hozzáférést.

CORS
   ↓
A szerver által megadott mechanizmus,
amellyel bizonyos cross-origin
hozzáféréseket engedélyezhet.
```

## Röviden

**Origin:** egy URL `scheme + host + port` hármasa.

**Same-Origin Policy:** a böngésző biztonsági mechanizmusa, amely korlátozza, hogy egy originhez tartozó JavaScript milyen más originű erőforrásokhoz férhet hozzá.

**CORS:** olyan HTTP-alapú mechanizmus, amellyel a szerver meghatározhatja, hogy mely más origin-ek számára engedélyezi az erőforrásokhoz való hozzáférést.
