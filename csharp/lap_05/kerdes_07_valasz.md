# Mit értünk `rekurzió` alatt `C#` esetén?

# A rekurzió C#-ban

A **rekurzió** olyan programozási technika, amikor egy **metódus saját magát hívja meg** egy probléma megoldása érdekében.

Egyszerűen:

> **Egy metódus önmagát hívja meg egy kisebb vagy egyszerűbb részproblémára.**

A rekurziót főleg olyan problémák esetén használjuk, amelyek **önmagukhoz hasonló kisebb problémákra bonthatók**.

---

# 1. A legegyszerűbb rekurzív metódus

Nézzünk egy egyszerű példát:

```csharp
void Szamol(int szam)
{
    if (szam == 0)
    {
        return;
    }

    Console.WriteLine(szam);

    Szamol(szam - 1);
}
```

Meghívás:

```csharp
Szamol(5);
```

Eredmény:

```text
5
4
3
2
1
```

Mi történik?

```text
Szamol(5)
    ↓
Szamol(4)
    ↓
Szamol(3)
    ↓
Szamol(2)
    ↓
Szamol(1)
    ↓
Szamol(0)
```

Amikor elérjük a `0` értéket, a metódus nem hívja meg újra saját magát.

---

# 2. A rekurzió két alapvető része

Egy jól működő rekurzív algoritmusnak általában két fontos része van:

### 1. Báziseset

Ez határozza meg, **mikor kell befejezni a rekurziót**.

Például:

```csharp
if (szam == 0)
{
    return;
}
```

### 2. Rekurzív eset

Itt a metódus **újra meghívja saját magát**, általában egy egyszerűbb problémával.

```csharp
Szamol(szam - 1);
```

Ezért:

```text
rekurzió =
    báziseset
    +
    rekurzív hívás
```

---

# 3. Miért van szükség bázisesetre?

Ha a metódus soha nem hagyná abba saját maga meghívását, akkor a program végtelen rekurzióba kerülne.

Például:

```csharp
void Hibas()
{
    Hibas();
}
```

Ha meghívjuk:

```csharp
Hibas();
```

akkor:

```text
Hibas()
   ↓
Hibas()
   ↓
Hibas()
   ↓
Hibas()
   ↓
...
```

A metódus soha nem ér véget.

Ennek következtében előbb-utóbb **stack overflow** következik be.

---

# 4. Mi az a stack overflow?

Minden metódushívásnak szüksége van memóriára a **hívási veremben (call stack)**.

Ha egy metódus újra és újra meghívja saját magát, minden újabb hívás újabb helyet foglal a veremben.

Például:

```text
Szamol(5)
Szamol(4)
Szamol(3)
Szamol(2)
Szamol(1)
Szamol(0)
```

Ezek egymásra kerülnek a call stackben.

Ha túl sok hívás történik, a rendelkezésre álló stack megtelik, és a program `StackOverflowException` kivételbe futhat.

---

# 5. A faktoriális klasszikus rekurzív példája

A matematikai faktoriális:

```text
5! = 5 × 4 × 3 × 2 × 1
```

Tehát:

```text
5! = 120
```

A faktoriális rekurzívan így definiálható:

```text
n! = n × (n-1)!
```

A báziseset:

```text
0! = 1
```

C#-ban:

```csharp
long Faktorialis(int n)
{
    if (n == 0)
    {
        return 1;
    }

    return n * Faktorialis(n - 1);
}
```

Használata:

```csharp
Console.WriteLine(Faktorialis(5));
```

Eredmény:

```text
120
```

---

# 6. Mi történik a `Faktorialis(5)` hívásakor?

A hívások:

```text
Faktorialis(5)
↓
5 × Faktorialis(4)
↓
5 × 4 × Faktorialis(3)
↓
5 × 4 × 3 × Faktorialis(2)
↓
5 × 4 × 3 × 2 × Faktorialis(1)
↓
5 × 4 × 3 × 2 × 1 × Faktorialis(0)
```

A `Faktorialis(0)` eredménye `1`.

Ezután a hívások visszafelé értékelődnek ki:

```text
Faktorialis(0) = 1
Faktorialis(1) = 1
Faktorialis(2) = 2
Faktorialis(3) = 6
Faktorialis(4) = 24
Faktorialis(5) = 120
```

Ez nagyon jól szemlélteti a rekurzió működését.

---

# 7. Rekurzió és ciklus

Sok rekurzív algoritmus ciklussal is megvalósítható.

A faktoriális például:

### Rekurzívan

```csharp
long Faktorialis(int n)
{
    if (n == 0)
        return 1;

    return n * Faktorialis(n - 1);
}
```

### Ciklussal

```csharp
long Faktorialis(int n)
{
    long eredmeny = 1;

    for (int i = 1; i <= n; i++)
    {
        eredmeny *= i;
    }

    return eredmeny;
}
```

Mindkettő ugyanazt az eredményt adja.

Ezért fontos:

> **A rekurzió nem minden esetben jobb, mint egy ciklus.**

---

# 8. Mikor érdemes rekurziót használni?

A rekurzió különösen hasznos olyan problémák esetén, amelyek természetes módon rekurzívak.

Például:

- fa struktúrák bejárása;
- mappastruktúrák feldolgozása;
- gráfok bizonyos bejárásai;
- matematikai algoritmusok;
- oszd meg és uralkodj algoritmusok;
- kombinatorikai problémák;
- backtracking algoritmusok;
- keresési problémák.

---

# 9. Fájl- és mappastruktúra

Egy könyvtár tartalmazhat fájlokat és további könyvtárakat:

```text
Projekt
├── dokumentum.txt
├── kep.jpg
├── src
│   ├── Program.cs
│   └── Models
│       └── Book.cs
└── images
    ├── a.jpg
    └── b.jpg
```

Ezt természetesen lehet rekurzívan feldolgozni.

Egy mappa feldolgozása:

```text
mappa feldolgozása
    ↓
fájlok feldolgozása
    ↓
almappák feldolgozása
    ↓
    minden almappára újra
    ↓
        mappa feldolgozása
```

Ez pontosan olyan probléma, amelyre jól illeszkedik a rekurzió.

---

# 10. Rekurzív mappa-bejárás C#-ban

Egyszerű példa:

```csharp
void MappaBejaras(string utvonal)
{
    foreach (string fajl in Directory.GetFiles(utvonal))
    {
        Console.WriteLine(fajl);
    }

    foreach (string mappa in Directory.GetDirectories(utvonal))
    {
        MappaBejaras(mappa);
    }
}
```

A metódus:

1. kiírja az aktuális mappa fájljait;
2. megkeresi az almappákat;
3. minden almappára meghívja saját magát.

---

# 11. Rekurzív gondolkodás

A rekurzív problémamegoldás során általában ezt a kérdést tesszük fel:

> **Hogyan tudom ugyanazt a problémát egy kisebb változatára visszavezetni?**

Például a faktoriálisnál:

```text
5!
```

helyett megoldjuk:

```text
5 × 4!
```

A `4!` helyett:

```text
4 × 3!
```

és így tovább.

A probléma egyre kisebb lesz:

```text
5!
↓
4!
↓
3!
↓
2!
↓
1!
↓
0!
```

A `0!` a báziseset.

---

# 12. Rekurzív számösszegzés

Készíthetünk metódust, amely kiszámítja az `1` és `n` közötti számok összegét:

```csharp
int Osszeg(int n)
{
    if (n == 0)
        return 0;

    return n + Osszeg(n - 1);
}
```

Például:

```csharp
Console.WriteLine(Osszeg(5));
```

A háttérben:

```text
5 + 4 + 3 + 2 + 1 + 0
```

Eredmény:

```text
15
```

---

# 13. Rekurzív visszaszámlálás

Egy másik egyszerű példa:

```csharp
void Visszaszamlalas(int n)
{
    if (n == 0)
        return;

    Console.WriteLine(n);

    Visszaszamlalas(n - 1);
}
```

Meghívás:

```csharp
Visszaszamlalas(5);
```

Eredmény:

```text
5
4
3
2
1
```

---

# 14. A sorrend nagyon fontos

Nézzük ezt:

```csharp
void Szamol(int n)
{
    if (n == 0)
        return;

    Console.WriteLine(n);

    Szamol(n - 1);
}
```

Eredmény:

```text
5
4
3
2
1
```

Ha viszont a kiírást a rekurzív hívás **után** tesszük:

```csharp
void Szamol(int n)
{
    if (n == 0)
        return;

    Szamol(n - 1);

    Console.WriteLine(n);
}
```

akkor:

```text
1
2
3
4
5
```

Ez azért történik, mert a program először lemegy a rekurzió legaljára, majd a visszatéréskor hajtja végre a `Console.WriteLine()` utasításokat.

---

# 15. Fibonacci-sorozat

A rekurzió egyik híres példája a Fibonacci-sorozat.

A sorozat:

```text
0, 1, 1, 2, 3, 5, 8, 13, 21, ...
```

A szabály:

```text
F(n) = F(n-1) + F(n-2)
```

Egyszerű rekurzív megvalósítása:

```csharp
int Fibonacci(int n)
{
    if (n <= 1)
        return n;

    return Fibonacci(n - 1) + Fibonacci(n - 2);
}
```

Például:

```csharp
Console.WriteLine(Fibonacci(7));
```

Eredmény:

```text
13
```

---

# 16. A Fibonacci-példa problémája

A fenti megoldás jól szemlélteti a rekurziót, de nagy `n` értékeknél **nagyon lassú**.

Ennek oka, hogy ugyanazokat a részproblémákat sokszor újra kiszámolja.

Például:

```text
Fibonacci(5)
├── Fibonacci(4)
│   ├── Fibonacci(3)
│   └── Fibonacci(2)
└── Fibonacci(3)
    ├── Fibonacci(2)
    └── Fibonacci(1)
```

A `Fibonacci(3)` például többször is kiszámításra kerül.

Ezért a rekurzív megoldás nem automatikusan hatékony megoldás.

---

# 17. Rekurzió paraméterrel

A rekurzív metódus általában valamilyen paramétert módosít.

Például:

```csharp
void Kiir(int n)
{
    if (n == 0)
        return;

    Console.WriteLine(n);

    Kiir(n - 1);
}
```

A paraméter:

```text
5
4
3
2
1
0
```

egyre közelebb kerül a bázisesethez.

Ez nagyon fontos:

> A rekurzív hívásnak általában közelednie kell a bázisesethez.

---

# 18. Mi történik, ha nem közeledünk a bázisesethez?

Hibás:

```csharp
void Hibas(int n)
{
    if (n == 0)
        return;

    Hibas(n + 1);
}
```

Ha:

```csharp
Hibas(1);
```

akkor:

```text
1
2
3
4
5
6
...
```

A `0` soha nem érhető el.

Ez végtelen rekurzióhoz vezethet.

---

# 19. Rekurzió `string` feldolgozására

A rekurzió szövegek feldolgozására is használható.

Például egy karakterlánc visszafelé történő kiírása:

```csharp
void Visszafele(string szoveg, int index)
{
    if (index < 0)
        return;

    Console.Write(szoveg[index]);

    Visszafele(szoveg, index - 1);
}
```

Használat:

```csharp
string szoveg = "CSharp";

Visszafele(szoveg, szoveg.Length - 1);
```

Eredmény:

```text
prahSC
```

---

# 20. Rekurzió előnyei és hátrányai

### Előnyök

- bizonyos problémák természetes módon megfogalmazhatók vele;
- fa- és hierarchikus adatszerkezeteknél különösen hasznos;
- egyes algoritmusok kódja egyszerűbb és áttekinthetőbb lehet;
- jól illeszkedik az oszd meg és uralkodj típusú algoritmusokhoz.

### Hátrányok

- nagy mélység esetén stack overflow történhet;
- gyakran több memóriát használ, mint egy ciklus;
- egy rosszul megírt rekurzió végtelenül futhat;
- bizonyos algoritmusoknál jelentősen lassabb lehet;
- néha egy egyszerű ciklus jobb és hatékonyabb megoldás.

---

# 21. Rekurzió vagy ciklus?

Nem minden ciklusos feladatot érdemes rekurzívan megoldani.

Például:

```csharp
int Osszeg = 0;

for (int i = 1; i <= 100; i++)
{
    Osszeg += i;
}
```

egyszerűbb, mint rekurzívan:

```csharp
int Osszeg(int n)
{
    if (n == 0)
        return 0;

    return n + Osszeg(n - 1);
}
```

A rekurzió akkor válik igazán érdekessé, amikor a probléma szerkezete maga is rekurzív.

---

# 22. A rekurzió három fontos kérdése

Amikor rekurzív metódust írunk, három dolgot érdemes meghatározni:

### 1. Mi a báziseset?

```csharp
if (n == 0)
    return;
```

### 2. Mi a kisebb részprobléma?

```csharp
n - 1
```

### 3. Hogyan jutunk el a bázisesethez?

Például:

```text
5 → 4 → 3 → 2 → 1 → 0
```

Ha ezekre nincs megfelelő válaszunk, könnyen hibás rekurzív algoritmust írhatunk.

---

# Összefoglalás

A **rekurzió** olyan programozási technika, amikor egy metódus **saját magát hívja meg**.

Egy tipikus rekurzív metódus:

```csharp
int Muvelet(int n)
{
    if (báziseset)
        return eredmény;

    return ... Muvelet(kisebb_probléma);
}
```

A rekurzió két legfontosabb eleme:

- **báziseset** → megállítja a rekurziót;
- **rekurzív hívás** → a metódus újra meghívja saját magát.

A legfontosabb gondolat:

> **A rekurzív megoldás egy problémát ugyanannak a problémának egy kisebb változatára vezet vissza.**

A rekurziót különösen érdemes megtanulni **fa-, könyvtár- és hierarchikus adatszerkezetek**, valamint **keresési, kombinatorikai és algoritmikai problémák** kapcsán.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Visszaszámlálás

Írj rekurzív metódust, amely egy pozitív egész számot kap paraméterként, és kiírja a számokat attól az értéktől `1`-ig.

Például `5` esetén:

```text
5
4
3
2
1
```

---

## 2. Növekvő számlálás

Írj rekurzív metódust, amely `1`-től egy megadott `n` értékig írja ki a számokat.

---

## 3. Számok összege

Írj rekurzív metódust, amely kiszámítja az `1` és `n` közötti egész számok összegét.

---

## 4. Faktoriális

Írj rekurzív metódust egy egész szám faktoriálisának kiszámítására.

Például:

```text
5! = 120
```

---

## 5. Hatványozás

Írj rekurzív metódust, amely kiszámítja:

```text
alap^kitevő
```

értékét.

A megoldásban ne használj `Math.Pow()` metódust.

---

## 6. Fibonacci

Írj rekurzív metódust a Fibonacci-sorozat `n`-edik elemének meghatározására.

---

## 7. Tömb elemeinek összege

Készíts egy egész számokat tartalmazó tömböt.

Írj rekurzív metódust, amely kiszámítja a tömb elemeinek összegét.

---

## 8. Tömb maximuma

Írj rekurzív metódust, amely egy egész számokat tartalmazó tömbben meghatározza a legnagyobb értéket.

---

## 9. Tömb minimuma

Az előző feladat mintájára készíts rekurzív metódust, amely meghatározza a legkisebb értéket.

---

## 10. Karakterlánc visszafelé

Írj rekurzív metódust, amely egy `string` karaktereit fordított sorrendben írja ki.

Például:

```text
CSharp
```

eredménye:

```text
prahSC
```

---

## 11. Karakterek száma

Írj rekurzív metódust, amely megszámolja egy szöveg karaktereinek számát.

A megoldásban ne használd közvetlenül a `Length` tulajdonságot a végeredmény meghatározására.

---

## 12. Magánhangzók száma

Írj rekurzív metódust, amely megszámolja, hogy egy szövegben hány magánhangzó található.

---

## 13. Számjegyek száma

Írj rekurzív metódust, amely meghatározza, hogy egy pozitív egész szám hány számjegyből áll.

Például:

```text
123456 → 6
```

---

## 14. Számjegyek összege

Írj rekurzív metódust, amely egy egész szám számjegyeinek összegét határozza meg.

Például:

```text
12345 → 15
```

---

## 15. Palindrom vizsgálata

Írj rekurzív metódust, amely eldönti egy szövegről, hogy palindrom-e.

Például:

```text
görög
```

A program vegye figyelembe a kis- és nagybetűket is megfelelően.

---

## 16. Legnagyobb közös osztó

Valósítsd meg rekurzívan az **Euklideszi algoritmust**, amellyel két pozitív egész szám legnagyobb közös osztója határozható meg.

Például:

```text
24 és 36 → 12
```

---

## 17. Bináris számrendszer

Írj rekurzív metódust, amely egy pozitív egész számot bináris formában ír ki.

Például:

```text
10 → 1010
```

---

## 18. Könyvtárstruktúra bejárása

Készíts programot, amely rekurzió segítségével bejár egy megadott könyvtárat.

A program írja ki:

- a fájlok nevét;
- az alkönyvtárakat;
- az alkönyvtárakban található fájlokat is.

---

## 19. Beágyazott tömb keresése

Készíts egy olyan adatszerkezetet, amelyben további adatszerkezetek találhatók.

Írj rekurzív algoritmust, amely megkeres egy megadott számot, bárhol is legyen az adatszerkezetben.

---

## 20. Komplex feladat – labirintus

Készíts egy egyszerű kétdimenziós labirintust tömb segítségével.

A programban:

- legyen kezdőpont;
- legyen célpont;
- legyenek járható és nem járható mezők;
- rekurzív algoritmus segítségével keresd meg, hogy van-e út a kezdőponttól a célig.

A program jelezze:

```text
Van út.
```

vagy:

```text
Nincs út.
```

A feladat célja a **rekurzió, a kétdimenziós tömbök és a visszalépéses keresés (backtracking)** együttes gyakorlása.
