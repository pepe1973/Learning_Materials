# Mi lehet tudni a `ArrayList`, kollekcióról `C#` esetén? Milyen fontos metódusai vannak?

Az **`ArrayList`** a .NET egyik régebbi, nem generikus kollekciója, amely különböző típusú elemek tárolására alkalmas.

A `System.Collections` névtérben található:

```csharp
using System.Collections;
```

Például:

```csharp
ArrayList lista = new ArrayList();

lista.Add(10);
lista.Add("Péter");
lista.Add(3.14);
lista.Add(true);
```

A lista így különböző típusú értékeket tartalmazhat:

```text
10
"Péter"
3.14
true
```

Ez az egyik legfontosabb különbség a modern generikus kollekciókhoz, például a `List<T>`-hez képest.

---

# 1. Miért létezik az `ArrayList`?

Az `ArrayList` a .NET korábbi verzióiban készült, amikor a **generikus kollekciók még nem álltak rendelkezésre**.

A modern C# programozásban általában:

```csharp
List<T>
```

használata ajánlott helyette.

Például régebbi megoldás:

```csharp
ArrayList lista = new ArrayList();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

Modern megoldás:

```csharp
List<int> lista = new List<int>();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

A `List<int>` általában jobb választás, mert **típusbiztos**, és elkerülhető a boxing/unboxing jelentős része.

---

# 2. Az `ArrayList` felépítése

Az `ArrayList` belső működése tömbszerű.

Egyszerűsítve:

```text
Index:    0       1       2       3
          ↓       ↓       ↓       ↓
        [10]   ["Péter"] [3.14] [true]
```

Az elemek indexszel elérhetők:

```csharp
Console.WriteLine(lista[0]);
```

Eredmény:

```text
10
```

A második elem:

```csharp
Console.WriteLine(lista[1]);
```

---

# 3. Az `ArrayList` nem generikus

A `List<T>` esetén meghatározzuk, hogy milyen típusú elemek kerülhetnek bele:

```csharp
List<int> szamok = new();
```

Ebben csak `int` értékek lehetnek.

Az `ArrayList` esetén nincs ilyen típusparaméter:

```csharp
ArrayList lista = new();
```

Ezért különböző típusokat is tárolhat:

```csharp
lista.Add(10);
lista.Add("Hello");
lista.Add(5.5);
lista.Add(true);
```

Ez rugalmas, de egyben problémákat is okozhat.

---

# 4. `Add()`

Az `Add()` egy új elemet helyez a lista végére.

```csharp
ArrayList lista = new ArrayList();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

A lista:

```text
10 → 20 → 30
```

Az `Add()` visszatérési értéke az új elem indexe.

```csharp
int index = lista.Add(40);

Console.WriteLine(index);
```

Eredmény:

```text
3
```

---

# 5. Indexelő használata

Az `ArrayList` elemei index alapján elérhetők:

```csharp
Console.WriteLine(lista[0]);
```

Az indexelés **nulláról kezdődik**:

```text
index      érték
  0          10
  1          20
  2          30
```

Ezért:

```csharp
lista[0]
```

az első elem,

```csharp
lista[2]
```

pedig a harmadik elem.

---

# 6. Elem módosítása

Az indexelő segítségével egy elem módosítható:

```csharp
lista[1] = 200;
```

Ha eredetileg:

```text
10
20
30
```

volt, akkor:

```text
10
200
30
```

lesz.

---

# 7. `Count`

A `Count` megadja az elemek számát.

```csharp
Console.WriteLine(lista.Count);
```

Ha a lista:

```text
10
20
30
```

akkor:

```text
3
```

az eredmény.

---

# 8. `Capacity`

A `Capacity` azt mutatja meg, hogy a kollekció belső tárolója hány elem számára rendelkezik kapacitással.

```csharp
Console.WriteLine(lista.Capacity);
```

A `Count` és a `Capacity` nem ugyanaz:

```text
Count
  ↓
hány elem van jelenleg?

Capacity
  ↓
hány elem számára van jelenleg lefoglalt kapacitás?
```

Például elképzelhető:

```text
Count    = 5
Capacity = 8
```

Amikor a kapacitás betelik, az `ArrayList` nagyobb belső tárterületet biztosít.

---

# 9. `Insert()`

Az `Insert()` segítségével egy adott indexre szúrhatunk be elemet.

```csharp
ArrayList lista = new();

lista.Add(10);
lista.Add(20);
lista.Add(30);

lista.Insert(1, 15);
```

Eredmény:

```text
index    érték

  0       10
  1       15
  2       20
  3       30
```

A beszúrás után a következő elemek indexe eltolódik.

---

# 10. `InsertRange()`

Egyszerre több elemet is beszúrhatunk:

```csharp
ArrayList lista = new();

lista.Add(10);
lista.Add(40);

ArrayList uj = new();

uj.Add(20);
uj.Add(30);

lista.InsertRange(1, uj);
```

Eredmény:

```text
10
20
30
40
```

---

# 11. `Remove()`

A `Remove()` egy adott érték **első előfordulását** törli.

```csharp
ArrayList lista = new();

lista.Add(10);
lista.Add(20);
lista.Add(30);

lista.Remove(20);
```

Eredmény:

```text
10
30
```

---

# 12. `RemoveAt()`

A `RemoveAt()` egy adott **indexen található elemet** töröl.

```csharp
lista.RemoveAt(0);
```

Ha:

```text
10
20
30
```

volt a lista, akkor:

```text
20
30
```

marad.

---

# 13. `RemoveRange()`

Több egymást követő elem törlésére használható.

```csharp
lista.RemoveRange(1, 2);
```

Az első argumentum:

```text
1
```

a kezdő index.

A második:

```text
2
```

a törlendő elemek száma.

Például:

```text
10
20
30
40
50
```

esetén:

```csharp
lista.RemoveRange(1, 2);
```

eredménye:

```text
10
40
50
```

---

# 14. `Clear()`

A `Clear()` az összes elemet törli:

```csharp
lista.Clear();
```

Ezután:

```csharp
lista.Count
```

értéke:

```text
0
```

---

# 15. `Contains()`

A `Contains()` segítségével megvizsgálható, hogy szerepel-e egy érték a listában.

```csharp
if (lista.Contains(20))
{
    Console.WriteLine("Az elem megtalálható.");
}
```

A visszatérési érték `bool`:

```text
true
false
```

---

# 16. `IndexOf()`

Az `IndexOf()` megkeresi egy érték első előfordulásának indexét.

```csharp
int index = lista.IndexOf(30);
```

Ha a `30` a 2-es indexen van:

```text
index = 2
```

Ha nem található:

```text
index = -1
```

---

# 17. `LastIndexOf()`

A `LastIndexOf()` az érték **utolsó előfordulásának indexét** adja meg.

Például:

```csharp
ArrayList lista = new();

lista.Add(10);
lista.Add(20);
lista.Add(10);
lista.Add(30);
lista.Add(10);

int index = lista.LastIndexOf(10);
```

Ekkor:

```text
index = 4
```

---

# 18. `Sort()`

Az `ArrayList` elemei rendezhetők a `Sort()` segítségével.

```csharp
ArrayList lista = new();

lista.Add(40);
lista.Add(10);
lista.Add(30);
lista.Add(20);

lista.Sort();
```

Eredmény:

```text
10
20
30
40
```

Fontos: a lista elemeinek egymással összehasonlíthatónak kell lenniük.

Ezért például egy teljesen vegyes:

```csharp
10
"Péter"
3.14
```

lista rendezése problémás lehet.

---

# 19. `Reverse()`

A `Reverse()` megfordítja az elemek sorrendjét.

```csharp
ArrayList lista = new();

lista.Add(10);
lista.Add(20);
lista.Add(30);

lista.Reverse();
```

Eredmény:

```text
30
20
10
```

---

# 20. `ToArray()`

Az `ArrayList` tartalma tömbbé alakítható:

```csharp
object[] tomb =
    lista.ToArray();
```

Nagyon fontos, hogy az eredmény típusa:

```csharp
object[]
```

mivel az `ArrayList` elemei is `object` típusúként kezelhetők.

---

# 21. `CopyTo()`

Az `ArrayList` elemei egy tömbbe másolhatók:

```csharp
object[] tomb =
    new object[lista.Count];

lista.CopyTo(tomb);
```

---

# 22. `GetRange()`

A `GetRange()` segítségével a lista egy részét kérhetjük le.

```csharp
ArrayList resz =
    lista.GetRange(1, 2);
```

A jelentése:

```text
1 → kezdő index
2 → elemszám
```

Ha:

```text
10
20
30
40
50
```

a lista, akkor:

```csharp
lista.GetRange(1, 2);
```

eredménye:

```text
20
30
```

---

# 23. `foreach` használata

Az `ArrayList` elemein `foreach` ciklussal is végigmehetünk.

```csharp
ArrayList lista = new();

lista.Add(10);
lista.Add(20);
lista.Add(30);

foreach (object elem in lista)
{
    Console.WriteLine(elem);
}
```

Eredmény:

```text
10
20
30
```

Mivel az `ArrayList` nem generikus, az elemeket általában `object`-ként kezeljük.

---

# 24. Boxing az `ArrayList` használatakor

Ez egy nagyon fontos fogalom.

Ha értéktípust helyezünk egy `ArrayList`-be:

```csharp
int szam = 10;

ArrayList lista = new();

lista.Add(szam);
```

akkor az `int` érték **boxing** műveleten megy keresztül.

Egyszerűsítve:

```text
int
 ↓
boxing
 ↓
object
```

Amikor visszakérjük:

```csharp
int szam2 = (int)lista[0];
```

akkor **unboxing** történik:

```text
object
 ↓
unboxing
 ↓
int
```

Ez a `List<int>` esetében általában elkerülhető.

---

# 25. Miért előnyösebb a `List<T>`?

Hasonlítsuk össze:

```csharp
ArrayList lista = new();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

és:

```csharp
List<int> lista = new();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

A második megoldás előnye:

- típusbiztos;
- nincs szükség explicit castokra az elemek lekérésekor;
- értéktípusoknál elkerülhető a felesleges boxing/unboxing;
- a fordító több hibát képes már fordításkor jelezni.

Például:

```csharp
List<int> lista = new();

lista.Add("Péter");
```

már fordítási hibát okoz.

Az `ArrayList` viszont elfogadja:

```csharp
ArrayList lista = new();

lista.Add("Péter");
lista.Add(10);
```

---

# 26. Típuskonverzió és `ArrayList`

Vegyük ezt:

```csharp
ArrayList lista = new();

lista.Add(10);

int szam = (int)lista[0];
```

Az `(int)` cast azért szükséges, mert az `ArrayList` elemeit `object` típusúként kapjuk vissza.

Ha helytelen típust használunk:

```csharp
string szam = (string)lista[0];
```

akkor futásidejű hiba, például `InvalidCastException` keletkezhet.

Ez a típusbiztonság hiányának egyik hátránya.

---

# 27. `ArrayList` és `List<T>` összehasonlítása

| Tulajdonság                     | `ArrayList`   | `List<T>`       |
| ------------------------------- | ------------- | --------------- |
| Generikus                       | ❌            | ✅              |
| Típusbiztos                     | ❌            | ✅              |
| Indexelés                       | ✅            | ✅              |
| Dinamikus méret                 | ✅            | ✅              |
| `Add()`                         | ✅            | ✅              |
| `Remove()`                      | ✅            | ✅              |
| `Insert()`                      | ✅            | ✅              |
| `Sort()`                        | ✅            | ✅              |
| `Reverse()`                     | ✅            | ✅              |
| `Contains()`                    | ✅            | ✅              |
| `Count`                         | ✅            | ✅              |
| Boxing/unboxing értéktípusoknál | lehet         | általában nincs |
| Modern C#-ban ajánlott          | általában nem | igen            |

---

# 28. Mikor használjuk az `ArrayList`-et?

Modern C# alkalmazásokban **általában nem ezt választjuk**.

Ha például egész számokat szeretnénk tárolni:

```csharp
List<int> szamok = new();
```

ha stringeket:

```csharp
List<string> nevek = new();
```

Ha saját objektumokat:

```csharp
List<Termek> termekek = new();
```

Az `ArrayList` inkább azért fontos, mert:

- régi .NET kódokban találkozhatunk vele;
- megértéséhez fontos a nem generikus kollekciók működésének ismerete;
- jól szemlélteti a boxing/unboxing problémáját.

---

# 29. A legfontosabb metódusok összefoglalva

| Metódus / tulajdonság | Feladat                      |
| --------------------- | ---------------------------- |
| `Add()`               | Elem hozzáadása              |
| `Insert()`            | Elem beszúrása adott indexre |
| `InsertRange()`       | Több elem beszúrása          |
| `Remove()`            | Első megadott érték törlése  |
| `RemoveAt()`          | Elem törlése index alapján   |
| `RemoveRange()`       | Több elem törlése            |
| `Clear()`             | Minden elem törlése          |
| `Contains()`          | Elem keresése                |
| `IndexOf()`           | Első előfordulás indexe      |
| `LastIndexOf()`       | Utolsó előfordulás indexe    |
| `Sort()`              | Rendezés                     |
| `Reverse()`           | Sorrend megfordítása         |
| `GetRange()`          | Részlista lekérése           |
| `ToArray()`           | Tömbbé alakítás              |
| `CopyTo()`            | Tömbbe másolás               |
| `Count`               | Elemszám                     |
| `Capacity`            | Belső kapacitás              |

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `ArrayList` kollekciót, majd adj hozzá öt egész számot az `Add()` metódussal! Írd ki az elemeket `foreach` segítségével!

**2.** Hozz létre egy `ArrayList` kollekciót, amelyben stringeket tárolsz! Adj hozzá öt nevet, majd írd ki őket!

**3.** Hozz létre egy `ArrayList` kollekciót, amelyben egész számokat, lebegőpontos számokat és stringeket is tárolsz! Írd ki az összes elemet!

**4.** Hozz létre egy `ArrayList` kollekciót öt egész számmal! Az indexelő segítségével írd ki a második és a negyedik elemet!

**5.** Hozz létre egy `ArrayList` kollekciót öt egész számmal! A `Count` segítségével írd ki az elemek számát, majd a `Capacity` segítségével az aktuális kapacitást!

---

## Hozzáadás és módosítás

**6.** Hozz létre egy `ArrayList` kollekciót az `10, 20, 30, 40` értékekkel! Az indexelő segítségével módosítsd a `20` értéket `25`-re!

**7.** Hozz létre egy `ArrayList` kollekciót az `10, 20, 30` értékekkel! Az `Insert()` segítségével szúrj be egy `15` értéket a `10` és `20` közé!

**8.** Hozz létre két `ArrayList` kollekciót! Az egyik tartalmazzon három nevet, a másik pedig két nevet! Az `InsertRange()` segítségével szúrd be a második lista elemeit az első lista közepére!

---

## Keresés

**9.** Hozz létre egy `ArrayList` kollekciót tíz egész számmal! A `Contains()` segítségével vizsgáld meg, hogy szerepel-e benne a felhasználó által megadott szám!

**10.** Hozz létre egy `ArrayList` kollekciót! Az `IndexOf()` segítségével keresd meg egy adott szám első előfordulásának indexét!

**11.** Hozz létre egy `ArrayList` kollekciót, amelyben többször is szerepel ugyanaz a szám! A `LastIndexOf()` segítségével keresd meg az adott szám utolsó előfordulását!

---

## Törlés

**12.** Hozz létre egy `ArrayList` kollekciót öt egész számmal! A `Remove()` segítségével törölj egy konkrét értéket!

**13.** Hozz létre egy `ArrayList` kollekciót öt egész számmal! A `RemoveAt()` segítségével töröld a harmadik elemet!

**14.** Hozz létre egy `ArrayList` kollekciót tíz egész számmal! A `RemoveRange()` segítségével töröld a 3. indextől kezdődő három elemet!

**15.** Hozz létre egy `ArrayList` kollekciót! A `Clear()` segítségével töröld az összes elemet, majd ellenőrizd a `Count` értékét!

---

## Rendezés és részlista

**16.** Hozz létre egy `ArrayList` kollekciót öt, véletlenszerű sorrendben megadott egész számmal! A `Sort()` segítségével rendezd növekvő sorrendbe!

**17.** Hozz létre egy `ArrayList` kollekciót öt egész számmal! A `Reverse()` segítségével fordítsd meg az elemek sorrendjét!

**18.** Hozz létre egy `ArrayList` kollekciót tíz egész számmal! A `GetRange()` segítségével készíts belőle egy új `ArrayList`-et, amely csak az 5–8. elemeket tartalmazza!

---

## Boxing, unboxing és összetett feladatok

**19.** Hozz létre egy `ArrayList` kollekciót, amelyben öt `int` értéket tárolsz! `foreach` segítségével járd végig a listát, és az elemeket `int` típusra alakítva számítsd ki az összegüket! Figyeld meg, miért van szükség típuskonverzióra!

**20.** Készíts egy egyszerű **bevásárlólista-programot** `ArrayList` segítségével! A program tudjon:

- új terméket hozzáadni;
- terméket beszúrni adott pozícióra;
- terméket törölni;
- megkeresni egy terméket;
- kiírni az összes terméket;
- megadni a termékek számát;
- rendezni a termékeket ábécésorrendbe.

A program elkészítése után gondold át, hogy **miért lenne célszerűbb ugyanezt `List<string>` segítségével megvalósítani**.
