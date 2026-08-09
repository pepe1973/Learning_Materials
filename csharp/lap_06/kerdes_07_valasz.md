# Mi lehet tudni a `tömbökről` `C#` esetén?

# Tömbök C# esetén

A **tömb (array)** olyan adatszerkezet, amelyben **azonos típusú értékek több elemét** tudjuk egyetlen változóban tárolni.

Például ha öt egész számot szeretnénk tárolni, nem szükséges öt külön változó:

```csharp
int szam1 = 10;
int szam2 = 20;
int szam3 = 30;
int szam4 = 40;
int szam5 = 50;
```

Helyette használhatunk tömböt:

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };
```

A tömb elemei **indexekkel** érhetők el.

---

## 1. Tömb létrehozása

A leggyakoribb forma:

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };
```

Itt:

- `int` → az elemek típusa;
- `[]` → tömböt jelent;
- `szamok` → a tömb változóneve;
- `{ ... }` → a tömb elemei.

A tömb tehát öt `int` értéket tartalmaz.

---

## 2. A tömb indexelése

A C# tömbjeinek indexelése **0-tól kezdődik**.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };
```

Az elemek:

```text
index:     0   1   2   3   4
           ↓   ↓   ↓   ↓   ↓
érték:    10  20  30  40  50
```

Például:

```csharp
Console.WriteLine(szamok[0]);
```

eredménye:

```text
10
```

A második elem:

```csharp
Console.WriteLine(szamok[1]);
```

eredménye:

```text
20
```

Az utolsó:

```csharp
Console.WriteLine(szamok[4]);
```

eredménye:

```text
50
```

---

## 3. Elem módosítása

A tömb elemeit index segítségével módosíthatjuk.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

szamok[2] = 100;
```

A tömb ezután:

```text
10  20  100  40  50
```

Az eredeti `30` helyére `100` került.

---

## 4. Tömb létrehozása megadott mérettel

Nem kötelező azonnal megadni az elemeket.

```csharp
int[] szamok = new int[5];
```

Ez egy **5 elemű `int` tömböt** hoz létre.

Kezdetben az elemek értéke:

```text
0  0  0  0  0
```

Ezután értékeket adhatunk nekik:

```csharp
szamok[0] = 10;
szamok[1] = 20;
szamok[2] = 30;
szamok[3] = 40;
szamok[4] = 50;
```

---

## 5. Tömb inicializálása

A következő három megoldás lényegében ugyanazt a tömböt hozza létre.

### Típus megadásával

```csharp
int[] szamok = new int[] { 10, 20, 30 };
```

### Rövidebb formában

```csharp
int[] szamok = { 10, 20, 30 };
```

### `new` és méret megadásával

```csharp
int[] szamok = new int[3];

szamok[0] = 10;
szamok[1] = 20;
szamok[2] = 30;
```

---

# 6. A `Length` tulajdonság

A tömb elemszámát a `Length` tulajdonsággal kérhetjük le.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

Console.WriteLine(szamok.Length);
```

Eredmény:

```text
5
```

Nagyon gyakran használjuk ciklusokban:

```csharp
for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

Ez azért jobb, mint kézzel megadni az `5` értéket, mert így a kód akkor is működik, ha a tömb mérete megváltozik.

---

# 7. Tömb bejárása `for` ciklussal

Az egyik legfontosabb tömbkezelési művelet.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

A ciklusváltozó (`i`) egyben a tömb indexe.

```text
i = 0 → szamok[0]
i = 1 → szamok[1]
i = 2 → szamok[2]
...
```

---

# 8. Tömb bejárása `foreach` ciklussal

Ha nincs szükségünk az indexre, általában egyszerűbb a `foreach`.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

Itt a `szam` mindig az aktuális elem értékét tartalmazza.

### `for`

```csharp
for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

### `foreach`

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

A `for` akkor különösen hasznos, ha az **indexre is szükségünk van**.

---

# 9. Tömbök különböző típusokkal

A tömbök nem csak `int` értékeket tárolhatnak.

### `double`

```csharp
double[] arak = { 12.5, 25.8, 99.9 };
```

### `string`

```csharp
string[] nevek =
{
    "Péter",
    "János",
    "Anna"
};
```

### `bool`

```csharp
bool[] eredmenyek =
{
    true,
    false,
    true
};
```

### `char`

```csharp
char[] betuk =
{
    'A',
    'B',
    'C'
};
```

A lényeg, hogy egy tömb elemei alapvetően **azonos típusúak**.

---

# 10. Tömb és `var`

Tömb inicializálásakor használható a `var` is:

```csharp
var szamok = new int[] { 10, 20, 30 };
```

A fordító ebből tudja, hogy:

```csharp
szamok
```

típusa:

```csharp
int[]
```

Az egyszerű inicializálásnál:

```csharp
var szamok = new[] { 10, 20, 30 };
```

a fordító szintén kikövetkezteti az `int[]` típust.

---

# 11. Tömbök referencia típusok

A C#-ban a tömbök **referencia típusok**, még akkor is, ha értéktípusokat, például `int`-eket tárolnak.

Ez fontos különbség.

```csharp
int[] a = { 10, 20, 30 };
int[] b = a;
```

Ilyenkor nem készül egy teljesen új tömb.

Az `a` és `b` ugyanarra a tömbobjektumra hivatkozik.

```text
a ──────┐
        ├──> [10, 20, 30]
b ──────┘
```

Ezért:

```csharp
b[0] = 100;
```

után:

```csharp
Console.WriteLine(a[0]);
```

eredménye:

```text
100
```

---

# 12. Tömb másolása

Ha valóban külön tömböt szeretnénk létrehozni, másolnunk kell az elemeket.

Erre például használható az:

```csharp
Array.Copy()
```

Például:

```csharp
int[] eredeti = { 10, 20, 30 };

int[] masolat = new int[eredeti.Length];

Array.Copy(eredeti, masolat, eredeti.Length);
```

Ekkor két külön tömbünk van.

---

# 13. `Array.Copy()`

Az `Array.Copy()` egy tömb elemeinek másolására használható.

```csharp
int[] forras = { 10, 20, 30, 40, 50 };
int[] cel = new int[5];

Array.Copy(forras, cel, 5);
```

A `cel` tartalma:

```text
10 20 30 40 50
```

Részleges másolásra is használható.

---

# 14. `Array.Sort()`

A tömb elemeinek rendezésére használható.

```csharp
int[] szamok = { 50, 10, 40, 20, 30 };

Array.Sort(szamok);
```

Eredmény:

```text
10 20 30 40 50
```

Az `Array.Sort()` **módosítja az eredeti tömböt**.

---

# 15. `Array.Reverse()`

Megfordítja a tömb elemeinek sorrendjét.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

Array.Reverse(szamok);
```

Eredmény:

```text
50 40 30 20 10
```

---

# 16. `Array.IndexOf()`

Megkeresi egy elem első előfordulásának indexét.

```csharp
int[] szamok = { 10, 20, 30, 20, 40 };

int index = Array.IndexOf(szamok, 20);

Console.WriteLine(index);
```

Eredmény:

```text
1
```

Ha nem találja az elemet, az eredmény:

```text
-1
```

---

# 17. `Array.LastIndexOf()`

Az elem **utolsó előfordulását** keresi.

```csharp
int[] szamok = { 10, 20, 30, 20, 40 };

int index = Array.LastIndexOf(szamok, 20);

Console.WriteLine(index);
```

Eredmény:

```text
3
```

---

# 18. `Array.Clear()`

A tömb megadott elemeit alapértékre állítja.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

Array.Clear(szamok, 1, 2);
```

Az eredmény:

```text
10  0  0  40  50
```

A paraméterek:

```csharp
Array.Clear(tömb, kezdőIndex, darabszám);
```

---

# 19. `Array.Exists()`

Megvizsgálhatjuk, hogy létezik-e a tömbben olyan elem, amely megfelel egy feltételnek.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

bool van =
    Array.Exists(szamok, szam => szam > 40);
```

Az eredmény:

```text
true
```

Itt már egy **lambda kifejezést** használunk:

```csharp
szam => szam > 40
```

---

# 20. `Array.Find()`

Megkeresi az első olyan elemet, amely megfelel a feltételnek.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

int eredmeny =
    Array.Find(szamok, szam => szam > 25);
```

Az eredmény:

```text
30
```

---

# 21. `Array.FindAll()`

Az összes megfelelő elemet megkeresi.

```csharp
int[] szamok =
{
    10, 20, 30, 40, 50, 60
};

int[] eredmeny =
    Array.FindAll(szamok, szam => szam > 30);
```

Az eredmény:

```text
40 50 60
```

---

# 22. Tömb feltöltése

A `for` ciklussal egyszerűen feltölthetjük a tömböt.

```csharp
int[] szamok = new int[10];

for (int i = 0; i < szamok.Length; i++)
{
    szamok[i] = i + 1;
}
```

A tömb:

```text
1 2 3 4 5 6 7 8 9 10
```

---

# 23. Felhasználói adatok tömbben

Például bekérhetünk öt számot:

```csharp
int[] szamok = new int[5];

for (int i = 0; i < szamok.Length; i++)
{
    Console.Write("Adj meg egy számot: ");
    szamok[i] = int.Parse(Console.ReadLine());
}
```

Ezután feldolgozhatjuk a tömböt.

---

# 24. Összegzés

Például egy tömb elemeinek összegét:

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

int osszeg = 0;

foreach (int szam in szamok)
{
    osszeg += szam;
}

Console.WriteLine(osszeg);
```

Eredmény:

```text
150
```

---

# 25. Minimum és maximum

LINQ nélkül:

```csharp
int[] szamok = { 15, 8, 42, 3, 27 };

int min = szamok[0];
int max = szamok[0];

foreach (int szam in szamok)
{
    if (szam < min)
        min = szam;

    if (szam > max)
        max = szam;
}
```

Modern C#-ban LINQ segítségével egyszerűbben is:

```csharp
using System.Linq;

int min = szamok.Min();
int max = szamok.Max();
```

---

# 26. Tömb átlaga

LINQ segítségével:

```csharp
using System.Linq;

int[] szamok = { 10, 20, 30, 40, 50 };

double atlag = szamok.Average();
```

Az eredmény:

```text
30
```

---

# 27. Egydimenziós tömb

Az eddigi példák **egydimenziós tömbök** voltak.

Például:

```csharp
int[] szamok = { 10, 20, 30, 40 };
```

Ezt úgy képzelhetjük el, mint egy sort:

```text
[10] [20] [30] [40]
 0    1    2    3
```

---

# 28. Kétdimenziós tömb

A C# támogat kétdimenziós tömböket is.

```csharp
int[,] matrix =
{
    { 1, 2, 3 },
    { 4, 5, 6 }
};
```

Ez két sorból és három oszlopból áll:

```text
1  2  3
4  5  6
```

Az első elem:

```csharp
matrix[0, 0]
```

Az eredmény:

```text
1
```

A `6`:

```csharp
matrix[1, 2]
```

---

# 29. Kétdimenziós tömb bejárása

Két ciklusra van szükség:

```csharp
int[,] matrix =
{
    { 1, 2, 3 },
    { 4, 5, 6 }
};

for (int i = 0; i < matrix.GetLength(0); i++)
{
    for (int j = 0; j < matrix.GetLength(1); j++)
    {
        Console.Write(matrix[i, j] + " ");
    }

    Console.WriteLine();
}
```

Eredmény:

```text
1 2 3
4 5 6
```

A `GetLength(0)` a sorok, a `GetLength(1)` az oszlopok számát adja.

---

# 30. Tömbök tömbje – jagged array

A C#-ban létezik úgynevezett **jagged array**, vagyis tömbökből álló tömb.

```csharp
int[][] szamok =
{
    new int[] { 1, 2 },
    new int[] { 3, 4, 5 },
    new int[] { 6, 7, 8, 9 }
};
```

Itt a sorok hossza eltérő lehet:

```text
1 2
3 4 5
6 7 8 9
```

Ez különbözik a `[,]` kétdimenziós tömbtől.

---

# 31. Tömb és `List<T>` különbsége

Nagyon fontos különbség:

| Tömb (`T[]`)                   | Lista (`List<T>`)                    |
| ------------------------------ | ------------------------------------ |
| Mérete létrehozás után fix     | Mérete dinamikusan változhat         |
| `int[]`                        | `List<int>`                          |
| Gyors elemelérés index alapján | Szintén gyors indexelés              |
| Egyszerű adatszerkezet         | Több kényelmi művelet                |
| Hagyományos alapadatszerkezet  | Dinamikus adathalmazhoz gyakran jobb |

Például:

```csharp
int[] szamok = new int[5];
```

létrehozás után nem tudjuk egyszerűen hat eleművé tenni.

Ezzel szemben:

```csharp
List<int> szamok = new List<int>();

szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

a lista mérete automatikusan növekedhet.

---

# 32. A tömb legfontosabb jellemzői

Érdemes megjegyezni:

1. **Azonos típusú elemeket tárol.**
2. **Indexelése 0-tól kezdődik.**
3. **A mérete létrehozás után fix.**
4. **Referencia típus.**
5. A `Length` adja meg az elemszámot.
6. `for` és `foreach` segítségével könnyen bejárható.
7. Többdimenziós tömbök is létrehozhatók.
8. Tömbök tömbje (`jagged array`) is használható.
9. Az `Array` osztály számos hasznos műveletet biztosít.
10. Dinamikusan változó mérethez gyakran célszerűbb a `List<T>` használata.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Öt egész szám

Hozz létre egy öt egész számot tartalmazó tömböt, majd jelenítsd meg az összes elemét `for` ciklussal.

---

## 2. `foreach`

Hozz létre egy `string` tömböt öt gyümölcs nevével.

A `foreach` segítségével írd ki az összes elemet.

---

## 3. Tömb feltöltése

Hozz létre egy 10 elemű `int` tömböt, majd `for` ciklus segítségével töltsd fel az 1 és 10 közötti számokkal.

---

## 4. Páros számok

Hozz létre egy tömböt, amely az 1 és 100 közötti páros számokat tartalmazza.

A tömb méretét ne kézzel töltsd fel értékekkel, hanem ciklus segítségével állítsd elő.

---

## 5. Összeg

Hozz létre egy egész számokat tartalmazó tömböt.

Számítsd ki és jelenítsd meg az elemek összegét.

---

## 6. Átlag

Hozz létre egy `double` tömböt legalább öt számmal.

Számítsd ki az elemek átlagát.

---

## 7. Minimum és maximum

Hozz létre egy egész számokat tartalmazó tömböt.

Keresd meg benne a legkisebb és a legnagyobb értéket.

A feladatot először **LINQ használata nélkül** oldd meg.

---

## 8. Megadott érték keresése

Hozz létre egy tömböt legalább 10 egész számmal.

Kérj be a felhasználótól egy számot, majd vizsgáld meg, hogy szerepel-e a tömbben.

---

## 9. Index keresése

Hozz létre egy egész számokat tartalmazó tömböt.

Kérj be egy számot, majd az `Array.IndexOf()` segítségével keresd meg az első előfordulásának indexét.

---

## 10. Rendezés

Hozz létre egy rendezetlen egész számokat tartalmazó tömböt.

Az `Array.Sort()` segítségével rendezd növekvő sorrendbe, majd jelenítsd meg.

---

## 11. Fordított sorrend

Hozz létre egy egész számokat tartalmazó tömböt.

Az `Array.Reverse()` segítségével fordítsd meg az elemek sorrendjét.

---

## 12. Tömb másolása

Hozz létre egy tömböt.

Készíts róla egy teljesen különálló másolatot az `Array.Copy()` segítségével.

Módosítsd a másolat egyik elemét, majd ellenőrizd, hogy az eredeti tömb nem változott-e.

---

## 13. Számok bekérése

Kérj be a felhasználótól 10 egész számot.

Tárold őket egy tömbben, majd jelenítsd meg:

- az összegüket;
- átlagukat;
- minimumukat;
- maximumukat.

---

## 14. Páratlan számok

Hozz létre egy tömböt 20 egész számmal.

Jelenítsd meg csak a páratlan értékeket.

---

## 15. Pozitív és negatív számok

Hozz létre egy tömböt pozitív és negatív számokkal.

Számold meg, hogy hány:

- pozitív;
- negatív;
- nulla

található benne.

---

## 16. Kétdimenziós tömb

Hozz létre egy `3 × 3` méretű kétdimenziós `int` tömböt.

Töltsd fel az 1 és 9 közötti számokkal, majd jelenítsd meg mátrix formájában.

---

## 17. Mátrix összege

Hozz létre egy `3 × 3` méretű kétdimenziós tömböt.

Számítsd ki az összes elem összegét.

---

## 18. Jagged array

Hozz létre egy három sorból álló jagged array-t, amelyben:

- az első sor 3 elemű;
- a második 5 elemű;
- a harmadik 2 elemű.

Töltsd fel értékekkel, majd jelenítsd meg az összes elemet.

---

## 19. Második legnagyobb elem

Hozz létre egy egész számokat tartalmazó tömböt.

Keresd meg benne a **második legnagyobb különböző értéket**.

A feladatot LINQ nélkül oldd meg.

---

## 20. Komplex feladat – osztályzatok

Készíts programot egy tanuló osztályzatainak feldolgozására.

A program:

1. kérjen be 10 osztályzatot;
2. tárolja őket egy `int` tömbben;
3. jelenítse meg az összes osztályzatot;
4. számítsa ki az átlagot;
5. keresse meg a legjobb osztályzatot;
6. keresse meg a legrosszabb osztályzatot;
7. számolja meg az elégtelen osztályzatokat;
8. számolja meg az ötösöket;
9. döntse el, hogy van-e elégtelen osztályzat;
10. jelenítse meg az eredményeket egy jól formázott összefoglalóban.
