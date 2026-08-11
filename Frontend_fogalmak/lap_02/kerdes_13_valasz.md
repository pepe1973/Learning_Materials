# Mit értünk `Incremental Static Regeneration` (`ISR`) alatt?

Az **Incremental Static Regeneration (ISR)**, magyarul **inkrementális statikus újragenerálás**, egy olyan webes renderelési technika, amely az **SSG (Static Site Generation)** előnyeit ötvözi a **dinamikusan frissülő tartalom** lehetőségével.

Egyszerűen:

> **ISR esetén az oldalakat statikusan generáljuk, de bizonyos időközönként vagy meghatározott esemény hatására az egyes oldalak külön-külön újragenerálhatók anélkül, hogy az egész webhelyet újra kellene buildelni.**

---

# 1. Miért van szükség ISR-re?

Az SSG egyik problémája, hogy az oldalak **build időben készülnek el**.

Például:

```text
Build
 │
 ├── /books/1
 ├── /books/2
 ├── /books/3
 └── /books/4
```

Tegyük fel, hogy a könyv ára megváltozik:

```text
C# könyv
Régi ár: 10 000 Ft
Új ár:   12 000 Ft
```

Tiszta SSG esetén újra kellene buildelni az oldalt:

```text
Adatváltozás
     │
     ▼
Új build
     │
     ▼
Új HTML
     │
     ▼
Deploy
```

Nagy webhelyeknél ez problémás lehet.

---

# 2. ISR megoldása

ISR esetén nem feltétlenül kell az egész webhelyet újragenerálni.

Például:

```text
/books/1
/books/2
/books/3
/books/4
```

Ha csak a `/books/3` tartalma változott:

```text
/books/3
    │
    ▼
újragenerálás
```

A többi oldal változatlan maradhat.

Ezért:

> **Incremental = fokozatosan, oldalanként történő újragenerálás.**

---

# 3. SSG vs. ISR

### SSG

```text id="g0x5eb"
Build
 │
 ├── oldal 1
 ├── oldal 2
 ├── oldal 3
 └── oldal 4
       │
       ▼
Statikus HTML
```

Ha változik egy adat:

```text
Új build szükséges
```

### ISR

```text id="0bh0gr"
Build
 │
 ├── oldal 1
 ├── oldal 2
 ├── oldal 3
 └── oldal 4
       │
       ▼
Statikus HTML
       │
       │ idő / esemény
       ▼
Csak szükséges oldal
újragenerálása
```

---

# 4. Egyszerű példa könyves webáruházzal

Tegyük fel, hogy van:

```text id="84rvzg"
/books/1
/books/2
/books/3
```

A könyvek adatai:

```text
1 → C# programozás
2 → JavaScript
3 → Django
```

Buildkor elkészülnek az oldalak.

Később megváltozik a 2-es könyv ára:

```text
JavaScript
Régi ár: 8 000 Ft
Új ár:   9 500 Ft
```

ISR esetén:

```text id="5h0a5r"
             /books/2
                │
                ▼
          újragenerálás
                │
                ▼
        új statikus HTML
```

Nem kell feltétlenül újragenerálni:

```text
/books/1
/books/3
```

---

# 5. Időalapú újragenerálás

Az ISR egyik gyakori működési módja, hogy megadunk egy időtartamot.

Például:

```text id="i3x7if"
60 másodperc
```

Ez azt jelentheti:

> Az oldal statikus változata legfeljebb körülbelül 60 másodpercig tekinthető frissnek, utána szükség lehet az újragenerálására.

Például:

```text id="xyrv4c"
0. perc
   │
   ▼
HTML generálva
   │
   │
   │ 60 másodperc
   ▼
Újragenerálás szükséges
```

Ez különösen hasznos olyan tartalomnál, amely:

- gyakran változik,
- de nem kell másodpercenként frissülnie.

---

# 6. Példa Next.js-ben

Az ISR egyik legismertebb megvalósítása a Next.js.

Egy modern Next.js alkalmazásban például megadható újragenerálási idő:

```javascript
export const revalidate = 60;
```

Ez azt jelenti, hogy az adott oldalhoz kapcsolódó statikus tartalom **60 másodperces újraérvényesítési idővel** működhet.

Egyszerűsítve:

```text id="n2p7dy"
export const revalidate = 60;
```

→ körülbelül 60 másodperces újragenerálási intervallum.

---

# 7. Hogyan működik az ISR?

Egyszerűsített modell:

```text id="05rlrq"
                 Első build
                     │
                     ▼
               Statikus oldal
                     │
                     ▼
                   CDN
                     │
                     ▼
                Felhasználó
```

Később:

```text id="9wyx5k"
Felhasználó
    │
    ▼
Statikus oldal
    │
    │ lejárt / újragenerálás szükséges
    ▼
ISR
    │
    ▼
Új HTML
    │
    ▼
Cache frissítése
```

---

# 8. Fontos: nem feltétlenül várakozik a felhasználó

Az ISR egyik fontos tulajdonsága, hogy a rendszer képes a **régi statikus változatot kiszolgálni**, miközben a háttérben elkészíti az új változatot.

Egyszerűsítve:

```text id="q7u7qb"
Felhasználó
    │
    ▼
régi HTML
    │
    ├──────────────► megjelenítés
    │
    ▼
háttérben
újragenerálás
    │
    ▼
új HTML
```

A következő kérésnél már az új változat lehet elérhető.

Ezt a működést gyakran **stale-while-revalidate** jellegű stratégiával hozzák kapcsolatba.

---

# 9. ISR és cache

Az ISR szorosan kapcsolódik a **cache-eléshez**.

Egyszerűsítve:

```text id="47s2eo"
             Request
                │
                ▼
              Cache
             /     \
        találat     nincs
          │           │
          ▼           ▼
     HTML vissza   generálás
                      │
                      ▼
                   Cache
```

Ha az oldal már rendelkezésre áll statikus formában, gyorsan kiszolgálható.

---

# 10. ISR és SSG kapcsolata

Az ISR tulajdonképpen az SSG továbbfejlesztett megközelítéseként is felfogható.

```text id="y4ewiz"
SSG
 │
 ├── Buildkor generál HTML-t
 │
 ▼
ISR
 │
 ├── Buildkor generál HTML-t
 ├── cache-el
 ├── később újragenerálhat
 └── nem feltétlenül kell teljes build
```

Tehát:

> **Az ISR megtartja az előre generált statikus oldalak előnyeit, miközben lehetőséget ad azok fokozatos frissítésére.**

---

# 11. ISR és SSR összehasonlítása

Ez is fontos.

### SSR

Minden megfelelő kérésnél:

```text id="w2ew5c"
Request
   │
   ▼
Szerver
   │
   ├── adatlekérés
   ├── renderelés
   └── HTML
         │
         ▼
      Response
```

### ISR

```text id="bjg0gm"
Request
   │
   ▼
Cache
   │
   ▼
Statikus HTML
```

Ha szükséges:

```text id="8v4m5g"
Cache
  │
  ▼
Újragenerálás
  │
  ▼
Új statikus HTML
```

Ezért az ISR csökkentheti azt a terhelést, amelyet a szervernek minden kérésnél el kellene végeznie.

---

# 12. A három módszer összehasonlítása

|                                       | CSR                         | SSR             | SSG                    | ISR                           |
| ------------------------------------- | --------------------------- | --------------- | ---------------------- | ----------------------------- |
| Renderelés                            | Böngésző                    | Szerver         | Build                  | Build + későbbi újragenerálás |
| HTML elkészítése                      | Futáskor                    | Kéréskor        | Buildkor               | Buildkor + szükség esetén     |
| Statikus fájl                         | Nem feltétlenül             | Nem feltétlenül | Igen                   | Igen                          |
| Adatok frissíthetők                   | Igen                        | Igen            | Új build kell          | Igen                          |
| Teljes új build szükséges változáskor | Nem                         | Nem             | Általában igen         | Nem feltétlenül               |
| Cache/CDN                             | Használható                 | Használható     | Nagyon jól használható | Nagyon jól használható        |
| Jó SEO                                | Megfelelő megoldást igényel | Igen            | Igen                   | Igen                          |

---

# 13. Mikor hasznos az ISR?

Az ISR különösen hasznos olyan oldalaknál, ahol:

- sok oldal van,
- az adatok időnként változnak,
- nem szükséges azonnali, másodperces frissítés,
- fontos a gyors betöltés,
- fontos a SEO.

Például egy webshop:

```text id="8oz1cb"
/products/1
/products/2
/products/3
...
/products/100000
```

Nem lenne ideális minden termékoldalt minden egyes kéréskor SSR-rel újragenerálni.

SSG-nél viszont 100 000 oldal újragenerálása minden változtatáskor problémás lehet.

ISR-rel:

```text id="02kmp8"
100 000 oldal
      │
      ▼
Statikus oldalak
      │
      │ változás
      ▼
csak az érintett oldal
újragenerálása
```

Ez nagy előny.

---

# 14. Példa webshopra

Tegyük fel:

```text id="5n5d0j"
Termék:
C# könyv

Ár:
12 990 Ft

Készlet:
15 db
```

Az oldal ISR-rel generálódik.

Az ár megváltozik:

```text id="jv5s5t"
12 990 Ft
     ↓
13 490 Ft
```

A rendszer újragenerálhatja a:

```text id="l1f5xm"
/products/csharp
```

oldalt.

A többi termékoldalt nem kell újragenerálni.

---

# 15. ISR nem ugyanaz, mint a kliensoldali frissítés

Fontos különbség.

### ISR

A **szerver/CDN által tárolt statikus HTML** frissül:

```text id="7c2j1m"
ISR
 │
 ▼
új HTML
```

### Kliensoldali frissítés

A böngésző JavaScriptje frissíti az UI-t:

```text id="h3r9p5"
Browser
   │
   ▼
JavaScript
   │
   ▼
API
   │
   ▼
DOM/UI
```

A kettő együtt is használható.

---

# 16. ISR és dinamikus tartalom

Az ISR tehát egyfajta köztes megoldást ad:

```text id="3byjjq"
         Statikus
            │
            │ SSG
            ▼
       gyors HTML
            │
            │ ISR
            ▼
     időnként frissíthető
            │
            │ SSR
            ▼
     minden kéréskor friss
```

Ez természetesen nem jelenti azt, hogy az ISR minden szempontból „félúton” lenne, de jól szemlélteti a három megközelítés közötti különbséget.

---

# 17. Mikor nem ideális az ISR?

Nem feltétlenül megfelelő például:

### Valós idejű adatokhoz

```text
tőzsdei árak
élő sporteredmények
chat
```

Itt inkább:

```text
CSR + API
```

vagy más valós idejű technológia lehet megfelelő.

### Nagyon személyre szabott oldalakhoz

Például:

```text
Saját profil
Saját rendeléseim
Saját üzeneteim
```

Ezeknél a tartalom felhasználónként változik, ezért gyakran más renderelési stratégia szükséges.

---

# 18. Az SSG → ISR fejlődés

Az eddig tanult technikákat érdemes így egymás mellé tenni:

```text id="g5hjj9"
CSR
│
└── Böngésző renderel
        │
        ▼
SSR
│
└── Szerver kéréskor renderel
        │
        ▼
SSG
│
└── Buildkor renderel
        │
        ▼
ISR
│
└── Buildkor renderel
    +
    később fokozatosan újragenerál
```

---

# Összefoglalás

Az **Incremental Static Regeneration (ISR)** olyan renderelési technika, amely az **SSG statikus, gyors kiszolgálását** kombinálja azzal, hogy az elkészült oldalak **később fokozatosan újragenerálhatók**.

A lényeg:

```text id="n4k1jy"
                 Build
                   │
                   ▼
            Statikus HTML
                   │
                   ▼
                 Cache
                   │
          ┌────────┴────────┐
          │                 │
       friss még          lejárt
          │                 │
          ▼                 ▼
      kiszolgálás      újragenerálás
                            │
                            ▼
                       új HTML
```

A legfontosabb különbség:

> **SSG esetén az oldal alapvetően buildkor készül el, és változáskor új buildre lehet szükség. ISR esetén az oldal később, egyenként is újragenerálható, így nem kell feltétlenül az egész webhelyet újraépíteni.**

Ezért az ISR különösen hasznos **nagy, sok oldalt tartalmazó, de időnként változó tartalmú webhelyeknél**, például webshopoknál, blogoknál és tartalomkezelő rendszereknél.
