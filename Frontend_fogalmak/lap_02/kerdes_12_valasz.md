# Mit értünk `Static Site Generation` (`SSG`) alatt?

A **Static Site Generation (SSG)**, magyarul **statikus webhely-generálás**, olyan renderelési technika, amelynél a weboldalak HTML-fájljai **már az alkalmazás buildelésekor elkészülnek**, még azelőtt, hogy a felhasználó megnyitná az oldalt.

Egyszerűen:

> **SSG esetén a weboldal HTML-je előre elkészül, majd a szerver vagy CDN ezeket a kész statikus fájlokat szolgálja ki a böngészőnek.**

---

# 1. Az SSG alapelve

Az SSG folyamatát így képzelhetjük el:

```text
Forráskód + adatok
        │
        ▼
      Build
        │
        ▼
  HTML fájlok
        │
        ▼
    Szerver / CDN
        │
        ▼
      Böngésző
```

A fontos rész:

**A HTML nem a felhasználó kérésének pillanatában készül el.**

Már korábban, a build során létrejött.

---

# 2. Példa

Tegyük fel, hogy van egy könyves weboldalunk:

```text
/books
/books/csharp
/books/javascript
/books/python
```

Buildeléskor az SSG rendszer elkészíti ezeket:

```text
dist/
├── index.html
├── books/
│   ├── index.html
│   ├── csharp/
│   │   └── index.html
│   ├── javascript/
│   │   └── index.html
│   └── python/
│       └── index.html
```

A felhasználó később megnyitja:

```text
/books/javascript
```

A szervernek már nem kell előállítania az oldalt.

Egyszerűen elküldi:

```text
/books/javascript/index.html
```

---

# 3. SSG folyamat lépésenként

```text
1. Fejlesztő megírja az alkalmazást
             │
             ▼
2. Build folyamat elindul
             │
             ▼
3. Adatok lekérése
             │
             ▼
4. HTML oldalak generálása
             │
             ▼
5. Statikus fájlok elkészülnek
             │
             ▼
6. Fájlok feltöltése szerverre/CDN-re
             │
             ▼
7. Felhasználó megnyitja az oldalt
             │
             ▼
8. Kész HTML érkezik
```

---

# 4. SSG és SSR közötti különbség

Ez az egyik legfontosabb különbség.

### SSR

A HTML **a kéréskor** készül:

```text
Felhasználó
    │
    ▼
HTTP kérés
    │
    ▼
Szerver
    │
    ▼
HTML generálása
    │
    ▼
Böngésző
```

### SSG

A HTML **build időben** készül:

```text
Build
  │
  ▼
HTML generálása
  │
  ▼
Statikus fájl
  │
  ▼
Szerver / CDN
  │
  ▼
Böngésző
```

Tehát:

> **SSR → HTML generálása kéréskor**

> **SSG → HTML generálása buildkor**

---

# 5. SSG és CSR összehasonlítása

### CSR

```text
Szerver
   │
   │ HTML + JS
   ▼
Böngésző
   │
   ▼
JavaScript
   │
   ▼
HTML/UI létrehozása
```

### SSG

```text
Build
   │
   ▼
HTML létrehozása
   │
   ▼
Statikus fájl
   │
   ▼
Böngésző
```

A három módszer:

| Technika | Mikor készül a HTML?       |
| -------- | -------------------------- |
| **CSR**  | A böngészőben futás közben |
| **SSR**  | A szerveren kéréskor       |
| **SSG**  | Build időben               |

---

# 6. Miért „static”?

Azért nevezzük statikusnak, mert a szerver oldaláról nézve például csak egy fájl:

```text
index.html
```

vagy:

```text
books/javascript/index.html
```

A szervernek nem feltétlenül kell:

- adatbázist lekérdeznie,
- template-et feldolgoznia,
- HTML-t generálnia.

Egyszerűen:

```text
fájl → böngésző
```

---

# 7. Példa egy statikus blogra

Tegyük fel, hogy van egy blogunk:

```text
/posts
/posts/javascript
/posts/csharp
/posts/django
```

A build során:

```text
Build
 │
 ├── JavaScript cikk
 ├── C# cikk
 └── Django cikk
       │
       ▼
   HTML fájlok
```

Létrejöhet:

```text
posts/
├── javascript/
│   └── index.html
├── csharp/
│   └── index.html
└── django/
    └── index.html
```

A látogató megnyitja:

```text
/posts/csharp
```

és a szerver elküldi a már elkészített HTML-t.

---

# 8. SSG és Markdown

Az SSG-t nagyon gyakran használják dokumentációs oldalaknál és blogoknál.

Például a forrás:

```markdown
# JavaScript

A JavaScript egy programozási nyelv...
```

A build folyamat:

```text
Markdown
   │
   ▼
SSG rendszer
   │
   ▼
HTML
```

Így a fejlesztő Markdownban írhatja a tartalmat, az SSG pedig HTML-t készít belőle.

---

# 9. SSG és API/adatbázis

SSG esetén is használhatunk adatbázist vagy API-t.

Például build közben:

```text
SSG
 │
 │ GET /api/books
 ▼
Backend
 │
 ▼
Database
 │
 ▼
Könyvek
 │
 ▼
SSG
 │
 ▼
HTML
```

A fontos különbség az, hogy ez **build közben történik**, nem minden felhasználói kéréskor.

---

# 10. Mi történik, ha megváltozik az adat?

Ez fontos korlát.

Tegyük fel, hogy buildeléskor:

```text
C# könyv ára: 10 000 Ft
```

és ebből elkészül:

```text
product/csharp/index.html
```

Később az adatbázisban:

```text
C# könyv ára: 12 000 Ft
```

Az SSG által létrehozott HTML ettől még nem változik automatikusan.

Újra kell futtatni a buildet:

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

Ezért az SSG különösen jó olyan tartalmakhoz, amelyek **nem változnak nagyon gyakran**.

---

# 11. SSG előnyei

## Nagyon gyors

A szervernek gyakran csak statikus fájlt kell kiszolgálnia:

```text
HTML fájl
   ↓
CDN
   ↓
Böngésző
```

Nincs szükség minden kérésnél HTML-generálásra.

## Jó skálázhatóság

A statikus fájlok könnyen kiszolgálhatók CDN-ről.

```text
             CDN
        ┌─────┼─────┐
        ▼     ▼     ▼
      User  User   User
```

## Jó SEO

A böngésző már kész HTML-t kap:

```html
<h1>JavaScript programozás</h1>
<p>...</p>
```

Ez kedvező lehet a keresőmotorok számára.

## Egyszerű kiszolgálás

Gyakran nincs szükség folyamatosan futó backend szerverre magának a HTML-generálásnak a céljából.

---

# 12. SSG hátrányai

### Gyakori tartalomváltozás esetén problémás lehet

Ha az adatok folyamatosan változnak, sok új buildre lehet szükség.

Például:

```text
részvényárak
élő sporteredmények
valós idejű adatok
```

nem ideálisak tisztán SSG-hez.

### Sok oldal esetén hosszú lehet a build

Ha például:

```text
100 000 oldal
```

van, az összes oldal előállítása időigényes lehet.

### Nem minden adat lehet előre ismert

Ha az oldal tartalma csak a felhasználó kéréséből derül ki, akkor az SSG önmagában nem biztos, hogy megfelelő.

---

# 13. SSG és dinamikus oldalak

Az SSG neve ellenére egy SSG-vel készült webhely **tartalmazhat dinamikus elemeket**.

Például az alap HTML statikus:

```text
HTML
 │
 ├── fejléc
 ├── cikk
 └── lábléc
```

de a böngészőben JavaScript segítségével működhet:

```text
Kosár
Keresés
Bejelentkezés
Kommentek
```

Tehát:

> **A statikus HTML nem jelenti azt, hogy az egész weboldal statikus viselkedésű.**

---

# 14. SSG + CSR együtt

Ez nagyon gyakori modern megoldás.

```text
             Weboldal
                │
       ┌────────┴────────┐
       ▼                 ▼
     SSG               CSR
       │                 │
   statikus HTML     interaktivitás
       │                 │
       └────────┬────────┘
                ▼
             Böngésző
```

Például egy blog:

```text
SSG:
├── cikk címe
├── cikk szövege
└── képek

CSR:
├── keresés
├── kommentek
└── kedvelés
```

---

# 15. SSG és modern frontend keretrendszerek

SSG-t több modern frontend eszköz és keretrendszer támogat.

Például:

- Next.js
- Nuxt
- Astro
- Gatsby

Ezeknél gyakran nem kell minden oldalt kézzel létrehozni.

---

# 16. A három renderelési stratégia

Az eddig tanult CSR, SSR és SSG így hasonlítható össze:

```text
                    Rendering
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
         CSR          SSR          SSG
          │            │            │
       Browser       Server       Build
          │            │            │
          ▼            ▼            ▼
       futáskor     kéréskor     buildkor
       renderel     renderel     renderel
```

Vagy táblázatban:

|                            | CSR                                   | SSR              | SSG              |
| -------------------------- | ------------------------------------- | ---------------- | ---------------- |
| Renderelés helye           | Böngésző                              | Szerver          | Build folyamat   |
| Mikor?                     | Futáskor                              | Kéréskor         | Buildkor         |
| Kész HTML az első kérésre? | Nem feltétlenül                       | Igen             | Igen             |
| Szerveroldali renderelés   | ❌                                    | ✅               | Build során      |
| API/adatbázis              | Futáskor gyakran                      | Kéréskor gyakran | Buildkor gyakran |
| Jó SEO                     | Közepes / megfelelő megoldást igényel | Jó               | Jó               |
| Teljesítmény               | Jó lehet                              | Jó lehet         | Nagyon jó lehet  |
| Gyakran változó adatok     | Jó                                    | Jó               | Kevésbé ideális  |

---

# 17. Mikor érdemes SSG-t használni?

Különösen jó választás lehet:

- blogokhoz,
- dokumentációs oldalakhoz,
- bemutatkozó weboldalakhoz,
- marketingoldalakhoz,
- portfólióoldalakhoz,
- technikai dokumentációhoz,
- ritkán változó tartalmakhoz.

Például egy programozási dokumentáció:

```text
/docs
   │
   ├── javascript
   ├── typescript
   ├── nodejs
   └── django
```

ideális jelölt lehet SSG-re.

---

# 18. SSR vs. SSG egy egyszerű példával

Tegyük fel, hogy van egy:

```text
/articles/javascript
```

oldal.

### SSR

Amikor a felhasználó megnyitja:

```text
Felhasználó
    │
    ▼
GET /articles/javascript
    │
    ▼
Szerver
    │
    ├── adatbázis
    ├── template
    └── HTML
         │
         ▼
      Böngésző
```

### SSG

Már buildkor:

```text
Build
 │
 ├── adatbázis/API
 │
 ├── template
 │
 └── HTML
      │
      ▼
articles/javascript/index.html
```

A felhasználó később:

```text
GET /articles/javascript
          │
          ▼
index.html
          │
          ▼
Böngésző
```

A szervernek nem kell újra létrehoznia az oldalt.

---

# Összefoglalás

A **Static Site Generation (SSG)** olyan technika, amelynél a weboldalak HTML-fájljai **build időben, előre elkészülnek**.

A folyamat:

```text
Forráskód + adatok
        │
        ▼
       Build
        │
        ▼
  Előre generált HTML
        │
        ▼
      Szerver/CDN
        │
        ▼
      Böngésző
```

A három legfontosabb renderelési módszer:

> **CSR:** a böngésző renderel futás közben.

> **SSR:** a szerver renderel a felhasználói kéréskor.

> **SSG:** a build folyamat renderel előre.

Az SSG legnagyobb előnye, hogy **nagyon gyorsan és egyszerűen kiszolgálható, előre elkészített HTML-t** eredményez, ezért különösen alkalmas blogokhoz, dokumentációkhoz, marketingoldalakhoz és más, viszonylag ritkán változó tartalmakhoz.
