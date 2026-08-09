# Mi lehet tudni a `List<T>`, kollekcióról `C#` esetén? Milyen fontos metódusai vannak?

# `List<T>` kollekció C# esetén

A **`List<T>`** a C# egyik legfontosabb és leggyakrabban használt generikus kollekciója. Akkor használjuk, amikor **azonos típusú elemekből álló, dinamikusan változtatható méretű listára** van szükségünk.

A `List<T>` a:

```csharp
System.Collections.Generic
```

névtérben található.

Ezért hagyományosan:

```csharp
using System.Collections.Generic;
```

szükséges hozzá, bár modern .NET projektekben a **global using** miatt ez sokszor automatikusan rendelkezésre áll.

---

# 1. A `List<T>` alapfogalma

A `T` a lista **típusparamétere**.

Például:

```csharp
List<int> szamok = new List<int>();
```

Ez egy olyan lista, amelyben csak `int` értékeket tárolhatunk.

```csharp
szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

A lista:

```text
10
20
30
```

Létrehozhatunk `string` listát is:

```csharp
List<string> nevek = new List<string>();

nevek.Add("Péter");
nevek.Add("Anna");
nevek.Add("János");
```

Itt:

```text
T = string
```

---

# 2. A `List<T>` dinamikus

A tömbhöz képest fontos különbség, hogy a `List<T>` mérete **futás közben változhat**.

Tömb:

```csharp
int[] szamok = new int[3];
```

A tömb három elem számára biztosít helyet.

A `List<T>` esetén viszont:

```csharp
List<int> szamok = new List<int>();

szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
szamok.Add(40);
szamok.Add(50);
```

nem kellett előre megmondanunk, hány elemet fog tartalmazni.

---

# 3. Lista inicializálása

Létrehozhatunk üres listát:

```csharp
List<int> szamok = new List<int>();
```

Majd elemeket adhatunk hozzá:

```csharp
szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

Vagy rögtön feltölthetjük:

```csharp
List<int> szamok = new List<int>
{
    10,
    20,
    30,
    40,
    50
};
```

Modern C# esetén rövidebb formát is használhatunk:

```csharp
List<int> szamok =
[
    10, 20, 30, 40, 50
];
```

---

# 4. Elem elérése index alapján

A `List<T>` egyik fontos tulajdonsága, hogy az elemek **indexelhetők**.

```csharp
List<string> nevek =
[
    "Péter",
    "Anna",
    "János"
];
```

Az első elem:

```csharp
Console.WriteLine(nevek[0]);
```

A második:

```csharp
Console.WriteLine(nevek[1]);
```

A harmadik:

```csharp
Console.WriteLine(nevek[2]);
```

Az indexelés **0-tól kezdődik**.

```text
index     érték

  0       Péter
  1       Anna
  2       János
```

---

# 5. Elem módosítása

Az indexelő segítségével egy meglévő elem értékét is módosíthatjuk.

```csharp
List<string> nevek =
[
    "Péter",
    "Anna",
    "János"
];

nevek[1] = "Katalin";
```

A lista ezután:

```text
Péter
Katalin
János
```

---

# 6. `Count`

A `Count` tulajdonság megadja, hogy **hány elem található a listában**.

```csharp
List<int> szamok =
[
    10, 20, 30, 40
];

Console.WriteLine(szamok.Count);
```

Eredmény:

```text
4
```

Fontos:

```csharp
szamok.Count
```

nem ugyanaz, mint:

```csharp
szamok.Capacity
```

A `Count` a ténylegesen tárolt elemek számát jelenti.

---

# 7. `Capacity`

A `Capacity` azt mutatja meg, hogy a lista **belső tárolója jelenleg hány elem számára rendelkezik kapacitással**.

```csharp
List<int> szamok = new List<int>();

Console.WriteLine(szamok.Count);
Console.WriteLine(szamok.Capacity);
```

Kezdetben:

```text
Count    → tényleges elemek száma
Capacity → belső kapacitás
```

A `List<T>` szükség esetén automatikusan növeli a kapacitását.

A legtöbb programban a `Capacity` kezelésével nem kell foglalkoznunk.

---

# 8. `Add()`

Az `Add()` egy új elemet helyez a lista végére.

```csharp
List<int> szamok = new List<int>();

szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

Eredmény:

```text
10
20
30
```

---

# 9. `AddRange()`

Az `AddRange()` egyszerre több elemet ad hozzá.

```csharp
List<int> szamok =
[
    10, 20, 30
];

List<int> tovabbiSzamok =
[
    40, 50, 60
];

szamok.AddRange(tovabbiSzamok);
```

Eredmény:

```text
10
20
30
40
50
60
```

---

# 10. `Insert()`

Az `Insert()` egy adott indexre szúr be egy elemet.

```csharp
List<string> nevek =
[
    "Péter",
    "János"
];

nevek.Insert(1, "Anna");
```

Eredmény:

```text
Péter
Anna
János
```

Az `1` azt jelenti, hogy az új elem az **1-es indexre** kerül.

---

# 11. `InsertRange()`

Több elemet is beszúrhatunk egy adott pozícióra.

```csharp
List<int> szamok =
[
    10, 50
];

List<int> ujSzamok =
[
    20, 30, 40
];

szamok.InsertRange(1, ujSzamok);
```

Eredmény:

```text
10
20
30
40
50
```

---

# 12. `Remove()`

A `Remove()` egy adott érték **első előfordulását** törli.

```csharp
List<int> szamok =
[
    10, 20, 30, 20
];

szamok.Remove(20);
```

Eredmény:

```text
10
30
20
```

Csak az első `20` került törlésre.

---

# 13. `RemoveAt()`

A `RemoveAt()` egy adott indexen lévő elemet töröl.

```csharp
List<string> nevek =
[
    "Péter",
    "Anna",
    "János"
];

nevek.RemoveAt(1);
```

Eredmény:

```text
Péter
János
```

Az `Anna` került törlésre.

---

# 14. `RemoveRange()`

Egyszerre több egymást követő elemet törölhetünk.

```csharp
List<int> szamok =
[
    10, 20, 30, 40, 50
];

szamok.RemoveRange(1, 3);
```

Az első paraméter:

```text
1
```

a kezdőindex.

A második:

```text
3
```

a törlendő elemek száma.

Eredmény:

```text
10
50
```

---

# 15. `Clear()`

A `Clear()` törli a lista összes elemét.

```csharp
List<int> szamok =
[
    10, 20, 30
];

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

# 16. `Contains()`

Megvizsgálja, hogy a lista tartalmaz-e egy adott értéket.

```csharp
List<int> szamok =
[
    10, 20, 30
];

bool van = szamok.Contains(20);

Console.WriteLine(van);
```

Eredmény:

```text
True
```

Ha nincs benne:

```csharp
szamok.Contains(100);
```

eredménye:

```text
False
```

---

# 17. `IndexOf()`

Megkeresi egy elem első előfordulásának indexét.

```csharp
List<string> nevek =
[
    "Péter",
    "Anna",
    "János"
];

int index = nevek.IndexOf("Anna");

Console.WriteLine(index);
```

Eredmény:

```text
1
```

Ha az elem nem található, az eredmény:

```text
-1
```

---

# 18. `LastIndexOf()`

Az elem **utolsó előfordulásának indexét** adja vissza.

```csharp
List<int> szamok =
[
    10, 20, 30, 20, 40
];

int index = szamok.LastIndexOf(20);
```

Az eredmény:

```text
3
```

---

# 19. `Sort()`

A `Sort()` rendezi a lista elemeit.

```csharp
List<int> szamok =
[
    50, 10, 40, 20, 30
];

szamok.Sort();
```

Eredmény:

```text
10
20
30
40
50
```

Szövegek esetén is használható:

```csharp
List<string> nevek =
[
    "János",
    "Anna",
    "Péter"
];

nevek.Sort();
```

---

# 20. `Reverse()`

Megfordítja a lista sorrendjét.

```csharp
List<int> szamok =
[
    10, 20, 30, 40
];

szamok.Reverse();
```

Eredmény:

```text
40
30
20
10
```

Fontos, hogy a `Reverse()` **nem csökkenő sorrendbe rendez**, hanem egyszerűen megfordítja az aktuális sorrendet.

---

# 21. `Find()`

A `Find()` segítségével feltétel alapján kereshetünk.

```csharp
List<int> szamok =
[
    10, 25, 40, 55, 70
];

int eredmeny = szamok.Find(x => x > 50);
```

Az eredmény:

```text
55
```

A:

```csharp
x => x > 50
```

egy lambda kifejezés.

Jelentése:

> Keressük meg az első olyan elemet, amely nagyobb 50-nél.

---

# 22. `FindAll()`

A `Find()` csak az első megfelelő elemet adja vissza.

A `FindAll()` **az összes megfelelő elemet** visszaadja.

```csharp
List<int> szamok =
[
    10, 25, 40, 55, 70
];

List<int> eredmeny =
    szamok.FindAll(x => x > 40);
```

Eredmény:

```text
55
70
```

---

# 23. `FindIndex()`

Megkeresi az első olyan elem indexét, amely megfelel egy feltételnek.

```csharp
List<int> szamok =
[
    10, 25, 40, 55, 70
];

int index =
    szamok.FindIndex(x => x > 40);
```

Eredmény:

```text
3
```

Mert a `40` utáni első 40-nél nagyobb érték az `55`, amely a 3-as indexen található.

---

# 24. `Exists()`

Megvizsgálja, hogy létezik-e olyan elem, amely megfelel egy feltételnek.

```csharp
List<int> szamok =
[
    10, 20, 30, 40
];

bool van = szamok.Exists(x => x > 35);
```

Eredmény:

```text
True
```

---

# 25. `TrueForAll()`

Azt vizsgálja, hogy **minden elem** megfelel-e a feltételnek.

```csharp
List<int> szamok =
[
    10, 20, 30
];

bool eredmeny =
    szamok.TrueForAll(x => x > 0);
```

Eredmény:

```text
True
```

Ha például:

```csharp
List<int> szamok =
[
    10, 20, -5
];
```

akkor:

```csharp
szamok.TrueForAll(x => x > 0);
```

eredménye:

```text
False
```

---

# 26. `ForEach()`

A `ForEach()` minden elemre végrehajt egy megadott műveletet.

```csharp
List<int> szamok =
[
    10, 20, 30
];

szamok.ForEach(x =>
    Console.WriteLine(x));
```

Ez lényegében egy rövid módja annak, hogy minden elemen végrehajtsunk egy műveletet.

Hagyományos `foreach`:

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

A `ForEach()` és a `foreach` nem teljesen ugyanazt jelenti, de egyszerű kiírásoknál hasonló eredményre használhatók.

---

# 27. `ToArray()`

A lista tartalmát tömbbé alakítja.

```csharp
List<int> szamok =
[
    10, 20, 30
];

int[] tomb = szamok.ToArray();
```

Most rendelkezünk:

```text
List<int>
     ↓
int[]
```

---

# 28. `GetRange()`

A lista egy részéből új `List<T>` példányt készít.

```csharp
List<int> szamok =
[
    10, 20, 30, 40, 50
];

List<int> resz =
    szamok.GetRange(1, 3);
```

A `resz` tartalma:

```text
20
30
40
```

---

# 29. `RemoveAll()`

Eltávolítja az összes olyan elemet, amely megfelel egy feltételnek.

```csharp
List<int> szamok =
[
    10, 25, 30, 45, 50
];

szamok.RemoveAll(x => x > 40);
```

Eredmény:

```text
10
25
30
```

---

# 30. `TrimExcess()`

A lista belső kapacitását a tényleges elemszámhoz közelíti.

```csharp
szamok.TrimExcess();
```

Ez általában nem olyan metódus, amelyet kezdőként gyakran kell használni. Normál programozás során a `List<T>` automatikusan kezeli a kapacitását.

---

# 31. `List<T>` és `foreach`

A `List<T>` egyik leggyakoribb használata a `foreach`.

```csharp
List<string> nevek =
[
    "Péter",
    "Anna",
    "János"
];

foreach (string nev in nevek)
{
    Console.WriteLine(nev);
}
```

Eredmény:

```text
Péter
Anna
János
```

---

# 32. `List<T>` és `for`

Indexelhetősége miatt `for` ciklussal is könnyen kezelhető.

```csharp
List<int> szamok =
[
    10, 20, 30, 40
];

for (int i = 0; i < szamok.Count; i++)
{
    Console.WriteLine(szamok[i]);
}
```

Itt különösen fontos, hogy:

```csharp
szamok.Count
```

értéket használjunk a ciklus feltételében, ne egy előre rögzített számot.

---

# 33. `List<T>` és objektumok

A lista nem csak egyszerű típusokat tárolhat.

Például létrehozhatunk egy `Book` osztályt:

```csharp
class Book
{
    public string Cim { get; set; }
    public string Szerzo { get; set; }
}
```

Majd:

```csharp
List<Book> konyvek =
[
    new Book
    {
        Cim = "A könyv címe",
        Szerzo = "Kovács Péter"
    },

    new Book
    {
        Cim = "Második könyv",
        Szerzo = "Nagy Anna"
    }
];
```

Ez egy nagyon gyakori felhasználási mód backend- és adatbázis-kezelő programokban.

---

# 34. `List<T>` legfontosabb metódusai egyben

Érdemes ezt a táblázatot megtanulni:

| Metódus         | Feladat                    |
| --------------- | -------------------------- |
| `Add()`         | Egy elem hozzáadása        |
| `AddRange()`    | Több elem hozzáadása       |
| `Insert()`      | Elem beszúrása             |
| `InsertRange()` | Több elem beszúrása        |
| `Remove()`      | Érték alapján törlés       |
| `RemoveAt()`    | Index alapján törlés       |
| `RemoveRange()` | Több elem törlése          |
| `RemoveAll()`   | Feltétel alapján törlés    |
| `Clear()`       | Minden elem törlése        |
| `Contains()`    | Érték keresése             |
| `IndexOf()`     | Első előfordulás indexe    |
| `LastIndexOf()` | Utolsó előfordulás indexe  |
| `Find()`        | Első megfelelő elem        |
| `FindAll()`     | Minden megfelelő elem      |
| `FindIndex()`   | Első megfelelő elem indexe |
| `Exists()`      | Létezik-e megfelelő elem?  |
| `TrueForAll()`  | Minden elem megfelel-e?    |
| `Sort()`        | Rendezés                   |
| `Reverse()`     | Sorrend megfordítása       |
| `ForEach()`     | Művelet minden elemen      |
| `GetRange()`    | Részlista létrehozása      |
| `ToArray()`     | Tömbbé alakítás            |

A legfontosabb tulajdonságok pedig:

```text
Count
Capacity
```

---

# 35. `List<T>` vagy tömb?

Ez is fontos különbség.

### Tömb:

```csharp
int[] szamok = new int[5];
```

A mérete alapvetően fix.

### `List<T>`:

```csharp
List<int> szamok = new List<int>();
```

A mérete dinamikusan változik.

Ezért általános esetben:

> Ha nem tudjuk előre, hány elemre lesz szükségünk, a `List<T>` kényelmesebb választás.

---

# Összefoglalás

A `List<T>` egy **dinamikus, generikus, indexelhető kollekció**, amely azonos típusú elemek tárolására szolgál.

A legfontosabb műveletek:

```text
Hozzáadás
   ↓
Add()
AddRange()
Insert()
InsertRange()

Törlés
   ↓
Remove()
RemoveAt()
RemoveRange()
RemoveAll()
Clear()

Keresés
   ↓
Contains()
IndexOf()
Find()
FindAll()
FindIndex()
Exists()

Rendezés
   ↓
Sort()
Reverse()

Egyéb
   ↓
Count
Capacity
ForEach()
GetRange()
ToArray()
```

**Gyakorlati szempontból a `List<T>` legyen az egyik első kollekció, amelyet alaposan megtanulsz**, mert nagyon sok C# alkalmazásban találkozol vele.

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `List<int>` listát, amely kezdetben az `10, 20, 30, 40, 50` számokat tartalmazza! Írd ki az összes elemet `foreach` ciklussal!

**2.** Hozz létre egy üres `List<string>` listát! Az `Add()` segítségével adj hozzá öt nevet, majd írd ki őket!

**3.** Hozz létre egy `List<double>` listát! Adj hozzá öt tetszőleges számot, majd számítsd ki és írd ki az elemek összegét!

**4.** Hozz létre egy `List<int>` listát! Kérj be a felhasználótól egy számot, majd a `Contains()` segítségével vizsgáld meg, hogy szerepel-e a listában!

**5.** Hozz létre egy `List<string>` listát nevekkel! Az `IndexOf()` segítségével keresd meg egy megadott név indexét!

---

## Hozzáadás és beszúrás

**6.** Hozz létre egy `List<int>` listát! Az `Add()` segítségével adj hozzá tíz egész számot! Ezután az `AddRange()` segítségével adj hozzá további öt számot!

**7.** Hozz létre egy három elemet tartalmazó `List<string>` listát! Az `Insert()` segítségével szúrj be egy új nevet a lista második pozíciójára!

**8.** Hozz létre egy `List<int>` listát öt számmal! Egy másik listából az `InsertRange()` segítségével szúrj be három új elemet a lista közepére!

---

## Törlés

**9.** Hozz létre egy `List<int>` listát! A `Remove()` segítségével törölj egy konkrét értéket a listából!

**10.** Hozz létre egy `List<string>` listát öt névvel! A `RemoveAt()` segítségével töröld a harmadik elemet!

**11.** Hozz létre egy `List<int>` listát tíz számmal! A `RemoveRange()` segítségével töröld a 3-as indexű elemtől kezdődően a következő három elemet!

**12.** Hozz létre egy `List<int>` listát pozitív és negatív számokkal! A `RemoveAll()` segítségével töröld az összes negatív számot!

**13.** Hozz létre egy listát! Írd ki a lista elemszámát, majd a `Clear()` segítségével töröld az összes elemet, végül ismét írd ki az elemszámot!

---

## Keresés

**14.** Hozz létre egy `List<int>` listát! A `Find()` segítségével keresd meg az első 50-nél nagyobb számot!

**15.** Hozz létre egy `List<int>` listát! A `FindAll()` segítségével keresd meg az összes páros számot!

**16.** Hozz létre egy `List<int>` listát! Az `Exists()` segítségével vizsgáld meg, hogy található-e benne 100-nál nagyobb érték!

**17.** Hozz létre egy `List<int>` listát! A `TrueForAll()` segítségével vizsgáld meg, hogy minden eleme pozitív-e!

---

## Rendezés és egyéb műveletek

**18.** Hozz létre egy rendezetlen `List<int>` listát! A `Sort()` segítségével rendezd növekvő sorrendbe, majd a `Reverse()` segítségével fordítsd meg a sorrendet!

**19.** Hozz létre egy `List<string>` listát legalább tíz névvel! A `GetRange()` segítségével hozz létre egy új listát, amely az eredeti lista középső négy elemét tartalmazza!

**20.** Hozz létre egy `List<int>` listát! A `ForEach()` segítségével írd ki minden elem kétszeresét, majd a `ToArray()` segítségével alakítsd át a listát tömbbé! A létrejött tömb elemeit is írd ki!
