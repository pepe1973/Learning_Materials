# Mi lehet tudni a `SortedSet<T> kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A **`SortedSet<T>`** egy generikus kollekció, amely **egyedi elemeket tárol rendezett sorrendben**.

A `System.Collections.Generic` névtérben található:

```csharp
using System.Collections.Generic;
```

A `HashSet<T>`-hez hasonlóan minden elem csak egyszer szerepelhet benne, viszont van egy fontos különbség:

> A `SortedSet<T>` az elemeket **rendezett sorrendben** tartja.

Például:

```csharp
SortedSet<int> szamok = new();

szamok.Add(50);
szamok.Add(10);
szamok.Add(30);
szamok.Add(20);
```

A bejáráskor:

```text
10
20
30
50
```

jelenik meg.

---

# 1. A `SortedSet<T>` alapvető tulajdonságai

A `SortedSet<T>` tehát két fontos tulajdonságot egyesít:

```text
        SortedSet<T>
             │
       ┌─────┴─────┐
       ↓           ↓
   egyedi       rendezett
   elemek        elemek
```

Vagyis:

- nincs duplikáció;
- az elemek rendezve vannak;
- nincs index alapú hozzáférés;
- támogatja a halmazműveleteket;
- gyors keresést tesz lehetővé.

---

# 2. Létrehozása

Egy egyszerű `SortedSet<int>`:

```csharp
SortedSet<int> szamok = new();
```

Ezután elemeket adhatunk hozzá:

```csharp
szamok.Add(40);
szamok.Add(10);
szamok.Add(30);
szamok.Add(20);
```

A kollekció rendezve tárolja őket:

```text
10
20
30
40
```

---

# 3. Kezdőértékek megadása

A konstruktorban egy másik kollekciót is megadhatunk:

```csharp
SortedSet<int> szamok = new()
{
    50,
    10,
    30,
    20,
    40
};
```

A `foreach` során:

```text
10
20
30
40
50
```

kapjuk.

---

# 4. Duplikáció kezelése

A `SortedSet<T>` minden elemet csak egyszer tárol.

```csharp
SortedSet<int> szamok = new();

szamok.Add(10);
szamok.Add(20);
szamok.Add(10);
szamok.Add(30);
szamok.Add(20);
```

Az eredmény:

```text
10
20
30
```

A duplikált `10` és `20` nem kerül be újra.

---

# 5. `Add()`

Az `Add()` új elemet ad a halmazhoz:

```csharp
szamok.Add(25);
```

A metódus `bool` értéket ad vissza.

Ha az elem még nem szerepelt:

```csharp
bool sikerult = szamok.Add(25);
```

eredménye:

```text
true
```

Ha már létezett:

```csharp
bool sikerult = szamok.Add(25);
```

eredménye:

```text
false
```

Ez nagyon hasznos lehet duplikátumok felismerésére.

---

# 6. `Contains()`

A `Contains()` megvizsgálja, hogy egy adott elem szerepel-e a halmazban:

```csharp
if (szamok.Contains(30))
{
    Console.WriteLine("A 30 szerepel a halmazban.");
}
```

Visszatérési értéke:

```text
true
```

vagy:

```text
false
```

---

# 7. `Remove()`

A `Remove()` töröl egy adott elemet:

```csharp
szamok.Remove(30);
```

Ha az elem létezett, akkor törlődik.

A visszatérési érték `bool`:

```csharp
if (szamok.Remove(30))
{
    Console.WriteLine("Sikeres törlés.");
}
```

---

# 8. `Clear()`

A `Clear()` az összes elemet eltávolítja:

```csharp
szamok.Clear();
```

Ezután:

```csharp
Console.WriteLine(szamok.Count);
```

eredménye:

```text
0
```

---

# 9. `Count`

A `Count` a halmaz elemeinek számát adja meg:

```csharp
Console.WriteLine(szamok.Count);
```

Például:

```text
10
20
30
40
```

esetén:

```text
4
```

---

# 10. `foreach`

A `SortedSet<T>` elemei `foreach` segítségével bejárhatók:

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

A legfontosabb különbség a `HashSet<T>`-hez képest, hogy a bejárás **rendezett sorrendben** történik.

---

# 11. Nincs index alapú hozzáférés

A `SortedSet<T>` nem olyan, mint a `List<T>`.

Ez nem használható:

```csharp
szamok[0];
```

A `SortedSet<T>` esetén nincs:

```text
0. elem
1. elem
2. elem
```

fogalom.

A hangsúly az:

```text
egyediség
+
rendezett sorrend
```

fogalmakon van.

---

# 12. Milyen sorrendben rendez?

Az alapértelmezett rendezés a típus természetes sorrendjét használja.

Egész számoknál:

```text
1 < 2 < 3 < 4
```

Stringeknél pedig az alkalmazott összehasonlító szabály határozza meg a sorrendet.

Például:

```csharp
SortedSet<string> nevek = new()
{
    "Zoltán",
    "Anna",
    "Péter",
    "János"
};
```

A bejárás rendezett sorrendben történik.

---

# 13. Saját rendezési szabály

A `SortedSet<T>` konstruktorának megadhatunk saját:

```csharp
IComparer<T>
```

összehasonlítót.

Például:

```csharp
SortedSet<int> szamok =
    new(Comparer<int>.Create((a, b) => b.CompareTo(a)));
```

Ebben az esetben fordított sorrendet kapunk:

```text
50
40
30
20
10
```

Ez jól mutatja, hogy a `SortedSet<T>` rendezési szabálya testre szabható.

---

# 14. `Min`

A `Min` tulajdonság a halmaz legkisebb elemét adja vissza:

```csharp
Console.WriteLine(szamok.Min);
```

Ha:

```text
10
20
30
40
```

a halmaz tartalma, akkor:

```text
10
```

lesz az eredmény.

---

# 15. `Max`

A `Max` tulajdonság a legnagyobb elemet adja vissza:

```csharp
Console.WriteLine(szamok.Max);
```

A fenti példában:

```text
40
```

lesz az eredmény.

---

# 16. `RemoveWhere()`

A `RemoveWhere()` egy feltételnek megfelelő összes elemet töröl.

Például:

```csharp
SortedSet<int> szamok = new()
{
    1, 2, 3, 4, 5, 6, 7, 8
};

szamok.RemoveWhere(x => x % 2 == 0);
```

A páros számok törlődnek.

Eredmény:

```text
1
3
5
7
```

---

# 17. `UnionWith()`

A `UnionWith()` két halmaz unióját hozza létre.

Legyen:

```csharp
SortedSet<int> A = new()
{
    1, 2, 3
};

SortedSet<int> B = new()
{
    3, 4, 5
};
```

Majd:

```csharp
A.UnionWith(B);
```

Eredmény:

```text
1
2
3
4
5
```

---

# 18. `IntersectWith()`

Az `IntersectWith()` a két halmaz közös elemeit tartja meg.

```csharp
A.IntersectWith(B);
```

Ha:

```text
A = 1, 2, 3
B = 3, 4, 5
```

akkor:

```text
A = 3
```

lesz.

---

# 19. `ExceptWith()`

Az `ExceptWith()` eltávolítja az aktuális halmazból a másik halmaz elemeit.

```csharp
A.ExceptWith(B);
```

Például:

```text
A = 1, 2, 3, 4
B = 3, 4, 5
```

eredménye:

```text
A = 1, 2
```

---

# 20. `SymmetricExceptWith()`

A szimmetrikus különbség azokat az elemeket tartja meg, amelyek csak az egyik halmazban szerepelnek.

```csharp
A.SymmetricExceptWith(B);
```

Ha:

```text
A = 1, 2, 3
B = 3, 4, 5
```

akkor:

```text
1
2
4
5
```

marad.

---

# 21. `IsSubsetOf()`

Megvizsgálja, hogy az aktuális halmaz egy másik halmaz részhalmaza-e.

```csharp
SortedSet<int> A = new()
{
    1, 2
};

SortedSet<int> B = new()
{
    1, 2, 3, 4
};
```

Ezután:

```csharp
A.IsSubsetOf(B);
```

eredménye:

```text
true
```

---

# 22. `IsProperSubsetOf()`

Azt vizsgálja, hogy az aktuális halmaz **valódi részhalmaza** egy másiknak.

```csharp
A.IsProperSubsetOf(B);
```

Ha:

```text
A = 1, 2
B = 1, 2, 3
```

akkor:

```text
true
```

---

# 23. `IsSupersetOf()`

Megvizsgálja, hogy az aktuális halmaz tartalmazza-e a másik halmaz összes elemét.

```csharp
A.IsSupersetOf(B);
```

Például:

```text
A = 1, 2, 3, 4
B = 2, 3
```

esetén:

```text
true
```

---

# 24. `IsProperSupersetOf()`

Azt vizsgálja, hogy az aktuális halmaz valódi felülhalmaza-e a másiknak.

```csharp
A.IsProperSupersetOf(B);
```

Például:

```text
A = 1, 2, 3
B = 1, 2
```

esetén:

```text
true
```

---

# 25. `Overlaps()`

Megvizsgálja, hogy van-e közös elem két halmaz között.

```csharp
A.Overlaps(B);
```

Ha:

```text
A = 1, 2, 3
B = 3, 4, 5
```

akkor:

```text
true
```

mert a `3` mindkét halmazban szerepel.

---

# 26. `SetEquals()`

A `SetEquals()` azt vizsgálja, hogy két halmaz ugyanazokat az elemeket tartalmazza-e.

Például:

```text
A = 1, 2, 3
B = 3, 2, 1
```

esetén:

```csharp
A.SetEquals(B);
```

eredménye:

```text
true
```

A sorrend nem számít.

---

# 27. `GetViewBetween()`

A `SortedSet<T>` egyik különleges metódusa a:

```csharp
GetViewBetween()
```

Segítségével egy adott értéktartományra vonatkozó nézetet kaphatunk.

Például:

```csharp
SortedSet<int> szamok = new()
{
    10, 20, 30, 40, 50, 60
};

var reszhalmaz =
    szamok.GetViewBetween(20, 50);
```

A nézet elemei:

```text
20
30
40
50
```

Ez különösen hasznos lehet akkor, ha egy rendezett halmazból csak egy adott tartomány elemeivel szeretnénk dolgozni.

---

# 28. `Reverse()`

A `Reverse()` segítségével fordított sorrendben járhatjuk be az elemeket.

```csharp
foreach (int szam in szamok.Reverse())
{
    Console.WriteLine(szam);
}
```

Ha a halmaz:

```text
10
20
30
40
```

akkor a kiírás:

```text
40
30
20
10
```

lesz.

Ez nem rendezi át a `SortedSet` belső sorrendjét, hanem fordított sorrendű bejárást biztosít.

---

# 29. `HashSet<T>` és `SortedSet<T>`

Ez a két kollekció nagyon hasonló.

| Tulajdonság           | `HashSet<T>` | `SortedSet<T>` |
| --------------------- | ------------ | -------------- |
| Egyedi elemek         | ✅           | ✅             |
| Duplikátumok          | ❌           | ❌             |
| `Add()`               | ✅           | ✅             |
| `Contains()`          | ✅           | ✅             |
| `Remove()`            | ✅           | ✅             |
| Halmazműveletek       | ✅           | ✅             |
| Indexelés             | ❌           | ❌             |
| Rendezett             | ❌           | ✅             |
| `Min`                 | ❌           | ✅             |
| `Max`                 | ❌           | ✅             |
| Tartomány alapú nézet | ❌           | ✅             |

Egyszerű szabályként:

> **`HashSet<T>` → egyediség és gyors tagságvizsgálat.**

> **`SortedSet<T>` → egyediség, gyors tagságvizsgálat és rendezett sorrend.**

---

# 30. `SortedSet<T>` és `List<T>`

A `List<T>` esetén:

```csharp
List<int> szamok = new()
{
    30, 10, 20, 10
};
```

a duplikáció megmarad:

```text
30
10
20
10
```

A `SortedSet<T>` esetén:

```csharp
SortedSet<int> szamok = new()
{
    30, 10, 20, 10
};
```

eredmény:

```text
10
20
30
```

Tehát:

```text
List<T>
→ sorrend + duplikáció

SortedSet<T>
→ egyediség + rendezés
```

---

# 31. A `SortedSet<T>` belső működése

A `SortedSet<T>` rendezett keresőfa-alapú adatszerkezetet használ.

A lényeg, hogy az elemeket úgy tárolja, hogy a rendezett sorrend és a hatékony keresés fenntartható legyen.

A tipikus műveletek időigénye nagyjából:

```text
Add()       O(log n)
Remove()    O(log n)
Contains()  O(log n)
```

Ezért nagyobb mennyiségű rendezett, egyedi adatnál is jól használható.

---

# 32. Saját objektumok tárolása

A `SortedSet<T>` nemcsak beépített típusokat tud tárolni.

Például:

```csharp
SortedSet<Tanulo> tanulok = new();
```

Ha saját osztályt használunk, a `SortedSet`-nek tudnia kell, hogyan hasonlítsa össze az objektumokat.

Ehhez használhatunk:

- `IComparable<T>` implementációt;
- `IComparer<T>` összehasonlítót.

Például:

```csharp
SortedSet<Tanulo> tanulok =
    new(new TanuloComparer());
```

Így saját rendezési szabályt határozhatunk meg.

---

# 33. A legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság   | Feladata                      |
| ----------------------- | ----------------------------- |
| `Add()`                 | Elem hozzáadása               |
| `Contains()`            | Elem keresése                 |
| `Remove()`              | Elem törlése                  |
| `RemoveWhere()`         | Feltétel alapján törlés       |
| `Clear()`               | Összes elem törlése           |
| `Count`                 | Elemek száma                  |
| `Min`                   | Legkisebb elem                |
| `Max`                   | Legnagyobb elem               |
| `Reverse()`             | Fordított sorrendű bejárás    |
| `UnionWith()`           | Unió                          |
| `IntersectWith()`       | Metszet                       |
| `ExceptWith()`          | Különbség                     |
| `SymmetricExceptWith()` | Szimmetrikus különbség        |
| `IsSubsetOf()`          | Részhalmaz vizsgálata         |
| `IsProperSubsetOf()`    | Valódi részhalmaz vizsgálata  |
| `IsSupersetOf()`        | Felülhalmaz vizsgálata        |
| `IsProperSupersetOf()`  | Valódi felülhalmaz vizsgálata |
| `Overlaps()`            | Közös elem vizsgálata         |
| `SetEquals()`           | Halmazok egyenlősége          |
| `GetViewBetween()`      | Értéktartomány lekérése       |

---

# 34. Rövid összefoglalás

A `SortedSet<T>` egy olyan kollekció, amely:

- **egyedi elemeket** tárol;
- az elemeket **rendezett sorrendben** tartja;
- nem támogat index alapú hozzáférést;
- gyors `Contains()` műveletet biztosít;
- támogatja a klasszikus halmazműveleteket;
- lekérdezhető a legkisebb (`Min`) és legnagyobb (`Max`) eleme;
- saját összehasonlítóval is használható;
- tartomány alapú nézet is létrehozható.

A három fontos kollekciót így érdemes megjegyezni:

```text
List<T>
    ↓
sorrend + duplikáció megengedett


HashSet<T>
    ↓
egyediség + gyors keresés


SortedSet<T>
    ↓
egyediség + gyors keresés + rendezés
```

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `SortedSet<int>` kollekciót, és adj hozzá legalább tíz egész számot tetszőleges sorrendben! Legyenek közöttük ismétlődő számok is! Írd ki a halmaz tartalmát, és figyeld meg a rendezést és a duplikátumok kezelését!

**2.** Hozz létre egy `SortedSet<string>` kollekciót, amely neveket tartalmaz! Adj hozzá legalább tíz nevet tetszőleges sorrendben, majd írd ki őket `foreach` segítségével!

**3.** Hozz létre egy `SortedSet<int>` kollekciót! A `Contains()` segítségével kérj be a felhasználótól egy számot, majd vizsgáld meg, hogy szerepel-e a halmazban!

---

## Módosítás és lekérdezés

**4.** Hozz létre egy `SortedSet<int>` kollekciót! Az `Add()` visszatérési értékének segítségével jelezd, hogy egy felhasználó által megadott számot sikerült-e hozzáadni, vagy az már korábban szerepelt a halmazban!

**5.** Hozz létre egy `SortedSet<int>` kollekciót! Használd a `Min`, `Max` és `Count` tulajdonságokat a halmaz legkisebb elemének, legnagyobb elemének és elemszámának megjelenítésére!

---

## Halmazműveletek

**6.** Hozz létre két `SortedSet<int>` kollekciót! Az egyik tartalmazza az `1, 2, 3, 4, 5` számokat, a másik pedig a `4, 5, 6, 7, 8` számokat! Használd az `UnionWith()`, `IntersectWith()`, `ExceptWith()` és `SymmetricExceptWith()` metódusokat, és írd ki mindegyik eredményét!

**7.** Hozz létre két `SortedSet<int>` kollekciót! Vizsgáld meg az `IsSubsetOf()`, `IsProperSubsetOf()`, `IsSupersetOf()` és `IsProperSupersetOf()` metódusok segítségével a két halmaz kapcsolatát!

---

## Összetett feladatok

**8.** Hozz létre egy `SortedSet<int>` kollekciót, amely egy osztály dolgozatainak pontszámait tartalmazza! A pontszámok között lehetnek ismétlődések. Írd ki:

- a különböző pontszámokat;
- a legkisebb pontszámot;
- a legnagyobb pontszámot;
- a különböző pontszámok számát;
- a pontszámokat fordított sorrendben.

**9.** Hozz létre egy `SortedSet<int>` kollekciót `10` és `100` közötti számokkal! A `GetViewBetween()` segítségével jelenítsd meg külön azokat a számokat, amelyek `30` és `70` közé esnek!

**10.** Készíts egy **egyedi, rendezett névjegyzéket** `SortedSet<string>` segítségével! A program kérjen be neveket a felhasználótól addig, amíg egy speciális karakterrel nem jelzi a bevitel végét. A nevek ne szerepelhessenek többször. A végén jelenítsd meg:

- az összes nevet rendezett sorrendben;
- a nevek számát;
- az első nevet;
- az utolsó nevet;
- a neveket fordított sorrendben.
