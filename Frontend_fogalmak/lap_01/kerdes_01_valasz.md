# Mi a kapcsolat az `Internet` és a `WWW` között?

Az **Internet** és a **WWW (World Wide Web)** nem ugyanazt jelenti, bár szorosan kapcsolódnak egymáshoz.

A legfontosabb megfogalmazás:

> **Az Internet a hálózat, a WWW pedig egy, ezen a hálózaton működő szolgáltatás.**

---

## 1. Mi az Internet?

Az **Internet** a világ különböző számítógép-hálózatait összekapcsoló, egymással kommunikáló **globális hálózat**.

Az Internet lehetővé teszi, hogy különböző eszközök kommunikáljanak egymással.

Például az Interneten keresztül működhet:

- a WWW,
- az e-mail,
- az online videó- és hangátvitel,
- az FTP,
- az SSH,
- az online játékok,
- az üzenetküldő szolgáltatások,
- a VoIP,
- a DNS.

Tehát a **WWW csak az Internet egyik felhasználási módja**.

---

# 2. Mi a WWW?

A **WWW (World Wide Web)** olyan, egymással összekapcsolt **weboldalak és webes erőforrások rendszere**, amelyet az Interneten keresztül érünk el.

A WWW működésének fontos elemei például:

- **HTTP/HTTPS** – az adatok átvitelére,
- **URL/URI** – az erőforrások azonosítására,
- **HTML** – weboldalak szerkezetének leírására,
- **webböngésző** – a weboldalak megjelenítésére,
- **webszerver** – a webes tartalmak kiszolgálására.

Például amikor a böngészőben megnyitsz egy weboldalt:

```text
https://example.com
```

akkor a WWW szolgáltatásait használod az Interneten keresztül.

---

# 3. Egyszerű hasonlattal

Képzeljük el az Internetet egy **úthálózatként**.

```text
Internet
   │
   ├── utak
   ├── útvonalak
   ├── csomópontok
   └── közlekedés
```

A WWW pedig egy olyan **szolgáltatás**, amely ezeket az utakat használja:

```text
Internet
   │
   └── WWW
        │
        ├── weboldalak
        ├── webalkalmazások
        ├── webáruházak
        └── webes API-k
```

Vagy még egyszerűbben:

```text
Internet = infrastruktúra

WWW = az infrastruktúrán működő webes szolgáltatás
```

---

# 4. Mi történik egy weboldal megnyitásakor?

Tegyük fel, hogy beírjuk:

```text
https://example.com
```

A folyamat leegyszerűsítve:

```text
Böngésző
   │
   │ HTTP/HTTPS kérés
   ▼
Internet
   │
   │ hálózati kommunikáció
   ▼
Webszerver
   │
   │ HTTP/HTTPS válasz
   ▼
Internet
   │
   ▼
Böngésző
   │
   ▼
Weboldal
```

Itt:

- az **Internet** biztosítja a hálózati kapcsolatot,
- a **WWW** biztosítja a webes erőforrások rendszerét,
- a **HTTP/HTTPS** biztosítja a webes kommunikáció protokollját,
- a **böngésző** megjeleníti a weboldalt.

---

# 5. Az Internet nem csak a WWW

Ez nagyon fontos.

Ha azt mondjuk:

> „Felmegyek az Internetre.”

az hétköznapi értelemben gyakran azt jelenti, hogy megnyitunk egy weboldalt.

Technikailag azonban az Interneten **nem csak a WWW működik**.

Például az e-mail:

```text
E-mail
   │
   └── Internet
```

A web:

```text
WWW
 │
 └── Internet
```

Az SSH:

```text
SSH
 │
 └── Internet
```

Az online játék:

```text
Online játék
     │
     └── Internet
```

Tehát:

```text
                 INTERNET
                     │
       ┌─────────────┼──────────────┐
       │             │              │
      WWW          E-mail          SSH
       │
   HTTP/HTTPS
       │
   Weboldalak
```

---

# 6. Mi a WWW és az Internet történeti kapcsolata?

A **World Wide Webet Tim Berners-Lee** dolgozta ki a CERN-ben az 1980-as évek végén, és 1990 körül kezdett működő rendszerré válni.

Fontos, hogy az **Internet már a WWW megjelenése előtt is létezett**.

Vagyis:

```text
Internet
   ↓
már létezett
   ↓
WWW megjelenése
   ↓
weboldalak gyors terjedése
   ↓
a web az Internet egyik legfontosabb szolgáltatásává vált
```

A WWW tehát **nem hozta létre az Internetet**, hanem egy új szolgáltatást hozott létre az Internet infrastruktúrájára építve.

---

# 7. Internet → WWW → weboldal

A kapcsolatot három szinten érdemes megjegyezni:

```text
INTERNET
   │
   │ globális hálózati infrastruktúra
   ▼
WWW
   │
   │ webes erőforrások rendszere
   ▼
WEBOLDAL / WEBALKALMAZÁS
```

Például amikor egy Django-, Express.js- vagy ASP.NET alkalmazást készítünk, az alkalmazásunk **webalkalmazásként a WWW rendszerében működhet**, és az Interneten keresztül érhető el.

---

# 8. Röviden

| Fogalom        | Jelentése                                             |
| -------------- | ----------------------------------------------------- |
| **Internet**   | Globális számítógép-hálózatok hálózata                |
| **WWW**        | Az Interneten működő webes szolgáltatás               |
| **HTTP/HTTPS** | A webes kommunikáció protokolljai                     |
| **URL**        | Egy webes erőforrás címzésére szolgál                 |
| **Böngésző**   | Webes tartalmak lekérésére és megjelenítésére szolgál |
| **Webszerver** | Webes tartalmakat és szolgáltatásokat biztosít        |

### A legfontosabb mondat:

> **Az Internet a hálózati infrastruktúra, a World Wide Web pedig egy erre az infrastruktúrára épülő szolgáltatás, amely weboldalak, webalkalmazások és egyéb webes erőforrások elérését teszi lehetővé.**
