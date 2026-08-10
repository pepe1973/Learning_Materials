# Mit értünk `port` alatt?

A **port** a hálózati kommunikációban egy **16 bites logikai azonosító**, amely segít meghatározni, hogy egy adott számítógépen **melyik hálózati szolgáltatás vagy alkalmazás** kapja meg az érkező adatokat.

Egyszerűen:

> **Az IP-cím megmutatja, melyik hálózati végponthoz kell eljutni, a port pedig azt, hogy azon a végponton melyik szolgáltatáshoz kell eljuttatni az adatot.**

Például:

```text
192.168.1.25:8080
       │       │
       │       └── port
       └────────── IP-cím
```

---

## 1. Miért van szükség portokra?

Egy számítógépen egyszerre nagyon sok hálózati program futhat.

Például:

```text
                    Számítógép
                192.168.1.25
                      │
       ┌──────────────┼──────────────┐
       │              │              │
     :80            :443           :3000
       │              │              │
     HTTP           HTTPS       Node.js alkalmazás
```

Az IP-cím alapján az adat eljut a számítógéphez, a **port alapján pedig az operációs rendszer eldönti, melyik programhoz tartozik az adat**.

---

# 2. A port egy 16 bites szám

A TCP- és UDP-portok száma:

```text
0 – 65535
```

lehet.

Ennek oka, hogy a portszám **16 bites**:

```text
2¹⁶ = 65536
```

lehetséges érték.

A gyakorlatban a portszámokat három nagy tartományba szokták sorolni:

| Tartomány     | Elnevezés             | Jellemző                                |
| ------------- | --------------------- | --------------------------------------- |
| `0–1023`      | Well-known ports      | Ismert, szabványos szolgáltatások       |
| `1024–49151`  | Registered ports      | Regisztrált alkalmazások/szolgáltatások |
| `49152–65535` | Dynamic/Private ports | Dinamikusan kiosztható portok           |

---

# 3. Gyakran használt portok

Néhány fontosabb port:

|   Port | Szolgáltatás    |
| -----: | --------------- |
|   `20` | FTP adatátvitel |
|   `21` | FTP vezérlés    |
|   `22` | SSH             |
|   `25` | SMTP            |
|   `53` | DNS             |
|   `80` | HTTP            |
|  `110` | POP3            |
|  `143` | IMAP            |
|  `443` | HTTPS           |
| `3306` | MySQL           |
| `5432` | PostgreSQL      |
| `6379` | Redis           |

Ezek **konvencionális alapértelmezett portok**, nem azt jelentik, hogy az adott szolgáltatás kizárólag azon a porton működhet.

---

# 4. HTTP és HTTPS

Webalkalmazásoknál különösen gyakran találkozunk a `80` és `443` porttal.

### HTTP

```text
http://pelda.hu
```

alapértelmezett portja:

```text
80
```

### HTTPS

```text
https://pelda.hu
```

alapértelmezett portja:

```text
443
```

Ezért ha ezt írjuk:

```text
https://pelda.hu
```

akkor általában nem kell külön megadni:

```text
https://pelda.hu:443
```

A `443` portot a HTTPS alapértelmezett portjaként értelmezzük.

---

# 5. Fejlesztés közben gyakran használunk más portokat

Amikor például egy webalkalmazást fejlesztünk, gyakran nem a `80` vagy `443` portot használjuk.

Node.js esetén például:

```javascript
const PORT = 3000;

app.listen(PORT, () => {
    console.log(`Szerver fut a ${PORT}-as porton.`);
});
```

A szerver ekkor például itt érhető el:

```text
http://localhost:3000
```

A részek:

```text
http://
   │
   └── protokoll

localhost
   │
   └── számítógép

:3000
   │
   └── port
```

---

# 6. Django esetén

Django fejlesztéskor gyakran találkozhatsz ezzel:

```text
http://127.0.0.1:8000
```

Itt:

```text
127.0.0.1
    ↓
saját számítógép

8000
    ↓
port
```

A Django fejlesztői szervere alapértelmezés szerint általában a `8000`-as portot használja.

Más portot is megadhatsz:

```bash
python manage.py runserver 8800
```

Ekkor például:

```text
http://127.0.0.1:8800
```

címen érhető el.

---

# 7. IP-cím + port

Nagyon fontos, hogy az IP-cím és a port **nem ugyanaz**.

Például:

```text
192.168.1.20:3000
```

jelentése:

```text
192.168.1.20
      ↓
IP-cím

3000
 ↓
port
```

Együtt azt határozzák meg, hogy **melyik hálózati végpont melyik szolgáltatásához** szeretnénk kapcsolódni.

---

# 8. Egy számítógépen több port is működhet

Egy számítógépen egyszerre több szerveralkalmazás is futhat:

```text
PC
│
├── 3000 → Node.js alkalmazás
├── 8000 → Django alkalmazás
├── 8080 → másik webalkalmazás
└── 5432 → PostgreSQL
```

Ez azért lehetséges, mert az alkalmazások **különböző portokon figyelnek**.

Viszont ugyanazon az IP-címen és ugyanazon protokollon belül két külön alkalmazás általában nem figyelhet egyszerre ugyanazon a porton.

Például ha egy alkalmazás már használja:

```text
127.0.0.1:3000
```

akkor egy másik alkalmazás ugyanazon a címen nem tudja ugyanazt a `3000`-as portot is lefoglalni.

---

# 9. Mi történik, amikor csatlakozunk egy porthoz?

Tegyük fel, hogy egy Node.js szerver fut:

```text
127.0.0.1:3000
```

A böngészőben ezt írjuk:

```text
http://127.0.0.1:3000
```

A folyamat leegyszerűsítve:

```text
Böngésző
   │
   │ IP: 127.0.0.1
   │ Port: 3000
   ▼
Operációs rendszer
   │
   ▼
3000-es porton figyelő alkalmazás
   │
   ▼
Node.js szerver
```

Az operációs rendszer a port alapján tudja, hogy az adatot melyik hálózati kapcsolatnak/folyamatnak kell továbbítania.

---

# 10. TCP-port és UDP-port

A portokhoz kapcsolódóan két fontos szállítási protokollal találkozunk:

- **TCP**
- **UDP**

Mindkettő használ portszámokat, de eltérő módon működnek.

Például:

```text
TCP 80
UDP 53
```

Ezért a port önmagában nem feltétlenül elegendő a teljes kommunikáció meghatározásához.

A gyakorlatban egy végpontot például így is elképzelhetünk:

```text
TCP + 192.168.1.20 + 3000
```

---

# 11. A port nem fizikai csatlakozó

Ez különösen fontos.

A hálózati **port** ebben az értelemben **nem egy fizikai csatlakozó**.

Ne keverd össze például:

```text
Ethernet port
USB port
HDMI port
```

fogalmával.

A hálózati port:

> **egy logikai, 0–65535 közötti azonosító.**

---

# 12. Port és szerveralkalmazás

Egy szerveralkalmazás jellemzően egy adott IP-címen és porton **figyel** (_listen_).

Node.js-ben például:

```javascript
server.listen(3000);
```

Ez azt jelenti, hogy a szerver a `3000`-as porton várja a kapcsolatokat.

Django esetén:

```bash
python manage.py runserver 8000
```

hasonló eredményt ad fejlesztői környezetben.

---

# 13. Port és tűzfal

A portok a **tűzfalak** szempontjából is nagyon fontosak.

Egy tűzfal például szabályozhatja, hogy:

```text
80    → engedélyezett
443   → engedélyezett
22    → tiltott
3000  → csak belső hálózatról engedélyezett
```

Így egy adott port elérhetősége nemcsak attól függ, hogy fut-e ott alkalmazás, hanem a hálózati és tűzfalbeállításoktól is.

---

# 14. Fontos összefüggés

A hálózati kommunikációban érdemes ezt a hármast együtt látni:

```text
IP-cím
   +
port
   +
protokoll
```

Például:

```text
TCP
192.168.1.25
3000
```

ahol:

- `TCP` → kommunikációs protokoll;
- `192.168.1.25` → IP-cím;
- `3000` → port.

---

# Összefoglalás

A **port** egy **16 bites logikai azonosító**, amely a hálózati kommunikáció során segít meghatározni, hogy egy számítógépen **melyik szolgáltatáshoz vagy hálózati alkalmazáshoz** tartozik az adat.

A legfontosabb különbség:

```text
IP-cím
   ↓
MELYIK hálózati végpont?

Port
   ↓
MELYIK szolgáltatás/kapcsolat?

Protokoll
   ↓
HOGYAN történik a kommunikáció?
```

Például:

```text
http://192.168.1.25:3000
```

esetén:

```text
192.168.1.25 → IP-cím
3000         → port
HTTP         → alkalmazási protokoll
```

**Programozóként** a porttal leggyakrabban akkor találkozol, amikor egy szervert indítasz, például:

```text
Node.js  → localhost:3000
Django   → 127.0.0.1:8000
HTTPS    → :443
HTTP     → :80
```
