# Melyek a `legfontosabb metódusai` a `tömböknek` `C#` esetén?

A C# tömbök (`T[]`) kezelésénél a legtöbb hasznos műveletet az **`System.Array` osztály statikus metódusai**, illetve újabb C#-ban gyakran **LINQ metódusok** biztosítják. Az alábbiakban a legfontosabbakat érdemes megtanulni.

# A tömbök legfontosabb metódusai C# esetén

## 1. `Array.Sort()`

A tömb elemeit **növekvő sorrendbe rendezi**.

```csharp
int[] szamok = { 50, 10, 40, 20, 30 };

Array.Sort(szamok);

foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

Eredmény:

```text
10
20
30
40
50
```

Fontos, hogy az `Array.Sort()` az **eredeti tömböt módosítja**.

---

## 2. `Array.Reverse()`

Megfordítja a tömb elemeinek sorrendjét.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

Array.Reverse(szamok);
```

A tömb:

```text
50 40 30 20 10
```

Ez szintén **módosítja az eredeti tömböt**.

Ha előtte rendezzük a tömböt:

```csharp
Array.Sort(szamok);
Array.Reverse(szamok);
```

akkor csökkenő sorrendet kapunk.

---

# 3. `Array.IndexOf()`

Megkeresi egy érték **első előfordulásának indexét**.

```csharp
int[] szamok = { 10, 20, 30, 20, 40 };

int index = Array.IndexOf(szamok, 20);

Console.WriteLine(index);
```

Eredmény:

```text
1
```

Mivel a `20` először az `1` indexen található.

Ha az érték nem található:

```csharp
int index = Array.IndexOf(szamok, 100);
```

eredménye:

```text
-1
```

---

# 4. `Array.LastIndexOf()`

Az érték **utolsó előfordulásának indexét** keresi.

```csharp
int[] szamok = { 10, 20, 30, 20, 40 };

int index = Array.LastIndexOf(szamok, 20);

Console.WriteLine(index);
```

Eredmény:

```text
3
```

A `20` ugyanis a `3` indexen is megtalálható.

---

# 5. `Array.Copy()`

Egy tömb elemeinek **másolására** használható.

```csharp
int[] eredeti = { 10, 20, 30, 40, 50 };
int[] masolat = new int[5];

Array.Copy(eredeti, masolat, eredeti.Length);
```

Ezután két külön tömbünk van.

```text
eredeti  → 10 20 30 40 50
masolat  → 10 20 30 40 50
```

Ha:

```csharp
masolat[0] = 100;
```

akkor:

```text
eredeti  → 10 20 30 40 50
masolat  → 100 20 30 40 50
```

---

# 6. `Array.Clear()`

A tömb megadott elemeit **alapértékre állítja**.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

Array.Clear(szamok, 1, 2);
```

A tömb:

```text
10 0 0 40 50
```

A szintaxis:

```csharp
Array.Clear(tömb, kezdőIndex, darabszám);
```

Például:

```csharp
Array.Clear(szamok, 2, 1);
```

csak a `2` indexű elemet törli az alapértékre.

`int` esetén ez `0`.

`string` esetén `null`.

`bool` esetén `false`.

---

# 7. `Array.Exists()`

Megvizsgálja, hogy van-e a tömbben olyan elem, amely megfelel egy feltételnek.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

bool eredmeny =
    Array.Exists(szamok, szam => szam > 40);

Console.WriteLine(eredmeny);
```

Eredmény:

```text
True
```

A:

```csharp
szam => szam > 40
```

egy **lambda kifejezés**.

Jelentése:

> Van olyan elem, amely nagyobb 40-nél?

---

# 8. `Array.Find()`

Megkeresi az **első olyan elemet**, amely megfelel egy feltételnek.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

int eredmeny =
    Array.Find(szamok, szam => szam > 25);

Console.WriteLine(eredmeny);
```

Eredmény:

```text
30
```

A `30` az első olyan elem, amely nagyobb 25-nél.

---

# 9. `Array.FindLast()`

Az utolsó megfelelő elemet keresi meg.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

int eredmeny =
    Array.FindLast(szamok, szam => szam > 25);

Console.WriteLine(eredmeny);
```

Eredmény:

```text
50
```

---

# 10. `Array.FindAll()`

Az összes olyan elemet visszaadja, amely megfelel a feltételnek.

```csharp
int[] szamok =
{
    10, 20, 30, 40, 50
};

int[] eredmeny =
    Array.FindAll(szamok, szam => szam > 25);
```

Az `eredmeny` tartalma:

```text
30 40 50
```

Fontos: az eredmény **új tömb**.

---

# 11. `Array.Exists()` és `Array.FindAll()` különbsége

Ez gyakran okoz félreértést.

### `Exists()`

Csak azt kérdezi:

> Van ilyen elem?

```csharp
bool van =
    Array.Exists(szamok, szam => szam > 40);
```

Eredmény:

```text
True
```

### `FindAll()`

A megfelelő elemeket is visszaadja:

```csharp
int[] talalatok =
    Array.FindAll(szamok, szam => szam > 40);
```

Például:

```text
50
```

---

# 12. `Array.FindIndex()`

Megkeresi az első olyan elem **indexét**, amely megfelel a feltételnek.

```csharp
int[] szamok =
{
    10, 15, 30, 45, 50
};

int index =
    Array.FindIndex(szamok, szam => szam > 25);
```

Az eredmény:

```text
2
```

Mert:

```text
index:  0   1   2   3   4
érték: 10  15  30  45  50
```

A `30` az első 25-nél nagyobb elem.

---

# 13. `Array.FindLastIndex()`

Az utolsó megfelelő elem indexét adja vissza.

```csharp
int[] szamok =
{
    10, 15, 30, 45, 50
};

int index =
    Array.FindLastIndex(szamok, szam => szam > 25);
```

Eredmény:

```text
4
```

---

# 14. `Array.TrueForAll()`

Azt vizsgálja, hogy **minden elem** megfelel-e egy feltételnek.

```csharp
int[] szamok =
{
    10, 20, 30, 40
};

bool eredmeny =
    Array.TrueForAll(szamok, szam => szam > 0);
```

Eredmény:

```text
True
```

Ha például:

```csharp
int[] szamok =
{
    10, 20, -5, 40
};
```

akkor:

```text
False
```

---

# 15. `Array.ConvertAll()`

Egy tömb minden elemét átalakíthatjuk egy másik típussá.

Például `int` → `string`:

```csharp
int[] szamok = { 10, 20, 30 };

string[] szovegek =
    Array.ConvertAll(
        szamok,
        szam => szam.ToString()
    );
```

Eredmény:

```text
"10"
"20"
"30"
```

Ez különösen hasznos, amikor egy tömb minden elemén ugyanazt az átalakítást szeretnénk elvégezni.

---

# 16. `Array.Resize()`

A tömb méretét **megváltoztatja**.

```csharp
int[] szamok = { 10, 20, 30 };

Array.Resize(ref szamok, 5);
```

A tömb mérete most 5.

Az új elemek alapértéket kapnak:

```text
10 20 30 0 0
```

A metódus használatánál fontos a `ref`:

```csharp
Array.Resize(ref szamok, 5);
```

A tömbök mérete tehát alapvetően fix, de az `Array.Resize()` segítségével létrehozhatunk egy új, más méretű tömböt, és a referencia változót erre állítjuk.

---

# 17. `Array.Empty<T>()`

Üres tömb létrehozására használható.

```csharp
int[] szamok = Array.Empty<int>();
```

Ez egy **0 elemű tömb**.

Hasonló:

```csharp
string[] nevek = Array.Empty<string>();
```

Hasznos lehet például akkor, amikor egy metódusnak üres tömböt szeretnénk visszaadni.

---

# 18. `Array.GetLength()`

Többdimenziós tömböknél különösen fontos.

```csharp
int[,] matrix =
{
    { 1, 2, 3 },
    { 4, 5, 6 }
};
```

Sorok száma:

```csharp
int sorok = matrix.GetLength(0);
```

Oszlopok száma:

```csharp
int oszlopok = matrix.GetLength(1);
```

Eredmény:

```text
sorok = 2
oszlopok = 3
```

Egydimenziós tömbnél általában egyszerűbb a:

```csharp
szamok.Length
```

használata.

---

# 19. `Array.GetUpperBound()`

Megadja egy dimenzió **legnagyobb indexét**.

Egydimenziós tömb:

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

int utolsoIndex =
    szamok.GetUpperBound(0);
```

Eredmény:

```text
4
```

Ez megegyezik:

```csharp
szamok.Length - 1
```

értékével.

---

# 20. `Array.GetLowerBound()`

Megadja egy dimenzió **legkisebb indexét**.

```csharp
int alsoIndex =
    szamok.GetLowerBound(0);
```

Hagyományos C# tömb esetén:

```text
0
```

---

# 21. LINQ és tömbök

A tömbök kezelésénél nagyon fontosak a **LINQ** metódusok is.

Ehhez:

```csharp
using System.Linq;
```

szükséges.

Például:

```csharp
int[] szamok =
{
    10, 20, 30, 40, 50
};
```

---

## `Sum()`

Az elemek összegét adja vissza:

```csharp
int osszeg = szamok.Sum();
```

Eredmény:

```text
150
```

---

## `Average()`

Az elemek átlagát adja:

```csharp
double atlag = szamok.Average();
```

---

## `Min()`

A legkisebb érték:

```csharp
int minimum = szamok.Min();
```

---

## `Max()`

A legnagyobb érték:

```csharp
int maximum = szamok.Max();
```

---

# 22. `Count()`

Megszámolhatjuk egy feltételnek megfelelő elemeket.

```csharp
int[] szamok =
{
    10, 20, 30, 40, 50
};

int darab =
    szamok.Count(szam => szam > 25);
```

Eredmény:

```text
3
```

Mert:

```text
30
40
50
```

felel meg a feltételnek.

---

# 23. `Where()`

Kiválaszthatjuk a feltételnek megfelelő elemeket.

```csharp
int[] szamok =
{
    10, 20, 30, 40, 50
};

int[] eredmeny =
    szamok
        .Where(szam => szam > 25)
        .ToArray();
```

Az eredmény:

```text
30 40 50
```

A `Where()` önmagában nem tömböt ad vissza, ezért használjuk a végén a:

```csharp
.ToArray()
```

metódust.

---

# 24. `Select()`

A `Select()` segítségével a tömb minden elemét átalakíthatjuk.

Például minden számot megduplázunk:

```csharp
int[] szamok =
{
    10, 20, 30
};

int[] eredmeny =
    szamok
        .Select(szam => szam * 2)
        .ToArray();
```

Eredmény:

```text
20 40 60
```

---

# 25. `OrderBy()`

Növekvő sorrendbe rendezhetjük az elemeket.

```csharp
int[] szamok =
{
    50, 10, 40, 20, 30
};

int[] eredmeny =
    szamok
        .OrderBy(szam => szam)
        .ToArray();
```

Eredmény:

```text
10 20 30 40 50
```

Az eredeti tömböt ez nem módosítja.

Ez fontos különbség:

```csharp
Array.Sort(szamok);
```

**módosítja** az eredeti tömböt.

Míg:

```csharp
szamok.OrderBy(x => x)
```

egy új eredményt állít elő.

---

# 26. `OrderByDescending()`

Csökkenő sorrend:

```csharp
int[] eredmeny =
    szamok
        .OrderByDescending(szam => szam)
        .ToArray();
```

Például:

```text
50 40 30 20 10
```

---

# 27. `Contains()`

Megvizsgálja, hogy tartalmaz-e egy adott értéket.

```csharp
int[] szamok =
{
    10, 20, 30, 40
};

bool van = szamok.Contains(30);
```

Eredmény:

```text
True
```

Ez sokszor olvashatóbb, mint:

```csharp
Array.IndexOf(szamok, 30) != -1
```

---

# 28. `First()` és `FirstOrDefault()`

A `First()` az első elemet adja vissza:

```csharp
int elso = szamok.First();
```

Feltétellel:

```csharp
int elso =
    szamok.First(szam => szam > 25);
```

A `FirstOrDefault()` abban különbözik, hogy ha nincs találat, az alapértéket adja vissza.

```csharp
int eredmeny =
    szamok.FirstOrDefault(szam => szam > 100);
```

`int` esetén az alapérték:

```text
0
```

---

# 29. `Any()`

Azt vizsgálja, hogy van-e legalább egy elem, amely megfelel a feltételnek.

```csharp
bool van =
    szamok.Any(szam => szam > 40);
```

Ez lényegében nagyon hasonló célra használható, mint:

```csharp
Array.Exists()
```

---

# 30. `All()`

Azt vizsgálja, hogy **minden elem** megfelel-e a feltételnek.

```csharp
bool mindenPozitiv =
    szamok.All(szam => szam > 0);
```

Ez hasonló:

```csharp
Array.TrueForAll()
```

használatához.

---

# 31. A legfontosabbak összefoglalva

A tanulás szempontjából érdemes az alábbi sorrendben megismerni őket:

| Metódus               | Mire használjuk?            |
| --------------------- | --------------------------- |
| `Array.Sort()`        | Rendezés                    |
| `Array.Reverse()`     | Sorrend megfordítása        |
| `Array.IndexOf()`     | Elem első indexe            |
| `Array.LastIndexOf()` | Elem utolsó indexe          |
| `Array.Copy()`        | Tömb másolása               |
| `Array.Clear()`       | Elek alapértékre állítása   |
| `Array.Resize()`      | Méret megváltoztatása       |
| `Array.Exists()`      | Van-e megfelelő elem?       |
| `Array.Find()`        | Első megfelelő elem         |
| `Array.FindAll()`     | Összes megfelelő elem       |
| `Array.FindIndex()`   | Első megfelelő elem indexe  |
| `Array.TrueForAll()`  | Minden elem megfelel-e?     |
| `Array.ConvertAll()`  | Elemtípus/érték átalakítása |
| `Array.Empty<T>()`    | Üres tömb                   |
| `GetLength()`         | Dimenzió mérete             |
| `GetUpperBound()`     | Legnagyobb index            |
| `Sum()`               | Összeg                      |
| `Average()`           | Átlag                       |
| `Min()`               | Minimum                     |
| `Max()`               | Maximum                     |
| `Count()`             | Elemszám feltétel alapján   |
| `Where()`             | Szűrés                      |
| `Select()`            | Átalakítás                  |
| `OrderBy()`           | Növekvő rendezés            |
| `OrderByDescending()` | Csökkenő rendezés           |
| `Contains()`          | Tartalmazza-e?              |
| `First()`             | Első elem                   |
| `FirstOrDefault()`    | Első elem vagy alapérték    |
| `Any()`               | Van-e megfelelő elem?       |
| `All()`               | Minden elem megfelel-e?     |

### Amit első körben mindenképpen érdemes megtanulni

Ha most tanulod a tömböket, nem szükséges mind a 30-at egyszerre megtanulni. Elsőként ezt a tíz-tizenkettőt javaslom:

```text
Array.Sort()
Array.Reverse()
Array.IndexOf()
Array.Copy()
Array.Clear()
Array.Resize()
Array.Exists()
Array.Find()
Array.FindAll()
Sum()
Min()
Max()
Average()
```

Ezekkel a tömbök leggyakoribb műveleteinek jelentős része már megoldható.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Rendezés

Hozz létre egy 10 egész számot tartalmazó tömböt rendezetlen értékekkel.

Az `Array.Sort()` segítségével rendezd növekvő sorrendbe, majd írd ki az eredményt.

---

## 2. Fordított sorrend

Hozz létre egy tömböt az alábbi értékekkel:

```text
10 20 30 40 50
```

Az `Array.Reverse()` segítségével fordítsd meg a sorrendet.

---

## 3. Elem keresése

Hozz létre egy tömböt 10 egész számmal.

Kérj be a felhasználótól egy számot, majd az `Array.IndexOf()` segítségével keresd meg az első előfordulásának indexét.

---

## 4. Utolsó előfordulás

Hozz létre egy olyan tömböt, amelyben egy szám többször is szerepel.

Az `Array.LastIndexOf()` segítségével keresd meg az adott szám utolsó előfordulását.

---

## 5. Tömb másolása

Hozz létre egy 5 elemű tömböt.

Készíts róla másolatot `Array.Copy()` segítségével.

Módosítsd a másolat egyik elemét, majd jelenítsd meg mindkét tömböt.

---

## 6. Tömb törlése

Hozz létre egy 10 elemű tömböt.

Az `Array.Clear()` segítségével állítsd alapértékre a 3–6. index közötti elemeket.

Jelenítsd meg a tömböt a művelet után.

---

## 7. Tömb átméretezése

Hozz létre egy háromelemű tömböt:

```text
10 20 30
```

Az `Array.Resize()` segítségével növeld a méretét 6 elemre.

Vizsgáld meg, mi kerül az új elemek helyére.

---

## 8. Van-e negatív szám?

Hozz létre egy egész számokat tartalmazó tömböt.

Az `Array.Exists()` segítségével vizsgáld meg, hogy található-e benne negatív szám.

---

## 9. Első 50-nél nagyobb szám

Hozz létre egy egész számokat tartalmazó tömböt.

Az `Array.Find()` segítségével keresd meg az első olyan elemet, amely nagyobb 50-nél.

---

## 10. Minden páros?

Hozz létre egy egész számokat tartalmazó tömböt.

Az `Array.TrueForAll()` segítségével vizsgáld meg, hogy minden elem páros-e.

---

## 11. Összes negatív szám

Hozz létre egy pozitív és negatív számokat is tartalmazó tömböt.

Az `Array.FindAll()` segítségével állíts elő egy új tömböt, amely csak a negatív számokat tartalmazza.

---

## 12. Elem indexének keresése feltétellel

Hozz létre egy egész számokat tartalmazó tömböt.

Az `Array.FindIndex()` segítségével keresd meg az első 100-nál nagyobb érték indexét.

---

## 13. Számok szöveggé alakítása

Hozz létre egy `int[]` tömböt.

Az `Array.ConvertAll()` segítségével alakítsd át `string[]` tömbbé.

---

## 14. Összeg, minimum, maximum

Hozz létre egy 10 elemű egész tömböt.

LINQ segítségével számítsd ki:

- az elemek összegét;
- minimumát;
- maximumát;
- átlagát.

---

## 15. 50-nél nagyobb számok

Hozz létre egy egész számokat tartalmazó tömböt.

A `Where()` segítségével válaszd ki az 50-nél nagyobb értékeket, majd alakítsd vissza tömbbé a `ToArray()` segítségével.

---

## 16. Páros számok megduplázása

Hozz létre egy egész számokat tartalmazó tömböt.

A `Where()` és `Select()` segítségével:

1. válaszd ki a páros számokat;
2. duplázd meg őket;
3. hozz létre az eredményekből új tömböt.

---

## 17. Csökkenő rendezés

Hozz létre egy rendezetlen egész számokat tartalmazó tömböt.

Az `OrderByDescending()` segítségével hozz létre egy **új tömböt** csökkenő sorrendben.

Figyeld meg, hogy az eredeti tömb változatlan maradjon.

---

## 18. Tartalmazza-e?

Hozz létre egy egész számokat tartalmazó tömböt.

A `Contains()` segítségével vizsgáld meg, hogy szerepel-e benne a `100` érték.

---

## 19. Minden pozitív-e?

Hozz létre egy egész számokat tartalmazó tömböt.

Az `All()` segítségével vizsgáld meg, hogy minden elem nagyobb-e nullánál.

---

## 20. Komplex tömbfeldolgozás

Hozz létre egy 20 egész számot tartalmazó tömböt.

A program végezze el a következőket:

1. jelenítse meg az eredeti tömböt;
2. rendezze növekvő sorrendbe;
3. keresse meg a legkisebb értéket;
4. keresse meg a legnagyobb értéket;
5. számítsa ki az átlagot;
6. számolja meg a páros számokat;
7. keresse meg az első 50-nél nagyobb számot;
8. hozzon létre egy új tömböt csak a negatív számokkal;
9. hozzon létre egy új tömböt a 20-nál nagyobb számokból;
10. vizsgálja meg, hogy minden szám pozitív-e.
