# Mit értünk `C#` esetén `kódblokkok` alatt?

A **kódblokk** (_code block_) olyan C# nyelvi szerkezet, amely egy vagy több utasítást **kapcsos zárójelek (`{ }`) közé foglal**.

A legegyszerűbb kódblokk:

```csharp
{
    Console.WriteLine("Első utasítás");
    Console.WriteLine("Második utasítás");
}
```

A `{` jelzi a blokk kezdetét, a `}` pedig a végét.

A kódblokkoknak nagyon fontos szerepük van, mert segítségükkel több utasítást **egyetlen logikai egységként** kezelhetünk.

---

# 1. Kódblokk egy `if` esetén

Az `if` után egy kódblokkot adhatunk meg:

```csharp
if (szam > 0)
{
    Console.WriteLine("A szám pozitív.");
    Console.WriteLine("A szám nagyobb nullánál.");
}
```

A két `Console.WriteLine()` ugyanahhoz az `if`-hez tartozik.

A kódblokk:

```csharp
{
    Console.WriteLine("A szám pozitív.");
    Console.WriteLine("A szám nagyobb nullánál.");
}
```

egy **utasításblokként** működik.

---

# 2. Mi történne kapcsos zárójelek nélkül?

Az `if` esetén a kapcsos zárójelek elhagyhatók, ha csak **egy utasítást** akarunk feltételesen végrehajtani:

```csharp
if (szam > 0)
    Console.WriteLine("Pozitív");
```

Ez ugyanazt jelenti, mint:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív");
}
```

Viszont két utasítás esetén:

```csharp
if (szam > 0)
    Console.WriteLine("Pozitív");

Console.WriteLine("Ellenőrzés kész.");
```

a második `Console.WriteLine()` **már nem tartozik az `if`-hez**.

Ha mindkettőt feltételesen szeretnénk végrehajtani:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív");
    Console.WriteLine("Ellenőrzés kész.");
}
```

Ezért a kódblokkok használata általában **áttekinthetőbb és biztonságosabb**.

---

# 3. Kódblokk és változók hatóköre

A kódblokkok egyik legfontosabb tulajdonsága a **hatókör** (_scope_).

Például:

```csharp
if (true)
{
    int szam = 10;

    Console.WriteLine(szam);
}
```

A `szam` változó az `if` blokk belsejében használható.

A blokkon kívül:

```csharp
if (true)
{
    int szam = 10;
}

Console.WriteLine(szam);
```

a program nem fordul le, mert a `szam` csak a blokkban létezik.

Egyszerűen:

```text
{
    int szam = 10;
    ↓
    itt használható
}
↓
itt már nem használható
```

---

# 4. Beágyazott kódblokkok

Egy kódblokkon belül létrehozhatunk egy másik kódblokkot is.

```csharp
{
    int a = 10;

    {
        int b = 20;

        Console.WriteLine(a);
        Console.WriteLine(b);
    }

    Console.WriteLine(a);
}
```

A belső blokk hozzáférhet a külső blokkban létrehozott változóhoz.

Viszont a külső blokk nem fér hozzá a belső blokkban létrehozott változóhoz.

```text
Külső blokk
│
├── a
│
└── Belső blokk
    └── b
```

A belső blokk látja `a`-t és `b`-t.

A külső blokk csak `a`-t látja.

---

# 5. Kódblokk az `else` ágban

Az `else` is tartalmazhat kódblokkot:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív");
}
else
{
    Console.WriteLine("Nem pozitív");
    Console.WriteLine("A szám nulla vagy negatív.");
}
```

Itt két külön blokk van:

```text
if
 ↓
{ ... }

else
 ↓
{ ... }
```

---

# 6. Kódblokkok ciklusokban

A ciklusok törzse is lehet kódblokk.

### `for`

```csharp
for (int i = 0; i < 5; i++)
{
    Console.WriteLine(i);
    Console.WriteLine("Ciklus fut.");
}
```

A két utasítás minden iterációban végrehajtódik.

### `while`

```csharp
while (szam > 0)
{
    Console.WriteLine(szam);
    szam--;
}
```

### `foreach`

```csharp
foreach (string nev in nevek)
{
    Console.WriteLine(nev);
}
```

Tehát:

> A ciklusok törzse gyakran egy kódblokk.

---

# 7. Kódblokk a `switch` esetén

A `switch` teljes szerkezete is kódblokkot használ:

```csharp
switch (nap)
{
    case 1:
        Console.WriteLine("Hétfő");
        break;

    case 2:
        Console.WriteLine("Kedd");
        break;

    default:
        Console.WriteLine("Ismeretlen nap");
        break;
}
```

A `switch` utáni:

```csharp
{
    ...
}
```

egy kódblokk.

A `case` ágak pedig meghatározzák, hogy a blokk mely utasításai hajtódjanak végre.

---

# 8. Kódblokk metódusban

A metódus törzse is kódblokk.

```csharp
static int Osszead(int a, int b)
{
    int eredmeny = a + b;

    return eredmeny;
}
```

A metódus kódblokkja:

```csharp
{
    int eredmeny = a + b;

    return eredmeny;
}
```

A metódusban található utasítások ebben a blokkban helyezkednek el.

---

# 9. Kódblokk osztályban

Az osztály törzsét is kapcsos zárójelek határolják:

```csharp
class Szemely
{
    string nev;
    int eletkor;

    void Kiir()
    {
        Console.WriteLine(nev);
        Console.WriteLine(eletkor);
    }
}
```

Itt többféle blokkot is láthatunk:

```text
class Szemely
│
└── osztály törzse
    │
    └── Kiir()
        │
        └── metódus törzse
```

Fontos azonban, hogy a C# nyelvi terminológiában nem minden `{ }` közötti rész ugyanazt jelenti. A `{ }` egy **blokkot** határol, de az adott blokk szerepe a környezettől függ.

---

# 10. Kódblokk és hatókör

A kódblokkok tehát gyakran **hatókört is létrehoznak**.

Például:

```csharp
int a = 10;

if (a > 5)
{
    int b = 20;

    Console.WriteLine(a);
    Console.WriteLine(b);
}

Console.WriteLine(a);
```

Ez helyes.

Viszont:

```csharp
Console.WriteLine(b);
```

már nem lenne helyes, mert `b` a blokk hatókörén kívül van.

---

# 11. Külső és belső változók

A következő példában jól látható a hatókör:

```csharp
int a = 10;

{
    int b = 20;

    {
        int c = 30;

        Console.WriteLine(a);
        Console.WriteLine(b);
        Console.WriteLine(c);
    }

    Console.WriteLine(a);
    Console.WriteLine(b);
}
```

A legbelső blokkban mindhárom változó elérhető:

```text
a ✓
b ✓
c ✓
```

A középső blokkban:

```text
a ✓
b ✓
c ✗
```

A legkülső blokkban:

```text
a ✓
b ✗
c ✗
```

---

# 12. Miért hasznosak a kódblokkok?

A kódblokkok segítségével:

### 1. Több utasítást csoportosíthatunk

```csharp
if (feltetel)
{
    utasitas1();
    utasitas2();
    utasitas3();
}
```

### 2. Hatókört hozhatunk létre

```csharp
{
    int szam = 10;
}
```

### 3. Átláthatóbbá tehetjük a programot

```csharp
if (felhasznalo != null)
{
    Console.WriteLine(felhasznalo.Nev);
    Console.WriteLine(felhasznalo.Email);
}
```

### 4. Vezérlési szerkezetek törzsét alkothatják

```csharp
for (...)
{
    ...
}
```

```csharp
while (...)
{
    ...
}
```

```csharp
if (...)
{
    ...
}
```

---

# 13. Kódblokkok egymásba ágyazása

Összetett programokban gyakran találkozunk egymásba ágyazott blokkokkal:

```csharp
for (int i = 0; i < 10; i++)
{
    if (i % 2 == 0)
    {
        Console.WriteLine($"{i} páros");

        if (i > 5)
        {
            Console.WriteLine("Nagyobb mint 5");
        }
    }
}
```

Itt:

```text
for blokk
│
└── if blokk
    │
    └── if blokk
```

A blokkok hierarchikusan egymásba ágyazódnak.

---

# 14. Fontos: a `{ }` nem csak vezérlési szerkezethez használható

A blokk nem kizárólag `if`, `for`, `while` stb. után jelenhet meg.

Létrehozhatunk önálló blokkot is:

```csharp
int szam = 10;

{
    int eredmeny = szam * 2;
    Console.WriteLine(eredmeny);
}
```

Ennek egyik gyakorlati haszna, hogy az `eredmeny` változó hatóköre erre a blokkra korlátozódik.

---

# 15. A kódblokk és a pontosvessző kapcsolata

A blokk végét **nem kell pontosvesszővel lezárni**:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív");
}
```

A `Console.WriteLine()` utasítás végén viszont van pontosvessző:

```csharp
Console.WriteLine("Pozitív");
```

Tehát:

```text
{        ← blokk kezdete

utasítás;

utasítás;

}        ← blokk vége
```

---

# 16. Kódblokk és az utasításblokk fogalma

A **kódblokk** és az **utasításblokk** kifejezéseket C# esetén gyakran hasonló értelemben használjuk.

Például:

```csharp
{
    int x = 10;
    x++;
    Console.WriteLine(x);
}
```

Ez egy blokk, amely több utasítást tartalmaz.

Ezért a legegyszerűbb megfogalmazás:

> **A kódblokk egy `{ }` közé zárt utasítássorozat, amelyet a program egy logikai egységként kezel.**

---

# 17. Összefoglaló példa

Nézzünk egy összetettebb példát:

```csharp
int szam = 10;

if (szam > 0)
{
    Console.WriteLine("Pozitív szám.");

    for (int i = 0; i < szam; i++)
    {
        if (i % 2 == 0)
        {
            Console.WriteLine($"{i} páros");
        }
    }
}
else
{
    Console.WriteLine("Nem pozitív szám.");
}
```

Ebben több egymásba ágyazott blokk található:

```text
if blokk
│
├── Console.WriteLine()
│
└── for blokk
    │
    └── if blokk
        │
        └── Console.WriteLine()

else blokk
│
└── Console.WriteLine()
```

Ez jól szemlélteti, hogy a kódblokkok segítségével összetett programlogikát tudunk felépíteni.

---

# Röviden

| Fogalom          | Jelentés                                                 |
| ---------------- | -------------------------------------------------------- |
| `{`              | Blokk kezdete                                            |
| `}`              | Blokk vége                                               |
| Kódblokk         | `{ }` közé zárt utasítások                               |
| Hatókör          | Meghatározza, hol érhető el egy változó                  |
| Beágyazott blokk | Egy másik blokk belsejében található blokk               |
| Blokk törzse     | Például egy `if`, `for` vagy metódus végrehajtandó része |

A legfontosabb összefüggés:

```text
Kódblokk
   ↓
{ utasítások }
   ↓
egy logikai egység
   ↓
gyakran saját hatókörrel
```

---

# Feladatok – megoldás nélkül

### 1. Egyszerű kódblokk

Hozz létre egy önálló kódblokkot, amelyben deklarálsz egy egész számot, majd kiírod az értékét! A blokkon kívül próbáld meg használni a változót, és figyeld meg a fordító hibaüzenetét!

### 2. `if` és kódblokk

Kérj be egy egész számot! Ha a szám pozitív, egy kódblokk segítségével írd ki két különböző `Console.WriteLine()` utasítással, hogy a szám pozitív, és hogy nagyobb nullánál!

### 3. `if-else` blokkok

Készíts programot, amely egy bekért életkor alapján eldönti, hogy a felhasználó nagykorú-e! Használj külön kódblokkot az `if` és az `else` ágban!

### 4. Változók hatóköre

Hozz létre egy külső blokkban egy `a` változót, majd egy belső blokkban egy `b` változót! Vizsgáld meg, hogy a két változó hol érhető el! A programban kommentekkel jelöld, hogy melyik változó melyik blokkból használható!

### 5. Egymásba ágyazott blokkok

Hozz létre három egymásba ágyazott kódblokkot! Mindegyik blokkban hozz létre egy külön változót! Vizsgáld meg, hogy a legbelső, a középső és a legkülső blokkból mely változók érhetők el!

### 6. `for` kódblokkal

Írj `for` ciklust, amely 1-től 10-ig kiírja a számokat! A ciklus törzsében használj legalább három utasítást tartalmazó kódblokkot!

### 7. `while` és hatókör

Készíts `while` ciklust, amelyben egy ciklusváltozó mellett minden iterációban létrehozol egy lokális változót! Vizsgáld meg, hogy ez a változó használható-e a ciklus kódblokkján kívül!

### 8. Összetett blokkok

Készíts olyan programot, amelyben egy `for` cikluson belül egy `if`, azon belül pedig egy újabb kódblokk található! A program jelenítse meg az 1 és 20 közötti páros számokat!

### 9. Blokkok azonosítása

Az alábbi programban keresd meg és számozd meg az összes kódblokkot!

```csharp
int szam = 10;

if (szam > 0)
{
    for (int i = 0; i < szam; i++)
    {
        if (i % 2 == 0)
        {
            Console.WriteLine(i);
        }
    }
}
else
{
    Console.WriteLine("Nem pozitív");
}
```

Határozd meg azt is, hogy melyik blokk melyik vezérlési szerkezethez tartozik!

### 10. Saját összetett program

Készíts egy konzolprogramot, amely bekér egy egész számot, majd:

- `if` segítségével eldönti, hogy pozitív vagy negatív;
- pozitív érték esetén `for` ciklussal kiírja az 1-től a számig terjedő értékeket;
- a cikluson belül egy újabb `if` segítségével csak a páros számokat írja ki;
- minden vezérlési szerkezethez használj kódblokkot;
- figyeld meg és dokumentáld, hogy az egyes blokkok milyen hatókört hoznak létre.
