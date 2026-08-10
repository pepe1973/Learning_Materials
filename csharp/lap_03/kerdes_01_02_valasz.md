# Mit értünk `C#` esetén `utasítások` alatt?

A **C# utasítás** (_statement_) egy olyan programozási elem, amely egy **végrehajtandó műveletet vagy műveletsort** határoz meg.

Egyszerűen fogalmazva:

> **Az utasítás megmondja a programnak, hogy mit hajtson végre.**

Egy C# program tulajdonképpen utasítások sorozatából épül fel.

Például:

```csharp
int szam = 10;
Console.WriteLine(szam);
```

Az első utasítás létrehoz egy változót és értéket ad neki, a második pedig kiírja annak értékét.

---

# 1. Az utasítás és a kifejezés különbsége

Fontos megkülönböztetni a **kifejezést** (_expression_) és az **utasítást** (_statement_).

### Kifejezés

A kifejezés általában **értéket állít elő**:

```csharp
10 + 20
```

eredménye:

```text
30
```

Másik példa:

```csharp
szam * 2
```

### Utasítás

Az utasítás egy végrehajtandó műveletet határoz meg:

```csharp
int eredmeny = szam * 2;
```

Itt a `szam * 2` egy kifejezés, az egész:

```csharp
int eredmeny = szam * 2;
```

pedig egy **deklarációs/értékadó utasítás**.

---

# 2. A pontosvessző szerepe

A C#-ban sok utasítás végét pontosvesszővel:

```csharp
;
```

jelöljük.

Például:

```csharp
int szam = 10;
szam = 20;
Console.WriteLine(szam);
```

Mindhárom különálló utasítás.

A pontosvessző azt jelzi, hogy az adott utasítás véget ért.

---

# 3. Deklarációs utasítás

Változó létrehozásakor deklarációs utasítást használunk:

```csharp
int szam;
```

Értékadással együtt:

```csharp
int szam = 10;
```

Több változó:

```csharp
int a = 10;
int b = 20;
int c = 30;
```

---

# 4. Értékadó utasítás

Egy változó értékének módosítása:

```csharp
int szam = 10;

szam = 25;
```

Az értékadás során a `szam` értéke `25` lesz.

Összetett értékadás is lehetséges:

```csharp
szam += 5;
szam -= 2;
szam *= 3;
szam /= 2;
```

---

# 5. Kifejezésutasítás

Bizonyos kifejezések önálló utasításként is használhatók.

Például:

```csharp
szam++;
```

vagy:

```csharp
szam--;
```

vagy:

```csharp
szam = szam + 10;
```

Metódushívás is lehet utasítás:

```csharp
Console.WriteLine("Hello");
```

Itt a `Console.WriteLine("Hello")` egy metódushívást tartalmazó kifejezés, amely utasításként szerepel.

---

# 6. Vezérlési utasítások

A vezérlési utasítások segítségével meghatározhatjuk a program **végrehajtási menetét**.

Ide tartozik például:

```csharp
if
```

```csharp
switch
```

```csharp
for
```

```csharp
foreach
```

```csharp
while
```

```csharp
do while
```

Például:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív");
}
```

Az `if` segítségével feltételtől függően hajtunk végre utasításokat.

---

# 7. Blokkok

A kapcsos zárójelek:

```csharp
{
    ...
}
```

egy **utasításblokkot** hoznak létre.

Például:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív");
    Console.WriteLine("A szám nagyobb nullánál.");
}
```

A blokkban két utasítás található:

```csharp
Console.WriteLine("Pozitív");
Console.WriteLine("A szám nagyobb nullánál.");
```

A blokkot egyetlen logikai egységként kezelhetjük.

---

# 8. `if` utasítás

Az `if` egy feltételes vezérlési utasítás.

```csharp
if (szam > 10)
{
    Console.WriteLine("A szám nagyobb 10-nél.");
}
```

`else` ággal:

```csharp
if (szam > 10)
{
    Console.WriteLine("Nagyobb");
}
else
{
    Console.WriteLine("Nem nagyobb");
}
```

---

# 9. `switch` utasítás

A `switch` több lehetséges eset közül választ.

```csharp
int nap = 2;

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

A `switch` tehát szintén vezérli a program végrehajtását.

---

# 10. Ciklusutasítások

A ciklusutasítások egy utasítást vagy utasításblokkot többször hajtanak végre.

### `for`

```csharp
for (int i = 0; i < 5; i++)
{
    Console.WriteLine(i);
}
```

### `while`

```csharp
while (szam > 0)
{
    Console.WriteLine(szam);
    szam--;
}
```

### `do while`

```csharp
do
{
    Console.WriteLine(szam);
    szam--;
}
while (szam > 0);
```

### `foreach`

```csharp
foreach (string nev in nevek)
{
    Console.WriteLine(nev);
}
```

---

# 11. `break` utasítás

A `break` megszakítja az aktuális ciklust vagy `switch` szerkezetet.

```csharp
for (int i = 0; i < 10; i++)
{
    if (i == 5)
    {
        break;
    }

    Console.WriteLine(i);
}
```

A ciklus `5` esetén megszakad.

---

# 12. `continue` utasítás

A `continue` kihagyja az aktuális ciklusiteráció hátralévő részét, és a következő iterációra lép.

```csharp
for (int i = 0; i < 10; i++)
{
    if (i == 5)
    {
        continue;
    }

    Console.WriteLine(i);
}
```

Ebben az esetben az `5` nem kerül kiírásra.

---

# 13. `return` utasítás

A `return` egy metódus végrehajtását fejezi be, és szükség esetén értéket is visszaad.

```csharp
static int Osszead(int a, int b)
{
    return a + b;
}
```

A metódus eredménye:

```csharp
int eredmeny = Osszead(10, 20);
```

lesz.

A `return` érték nélkül is használható:

```csharp
static void Teszt()
{
    Console.WriteLine("Első üzenet");

    return;

    // Ez már nem hajtódik végre.
}
```

---

# 14. `throw` utasítás

A `throw` segítségével kivételt dobhatunk.

```csharp
if (szam < 0)
{
    throw new Exception("A szám nem lehet negatív.");
}
```

A `throw` tehát a kivételkezelési mechanizmus része.

---

# 15. `try`, `catch`, `finally`

A kivételek kezelésére használhatjuk a `try-catch-finally` szerkezetet:

```csharp
try
{
    int eredmeny = 10 / szam;
}
catch (DivideByZeroException)
{
    Console.WriteLine("Nullával nem lehet osztani.");
}
finally
{
    Console.WriteLine("A művelet befejeződött.");
}
```

A szerepük:

```text
try
 ↓
veszélyes művelet

catch
 ↓
hiba kezelése

finally
 ↓
végrehajtás minden esetben
```

---

# 16. `using` utasítás

Erőforrások kezelésére használható a `using` utasítás.

Például:

```csharp
using (StreamReader reader = new StreamReader("adat.txt"))
{
    string tartalom = reader.ReadToEnd();
}
```

A `using` gondoskodik az erőforrás megfelelő felszabadításáról.

Modern C# esetén használhatunk úgynevezett **using declarationt** is:

```csharp
using StreamReader reader = new StreamReader("adat.txt");

string tartalom = reader.ReadToEnd();
```

---

# 17. `lock` utasítás

Többszálú programozásnál a `lock` segítségével biztosíthatjuk, hogy egy adott kódrészletet egy időben csak egy szál hajthasson végre az adott zárolási objektumhoz tartozóan.

```csharp
lock (obj)
{
    szam++;
}
```

Ez főleg konkurens programozásnál fontos.

---

# 18. `goto` utasítás

A `goto` segítségével a program végrehajtása egy megadott címkéhez ugorhat.

```csharp
goto vege;

Console.WriteLine("Ez nem hajtódik végre.");

vege:

Console.WriteLine("A program folytatódik.");
```

A `goto` használata általában nem ajánlott, mert nehezebben követhető programkódot eredményezhet. Vannak azonban speciális esetek, például bizonyos `switch`-szerkezetek, ahol technikailag használható.

---

# 19. Üres utasítás

A C# lehetővé teszi az **üres utasítást** is:

```csharp
;
```

Önmagában nem végez műveletet.

Például:

```csharp
while (Console.ReadKey().Key != ConsoleKey.Enter)
    ;
```

Ebben az esetben a ciklus törzse az üres utasítás.

---

# 20. A legfontosabb C# utasítástípusok

Érdemes az utasításokat a következő csoportokban megtanulni:

| Típus             | Példák                             | Feladat                       |
| ----------------- | ---------------------------------- | ----------------------------- |
| Deklarációs       | `int x;`                           | Változó létrehozása           |
| Értékadó          | `x = 10;`                          | Érték hozzárendelése          |
| Kifejezésutasítás | `x++;`                             | Kifejezés végrehajtása        |
| Feltételes        | `if`, `switch`                     | Feltételes végrehajtás        |
| Ciklus            | `for`, `foreach`, `while`          | Ismételt végrehajtás          |
| Ugró              | `break`, `continue`, `goto`        | Végrehajtás irányítása        |
| Visszatérő        | `return`                           | Metódusból való kilépés       |
| Kivételkezelő     | `try`, `catch`, `finally`, `throw` | Hibák kezelése                |
| Erőforrás-kezelő  | `using`                            | Erőforrások felszabadítása    |
| Szinkronizációs   | `lock`                             | Többszálú hozzáférés kezelése |
| Blokk             | `{ }`                              | Utasítások csoportosítása     |

---

# 21. Utasítások és vezérlési szerkezetek kapcsolata

Az eddig tanultak alapján fontos látni, hogy a C# programozási elemei hogyan kapcsolódnak egymáshoz.

Például:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív");
}
```

Itt:

- az `if` egy **feltételes vezérlési utasítás**;
- a `(szam > 0)` egy **feltételként használt kifejezés**;
- a `{ }` egy **utasításblokk**;
- a `Console.WriteLine(...)` pedig egy **kifejezésutasítás**.

Egy összetettebb példában:

```csharp
for (int i = 0; i < 10; i++)
{
    if (i == 5)
    {
        continue;
    }

    Console.WriteLine(i);
}
```

több különböző utasítás működik együtt:

```text
for
 ↓
ciklusutasítás
 ↓
if
 ↓
feltételes utasítás
 ↓
continue
 ↓
ugró utasítás
```

---

# 22. Összefoglalás

A **C# utasítások** a program végrehajtható elemei. Segítségükkel:

- változókat hozunk létre;
- értékeket adunk;
- metódusokat hívunk;
- feltételeket vizsgálunk;
- ciklusokat hajtunk végre;
- megszakítjuk vagy folytatjuk a végrehajtást;
- metódusokból visszatérünk;
- kivételeket kezelünk;
- erőforrásokat kezelünk.

A legegyszerűbb példa:

```csharp
int szam = 10;
Console.WriteLine(szam);
```

ahol két utasítást látunk.

A C# programok megértésénél ezért fontos különbséget tenni:

```text
Kifejezés
   ↓
értéket állít elő

Utasítás
   ↓
végrehajt egy műveletet

Utasításblokk
   ↓
több utasítást csoportosít
```

---

# Feladatok – megoldás nélkül

### 1. Egyszerű utasítások

Írj programot, amelyben:

- deklarálsz három változót;
- értéket adsz nekik;
- kiszámítod az összegüket;
- kiírod az eredményt.

Azonosítsd a programban található különböző utasításokat!

### 2. Értékadó utasítások

Hozz létre egy egész típusú változót `10` kezdőértékkel! Ezután különböző értékadó utasítások segítségével növeld, csökkentsd, szorozd és oszd az értékét! Minden művelet után jelenítsd meg az aktuális értéket!

### 3. `if` utasítás

Kérj be egy egész számot! `if-else` segítségével döntsd el, hogy a szám pozitív, negatív vagy nulla!

### 4. Ciklusutasítások

Írj programot, amely `for` ciklussal kiírja az 1 és 20 közötti számokat! Ezután készítsd el ugyanazt a feladatot `while` ciklussal is!

### 5. `break` és `continue`

Írj programot, amely 1-től 20-ig járja be a számokat! A `continue` segítségével hagyd ki az 5-tel osztható számokat, majd `break` segítségével állítsd le a ciklust 17 elérésekor!

### 6. `switch`

Kérj be a felhasználótól egy 1 és 7 közötti egész számot! `switch` segítségével jelenítsd meg a hozzá tartozó nap nevét! Kezeld azt az esetet is, amikor a felhasználó érvénytelen értéket ad meg!

### 7. `return`

Készíts egy `Negyzet()` nevű metódust, amely egy egész számot kap paraméterként, és visszaadja annak négyzetét! A metódusban használj `return` utasítást!

### 8. `throw` és `try-catch`

Készíts egy metódust, amely egy egész számot kap! Ha a szám negatív, dobjon kivételt `throw` segítségével! A metódus meghívását `try-catch` szerkezettel kezeld!

### 9. Utasítások azonosítása

Az alábbi programban azonosítsd az egyes utasításokat és utasítástípusokat:

```csharp
int szam = 10;

if (szam > 5)
{
    for (int i = 0; i < szam; i++)
    {
        if (i == 5)
        {
            continue;
        }

        Console.WriteLine(i);
    }
}
else
{
    Console.WriteLine("A szám nem nagyobb 5-nél.");
}
```

Határozd meg, mely részek deklarációs, értékadó, feltételes, ciklus- és ugró utasítások!

### 10. Összetett program

Készíts egy menüvezérelt konzolprogramot, amely a felhasználónak az alábbi lehetőségeket kínálja:

```text
1 - Két szám összeadása
2 - Két szám kivonása
3 - Két szám szorzása
4 - Kilépés
```

Használj benne:

- változódeklarációkat;
- értékadó utasításokat;
- `switch` szerkezetet;
- `while` ciklust;
- `if` utasítást;
- metódushívásokat;
- `break` vagy `return` utasítást.

A cél annak gyakorlása, hogy a különböző C# utasításokat egyetlen programban együtt tudd használni.
