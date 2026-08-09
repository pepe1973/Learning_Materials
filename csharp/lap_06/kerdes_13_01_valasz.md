# Mi lehet tudni a `HashSet<T> kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A `HashSet<T>` a `System.Collections.Generic` névtérben található:

```csharp
using System.Collections.Generic;
```

A legfontosabb tulajdonsága:

> A `HashSet<T>` olyan elemek gyűjteménye, amelyekből **minden elem csak egyszer szerepelhet**.

Például:

```csharp
HashSet<int> szamok = new();

szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

A halmaz:

```text
10
20
30
```

Ha megpróbáljuk újra hozzáadni a `20`-at:

```csharp
szamok.Add(20);
```

nem kerül bele még egyszer.

---

# 1. Miért `HashSet<T>`?

A `HashSet<T>` elsősorban akkor hasznos, amikor **egyedi elemeket** szeretnénk tárolni, és gyorsan szeretnénk ellenőrizni, hogy egy adott elem szerepel-e már a halmazban.

Például:

```csharp
HashSet<string> nevek = new();

nevek.Add("Péter");
nevek.Add("Anna");
nevek.Add("János");
nevek.Add("Péter");
```

A `"Péter"` csak egyszer lesz benne:

```text
Péter
Anna
János
```

Ezért kiváló például:

- egyedi felhasználónevek kezelésére;
- egyedi azonosítók tárolására;
- duplikátumok kiszűrésére;
- halmazműveletekre;
- gyors tagságvizsgálatra.

---

# 2. A `HashSet<T>` nem `Dictionary`

Fontos különbség:

```csharp
HashSet<string>
```

egyedi **értékeket** tárol.

Ezzel szemben:

```csharp
Dictionary<int, string>
```

**kulcs–érték párokat** tárol.

Például:

```text
HashSet:

"Péter"
"Anna"
"János"
```

míg:

```text
Dictionary:

101 → "Péter"
102 → "Anna"
103 → "János"
```

A `HashSet<T>`-nek tehát nincs `Key` és `Value` fogalma.

---

# 3. `T` jelentése

A `HashSet<T>` egyetlen generikus paramétert használ:

```csharp
HashSet<T>
```

A `T` határozza meg, hogy milyen típusú elemeket tárolunk.

Például:

```csharp
HashSet<int> szamok = new();
```

Itt:

```text
T = int
```

vagy:

```csharp
HashSet<string> nevek = new();
```

Itt:

```text
T = string
```

Akár saját osztályokat is tárolhatunk:

```csharp
HashSet<Termek> termekek = new();
```

---

# 4. `Add()`

Az `Add()` új elemet helyez a halmazba:

```csharp
HashSet<int> szamok = new();

szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

Az `Add()` visszatérési értéke `bool`.

Ha az elem új:

```csharp
szamok.Add(40);
```

akkor:

```text
true
```

értéket kapunk.

Ha már létező elemet próbálunk hozzáadni:

```csharp
szamok.Add(20);
```

akkor:

```text
false
```

lesz az eredmény.

Ez nagyon hasznos tulajdonság.

Például:

```csharp
if (szamok.Add(50))
{
    Console.WriteLine("Az elem hozzáadva.");
}
else
{
    Console.WriteLine("Az elem már szerepelt.");
}
```

---

# 5. Duplikáció kezelése

Nézzük meg:

```csharp
HashSet<int> szamok = new();

szamok.Add(10);
szamok.Add(20);
szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

A végeredmény:

```text
10
20
30
```

A duplikátumok automatikusan figyelmen kívül maradnak.

Ez a `HashSet<T>` egyik legfontosabb tulajdonsága.

---

# 6. `Contains()`

A `Contains()` megvizsgálja, hogy szerepel-e egy adott elem a halmazban.

```csharp
if (szamok.Contains(20))
{
    Console.WriteLine("A 20 szerepel.");
}
```

A visszatérési érték:

```text
true
```

vagy:

```text
false
```

A `HashSet<T>` egyik legfontosabb felhasználási területe éppen a gyors tagságvizsgálat.

---

# 7. `Remove()`

A `Remove()` egy adott elemet töröl:

```csharp
szamok.Remove(20);
```

Ha az elem létezett, a művelet sikeres.

A visszatérési érték `bool`:

```csharp
if (szamok.Remove(20))
{
    Console.WriteLine("Sikeres törlés.");
}
```

Ha a `20` nem szerepel a halmazban, a `Remove()` `false` értéket ad vissza.

---

# 8. `Clear()`

A `Clear()` minden elemet eltávolít:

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

A `Count` megadja a halmazban található elemek számát:

```csharp
Console.WriteLine(szamok.Count);
```

Például:

```text
10
20
30
```

esetén:

```text
3
```

---

# 10. `foreach`

A `HashSet<T>` elemein `foreach` segítségével végigmehetünk:

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

Fontos:

> A `HashSet<T>` nem indexelt kollekció.

Ez például nem használható:

```csharp
szamok[0]   // ❌
```

A `HashSet` esetén nem az a lényeg, hogy egy elem hányadik helyen van.

---

# 11. Nincs index alapú elérés

A `List<T>` esetében:

```csharp
lista[0]
```

jelentése:

> Add vissza az első elemet.

A `HashSet<T>` esetén nincs ilyen fogalom.

Nem használunk:

```csharp
halmaz[0]
```

kifejezést.

A `HashSet` inkább erre optimalizált:

```csharp
halmaz.Contains(érték)
```

---

# 12. `UnionWith()`

A `UnionWith()` két halmaz **unióját** állítja elő.

Legyen:

```csharp
HashSet<int> A = new() { 1, 2, 3 };
HashSet<int> B = new() { 3, 4, 5 };
```

Az unió:

```text
A ∪ B

1, 2, 3, 4, 5
```

C#-ban:

```csharp
A.UnionWith(B);
```

Az `A` eredménye:

```text
1
2
3
4
5
```

A duplikált `3` természetesen csak egyszer szerepel.

---

# 13. `IntersectWith()`

Az `IntersectWith()` két halmaz **metszetét** állítja elő.

Például:

```text
A = 1, 2, 3
B = 3, 4, 5
```

A metszet:

```text
A ∩ B = 3
```

C#:

```csharp
A.IntersectWith(B);
```

Az `A` ezután:

```text
3
```

lesz.

---

# 14. `ExceptWith()`

Az `ExceptWith()` eltávolítja az egyik halmazban szereplő elemeket a másikból.

Legyen:

```text
A = 1, 2, 3, 4
B = 3, 4, 5
```

Ha:

```csharp
A.ExceptWith(B);
```

akkor:

```text
A = 1, 2
```

lesz.

Matematikailag:

```text
A \ B
```

---

# 15. `SymmetricExceptWith()`

A szimmetrikus különbség azokat az elemeket tartalmazza, amelyek **pontosan az egyik halmazban** szerepelnek.

Például:

```text
A = 1, 2, 3
B = 3, 4, 5
```

A szimmetrikus különbség:

```text
1, 2, 4, 5
```

C#:

```csharp
A.SymmetricExceptWith(B);
```

---

# 16. `IsSubsetOf()`

Megvizsgálja, hogy egy halmaz egy másik halmaz **részhalmaza-e**.

Például:

```text
A = 1, 2
B = 1, 2, 3, 4
```

Ebben az esetben:

```text
A ⊆ B
```

C#:

```csharp
bool eredmeny = A.IsSubsetOf(B);
```

Az eredmény:

```text
true
```

---

# 17. `IsSupersetOf()`

Azt vizsgálja, hogy az aktuális halmaz **tartalmazza-e** a másik halmaz minden elemét.

```text
A = 1, 2, 3, 4
B = 2, 3
```

Ebben az esetben:

```text
A ⊇ B
```

C#:

```csharp
A.IsSupersetOf(B);
```

eredménye:

```text
true
```

---

# 18. `IsProperSubsetOf()`

Azt vizsgálja, hogy a halmaz **valódi részhalmaza** egy másik halmaznak.

Például:

```text
A = 1, 2
B = 1, 2, 3
```

A valódi részhalmaz:

```text
A ⊂ B
```

C#:

```csharp
A.IsProperSubsetOf(B);
```

eredménye:

```text
true
```

---

# 19. `IsProperSupersetOf()`

Azt vizsgálja, hogy az aktuális halmaz valódi felülhalmaza-e a másiknak.

```text
A = 1, 2, 3
B = 1, 2
```

Ekkor:

```csharp
A.IsProperSupersetOf(B);
```

eredménye:

```text
true
```

---

# 20. `Overlaps()`

Az `Overlaps()` azt vizsgálja, hogy van-e legalább egy közös elem a két halmazban.

Például:

```text
A = 1, 2, 3
B = 3, 4, 5
```

Van közös elem:

```text
3
```

Ezért:

```csharp
A.Overlaps(B);
```

eredménye:

```text
true
```

Ha:

```text
A = 1, 2
B = 3, 4
```

akkor:

```text
false
```

---

# 21. `SetEquals()`

A `SetEquals()` azt vizsgálja, hogy két halmaz ugyanazokat az elemeket tartalmazza-e.

Például:

```text
A = 1, 2, 3
B = 3, 2, 1
```

A sorrend nem számít.

Ezért:

```csharp
A.SetEquals(B);
```

eredménye:

```text
true
```

---

# 22. Halmazműveletek összefoglalása

A legfontosabb halmazműveletek:

```text
              A                B

           1  2  3          3  4  5
```

### Unió

```text
A ∪ B = 1 2 3 4 5
```

C#:

```csharp
A.UnionWith(B);
```

### Metszet

```text
A ∩ B = 3
```

C#:

```csharp
A.IntersectWith(B);
```

### Különbség

```text
A \ B = 1 2
```

C#:

```csharp
A.ExceptWith(B);
```

### Szimmetrikus különbség

```text
A △ B = 1 2 4 5
```

C#:

```csharp
A.SymmetricExceptWith(B);
```

---

# 23. `HashSet<T>` és `List<T>`

A két kollekció közötti különbség nagyon fontos.

| Tulajdonság              | `List<T>`           | `HashSet<T>`            |
| ------------------------ | ------------------- | ----------------------- |
| Duplikátum engedélyezett | ✅                  | ❌                      |
| Indexelés                | ✅                  | ❌                      |
| Egyedi elemek            | ❌                  | ✅                      |
| `Add()`                  | ✅                  | ✅                      |
| `Contains()`             | lineáris keresés    | átlagosan nagyon gyors  |
| Rendezett                | bejárási sorrendben | nem erre való           |
| Halmazműveletek          | ❌                  | ✅                      |
| Tipikus használat        | sorrend számít      | egyediség/tagság számít |

Például ha egy bevásárlólistán ugyanaz a termék többször is szerepelhet:

```csharp
List<string>
```

célszerű.

Ha csak az érdekel, hogy **mely termékek szerepelnek a listán, duplikáció nélkül**:

```csharp
HashSet<string>
```

jobb választás.

---

# 24. `HashSet<T>` és `Dictionary<TKey,TValue>`

A kettőt szintén érdemes megkülönböztetni.

### `HashSet<T>`

```text
Péter
Anna
János
```

Csak elemeket tárol.

### `Dictionary<TKey,TValue>`

```text
101 → Péter
102 → Anna
103 → János
```

Kulcs–érték párokat tárol.

Egyszerű szabály:

> Ha csak azt akarod tudni, hogy **egy elem szerepel-e**, használj `HashSet<T>`-et.

> Ha egy **kulcshoz értéket** szeretnél rendelni, használj `Dictionary<TKey,TValue>`-t.

---

# 25. `HashSet<T>` és a hash-elés

A névben szereplő **Hash** nem véletlen.

A `HashSet<T>` hash-alapú adatszerkezetet használ.

Egyszerűsítve:

```text
elem
 ↓
GetHashCode()
 ↓
hash érték
 ↓
belső tárolási hely
```

Ez teszi lehetővé, hogy a:

```csharp
Contains()
```

és más hasonló műveletek átlagosan nagyon gyorsak legyenek.

---

# 26. Egyedi objektumok és `Equals()` / `GetHashCode()`

Ha saját osztály objektumait tesszük `HashSet`-be:

```csharp
HashSet<Termek> termekek = new();
```

akkor fontos az objektumok egyenlőségének megfelelő kezelése.

A `HashSet<T>` az elemek egyediségének eldöntéséhez az **egyenlőség- és hash-kód alapú összehasonlítást** használja.

Ezért saját típusoknál fontos lehet:

```csharp
Equals()
```

és:

```csharp
GetHashCode()
```

megfelelő implementálása, vagy egy megfelelő `IEqualityComparer<T>` megadása.

---

# 27. Saját összehasonlító: `IEqualityComparer<T>`

A `HashSet<T>` konstruktorának megadhatunk saját összehasonlítót is.

Például stringeknél:

```csharp
HashSet<string> nevek =
    new(StringComparer.OrdinalIgnoreCase);
```

Így a következőket az összehasonlító azonosnak tekinti:

```text
Péter
péter
PÉTER
```

Ez hasznos lehet például felhasználónevek vagy más, kis- és nagybetűre érzéketlen adatok esetén.

---

# 28. `RemoveWhere()`

A `RemoveWhere()` egy feltétel alapján több elemet is törölhet.

Például:

```csharp
HashSet<int> szamok = new()
{
    1, 2, 3, 4, 5, 6
};

szamok.RemoveWhere(x => x % 2 == 0);
```

A páros számok törlődnek.

Az eredmény:

```text
1
3
5
```

A paraméterként megadott lambda kifejezés dönti el, mely elemeket kell eltávolítani.

---

# 29. `TryGetValue()`

A `HashSet<T>` rendelkezik `TryGetValue()` metódussal is, de itt más a szerepe, mint a `Dictionary` esetén.

A `HashSet<T>` esetén egy olyan elemet kereshetünk vele, amely az egyenlőségi szabályok alapján megegyezik a megadott értékkel, és visszakaphatjuk a halmazban ténylegesen tárolt példányt.

Egyszerű használat:

```csharp
if (nevek.TryGetValue("Péter", out string talalat))
{
    Console.WriteLine(talalat);
}
```

Ez főleg összetettebb objektumoknál lehet hasznos.

---

# 30. Fontos: a `HashSet` nem rendezett kollekció

A `HashSet<T>` nem arra szolgál, hogy az elemeket rendezett sorrendben tárolja.

Például:

```csharp
HashSet<int> szamok = new()
{
    50, 10, 30, 20, 40
};
```

nem szabad arra építeni, hogy a `foreach` eredménye:

```text
10
20
30
40
50
```

lesz.

Ha rendezett eredményre van szükségünk, használhatunk például:

```csharp
foreach (int szam in szamok.OrderBy(x => x))
{
    Console.WriteLine(szam);
}
```

vagy bizonyos esetekben `SortedSet<T>` lehet a megfelelő kollekció.

---

# 31. `HashSet<T>` és `SortedSet<T>`

A `SortedSet<T>` hasonló a `HashSet<T>`-hez, de az elemeket rendezett állapotban tartja.

| Tulajdonság           | `HashSet<T>` | `SortedSet<T>` |
| --------------------- | ------------ | -------------- |
| Egyedi elemek         | ✅           | ✅             |
| Duplikátum            | ❌           | ❌             |
| Gyors tagságvizsgálat | ✅           | ✅             |
| Rendezett elemek      | ❌           | ✅             |
| Halmazműveletek       | ✅           | ✅             |
| Indexelés             | ❌           | ❌             |

Egyszerűen:

```text
HashSet
→ egyediség + gyors keresés

SortedSet
→ egyediség + rendezett sorrend
```

---

# 32. A legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság   | Feladata                             |
| ----------------------- | ------------------------------------ |
| `Add()`                 | Elem hozzáadása                      |
| `Contains()`            | Elem keresése                        |
| `Remove()`              | Elem törlése                         |
| `RemoveWhere()`         | Feltételnek megfelelő elemek törlése |
| `Clear()`               | Összes elem törlése                  |
| `Count`                 | Elemek száma                         |
| `UnionWith()`           | Unió                                 |
| `IntersectWith()`       | Metszet                              |
| `ExceptWith()`          | Különbség                            |
| `SymmetricExceptWith()` | Szimmetrikus különbség               |
| `IsSubsetOf()`          | Részhalmaz vizsgálata                |
| `IsProperSubsetOf()`    | Valódi részhalmaz vizsgálata         |
| `IsSupersetOf()`        | Felülhalmaz vizsgálata               |
| `IsProperSupersetOf()`  | Valódi felülhalmaz vizsgálata        |
| `Overlaps()`            | Van-e közös elem                     |
| `SetEquals()`           | Azonos elemeket tartalmaz-e          |
| `TryGetValue()`         | Tárolt példány lekérése              |

---

# 33. Rövid összefoglalás

A `HashSet<T>` olyan kollekció, amely:

- **egyedi elemeket** tárol;
- nem használ kulcs–érték párokat;
- nem támogat indexelést;
- gyors tagságvizsgálatra alkalmas;
- automatikusan kiszűri a duplikátumokat;
- támogatja a klasszikus halmazműveleteket;
- nem garantál rendezett bejárási sorrendet.

A legfontosabb gondolat:

```text
List<T>
   ↓
elemek + sorrend + duplikáció lehet

HashSet<T>
   ↓
egyedi elemek + gyors keresés

Dictionary<TKey,TValue>
   ↓
kulcs → érték

SortedSet<T>
   ↓
egyedi + rendezett elemek
```

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `HashSet<int>` kollekciót! Adj hozzá tíz egész számot, amelyek között legyenek ismétlődő értékek is! Írd ki a halmaz tartalmát, és figyeld meg, hogyan kezeli a duplikátumokat!

**2.** Hozz létre egy `HashSet<string>` kollekciót, amely neveket tartalmaz! Adj hozzá legalább öt nevet, majd próbálj meg egy már létező nevet ismételten hozzáadni! Az `Add()` visszatérési értékének segítségével jelezd, hogy sikerült-e az új elem hozzáadása!

**3.** Hozz létre egy `HashSet<int>` kollekciót tíz számmal! A `Contains()` segítségével kérj be a felhasználótól egy számot, és vizsgáld meg, hogy szerepel-e a halmazban!

**4.** Hozz létre egy `HashSet<string>` kollekciót! A `Remove()` segítségével kérj be egy nevet, majd töröld, ha szerepel a halmazban! Jelezd a felhasználónak, hogy sikerült-e a törlés!

---

## Halmazműveletek

**5.** Hozz létre két `HashSet<int>` kollekciót! Az első tartalmazza az `1, 2, 3, 4, 5` számokat, a második pedig a `4, 5, 6, 7, 8` számokat! Az `UnionWith()` segítségével állítsd elő a két halmaz unióját!

**6.** Hozz létre két `HashSet<int>` kollekciót az előző feladathoz hasonló tartalommal! Az `IntersectWith()` segítségével keresd meg a két halmaz közös elemeit!

**7.** Hozz létre két `HashSet<int>` kollekciót! Az `ExceptWith()` segítségével állítsd elő az első halmaz azon elemeit, amelyek a másodikban nem szerepelnek!

**8.** Hozz létre két `HashSet<int>` kollekciót! A `SymmetricExceptWith()` segítségével határozd meg azokat az elemeket, amelyek pontosan az egyik halmazban szerepelnek!

---

## Részhalmazok és összetett feladatok

**9.** Hozz létre két `HashSet<int>` kollekciót! Vizsgáld meg az `IsSubsetOf()`, az `IsSupersetOf()`, az `Overlaps()` és a `SetEquals()` metódusok segítségével a két halmaz közötti kapcsolatokat! Az eredményeket írd ki a konzolra!

**10.** Készíts egy **duplikátumszűrő programot**! A felhasználó adjon meg egymás után 15 egész számot. A számokat egy `HashSet<int>` kollekcióban tárold. A program jelezze, ha a felhasználó olyan számot ad meg, amely korábban már szerepelt, majd a végén írja ki az összes különböző számot és a különböző számok darabszámát!
