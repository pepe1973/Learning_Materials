# Mit értünk `opcionális paraméterek` és `név szerinti paraméterátadás` alatt `C#` esetén?

# Opcionális paraméterek és név szerinti paraméterátadás C#-ban

A C# metódusainál az **opcionális paraméterek** és a **név szerinti paraméterátadás (named arguments)** lehetővé teszik, hogy rugalmasabban adjunk át argumentumokat a metódusoknak.

A két fogalom szorosan kapcsolódik egymáshoz, de **nem ugyanazt jelenti**:

- **opcionális paraméter** → nem kötelező argumentumot megadni hozzá;
- **név szerinti argumentumátadás** → az argumentumot a paraméter nevével együtt adjuk át.

---

# 1. Opcionális paraméterek

Egy metódus paraméterét **opcionálissá** tehetjük úgy, hogy alapértelmezett értéket adunk neki.

Például:

```csharp
void Udvozles(string nev = "Vendég")
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Itt a `nev` paraméter alapértelmezett értéke:

```text
"Vendég"
```

Ezért a paraméterhez **nem kötelező argumentumot megadni**.

Meghívhatjuk így:

```csharp
Udvozles();
```

Eredmény:

```text
Szia, Vendég!
```

De így is:

```csharp
Udvozles("Péter");
```

Eredmény:

```text
Szia, Péter!
```

---

# 2. Mi történik kihagyott paraméter esetén?

Ha ezt írjuk:

```csharp
Udvozles();
```

akkor a C# automatikusan felhasználja az alapértelmezett értéket:

```text
nev = "Vendég"
```

Tehát lényegében:

```text
Udvozles()
     ↓
nev = "Vendég"
     ↓
Szia, Vendég!
```

Ha viszont:

```csharp
Udvozles("Péter");
```

akkor az átadott argumentum felülírja az alapértelmezett értéket:

```text
nev = "Péter"
```

---

# 3. Több opcionális paraméter

Egy metódusnak több opcionális paramétere is lehet:

```csharp
void Adatok(
    string nev = "Vendég",
    int kor = 0)
{
    Console.WriteLine($"Név: {nev}");
    Console.WriteLine($"Kor: {kor}");
}
```

Meghívhatjuk argumentumok nélkül:

```csharp
Adatok();
```

Eredmény:

```text
Név: Vendég
Kor: 0
```

Megadhatjuk mindkettőt:

```csharp
Adatok("Péter", 30);
```

Eredmény:

```text
Név: Péter
Kor: 30
```

Vagy csak az elsőt:

```csharp
Adatok("Péter");
```

Ekkor:

```text
Név: Péter
Kor: 0
```

---

# 4. Opcionális paraméterek szabálya

Fontos szabály:

> **Az opcionális paramétereknek a kötelező paraméterek után kell következniük.**

Helyes:

```csharp
void Pelda(string nev, int kor = 0)
{
}
```

Itt:

```text
nev → kötelező
kor → opcionális
```

Nem helyes például:

```csharp
void Pelda(string nev = "Vendég", int kor)
{
}
```

Mert egy kötelező paraméter (`kor`) követi az opcionális paramétert.

---

# 5. Mi lehet alapértelmezett érték?

Az opcionális paraméterhez konstans értéket kell megadni.

Például:

```csharp
void Pelda(int szam = 10)
{
}
```

```csharp
void Pelda(double szam = 10.5)
{
}
```

```csharp
void Pelda(bool aktiv = true)
{
}
```

```csharp
void Pelda(string nev = "Vendég")
{
}
```

Enum esetén is használható:

```csharp
void Pelda(Nap nap = Nap.Hetfo)
{
}
```

---

# 6. Opcionális paraméter `null` alapértékkel

Referencia típusú paraméternél használhatunk `null` alapértelmezett értéket:

```csharp
void Udvozles(string? nev = null)
{
    if (nev == null)
    {
        nev = "Vendég";
    }

    Console.WriteLine($"Szia, {nev}!");
}
```

Így:

```csharp
Udvozles();
```

esetén a `nev` értéke `null`, majd a metódus `"Vendég"` értéket állít be.

---

# 7. Mi a név szerinti argumentumátadás?

Normál esetben az argumentumokat **pozíció alapján** adjuk át.

Például:

```csharp
void Adatok(string nev, int kor)
{
    Console.WriteLine($"{nev}, {kor}");
}
```

Meghívás:

```csharp
Adatok("Péter", 30);
```

A C# a sorrend alapján tudja:

```text
" Péter" → nev
30       → kor
```

Név szerinti argumentumátadás esetén viszont **megnevezzük, melyik paraméternek szánjuk az argumentumot**.

```csharp
Adatok(kor: 30, nev: "Péter");
```

Itt már nem számít, hogy milyen sorrendben adjuk meg őket.

---

# 8. A `paraméter: érték` szintaxis

A név szerinti argumentumátadás szintaxisa:

```csharp
paraméterNeve: érték
```

Például:

```csharp
Adatok(
    nev: "Péter",
    kor: 30
);
```

vagy fordított sorrendben:

```csharp
Adatok(
    kor: 30,
    nev: "Péter"
);
```

Mindkettő ugyanazt eredményezi.

---

# 9. Miért hasznos a név szerinti argumentumátadás?

Különösen akkor hasznos, amikor egy metódusnak sok paramétere van.

Például:

```csharp
void Szemely(
    string nev,
    int kor,
    string varos,
    bool aktiv)
{
    // ...
}
```

Hagyományosan:

```csharp
Szemely("Péter", 30, "Szeged", true);
```

Név szerint:

```csharp
Szemely(
    nev: "Péter",
    kor: 30,
    varos: "Szeged",
    aktiv: true
);
```

A második megoldás sokkal könnyebben olvasható.

---

# 10. Opcionális paraméter + név szerinti argumentum

A két technika együtt különösen hasznos.

```csharp
void Szemely(
    string nev,
    int kor = 0,
    string varos = "Ismeretlen",
    bool aktiv = true)
{
    Console.WriteLine($"Név: {nev}");
    Console.WriteLine($"Kor: {kor}");
    Console.WriteLine($"Város: {varos}");
    Console.WriteLine($"Aktív: {aktiv}");
}
```

Most csak a `varos` értékét szeretnénk megadni.

Név szerinti argumentum nélkül ez nehézkes lenne, mert a korábbi opcionális paramétereket is át kellene adni:

```csharp
Szemely("Péter", 0, "Szeged");
```

Név szerinti argumentummal viszont:

```csharp
Szemely(
    "Péter",
    varos: "Szeged"
);
```

Így a `kor` az alapértelmezett `0` marad.

---

# 11. Még szemléletesebb példa

Legyen:

```csharp
void Beallitas(
    int szelesseg = 800,
    int magassag = 600,
    bool teljesKepernyo = false)
{
    // ...
}
```

Az összes alapértelmezett érték használata:

```csharp
Beallitas();
```

Csak a szélesség módosítása:

```csharp
Beallitas(szelesseg: 1200);
```

Csak a magasság módosítása:

```csharp
Beallitas(magassag: 800);
```

Csak a teljes képernyő módosítása:

```csharp
Beallitas(teljesKepernyo: true);
```

Ez az opcionális paraméterek és a név szerinti argumentumátadás egyik legfontosabb gyakorlati alkalmazása.

---

# 12. Kötelező és opcionális paraméterek együtt

Nézzünk egy összetettebb példát:

```csharp
void Konyv(
    string cim,
    string szerzo,
    int ev = 2026,
    double ar = 0)
{
    Console.WriteLine($"Cím: {cim}");
    Console.WriteLine($"Szerző: {szerzo}");
    Console.WriteLine($"Év: {ev}");
    Console.WriteLine($"Ár: {ar}");
}
```

Itt:

```text
cim    → kötelező
szerzo → kötelező
ev     → opcionális
ar     → opcionális
```

Meghívhatjuk:

```csharp
Konyv("A Pál utcai fiúk", "Molnár Ferenc");
```

Ekkor:

```text
ev = 2026
ar = 0
```

Vagy:

```csharp
Konyv(
    "A Pál utcai fiúk",
    "Molnár Ferenc",
    ev: 1906
);
```

Vagy:

```csharp
Konyv(
    "A Pál utcai fiúk",
    "Molnár Ferenc",
    ar: 5000
);
```

Az utolsó esetben az `ev` továbbra is `2026`.

---

# 13. Pozíció szerinti és név szerinti argumentumok keverése

A kettő kombinálható is.

Például:

```csharp
Konyv(
    "A Pál utcai fiúk",
    "Molnár Ferenc",
    ar: 5000
);
```

Itt:

```text
"A Pál utcai fiúk" → pozíció alapján
"Molnár Ferenc"     → pozíció alapján
ar: 5000            → név alapján
```

Ez teljesen szabályos.

Viszont fontos, hogy ha egy ponton áttérünk név szerinti argumentumokra, a további argumentumoknak is megfelelő sorrendben/szabályok szerint kell következniük.

A gyakorlatban a legáttekinthetőbb megoldás gyakran az, hogy **ha sok opcionális paramétert adunk meg, akkor mindegyiket név szerint adjuk át**.

---

# 14. Opcionális paraméterek és metódus túlterhelés

Az opcionális paraméterek bizonyos esetekben kiválthatják a metódusok túlterhelését.

Túlterheléssel:

```csharp
void Udvozles()
{
    Console.WriteLine("Szia, Vendég!");
}

void Udvozles(string nev)
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Opcionális paraméterrel:

```csharp
void Udvozles(string nev = "Vendég")
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Mindkettővel elérhetjük, hogy működjön:

```csharp
Udvozles();
```

és:

```csharp
Udvozles("Péter");
```

De a két technika nem teljesen ugyanaz, és összetettebb esetekben a túlterhelés lehet célszerűbb.

---

# 15. Opcionális paraméterek a .NET metódusaiban

A .NET és a C# környezetben nagyon sok olyan metódussal találkozhatunk, amelyek opcionális paramétereket vagy hasonló rugalmasságot biztosítanak.

Például a `Console.WriteLine()` többféle túlterheléssel rendelkezik, így különböző típusú adatokat tudunk átadni.

A saját metódusainknál is használhatunk opcionális paramétereket, ha ez egyszerűbbé teszi a használatot.

---

# 16. Fontos különbség: paraméter vs. argumentum

A terminológia miatt érdemes nagyon pontosnak lenni.

### Paraméter

A metódus deklarációjában:

```csharp
void Pelda(int szam = 10)
```

Itt:

```text
szam
```

a paraméter.

### Argumentum

A híváskor:

```csharp
Pelda(20);
```

Itt:

```text
20
```

az argumentum.

### Név szerinti argumentum

```csharp
Pelda(szam: 20);
```

Itt:

```text
szam: 20
```

név szerinti argumentum.

---

# 17. Opcionális paraméter vs. név szerinti argumentum

A két fogalmat érdemes egy táblázatban is látni:

| Fogalom                     | Példa                   | Lényege                                         |
| --------------------------- | ----------------------- | ----------------------------------------------- |
| Kötelező paraméter          | `string nev`            | Argumentumot kell hozzá adni                    |
| Opcionális paraméter        | `string nev = "Vendég"` | Elhagyható                                      |
| Pozíció szerinti argumentum | `"Péter"`               | A sorrend határozza meg a paramétert            |
| Név szerinti argumentum     | `nev: "Péter"`          | A paraméter neve határozza meg a hozzárendelést |

---

# 18. Egy teljes példa

```csharp
void KonyvAdatok(
    string cim,
    string szerzo,
    int kiadasiEv = 2026,
    double ar = 0,
    bool kaphato = true)
{
    Console.WriteLine($"Cím: {cim}");
    Console.WriteLine($"Szerző: {szerzo}");
    Console.WriteLine($"Kiadási év: {kiadasiEv}");
    Console.WriteLine($"Ár: {ar} Ft");
    Console.WriteLine($"Kapható: {kaphato}");
}
```

Egyszerű meghívás:

```csharp
KonyvAdatok(
    "A Pál utcai fiúk",
    "Molnár Ferenc"
);
```

A három opcionális paraméter az alapértékét kapja.

Név szerinti argumentumokkal:

```csharp
KonyvAdatok(
    "A Pál utcai fiúk",
    "Molnár Ferenc",
    ar: 4500,
    kaphato: true
);
```

Ebben az esetben:

```text
cim         → "A Pál utcai fiúk"
szerzo      → "Molnár Ferenc"
kiadasiEv   → 2026       (alapértelmezett)
ar          → 4500
kaphato     → true
```

---

# 19. Mikor érdemes használni?

### Opcionális paramétert használjunk, ha:

- van egy ésszerű alapértelmezett érték;
- a paraméter a legtöbb hívásnál nem szükséges;
- egyszerűsíteni szeretnénk a metódus meghívását.

### Név szerinti argumentumot használjunk, ha:

- sok paraméter van;
- több opcionális paraméter közül csak néhányat szeretnénk megadni;
- a paraméterek neve segíti a kód olvashatóságát;
- nem szeretnénk a paraméterek sorrendjére hagyatkozni.

---

# 20. Összefoglalás

Az **opcionális paraméter** olyan paraméter, amelynek van alapértelmezett értéke:

```csharp
void Udvozles(string nev = "Vendég")
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Ezért mindkettő működik:

```csharp
Udvozles();
```

```csharp
Udvozles("Péter");
```

A **név szerinti argumentumátadás** során az argumentumot a paraméter nevével együtt adjuk át:

```csharp
Udvozles(nev: "Péter");
```

Több paraméternél különösen hasznos:

```csharp
Beallitas(
    szelesseg: 1200,
    teljesKepernyo: true
);
```

A két technika együtt nagyon jól használható:

```text
Opcionális paraméter
        ↓
van alapértelmezett értéke
        ↓
nem kötelező megadni

Név szerinti argumentum
        ↓
megnevezzük a paramétert
        ↓
könnyebb kiválasztani,
melyik paramétert akarjuk megadni
```

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Alapértelmezett név

Készíts egy `Udvozles()` metódust, amely egy `nev` nevű opcionális `string` paramétert kap.

Az alapértelmezett érték legyen:

```text
Vendég
```

Teszteld argumentummal és argumentum nélkül is.

---

## 2. Alapértelmezett életkor

Készíts egy `Adatok()` metódust, amely egy nevet és egy opcionális életkort kap.

Az életkor alapértelmezett értéke legyen `0`.

---

## 3. Három opcionális paraméter

Készíts egy metódust az alábbi opcionális paraméterekkel:

```text
nev = "Vendég"
kor = 0
varos = "Ismeretlen"
```

Írd ki mindhárom értéket.

---

## 4. Kötelező és opcionális paraméter

Készíts egy metódust, amely egy kötelező `nev` paramétert és két opcionális paramétert tartalmaz:

```text
kor = 0
aktiv = true
```

Teszteld többféle hívással.

---

## 5. Téglalap alapértelmezett magassággal

Készíts egy metódust, amely egy téglalap szélességét és egy opcionális magasságot kap.

A magasság alapértelmezett értéke legyen `10`.

---

## 6. Név szerinti argumentumok

Készíts egy metódust:

```text
Szemely(string nev, int kor, string varos)
```

Hívd meg úgy, hogy az argumentumokat név szerint add át.

---

## 7. Fordított sorrend

Az előző feladat metódusát hívd meg úgy, hogy a paramétereket fordított sorrendben adod meg név szerinti argumentumokkal.

---

## 8. Csak egy opcionális paraméter megadása

Készíts egy metódust három opcionális paraméterrel:

```text
szelesseg = 800
magassag = 600
teljesKepernyo = false
```

Hívd meg úgy, hogy **csak a `magassag` értékét** módosítod.

---

## 9. Két opcionális paraméter kiválasztása

Az előző feladatban hívd meg a metódust úgy, hogy csak:

```text
szelesseg
teljesKepernyo
```

értékét adod meg.

A `magassag` maradjon az alapértelmezett érték.

---

## 10. Könyv adatai

Készíts egy metódust:

```text
Konyv()
```

A paraméterei legyenek:

```text
cim
szerzo
kiadasiEv = 2026
ar = 0
```

A `cim` és `szerzo` legyen kötelező.

---

## 11. Könyv név szerinti argumentumokkal

Az előző feladat metódusát hívd meg úgy, hogy:

- a címet és szerzőt pozíció alapján;
- az árat név szerinti argumentummal

add át.

---

## 12. Termék adatai

Készíts egy `Termek()` metódust az alábbi paraméterekkel:

```text
nev
ar = 0
keszlet = 0
akcios = false
```

A `nev` legyen kötelező.

Teszteld legalább négy különböző hívással.

---

## 13. Alapértelmezett logikai érték

Készíts egy metódust:

```text
Beallitas(bool aktiv = true)
```

Teszteld:

```text
Beallitas()
```

és:

```text
Beallitas(false)
```

hívással.

---

## 14. Név szerinti logikai argumentum

Az előző feladat metódusát hívd meg név szerinti argumentummal:

```text
aktiv: false
```

---

## 15. Számológép

Készíts egy `Szamol()` metódust, amely:

```text
a
b
muvelet = "+"
```

paramétereket kap.

A `muvelet` legyen opcionális.

Név szerinti argumentum segítségével próbálj csak a művelet típusán változtatni.

---

## 16. Dátum formázása

Készíts egy metódust, amely:

```text
ev
honap
nap
separator = "."
```

paramétereket fogad.

Az első három paraméter legyen kötelező, a `separator` pedig opcionális.

---

## 17. Név szerinti argumentumok kombinálása

Készíts egy metódust az alábbi paraméterekkel:

```text
string nev
int kor = 0
string varos = "Ismeretlen"
bool aktiv = true
```

Hívd meg úgy, hogy:

- a nevet pozíció alapján;
- a várost név szerint;
- az aktivitást név szerint

add át.

---

## 18. Hibás metódus javítása

Az alábbi metódus hibás:

```csharp
void Pelda(string nev = "Vendég", int kor)
{
    Console.WriteLine($"{nev}, {kor}");
}
```

Javítsd ki úgy, hogy az opcionális paraméterre vonatkozó C# szabályokat betartsd.

---

## 19. Többféle hívás

Készíts egy metódust:

```text
Beallitas(
    int szelesseg = 800,
    int magassag = 600,
    bool teljesKepernyo = false,
    string cim = "Program"
)
```

Hívd meg legalább **öt különböző módon**, és figyeld meg, hogy mely paraméterek kapják az alapértelmezett értékeket.

---

## 20. Komplex feladat – könyvnyilvántartás

Készíts egy `KonyvHozzaadas()` metódust az alábbi paraméterekkel:

```text
cim
szerzo
kiadasiEv = 2026
ar = 0
oldalszam = 0
kaphato = true
```

A `cim` és `szerzo` legyen kötelező.

A program segítségével hozz létre több könyvet úgy, hogy:

1. egyes esetekben minden adatot megadsz;
2. egyes esetekben csak a kötelező adatokat adod meg;
3. egy esetben csak az `ar` értékét módosítod;
4. egy esetben csak az `oldalszam` értékét módosítod;
5. az opcionális paraméterek kiválasztásához használj **név szerinti argumentumokat**.

A feladat célja annak gyakorlása, hogy mikor használjuk az **opcionális paramétereket**, és mikor célszerű a **név szerinti argumentumátadás**.
