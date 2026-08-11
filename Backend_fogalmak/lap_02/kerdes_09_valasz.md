# Mit értünk `domain` alatt?

A **domain (domainnév)** egy ember számára könnyen megjegyezhető **név**, amely egy Interneten elérhető erőforrás vagy szolgáltatás azonosítására szolgál.

Például:

```text
google.com
youtube.com
wikipedia.org
```

A domainnevek legfontosabb szerepe, hogy ne kelljen a felhasználóknak **IP-címeket** megjegyezniük.

---

## 1. Miért van szükség domainre?

A számítógépek a hálózaton alapvetően IP-címek segítségével kommunikálnak.

Például egy szerver címe lehet:

```text
142.250.185.14
```

Ezt azonban nehéz lenne megjegyezni.

Ehelyett használhatunk egy domainnevet:

```text
google.com
```

A **DNS** feladata, hogy a domainnévhez tartozó IP-címet feloldja.

```text
google.com
     │
     │ DNS
     ▼
142.250.185.14
```

A böngésző ezután már az IP-cím alapján tud kapcsolatot létrehozni a szerverrel.

---

# 2. Domain és URL nem ugyanaz

Ezt érdemes megkülönböztetni.

Egy teljes URL például:

```text
https://www.example.com/products/book?id=15
```

Ebben:

```text
https://
```

→ protokoll/séma

```text
www.example.com
```

→ hostnév

```text
/products/book
```

→ útvonal

```text
?id=15
```

→ query string

A domainnév ebben például:

```text
example.com
```

Tehát:

```text
https://www.example.com/products/book?id=15
        └───────────────┘
             host
```

és ezen belül:

```text
example.com
```

a domain.

---

# 3. A domain felépítése

Nézzük meg ezt a domaint:

```text
www.example.com
```

Részei:

```text
www     .     example     .     com
│              │                │
│              │                └── felső szintű domain
│              └────────────────── domainnév
└───────────────────────────────── aldomain
```

A teljes:

```text
www.example.com
```

egy **hostnév**, amelyben a `www` egy aldomain.

A domain:

```text
example.com
```

---

# 4. Mi az a TLD?

A domain végén található rész a **TLD (Top-Level Domain)**, vagyis felső szintű domain.

Például:

```text
example.com
        └── com
```

vagy:

```text
example.hu
        └── hu
```

Gyakori TLD-k:

```text
.com
.org
.net
.edu
.gov
.hu
.de
.uk
```

Vannak általános és országkód szerinti TLD-k is.

---

# 5. Országkódos domainek

Ezeket **ccTLD-nek (Country Code Top-Level Domain)** nevezzük.

Például:

```text
.hu → Magyarország
.de → Németország
.at → Ausztria
.fr → Franciaország
.it → Olaszország
.uk → Egyesült Királyság
```

Tehát:

```text
example.hu
       └── hu
```

---

# 6. Mi az aldomain?

A domainhez további részeket is hozzáadhatunk.

Például:

```text
blog.example.com
```

Itt:

```text
blog
   ↓
subdomain / aldomain

example.com
   ↓
domain
```

Másik példa:

```text
api.example.com
```

Ezt gyakran használják API-khoz.

```text
api.example.com
│
└── API szerver
```

Egy webalkalmazásnál például:

```text
www.example.com
api.example.com
admin.example.com
```

különböző szolgáltatásokhoz vagy felületekhez tartozhatnak.

---

# 7. Domain és DNS kapcsolata

A **DNS (Domain Name System)** feladata többek között a domainnevek és IP-címek közötti feloldás.

Például:

```text
www.example.com
        │
        │ DNS lekérdezés
        ▼
   IP-cím
        │
        ▼
   192.0.2.10
```

A böngésző ezután kapcsolatot létesíthet a szerverrel.

Ezért mondhatjuk:

> **A domainnév az ember számára könnyen használható név, a DNS pedig segít ezt a nevet a hálózati címhez feloldani.**

---

# 8. A domain nem maga a szerver

Fontos különbség:

```text
domain ≠ szerver
```

Egy domain egy vagy több szerverhez is kapcsolódhat.

Például:

```text
example.com
     │
     ├── szerver 1
     ├── szerver 2
     └── szerver 3
```

Nagy webhelyek esetén gyakori, hogy a domain mögött több szerver, terheléselosztó vagy CDN működik.

---

# 9. A domain nem feltétlenül jelent weboldalt

A domainhez nem csak weboldal kapcsolódhat.

Például különböző szolgáltatásokhoz használhatók rekordok:

```text
example.com
    │
    ├── WWW
    ├── e-mail
    ├── API
    └── egyéb szolgáltatások
```

A DNS segítségével például az e-mail-szolgáltatás helyét az **MX rekordok** határozzák meg.

---

# 10. Domain, IP-cím és URL kapcsolata

Érdemes ezt a három fogalmat együtt látni:

```text
                 URL
                  │
                  ▼
     https://www.example.com/books/15
                 │
                 ▼
              domain
                 │
                 ▼
           example.com
                 │
                 │ DNS
                 ▼
              IP-cím
                 │
                 ▼
          szerver / szolgáltatás
```

Egy weboldal megnyitásakor leegyszerűsítve:

```text
Böngésző
   │
   │ example.com
   ▼
DNS
   │
   │ IP-cím
   ▼
Szerver
   │
   │ HTTP/HTTPS
   ▼
Weboldal
```

---

# 11. Domain regisztráció

Egy domainnevet általában **regisztrálni** kell, ha használni szeretnénk.

Például szeretnénk:

```text
konyvesbolt.hu
```

domaint.

A regisztráció során a domain használati jogát meghatározott időre megszerezzük.

Fontos:

> A domain regisztrációja nem jelenti automatikusan azt, hogy van webszerverünk is.

A következő dolgok különválaszthatók:

```text
Domain
   +
DNS
   +
Webtárhely / szerver
   +
Webalkalmazás
```

Ezekből állhat össze egy működő weboldal.

---

# 12. Példa egy webalkalmazásra

Tegyük fel, hogy készítünk egy könyvesbolt webalkalmazást.

Lehet:

```text
konyvesbolt.hu
```

A frontend:

```text
www.konyvesbolt.hu
```

Az API:

```text
api.konyvesbolt.hu
```

Az adminisztráció:

```text
admin.konyvesbolt.hu
```

Ezek ugyanahhoz a domainhez tartozó különböző hostnevek lehetnek.

---

# 13. Fontos fogalmak egymás mellett

| Fogalom   | Példa                              | Jelentés                          |
| --------- | ---------------------------------- | --------------------------------- |
| IP-cím    | `192.0.2.10`                       | Hálózati cím                      |
| Domain    | `example.com`                      | Ember által használható domainnév |
| Subdomain | `api.example.com`                  | A domain alatti aldomain          |
| Host      | `api.example.com`                  | Egy hálózati végpont neve         |
| URL       | `https://api.example.com/books/15` | Egy konkrét erőforrás teljes címe |
| DNS       | Domain → IP                        | Névfeloldási rendszer             |

---

# 14. A legfontosabb összefüggés

Az eddig tanult fogalmakat így kapcsolhatjuk össze:

```text
                    INTERNET
                        │
                        ▼
                       DNS
                        │
                domain → IP-cím
                        │
                        ▼
                     SZERVER
                        │
                    HTTP/HTTPS
                        │
                        ▼
                     API / WWW
                        │
                        ▼
                     KLIENS
```

Például amikor beírjuk:

```text
https://api.example.com/books/15
```

akkor:

- `https` → kommunikációs séma
- `api.example.com` → hostnév
- `example.com` → domain
- `api` → aldomain
- `/books/15` → útvonal
- a DNS → feloldja a hostnevet IP-címre
- a HTTP/HTTPS → kommunikál a szerverrel

---

## Röviden

A **domainnév** egy könnyen megjegyezhető név, amelyet az Interneten elérhető szolgáltatások azonosítására használunk.

Például:

```text
example.com
```

A **DNS** segítségével a domainnévhez tartozó hálózati cím meghatározható:

```text
example.com
      ↓
     DNS
      ↓
   IP-cím
      ↓
   szerver
```

A legfontosabb különbség:

> **IP-cím = hálózati cím, domain = könnyen megjegyezhető név, DNS = a névfeloldást végző rendszer, URL = egy erőforrás teljes címe.**
