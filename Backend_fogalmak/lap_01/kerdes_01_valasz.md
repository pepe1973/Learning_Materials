# Mit értünk `IP-cím` alatt?

Az **IP-cím** (_Internet Protocol Address_) egy olyan **hálózati cím**, amely egy hálózathoz kapcsolódó eszköz vagy hálózati interfész azonosítására szolgál az IP-protokollt használó hálózatban.

Egyszerűen megfogalmazva:

> **Az IP-cím alapján tudják a hálózati eszközök, hogy honnan érkezik egy adatcsomag, illetve hová kell továbbítani azt.**

Például egy IPv4-cím:

```text
192.168.1.25
```

---

## 1. Mire használható az IP-cím?

Az IP-cím egyik legfontosabb feladata az **adatok célba juttatása**.

Tegyük fel, hogy a számítógéped egy webszerverhez kapcsolódik:

```text
Saját számítógép
192.168.1.25
      │
      │ kérés
      ▼
   Router
      │
      ▼
 Internet
      │
      ▼
Webszerver
203.0.113.50
```

A hálózati kommunikáció során az IP-címek segítségével határozható meg többek között:

- a küldő hálózati végpontja;
- a cél hálózati végpontja;
- merre kell továbbítani az adatcsomagot.

---

# 2. IPv4

Az **IPv4** az IP-protokoll egyik legelterjedtebb változata.

Az IPv4-cím **32 bites**.

Általában négy, ponttal elválasztott decimális számmal írjuk:

```text
192.168.1.25
```

A négy rész neve **oktett**.

Például:

```text
192 . 168 . 1 . 25
 │     │    │    │
 └─────┴────┴────┴── 4 oktett
```

Egy oktett értéke:

```text
0–255
```

lehet.

Ezért például ez érvényes IPv4-cím:

```text
192.168.1.25
```

míg:

```text
192.168.1.300
```

nem érvényes IPv4-cím.

---

# 3. Hány IPv4-cím lehetséges?

Mivel az IPv4-cím 32 bites:

```text
2³²
```

különböző bitkombináció lehetséges.

Ez:

```text
4 294 967 296
```

lehetséges címet jelent.

Ez azonban **nem jelenti azt, hogy ennyi cím szabadon kiosztható eszközöknek**, mert bizonyos címtartományok speciális célokra vannak fenntartva.

---

# 4. IPv6

Az IPv4 címkészletének korlátozottsága miatt létrehozták az **IPv6** protokollt.

Az IPv6-cím:

> **128 bites.**

Például:

```text
2001:db8:1234:5678:abcd:ef01:2345:6789
```

Az IPv6 címeket hexadecimális formában írjuk.

Az IPv6 elméletileg:

```text
2¹²⁸
```

különböző címet tesz lehetővé.

Ez rendkívül nagy címtartomány.

---

# 5. IPv4 és IPv6 összehasonlítása

| Tulajdonság | IPv4             | IPv6                     |
| ----------- | ---------------- | ------------------------ |
| Cím mérete  | 32 bit           | 128 bit                  |
| Példa       | `192.168.1.25`   | `2001:db8::1`            |
| Ábrázolás   | decimális        | hexadecimális            |
| Címek száma | kb. 4,3 milliárd | kb. 3,4 × 10³⁸           |
| Címzés      | korlátozottabb   | nagyon nagy címtartomány |

---

# 6. Privát és nyilvános IP-cím

Az IP-címeket több szempont szerint is megkülönböztethetjük.

Az IPv4 esetében fontos például a **privát** és a **nyilvános** cím.

### Privát IP-cím

A helyi hálózatokon használjuk őket.

Tipikus példák:

```text
192.168.1.10
192.168.1.25
10.0.0.15
172.16.5.20
```

A privát címek közvetlenül nem használhatók az interneten globálisan egyedi címként.

Például egy otthoni hálózatban:

```text
Laptop       192.168.1.10
Telefon      192.168.1.11
Nyomtató     192.168.1.12
             │
             ▼
          Router
             │
             ▼
          Internet
```

---

# 7. Nyilvános IP-cím

A **nyilvános IP-cím** az interneten használható, globálisan routolható cím.

Egy otthoni hálózatban például több eszköz is használhat privát IP-címet:

```text
Laptop       192.168.1.10
Telefon      192.168.1.11
PC           192.168.1.12
```

A router pedig az internet felé egy nyilvános IP-címmel kommunikálhat.

A router ilyenkor többek között **NAT** (_Network Address Translation_) segítségével fordítja a belső címeket a külső címre.

---

# 8. Statikus és dinamikus IP-cím

Egy IP-cím lehet **statikus** vagy **dinamikus**.

### Statikus IP-cím

Az eszköz tartósan ugyanazt a címet használja.

Például egy szervernél gyakran előnyös:

```text
192.168.1.100
```

### Dinamikus IP-cím

Az eszköz a hálózattól automatikusan kap címet, jellemzően **DHCP** segítségével.

Például:

```text
Első csatlakozás → 192.168.1.25
Később           → 192.168.1.31
```

A cím tehát megváltozhat.

---

# 9. IP-cím és port nem ugyanaz

Ezt különösen fontos megérteni.

Az **IP-cím az eszközt/hálózati végpontot**, a **port pedig az adott hálózati szolgáltatást** azonosítja.

Például:

```text
192.168.1.25:8080
```

részei:

```text
192.168.1.25
      ↓
    IP-cím

8080
  ↓
port
```

Egy számítógépen egyszerre több hálózati szolgáltatás működhet:

```text
192.168.1.25:80
192.168.1.25:443
192.168.1.25:8080
```

Az IP-cím ugyanaz, de a portok különböznek.

---

# 10. IP-cím és MAC-cím

Az **IP-cím** és a **MAC-cím** szintén két különböző fogalom.

A MAC-cím a hálózati interfészhez kapcsolódó, linkrétegbeli címzés része, míg az IP-cím az IP-rétegben használatos.

Egyszerűsítve:

```text
MAC-cím
   ↓
helyi hálózati kapcsolat

IP-cím
   ↓
IP-alapú hálózati kommunikáció
```

Például:

```text
IP:
192.168.1.25

MAC:
00:1A:2B:3C:4D:5E
```

---

# 11. Az IP-cím nem feltétlenül egy személyt azonosít

Fontos félreértés elkerülése:

> **Az IP-cím önmagában általában nem azonosít egy konkrét személyt.**

Egy nyilvános IP-címet például egy router használhat, amely mögött több eszköz található:

```text
                 Internet
                     │
              203.0.113.20
                     │
                  Router
             ┌───────┼───────┐
             │       │       │
            PC    Telefon   Laptop
             │       │       │
        192.168.1.10 ...   ...
```

Tehát egyetlen nyilvános IP-cím mögött akár több eszköz is lehet.

---

# 12. Az IP-cím szerepe egy weboldal megnyitásakor

Amikor például egy weboldalt szeretnél megnyitni, a folyamat leegyszerűsítve:

```text
www.pelda.hu
      │
      ▼
    DNS
      │
      ▼
IP-cím
      │
      ▼
Webszerver
      │
      ▼
HTTP/HTTPS kommunikáció
```

A felhasználó általában nem IP-címet ír be, hanem egy **domainnevet**:

```text
www.pelda.hu
```

A **DNS** (_Domain Name System_) segítségével a domainnévhez tartozó IP-cím felderíthető.

---

# 13. Speciális IPv4-címek

Néhány IPv4-címnek különleges szerepe van.

### `127.0.0.1`

Ez a **localhost**, vagyis a saját számítógépre mutató IPv4-cím egyik legismertebb formája.

Például:

```text
http://127.0.0.1:8000
```

Azt jelenti, hogy a saját gépen futó, `8000`-es porton figyelő szolgáltatást szeretnénk elérni.

### `0.0.0.0`

Bizonyos szerveralkalmazásoknál azt jelenti, hogy a szolgáltatás **minden rendelkezésre álló IPv4 hálózati interfészen** figyeljen.

Például:

```text
0.0.0.0:3000
```

Ez nem ugyanaz, mint egy konkrét célállomás címe.

---

# 14. IP-cím egy programozó számára

Backend-fejlesztés során gyakran találkozunk IP-címekkel.

Node.js esetén például:

```javascript
server.listen(3000, '127.0.0.1');
```

Itt:

```text
3000
 ↓
port

127.0.0.1
 ↓
IP-cím
```

Django fejlesztői szervernél is találkozhatunk például:

```text
127.0.0.1:8000
```

Az IP-cím és a port együtt határozza meg, hogy **melyik hálózati végpontot** szeretnénk elérni.

---

# Összefoglalás

Az IP-cím egy **hálózati cím**, amely az IP-protokollt használó hálózatokban a kommunikációban részt vevő hálózati végpontok címzésére szolgál.

A legfontosabb fogalmak:

```text
IP-cím
│
├── IPv4
│   └── 32 bit
│
├── IPv6
│   └── 128 bit
│
├── privát IP
│
├── nyilvános IP
│
├── statikus IP
│
└── dinamikus IP
```

És egy fontos különbség:

```text
IP-cím : port
   ↓       ↓
hálózati  szolgáltatás
végpont
```

Például:

```text
192.168.1.25:8080
```

jelentése leegyszerűsítve: **a `192.168.1.25` IP-című hálózati végponton a `8080`-as porton elérhető szolgáltatás**.
