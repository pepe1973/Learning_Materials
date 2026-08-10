# Mit értünk `DNS` protokoll alatt?

A **DNS** (_Domain Name System_) egy olyan hálózati rendszer és protokoll, amelynek segítségével a **domainneveket IP-címekhez tudjuk hozzárendelni**.

Egyszerűen:

> **A DNS teszi lehetővé, hogy egy szervert a könnyen megjegyezhető neve, például `example.com` alapján érjünk el, ahelyett hogy az IP-címét kellene megjegyeznünk.**

Például:

```text
www.example.com
       │
       │ DNS-lekérdezés
       ▼
93.184.216.34
       │
       ▼
    webszerver
```

---

# 1. Miért van szükség DNS-re?

A számítógépek a hálózati kommunikáció során **IP-címeket** használnak, például:

```text
93.184.216.34
```

Ezt az embereknek nehezebb megjegyezni, mint egy nevet:

```text
example.com
```

A DNS ezt a két világot kapcsolja össze:

```text
Domainnév                    IP-cím

example.com       ───────►   93.184.216.34
```

Ezért a DNS-t gyakran az internet **„telefonkönyvéhez”** hasonlítják.

---

# 2. Mi történik egy weboldal megnyitásakor?

Ha a böngészőbe beírod:

```text
https://example.com
```

a folyamat leegyszerűsítve:

```text
Böngésző
   │
   │ example.com
   ▼
DNS-feloldás
   │
   │ IP-cím
   ▼
93.184.216.34
   │
   ▼
Webszerver
```

A böngésző ezután már az IP-cím alapján tud kapcsolatot kezdeményezni a szerverrel.

---

# 3. A DNS nem csak domainnév → IP-cím

A DNS ennél többre képes.

Különböző típusú **DNS rekordok** segítségével különböző információkat tárolhatunk.

A legfontosabbak:

| Rekord  | Feladata                                                      |
| ------- | ------------------------------------------------------------- |
| `A`     | Domainnév → IPv4-cím                                          |
| `AAAA`  | Domainnév → IPv6-cím                                          |
| `CNAME` | Másik domainnévre mutató név                                  |
| `MX`    | Levelezési szerver meghatározása                              |
| `NS`    | A domain névszervereinek megadása                             |
| `TXT`   | Tetszőleges szöveges információ, gyakran hitelesítési célokra |
| `PTR`   | IP-cím → domainnév, reverse DNS                               |

---

# 4. Az `A` rekord

Az `A` rekord egy domainnevet egy **IPv4-címhez** kapcsol.

Például:

```text
example.com
     │
     ▼
A rekord
     │
     ▼
93.184.216.34
```

Ez az egyik legalapvetőbb DNS rekord.

---

# 5. Az `AAAA` rekord

Az `AAAA` rekord az IPv6-címekhez használható.

Például:

```text
example.com
     │
     ▼
AAAA rekord
     │
     ▼
2001:db8::1234
```

Tehát:

```text
A     → IPv4
AAAA  → IPv6
```

---

# 6. A `CNAME` rekord

A `CNAME` egy másik domainnévre mutat.

Például:

```text
www.example.com
       │
       ▼
   CNAME
       │
       ▼
example.com
```

Ez azt jelenti, hogy a `www.example.com` név egy másik névhez van kapcsolva.

---

# 7. Az `MX` rekord

Az `MX` (_Mail Exchange_) rekord azt határozza meg, hogy egy domainhez tartozó leveleket **mely levelezési szerverek kezelik**.

Például:

```text
example.com
     │
     ▼
   MX rekord
     │
     ▼
mail.example.com
```

Ha valaki levelet küld:

```text
felhasznalo@example.com
```

a levelezési rendszer DNS segítségével megtudhatja, melyik szerverhez kell továbbítani az üzenetet.

---

# 8. A DNS hierarchikus rendszer

A DNS nem egyetlen hatalmas adatbázis.

**Hierarchikusan felépített rendszer.**

Például:

```text
                         .
                    Root zóna
                         │
              ┌──────────┴──────────┐
             .com                 .hu
              │                    │
         example.com          pelda.hu
              │
        www.example.com
```

A legfelső szint a **root**, vagyis a gyökér.

Alatta találhatók például a felső szintű domainek:

```text
.com
.org
.net
.hu
.de
.uk
```

Ezeket **TLD-knek** (_Top-Level Domain_) nevezzük.

---

# 9. Mi az a DNS-szerver?

A DNS-lekérdezéseket DNS-szerverek kezelik.

Amikor a gépednek meg kell tudnia például:

```text
example.com
```

IP-címét, DNS-lekérdezést küldhet egy konfigurált DNS-szolgáltatásnak.

Egyszerűsítve:

```text
Saját gép
   │
   │ "Mi az example.com IP-címe?"
   ▼
DNS-szerver
   │
   │ "93.184.216.34"
   ▼
Saját gép
```

---

# 10. Rekurzív DNS-szerver

A felhasználó gépe általában egy **rekurzív DNS-feloldót** használ.

Ez lehet például:

- az internetszolgáltató DNS-szervere;
- vállalati DNS-szerver;
- helyi hálózati DNS-szolgáltatás;
- nyilvános DNS-szolgáltatás.

A rekurzív szerver feladata, hogy a kliens helyett elvégezze a szükséges lekérdezéseket.

---

# 11. A DNS-feloldás leegyszerűsített folyamata

Tegyük fel, hogy ezt akarjuk megtudni:

```text
www.example.com
```

A folyamat leegyszerűsítve:

```text
                 Kliens
                    │
                    │ www.example.com?
                    ▼
             Rekurzív DNS-szerver
                    │
                    ▼
               Root DNS
                    │
                    ▼
              .com DNS
                    │
                    ▼
        example.com névszerver
                    │
                    ▼
            IP-cím információ
                    │
                    ▼
             Kliens
```

A valós működésben a gyorsítótárazás miatt gyakran sokkal kevesebb lekérdezésre van szükség.

---

# 12. DNS cache

A DNS használatának egyik fontos része a **gyorsítótárazás** (_caching_).

Ha a számítógép már korábban lekérdezte:

```text
example.com
```

és megtudta:

```text
93.184.216.34
```

akkor ezt az információt egy ideig eltárolhatja.

Így a következő lekérdezésnél nem feltétlenül kell újra végigjárni a DNS-hierarchiát.

---

# 13. TTL

A DNS rekordokhoz tartozhat egy **TTL** (_Time To Live_) érték.

Ez határozza meg, hogy a DNS-információt mennyi ideig lehet gyorsítótárban tartani.

Például:

```text
TTL = 3600
```

esetén az információt általában **3600 másodpercig**, vagyis 1 óráig lehet cache-elni.

Ezért ha egy domain IP-címét megváltoztatják, a változás nem feltétlenül jelenik meg azonnal mindenhol.

---

# 14. Milyen protokollt használ a DNS?

A klasszikus DNS-lekérdezések jellemzően:

```text
UDP
53-as port
```

felett működnek.

Tehát:

```text
DNS
 ↓
UDP
 ↓
53-as port
```

Bizonyos esetekben azonban **TCP/53** is használatos, például nagyobb DNS-válaszok vagy zónatranszfer esetén.

---

# 15. Modern DNS-megoldások

A DNS használható titkosított kommunikációval is.

Például:

### DNS over HTTPS – DoH

```text
DNS
 ↓
HTTPS
 ↓
TCP
 ↓
IP
```

### DNS over TLS – DoT

```text
DNS
 ↓
TLS
 ↓
TCP
 ↓
IP
```

Ezek célja többek között a DNS-lekérdezések védelme a hálózaton.

---

# 16. Forward és reverse DNS

Két irányt érdemes megkülönböztetni.

### Forward DNS

```text
Domainnév
    ↓
IP-cím
```

Például:

```text
example.com
     ↓
93.184.216.34
```

### Reverse DNS

```text
IP-cím
   ↓
Domainnév
```

Például:

```text
93.184.216.34
       ↓
example.com
```

A reverse DNS-hez jellemzően **PTR rekordot** használunk.

---

# 17. DNS és a böngésző

Amikor egy weboldalt megnyitsz, a DNS csak **egy része** a teljes folyamatnak.

Leegyszerűsítve:

```text
1. Domainnév
       ↓
2. DNS
       ↓
3. IP-cím
       ↓
4. TCP / QUIC
       ↓
5. TLS, ha HTTPS
       ↓
6. HTTP
       ↓
7. Webszerver
```

Ezért a DNS **nem maga tölti le a weboldalt**.

A DNS csak segít megtalálni, hogy **melyik hálózati végponthoz** kell kapcsolódni.

---

# 18. DNS programozói szemmel

Node.js-ben például közvetlenül is végezhetünk DNS-lekérdezést a beépített `node:dns` modullal:

```javascript
import dns from 'node:dns';

dns.lookup('example.com', (err, address) => {
    if (err) {
        console.error(err);
        return;
    }

    console.log(address);
});
```

A `dns.lookup()` segítségével egy domainnévhez tartozó IP-címet kérdezhetünk le.

Aszinkron változat például:

```javascript
import { promises as dns } from 'node:dns';

const result = await dns.lookup('example.com');

console.log(result.address);
```

Ez különösen érdekes Node.js esetén, mert a DNS-feloldás gyakori része a hálózati programok működésének.

---

# 19. DNS és domainnév

Fontos különbséget tenni:

**Domainnév:**

```text
example.com
```

**DNS:**

```text
az a rendszer/protokollkörnyezet,
amely a domainnevekhez kapcsolódó információkat kezeli
```

Tehát:

> A domainnév egy **név**, a DNS pedig az a **rendszer**, amely ennek a névnek a hálózati feloldásában és más DNS-információk kezelésében vesz részt.

---

# Összefoglalás

A DNS (_Domain Name System_) egy **hierarchikus, elosztott névfeloldó rendszer**, amelynek egyik legfontosabb feladata a domainnevek és IP-címek közötti kapcsolat biztosítása.

A legfontosabb rekordok:

```text
A       → IPv4
AAAA    → IPv6
CNAME   → másik domainnév
MX      → levelezési szerver
NS      → névszerver
TXT     → szöveges információ
PTR     → reverse DNS
```

A legfontosabb folyamat:

```text
www.example.com
        │
        ▼
       DNS
        │
        ▼
   IP-cím
        │
        ▼
   webszerver
```

És a korábbi fogalmakhoz kapcsolva:

```text
Domainnév
    ↓
   DNS
    ↓
IP-cím
    ↓
Port
    ↓
TCP / UDP
    ↓
Alkalmazás
```

Így áll össze a **domainnév → DNS → IP-cím → port → szállítási protokoll → alkalmazás** kapcsolat.
