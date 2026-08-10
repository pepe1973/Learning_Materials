# Mit értünk `TCP` és `UDP protokoll` alatt?

A **TCP** és az **UDP** az Internet Protocol Suite két fontos **szállítási rétegbeli (transport layer) protokollja**.

Feladatuk, hogy az alkalmazások és az IP-hálózat között biztosítsák az adatok továbbítását.

Egyszerűsítve:

```text
Alkalmazás
    ↓
TCP vagy UDP
    ↓
IP
    ↓
Hálózat
```

A legfontosabb különbség:

> **A TCP megbízható, kapcsolat-orientált adatátvitelt biztosít, míg az UDP kapcsolat nélküli, kisebb többletterhelésű adatküldést tesz lehetővé.**

---

# 1. TCP – Transmission Control Protocol

A **TCP** (_Transmission Control Protocol_) egy **kapcsolatorientált és megbízható** szállítási protokoll.

Ha két alkalmazás TCP segítségével kommunikál, a TCP gondoskodik többek között arról, hogy az elküldött adatok:

- megfelelő sorrendben érkezzenek;
- elveszés esetén újraküldhetők legyenek;
- ne maradjanak észrevétlenül elveszett adatok;
- a fogadó fél ne kapjon ugyanabból az adatból többször;
- a kommunikáció során kezelhető legyen a küldés sebessége.

---

# 2. TCP-kapcsolat létrehozása

A TCP kapcsolat létrehozásakor úgynevezett **three-way handshake** történik.

Egyszerűsítve:

```text
Kliens                         Szerver
  │                               │
  │ -------- SYN -------------->  │
  │                               │
  │ <------ SYN + ACK ----------  │
  │                               │
  │ -------- ACK -------------->  │
  │                               │
  │       kapcsolat létrejött     │
```

Ezután kezdődhet az alkalmazási adatok továbbítása.

---

# 3. TCP megbízhatósága

Tegyük fel, hogy a küldő ezt küldi:

```text
A B C D E
```

A TCP gondoskodik arról, hogy a fogadó alkalmazás megfelelő sorrendben kapja meg az adatokat.

Ha például egy adatcsomag elveszik:

```text
A B C X E
      ↑
    elveszett
```

a TCP felismerheti a problémát, és az elveszett adat újraküldését kezdeményezheti.

A TCP tehát **nem egyszerűen csak adatokat küld**, hanem figyeli a kommunikációt.

---

# 4. TCP sorrendiség

A TCP egy **folyamatos bájtfolyamot** biztosít az alkalmazás számára.

Például az alkalmazás ezt küldi:

```text
Hello World!
```

A hálózaton az adat több részletben továbbítódhat, de a fogadó alkalmazás számára a TCP gondoskodik a megfelelő sorrendről.

Ez különösen hasznos olyan alkalmazásoknál, ahol az adatok sorrendje fontos.

---

# 5. Hol használjuk a TCP-t?

A TCP-t sok olyan protokoll használja, ahol fontos a megbízható adatátvitel.

Például:

- **HTTP**
- **HTTPS**
- **SSH**
- **FTP**
- sok levelezési protokoll

A weboldalak betöltésénél például a hagyományos HTTP/1.1 és HTTP/2 kommunikáció TCP felett működik.

Egyszerűsítve:

```text
Webböngésző
     ↓
HTTP / HTTPS
     ↓
TCP
     ↓
IP
     ↓
Hálózat
```

---

# 6. UDP – User Datagram Protocol

Az **UDP** (_User Datagram Protocol_) szintén szállítási rétegbeli protokoll.

A TCP-vel szemben az UDP:

- **kapcsolat nélküli**;
- nem garantálja az adatok megérkezését;
- nem garantálja a sorrendet;
- nem végzi el automatikusan az elveszett adatok újraküldését;
- kisebb protokolltöbblettel működik.

Az UDP egyik fontos tulajdonsága:

> **Elküldi az adatot, de nem épít ki olyan megbízhatósági mechanizmust, mint a TCP.**

---

# 7. UDP működése

TCP esetén először kapcsolatot építünk ki.

UDP esetén ilyen kapcsolatfelépítésre nincs szükség.

Egyszerűsítve:

```text
Küldő                         Fogadó
  │                              │
  │ -------- adat ------------> │
  │ -------- adat ------------> │
  │ -------- adat ------------> │
  │                              │
```

Ha egy adat nem érkezik meg:

```text
Küldő                         Fogadó
  │                              │
  │ -------- adat ------------> │
  │ -------- adat -----X        │
  │ -------- adat ------------> │
```

az UDP önmagában nem gondoskodik az elveszett adat újraküldéséről.

---

# 8. Miért lehet mégis hasznos az UDP?

Elsőre úgy tűnhet, hogy az UDP rosszabb, mint a TCP.

Valójában **más célra használjuk**.

Vannak olyan alkalmazások, ahol fontosabb a **gyorsaság és az alacsony késleltetés**, mint az, hogy minden egyes adat garantáltan megérkezzen.

Például:

- online játékok;
- valós idejű hangátvitel;
- videóátvitel;
- bizonyos DNS-kommunikációk;
- egyes streaming- és valós idejű alkalmazások.

Egy videóhívásnál például néha jobb elveszíteni egy apró adatdarabot, mint több másodperces késést okozni az újraküldéssel.

---

# 9. TCP és UDP összehasonlítása

| Tulajdonság       | TCP                   | UDP                                    |
| ----------------- | --------------------- | -------------------------------------- |
| Kapcsolat         | Kapcsolatorientált    | Kapcsolat nélküli                      |
| Megbízhatóság     | Igen                  | Nem garantált                          |
| Sorrendiség       | Garantált             | Nem garantált                          |
| Újraküldés        | Van                   | Nincs automatikus                      |
| Hibakezelés       | Kiterjedt             | Egyszerűbb                             |
| Többletterhelés   | Nagyobb               | Kisebb                                 |
| Késleltetés       | Általában nagyobb     | Általában kisebb                       |
| Adatmodell        | Bájtfolyam            | Datagram                               |
| Tipikus használat | Web, SSH, fájlátvitel | DNS, játékok, valós idejű kommunikáció |

---

# 10. TCP és UDP és a portok

A TCP és az UDP is használ **portokat**.

Például:

```text
TCP 80
UDP 53
```

Fontos, hogy a TCP és az UDP **külön protokollteret használ**.

Ezért például technikailag lehet ugyanazon a gépen:

```text
TCP :5000
UDP :5000
```

A két kommunikáció nem ugyanaz.

Egyszerűsítve:

```text
IP-cím
   │
   ├── TCP :5000
   │
   └── UDP :5000
```

---

# 11. TCP/IP és UDP/IP

Az IP feladata elsősorban az, hogy a hálózaton **a megfelelő géphez/hálózati végponthoz** továbbítsa az adatot.

A TCP vagy UDP pedig az IP felett működik.

```text
┌─────────────────────┐
│     Alkalmazás      │
├─────────────────────┤
│      TCP / UDP      │
├─────────────────────┤
│         IP          │
├─────────────────────┤
│   Hálózati réteg    │
└─────────────────────┘
```

Ezért mondhatjuk:

> **Az IP elsősorban a hálózati címzéssel és továbbítással, a TCP/UDP pedig a szállítási réteg kommunikációjával foglalkozik.**

---

# 12. TCP példa webalkalmazással

Tegyük fel, hogy egy Node.js szerver a `3000`-as porton figyel:

```javascript
server.listen(3000);
```

A böngésző:

```text
http://localhost:3000
```

címen csatlakozik.

A leegyszerűsített folyamat:

```text
Böngésző
   ↓
HTTP
   ↓
TCP
   ↓
TCP port: 3000
   ↓
IP
   ↓
Node.js szerver
```

A TCP biztosítja a kapcsolat megbízható szállítási részét.

---

# 13. UDP példa

Tegyük fel, hogy egy játékban egy játékos pozíciója:

```text
X = 120
Y = 350
```

A kliens ezt elküldi a szervernek.

Ha egyetlen pozíciófrissítés elveszik, nem feltétlenül probléma:

```text
1. pozíció → megérkezett
2. pozíció → elveszett
3. pozíció → megérkezett
4. pozíció → megérkezett
```

A következő frissítés már úgyis tartalmazza a játékos új pozícióját.

Ilyen esetben az újraküldés helyett előnyösebb lehet a kisebb késleltetés.

---

# 14. Fontos: UDP nem feltétlenül „gyorsabb”

Gyakran hallani azt, hogy:

> „Az UDP gyors, a TCP lassú.”

Ez így túlzott leegyszerűsítés.

Pontosabb:

> **Az UDP kevesebb beépített megbízhatósági és kapcsolatkezelési mechanizmust tartalmaz, ezért kisebb lehet a protokoll többletterhelése és késleltetése.**

Egy UDP-alapú alkalmazásnak viszont, ha szüksége van megbízhatóságra, azt sok esetben **magának kell megvalósítania**.

---

# 15. Egy érdekes modern példa: QUIC

A modern webes technológiákban érdemes megemlíteni a **QUIC** protokollt.

A QUIC:

- UDP felett működik;
- saját megbízhatósági mechanizmusokat használ;
- támogatja a titkosítást;
- a HTTP/3 alapjául szolgál.

Egyszerűsítve:

```text
HTTP/3
   ↓
QUIC
   ↓
UDP
   ↓
IP
```

Ez jól mutatja, hogy az UDP önmagában nem feltétlenül jelenti azt, hogy az alkalmazás megbízhatatlan.

---

# 16. Mikor melyiket használjuk?

Nagyon leegyszerűsítve:

### TCP-t válasszunk, ha:

- minden adatnak meg kell érkeznie;
- fontos az adatok sorrendje;
- fájlt továbbítunk;
- webalkalmazást használunk;
- adatbázis-kapcsolatot építünk;
- SSH-kapcsolatot használunk.

### UDP-t válasszunk, ha:

- fontos a kis késleltetés;
- valós idejű kommunikáció történik;
- egy-egy elveszett adat elfogadható;
- az alkalmazás saját maga kezeli a szükséges megbízhatóságot.

---

# Összefoglalás

A TCP és az UDP az **IP fölött működő szállítási rétegbeli protokollok**.

```text
                 Alkalmazás
                     │
              ┌──────┴──────┐
              │             │
             TCP           UDP
              │             │
              └──────┬──────┘
                     │
                     IP
                     │
                  Hálózat
```

A legfontosabb különbség:

**TCP:**

```text
kapcsolat
   ↓
megbízhatóság
   ↓
sorrendiség
   ↓
újraküldés
```

**UDP:**

```text
kapcsolat nélküli
   ↓
kisebb többletterhelés
   ↓
nincs garantált kézbesítés
   ↓
nincs automatikus újraküldés
```

Tehát nem arról van szó, hogy **„TCP jó, UDP rossz”**, hanem arról, hogy **más kommunikációs igényekhez készültek**.
