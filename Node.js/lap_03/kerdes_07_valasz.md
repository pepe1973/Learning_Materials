# Mire használható a `node:dns` beépített `Node.js` modul?

A **`node:dns`** modul a Node.js egyik beépített modulja, amely **DNS (Domain Name System) lekérdezések végrehajtására** szolgál. Segítségével domainneveket (például `example.com`) alakíthatunk IP-címekké, illetve különféle DNS rekordokat (A, AAAA, MX, TXT, NS, CNAME stb.) kérdezhetünk le.

A `node:dns` modult gyakran használják:

- hálózati alkalmazásokban;
- levelezőszerverek fejlesztésekor;
- diagnosztikai eszközök készítésekor;
- domainnevek ellenőrzésekor.

---

# A modul importálása

## CommonJS

```javascript
const dns = require('node:dns');
```

## ECMAScript Modules (ESM)

```javascript
import dns from 'node:dns';
```

Promise-alapú API használatához:

```javascript
import dns from 'node:dns/promises';
```

---

# Mire használható a `node:dns`?

A leggyakoribb feladatai:

- domainnév IP-címének lekérdezése;
- IP-címhez tartozó domainnév meghatározása (reverse lookup);
- A rekordok lekérdezése (IPv4);
- AAAA rekordok lekérdezése (IPv6);
- MX rekordok lekérdezése (levelezőszerverek);
- TXT rekordok lekérdezése;
- NS rekordok lekérdezése;
- CNAME rekordok lekérdezése;
- SOA rekordok lekérdezése.

---

# 1. Domainnév feloldása (`lookup()`)

```javascript
import dns from 'node:dns';

dns.lookup('example.com', (err, address, family) => {
    if (err) {
        console.error(err);
        return;
    }

    console.log(address);
    console.log(family);
});
```

Lehetséges kimenet:

```text
93.184.216.34
4
```

A `family` értéke:

- `4` → IPv4
- `6` → IPv6

> **Megjegyzés:** A `lookup()` az operációs rendszer névfeloldását használja (például a helyi DNS gyorsítótárat vagy a `hosts` fájlt), ezért viselkedése eltérhet a többi DNS-függvénytől.

---

# 2. Promise-alapú `lookup()`

```javascript
import dns from 'node:dns/promises';

const eredmeny = await dns.lookup('example.com');

console.log(eredmeny);
```

Példa:

```javascript
{
  address: "93.184.216.34",
  family: 4
}
```

---

# 3. A rekordok lekérdezése (`resolve4()`)

```javascript
import dns from 'node:dns/promises';

const cimek = await dns.resolve4('example.com');

console.log(cimek);
```

Lehetséges eredmény:

```javascript
['93.184.216.34'];
```

A `resolve4()` közvetlen DNS-lekérdezést végez.

---

# 4. IPv6 rekordok (`resolve6()`)

```javascript
import dns from 'node:dns/promises';

const cimek = await dns.resolve6('google.com');

console.log(cimek);
```

Lehetséges eredmény:

```javascript
['2a00:1450:4001:82a::200e'];
```

---

# 5. MX rekordok (`resolveMx()`)

Levelezőszerverek lekérdezése.

```javascript
import dns from 'node:dns/promises';

const rekordok = await dns.resolveMx('gmail.com');

console.log(rekordok);
```

Példa:

```javascript
[
    {
        exchange: 'gmail-smtp-in.l.google.com',
        priority: 5,
    },
];
```

---

# 6. TXT rekordok (`resolveTxt()`)

```javascript
import dns from 'node:dns/promises';

const rekordok = await dns.resolveTxt('google.com');

console.log(rekordok);
```

Például:

```javascript
[['v=spf1 include:_spf.google.com ~all']];
```

A TXT rekordokat gyakran használják:

- SPF;
- DKIM;
- domain-ellenőrzések;
- egyéb konfigurációk tárolására.

---

# 7. NS rekordok (`resolveNs()`)

```javascript
import dns from 'node:dns/promises';

const ns = await dns.resolveNs('example.com');

console.log(ns);
```

Példa:

```javascript
['a.iana-servers.net', 'b.iana-servers.net'];
```

---

# 8. CNAME rekordok (`resolveCname()`)

```javascript
import dns from 'node:dns/promises';

const rekordok = await dns.resolveCname('www.example.com');

console.log(rekordok);
```

---

# 9. Reverse lookup (`reverse()`)

IP-címből domainnév.

```javascript
import dns from 'node:dns/promises';

const nevek = await dns.reverse('8.8.8.8');

console.log(nevek);
```

Lehetséges eredmény:

```javascript
['dns.google'];
```

---

# 10. SOA rekord (`resolveSoa()`)

```javascript
import dns from 'node:dns/promises';

const rekord = await dns.resolveSoa('example.com');

console.log(rekord);
```

Példa:

```javascript
{
  nsname: "...",
  hostmaster: "...",
  serial: 2024010101
}
```

---

# 11. Minden rekordtípus lekérdezése (`resolveAny()`)

```javascript
import dns from 'node:dns/promises';

const rekordok = await dns.resolveAny('example.com');

console.log(rekordok);
```

> **Megjegyzés:** Sok nyilvános DNS-szerver biztonsági okokból nem támogatja az `ANY` lekérdezéseket, ezért ez a hívás gyakran hibát adhat vagy nem ad vissza eredményt.

---

# Gyakorlati példa

Egyszerű program, amely megjeleníti egy domain IPv4 címeit:

```javascript
import dns from 'node:dns/promises';

async function lekerdez(domain) {
    try {
        const cimek = await dns.resolve4(domain);

        console.log('IPv4 címek:');

        for (const cim of cimek) {
            console.log(cim);
        }
    } catch (err) {
        console.error(err.message);
    }
}

lekerdez('example.com');
```

---

# A legfontosabb függvények

| Függvény         | Feladata                                         |
| ---------------- | ------------------------------------------------ |
| `lookup()`       | Domain → IP (operációs rendszer névfeloldásával) |
| `resolve4()`     | IPv4 rekordok                                    |
| `resolve6()`     | IPv6 rekordok                                    |
| `resolveMx()`    | MX rekordok                                      |
| `resolveTxt()`   | TXT rekordok                                     |
| `resolveNs()`    | NS rekordok                                      |
| `resolveCname()` | CNAME rekordok                                   |
| `resolveSoa()`   | SOA rekord                                       |
| `resolveSrv()`   | SRV rekordok                                     |
| `resolveAny()`   | Minden rekord (ha támogatott)                    |
| `reverse()`      | IP → domain                                      |

---

# `lookup()` és `resolve4()` közötti különbség

| `lookup()`                                                    | `resolve4()`                                          |
| ------------------------------------------------------------- | ----------------------------------------------------- |
| Az operációs rendszer névfeloldását használja.                | Közvetlenül DNS-lekérdezést végez.                    |
| Figyelembe veheti a helyi `hosts` fájlt és DNS gyorsítótárat. | Nem használja a `hosts` fájlt.                        |
| Egyetlen címet ad vissza (alapértelmezés szerint).            | Több IPv4 címet is visszaadhat.                       |
| Általános hálózati kapcsolatok előtt gyakori.                 | DNS-diagnosztikához és rekordlekérdezésekhez ideális. |

---

# Mikor érdemes használni?

A `node:dns` modult akkor érdemes használni, ha:

- domainneveket szeretnél IP-címekké feloldani;
- DNS rekordokat kell lekérdezned;
- hálózati diagnosztikai eszközt készítesz;
- e-mail szervereket (MX rekordokat) vizsgálsz;
- domain-ellenőrző alkalmazást fejlesztesz.

---

# Összefoglalás

A **`node:dns`** modul a Node.js beépített DNS-kezelő modulja. Lehetővé teszi a domainnevek és IP-címek közötti feloldást, valamint a különféle DNS rekordok (A, AAAA, MX, TXT, NS, CNAME, SOA stb.) lekérdezését.

Modern Node.js alkalmazásokban célszerű a **`node:dns/promises`** API-t használni, mert Promise-alapú működése jól illeszkedik az `async`/`await` programozási modellhez, és áttekinthetőbb hibakezelést tesz lehetővé.
