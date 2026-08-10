# Mit értünk `SSL/TLS` alatt?

Az **SSL/TLS** olyan kriptográfiai protokolltechnológia, amelynek feladata, hogy **biztonságossá tegye a hálózaton két végpont között zajló kommunikációt**.

A mai interneten elsősorban a **TLS** (_Transport Layer Security_) használatos. Az **SSL** (_Secure Sockets Layer_) a TLS elődje, és a régi SSL-verziók ma már elavultak és nem tekinthetők biztonságosnak.

Egyszerűen:

> **A TLS egy védelmi réteget biztosít a hálózati kommunikáció számára, amely titkosítja az adatokat, ellenőrzi a szerver hitelességét, és védi az adatok sértetlenségét.**

---

# 1. Miért van szükség TLS-re?

Tegyük fel, hogy egy böngésző és egy webszerver kommunikál:

```text
Böngésző
   │
   │  felhasználónév
   │  jelszó
   │  személyes adatok
   ▼
Internet
   │
   ▼
Webszerver
```

Ha a kommunikáció megfelelő védelem nélkül történne, egy támadó bizonyos körülmények között megpróbálhatná **megfigyelni vagy módosítani** a hálózaton továbbított adatokat.

A TLS célja, hogy ezt a kommunikációt védje:

```text
Böngésző
   │
   │ 🔐 titkosított kommunikáció
   ▼
Internet
   │
   ▼
Webszerver
```

---

# 2. Mit biztosít a TLS?

A TLS három fontos biztonsági tulajdonságot biztosít.

### 1. Titkosság

A kommunikáció tartalma titkosított.

Például:

```text
Jelszó:
titkosjelszo123
```

nem egyszerű olvasható szövegként halad végig a hálózaton.

---

### 2. Sértetlenség

A TLS segít felismerni, ha az adatokat a kommunikáció során illetéktelenül módosították.

Például:

```text
Küldő:
"Fizetés = 1000 Ft"

          ↓

Támadó megpróbálja módosítani

          ↓

"Fizetés = 9000 Ft"
```

A TLS kriptográfiai mechanizmusai miatt az ilyen módosítás észlelhető.

---

### 3. Hitelesítés

A TLS lehetővé teszi, hogy a kliens ellenőrizze a szerver identitását.

Ez kapcsolódik a **digitális tanúsítványokhoz**.

Például amikor megnyitod:

```text
https://example.com
```

a böngésző ellenőrzi a szerver által bemutatott tanúsítványt.

---

# 3. SSL és TLS kapcsolata

A fejlődés leegyszerűsítve:

```text
SSL
 │
 ├── SSL 2.0
 ├── SSL 3.0
 │
 ▼
TLS
 │
 ├── TLS 1.0
 ├── TLS 1.1
 ├── TLS 1.2
 └── TLS 1.3
```

Az SSL régi technológia.

A modern rendszerekben a **TLS** használatos.

Ezért amikor valaki azt mondja:

> „SSL-tanúsítvány”

a gyakorlatban általában **TLS-tanúsítványra / TLS-sel használt digitális tanúsítványra** gondol.

---

# 4. TLS és HTTPS

A HTTPS kapcsolat szorosan kapcsolódik a TLS-hez.

Leegyszerűsítve:

```text
HTTP
  +
TLS
  ↓
HTTPS
```

Vagy rétegesebben:

```text
┌─────────────────────┐
│        HTTP         │
├─────────────────────┤
│        TLS          │
├─────────────────────┤
│        TCP          │
├─────────────────────┤
│         IP          │
└─────────────────────┘
```

Ezért a HTTPS nem egy teljesen új webes adatátviteli protokoll a HTTP mellett, hanem a HTTP **TLS-sel védett használata**.

---

# 5. Hogyan működik leegyszerűsítve?

Amikor a böngésző HTTPS-kapcsolatot hoz létre egy szerverrel, először egy úgynevezett **TLS handshake** zajlik le.

Nagyon leegyszerűsítve:

```text
Böngésző                         Szerver
   │                               │
   │ ─── TLS kapcsolat kezdése ──> │
   │                               │
   │ <── Tanúsítvány ───────────── │
   │                               │
   │ ─── ellenőrzés ─────────────> │
   │                               │
   │ <── kulcsegyeztetés ───────── │
   │                               │
   │ ═══ Titkosított kapcsolat ═══ │
```

A valós TLS-kézfogás ennél jóval összetettebb, de a lényeg ez:

1. a felek egyeztetik a használható kriptográfiai paramétereket;
2. a szerver bemutatja a tanúsítványát;
3. a kliens ellenőrzi azt;
4. létrehozzák a titkosított kommunikációhoz szükséges kulcsokat;
5. ezután megkezdődhet a védett adatátvitel.

---

# 6. Mi az a digitális tanúsítvány?

A TLS egyik fontos eleme a **digitális tanúsítvány**.

A tanúsítvány többek között információt tartalmaz arról, hogy:

```text
Domain:
example.com

Nyilvános kulcs:
...

Kiállító:
Certificate Authority

Érvényesség:
...
```

A tanúsítványt egy úgynevezett **Certificate Authority (CA)**, vagyis tanúsítványkiadó hitelesítheti.

---

# 7. Mi az a Certificate Authority?

A **Certificate Authority (CA)** egy olyan megbízható szervezet, amely digitális tanúsítványokat állít ki és hitelesít.

Egyszerűsítve:

```text
Webszerver
    │
    │ tanúsítványt kér
    ▼
Certificate Authority
    │
    │ kiállítja
    ▼
Digitális tanúsítvány
    │
    ▼
Webszerver
```

A böngészők és operációs rendszerek **megbízható CA-k listáját** tartják nyilván.

---

# 8. Nyilvános és privát kulcs

A TLS működésében fontos szerepet kap a **nyilvános kulcsú kriptográfia**.

Egy kulcspár:

```text
Nyilvános kulcs
       │
       └── mások számára megismerhető

Privát kulcs
       │
       └── a tulajdonos titokban tartja
```

A szerver privát kulcsát **nem szabad nyilvánosságra hozni**.

A tanúsítvány tartalmazhatja a szerver nyilvános kulcsát, amelyhez a szerver titkos privát kulcsa tartozik.

---

# 9. Miért nem használunk végig nyilvános kulcsú titkosítást?

A TLS egyik fontos ötlete, hogy a nyilvános kulcsú kriptográfiát elsősorban a **biztonságos kapcsolat létrehozásához és a hitelesítéshez** használja, majd a tényleges adatátvitelhez általában **szimmetrikus titkosítást** alkalmaz.

Egyszerűsítve:

```text
TLS handshake
      ↓
kulcscsere / hitelesítés
      ↓
szimmetrikus munkamenetkulcs
      ↓
gyors titkosított adatátvitel
```

Ennek teljesítménybeli előnye van.

---

# 10. Mi az a szimmetrikus titkosítás?

Szimmetrikus titkosítás esetén ugyanahhoz a titkos kommunikációhoz kapcsolódóan egy közös titkos kulcsot használunk.

Egyszerűsítve:

```text
Közös titkos kulcs
       │
       ├──────────────┐
       ▼              ▼
    Titkosítás     Visszafejtés
```

A TLS-kapcsolat létrehozása után a kommunikáció hatékony szimmetrikus titkosítással történhet.

---

# 11. TLS 1.2 és TLS 1.3

A modern rendszerekben elsősorban a:

- **TLS 1.2**
- **TLS 1.3**

verziókkal találkozhatsz.

A TLS 1.3 modernebb és egyszerűsített kézfogási folyamatot biztosít, valamint eltávolított számos régi, nem biztonságos kriptográfiai lehetőséget.

Ha ma egy webalkalmazást konfigurálsz, általában érdemes a modern TLS-verziókat használni, különösen a TLS 1.3-at, miközben a TLS 1.2 továbbra is széles körben támogatott.

---

# 12. TLS nem csak HTTPS-hez használható

Ez egy fontos pont.

A TLS **nem kizárólag a weboldalakhoz** használható.

Például:

```text
HTTPS
   ↓
HTTP + TLS
```

de TLS-t használhatnak más protokollok is:

```text
SMTP + TLS
IMAP + TLS
POP3 + TLS
```

Vagyis a TLS általános célú biztonsági rétegként is használható.

---

# 13. TLS és portok

A HTTPS hagyományos portja:

```text
443
```

A kapcsolat leegyszerűsítve:

```text
example.com:443
       │
       ▼
      TLS
       │
       ▼
      HTTP
```

HTTP esetén:

```text
example.com:80
       │
       ▼
      HTTP
```

---

# 14. TLS és TCP

A klasszikus HTTPS esetén:

```text
HTTP
 ↓
TLS
 ↓
TCP
 ↓
IP
```

Tehát a TCP biztosítja a megbízható szállítást, a TLS pedig a kommunikáció **biztonsági rétegét**.

HTTP/3 esetén azonban más a felépítés:

```text
HTTP/3
   ↓
QUIC
   ↓
UDP
   ↓
IP
```

A QUIC maga is szorosan integrálja a TLS 1.3-at.

---

# 15. TLS nem azonos a VPN-nel

Fontos különbség.

A TLS például:

```text
Böngésző
   ═════ TLS ═════
Webszerver
```

közötti kommunikációt védi.

Egy VPN viszont általában egy **hálózati szintű alagutat** hoz létre, amelyen keresztül többféle hálózati forgalom továbbítható.

Tehát:

```text
TLS ≠ VPN
```

---

# 16. Mi történik, ha nincs HTTPS?

HTTP esetén például:

```text
Böngésző
   │
   │ HTTP
   ▼
Internet
   │
   ▼
Szerver
```

A kommunikáció nincs TLS-sel titkosítva.

HTTPS esetén:

```text
Böngésző
   │
   │ 🔐 TLS
   ▼
Internet
   │
   ▼
Szerver
```

Ezért érzékeny webes kommunikációnál a HTTPS használata alapvető.

---

# 17. Programozóként hol találkozhatsz TLS-sel?

Például egy Node.js HTTPS-szerver létrehozásakor:

```javascript
import https from 'node:https';
```

Egy TLS-kapcsolat létrehozásához a szervernek megfelelő tanúsítványra és privát kulcsra is szüksége van.

Express alkalmazásoknál is használható HTTPS:

```text
Böngésző
   ↓
HTTPS
   ↓
TLS
   ↓
Express
   ↓
Node.js
```

A fejlesztés során azonban gyakran egy külön reverse proxy vagy webszerver, például Nginx vagy egy felhőszolgáltatás kezeli a TLS-t, és az alkalmazás mögötte HTTP-n kommunikál.

---

# 18. SSL/TLS összefoglalása

A legfontosabb fogalmak:

```text
SSL
 ↓
régi, elavult technológia

TLS
 ↓
modern biztonsági protokoll

TLS tanúsítvány
 ↓
szerver hitelesítése

Nyilvános kulcs
 ↓
tanúsítványban is szerepelhet

Privát kulcs
 ↓
szerver titkosan kezeli

TLS handshake
 ↓
biztonságos kapcsolat létrehozása

Szimmetrikus titkosítás
 ↓
hatékony adatátvitel
```

A HTTPS felépítése:

```text
        HTTPS
          │
      ┌───┴───┐
      │       │
     HTTP    TLS
              │
             TCP
              │
              IP
```

**Röviden:**

> **A TLS egy kriptográfiai biztonsági protokoll, amely titkosítást, adatintegritást és hitelesítést biztosít a hálózati kommunikációban. Az SSL a TLS régi elődje, amelyet ma már nem használunk biztonságos kommunikációra.**

És a korábban tárgyalt fogalmak most így kapcsolódnak egymáshoz:

```text
Domainnév
    ↓
   DNS
    ↓
 IP-cím
    ↓
  443-as port
    ↓
 TCP / QUIC
    ↓
   TLS
    ↓
  HTTP
    ↓
Webalkalmazás
```

Ezért amikor egy böngészőben egy `https://...` kezdetű címet nyitsz meg, a **TLS gondoskodik arról, hogy a HTTP-kommunikáció megfelelően védett csatornán történjen**.
