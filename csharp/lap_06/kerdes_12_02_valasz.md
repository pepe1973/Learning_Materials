# Mi lehet tudni a `SortedDictionary<TKey, TValue> kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A **`SortedDictionary<TKey, TValue>`** egy generikus kulcs–érték alapú kollekció a C#-ban, amely a `Dictionary<TKey, TValue>`-hez hasonlóan **kulcs–érték párokat** tárol, de van egy fontos különbség:

> A `SortedDictionary` az elemeket **kulcs szerint rendezve** tárolja.

A `System.Collections.Generic` névtérben található:

```csharp
using System.Collections.Generic;
```

Alapvető létrehozása:

```csharp
SortedDictionary<int, string> tanulok = new();

tanulok.Add(103, "Péter");
tanulok.Add(101, "Anna");
tanulok.Add(102, "János");
```

A bejárás eredménye kulcs szerint rendezett lesz:

```text
101 → Anna
102 → János
103 → Péter
```

---

# 1. A `SortedDictionary<TKey, TValue>` felépítése

A típus két generikus paramétert használ:

```csharp
SortedDictionary<TKey, TValue>
```

ahol:

- `TKey` → a kulcs típusa,
- `TValue` → az érték típusa.

Például:

```csharp
SortedDictionary<int, string> tanulok = new();
```

esetén:

```text
TKey   = int
TValue = string
```

Így például:

```text
101 → Anna
102 → János
103 → Péter
```

---

# 2. Mi a legfontosabb különbség a `Dictionary`-hez képest?

A `Dictionary<TKey, TValue>` elsődleges célja a gyors kulcs alapú keresés.

A `SortedDictionary<TKey, TValue>` emellett **kulcs szerint rendezve tartja az elemeket**.

Például:

```csharp
Dictionary<int, string> lista = new();

lista.Add(30, "Harminc");
lista.Add(10, "Tíz");
lista.Add(20, "Húsz");
```

Ezzel szemben:

```csharp
SortedDictionary<int, string> lista = new();

lista.Add(30, "Harminc");
lista.Add(10, "Tíz");
lista.Add(20, "Húsz");
```

A `SortedDictionary` bejárásakor a kulcsok rendezett sorrendben jelennek meg:

```text
10 → Tíz
20 → Húsz
30 → Harminc
```

---

# 3. A rendezés a kulcs alapján történik

Nagyon fontos:

> A `SortedDictionary` **nem az értékeket rendezi**, hanem a kulcsokat.

Például:

```csharp
SortedDictionary<int, string> tanulok = new();

tanulok.Add(103, "Zoltán");
tanulok.Add(101, "Péter");
tanulok.Add(102, "Anna");
```

A sorrend:

```text
101 → Péter
102 → Anna
103 → Zoltán
```

nem pedig:

```text
102 → Anna
101 → Péter
103 → Zoltán
```

Tehát a `string` értékek sorrendje nem számít.

---

# 4. A kulcsoknak összehasonlíthatónak kell lenniük

A `SortedDictionary`-nek tudnia kell eldönteni, hogy két kulcs közül melyik a kisebb vagy nagyobb.

Az alapértelmezett rendezéshez a kulcs típusának megfelelő összehasonlíthatóságra van szükség.

Például ezek természetesen rendezhetők:

```csharp
SortedDictionary<int, string>
```

```csharp
SortedDictionary<string, int>
```

```csharp
SortedDictionary<DateTime, string>
```

Az `int` például természetes módon rendezhető:

```text
1 < 2 < 3 < 4
```

A stringek esetében pedig a használt összehasonlító szabály határozza meg a sorrendet.

---

# 5. Létrehozás kezdőértékekkel

A kollekció kezdőértékekkel is létrehozható:

```csharp
SortedDictionary<int, string> tanulok = new()
{
    [103] = "Péter",
    [101] = "Anna",
    [102] = "János"
};
```

A kulcsok ettől még rendezve lesznek:

```text
101 → Anna
102 → János
103 → Péter
```

---

# 6. `Add()`

Az `Add()` új kulcs–érték párt ad a kollekcióhoz:

```csharp
tanulok.Add(101, "Péter");
```

A metódus:

```csharp
Add(TKey key, TValue value)
```

Példa:

```csharp
SortedDictionary<int, string> tanulok = new();

tanulok.Add(103, "Péter");
tanulok.Add(101, "Anna");
tanulok.Add(102, "János");
```

A tárolás logikailag rendezett:

```text
101 → Anna
102 → János
103 → Péter
```

---

# 7. Egy kulcs csak egyszer szerepelhet

A `SortedDictionary` esetén is igaz:

> Egy kulcs csak egyszer szerepelhet.

Ez hibát okoz:

```csharp
tanulok.Add(101, "Katalin");
tanulok.Add(101, "Tamás");
```

A második `Add()` során `ArgumentException` keletkezik.

---

# 8. Indexelő

A `Dictionary`-hez hasonlóan a `SortedDictionary` is rendelkezik indexelővel:

```csharp
tanulok[101]
```

Ezzel a `101` kulcshoz tartozó értéket kérhetjük le:

```csharp
Console.WriteLine(tanulok[101]);
```

---

# 9. Érték módosítása

Az indexelővel egy meglévő kulcshoz tartozó értéket módosíthatunk:

```csharp
tanulok[101] = "Kovács Péter";
```

A kulcs továbbra is:

```text
101
```

marad.

Csak az érték változik:

```text
101 → Kovács Péter
```

---

# 10. Új elem hozzáadása indexelővel

Az indexelővel új kulcs–érték pár is létrehozható:

```csharp
tanulok[104] = "Katalin";
```

Ha a `104` kulcs még nem létezett, akkor új elem jön létre.

Ha már létezett:

```csharp
tanulok[104] = "Tamás";
```

akkor a hozzá tartozó érték módosul.

Ez ugyanúgy működik, mint a `Dictionary` esetében.

---

# 11. `ContainsKey()`

A `ContainsKey()` megvizsgálja, hogy egy adott kulcs létezik-e.

```csharp
if (tanulok.ContainsKey(101))
{
    Console.WriteLine("A tanuló megtalálható.");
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

---

# 12. `ContainsValue()`

A `ContainsValue()` azt vizsgálja, hogy egy adott érték szerepel-e a kollekcióban.

```csharp
if (tanulok.ContainsValue("Péter"))
{
    Console.WriteLine("Péter megtalálható.");
}
```

Fontos különbség:

```text
ContainsKey()
      ↓
kulcsot keres

ContainsValue()
      ↓
értéket keres
```

---

# 13. `TryGetValue()`

A `TryGetValue()` biztonságos értéklekérésre használható.

```csharp
if (tanulok.TryGetValue(101, out string nev))
{
    Console.WriteLine(nev);
}
```

Ha a kulcs létezik, a metódus:

```text
true
```

értéket ad vissza, és az `out` változóba bekerül a hozzá tartozó érték.

Ha a kulcs nem létezik:

```text
false
```

lesz az eredmény.

Ezért gyakran jobb megoldás:

```csharp
if (tanulok.TryGetValue(kulcs, out string nev))
{
    Console.WriteLine(nev);
}
```

mint közvetlenül:

```csharp
Console.WriteLine(tanulok[kulcs]);
```

---

# 14. `Remove()`

A `Remove()` egy adott kulcsot és a hozzá tartozó értéket töröl.

```csharp
tanulok.Remove(102);
```

Ha eredetileg:

```text
101 → Anna
102 → János
103 → Péter
```

volt, akkor:

```text
101 → Anna
103 → Péter
```

marad.

A `Remove()` `bool` értéket ad vissza:

```csharp
if (tanulok.Remove(102))
{
    Console.WriteLine("Sikeres törlés.");
}
```

---

# 15. `Clear()`

A `Clear()` minden elemet töröl:

```csharp
tanulok.Clear();
```

Ezután:

```csharp
Console.WriteLine(tanulok.Count);
```

eredménye:

```text
0
```

---

# 16. `Count`

A `Count` megadja a kulcs–érték párok számát.

```csharp
Console.WriteLine(tanulok.Count);
```

Például:

```text
101 → Anna
102 → János
103 → Péter
```

esetén:

```text
3
```

---

# 17. `Keys`

A `Keys` segítségével hozzáférhetünk a kulcsokhoz.

```csharp
foreach (int kulcs in tanulok.Keys)
{
    Console.WriteLine(kulcs);
}
```

Mivel `SortedDictionary`-ről van szó, a kulcsok rendezett sorrendben jelennek meg:

```text
101
102
103
```

---

# 18. `Values`

A `Values` segítségével az értékeket érhetjük el:

```csharp
foreach (string nev in tanulok.Values)
{
    Console.WriteLine(nev);
}
```

Az értékek sorrendje megfelel a kulcsok sorrendjének.

Például:

```text
101 → Anna
102 → János
103 → Péter
```

esetén:

```text
Anna
János
Péter
```

---

# 19. `foreach`

A teljes kollekció bejárására a `foreach` használható:

```csharp
foreach (var tanulo in tanulok)
{
    Console.WriteLine(
        $"{tanulo.Key} → {tanulo.Value}");
}
```

Például:

```text
101 → Anna
102 → János
103 → Péter
```

A `tanulo` típusa:

```csharp
KeyValuePair<int, string>
```

---

# 20. `KeyValuePair<TKey, TValue>`

A `SortedDictionary` minden eleme egy kulcs–érték pár:

```csharp
KeyValuePair<TKey, TValue>
```

Például:

```csharp
KeyValuePair<int, string>
```

A két fontos tulajdonsága:

```csharp
tanulo.Key
```

és:

```csharp
tanulo.Value
```

Például:

```csharp
foreach (KeyValuePair<int, string> tanulo in tanulok)
{
    Console.WriteLine(tanulo.Key);
    Console.WriteLine(tanulo.Value);
}
```

---

# 21. Saját összehasonlító használata

A `SortedDictionary` egyik fontos képessége, hogy **saját kulcs-összehasonlítót** is megadhatunk.

A konstruktor például fogadhat egy:

```csharp
IComparer<TKey>
```

típusú összehasonlítót.

Egyszerű példa stringekkel:

```csharp
SortedDictionary<string, int> szavak =
    new(StringComparer.OrdinalIgnoreCase);
```

Ebben az esetben a kulcsok összehasonlítása nem tesz különbséget kis- és nagybetűk között.

Például:

```text
alma
Alma
ALMA
```

összehasonlításakor a megadott comparer szabályai érvényesülnek.

Ez különösen akkor hasznos, amikor a kulcsok rendezését vagy egyenlőségét saját szabály szerint szeretnénk kezelni.

---

# 22. A `Comparer` szerepe

A `SortedDictionary` belsőleg egy összehasonlító segítségével dönti el a kulcsok sorrendjét.

Lekérhetjük a használt comparer-t:

```csharp
var comparer = tanulok.Comparer;
```

A `Comparer` típusa:

```csharp
IComparer<TKey>
```

---

# 23. `Dictionary` és `SortedDictionary`

A két kollekció nagyon hasonló:

| Tulajdonság                 | `Dictionary` | `SortedDictionary`  |
| --------------------------- | ------------ | ------------------- |
| Kulcs–érték párok           | ✅           | ✅                  |
| Generikus                   | ✅           | ✅                  |
| Egyedi kulcs                | ✅           | ✅                  |
| `Add()`                     | ✅           | ✅                  |
| `Remove()`                  | ✅           | ✅                  |
| `ContainsKey()`             | ✅           | ✅                  |
| `ContainsValue()`           | ✅           | ✅                  |
| `TryGetValue()`             | ✅           | ✅                  |
| `Clear()`                   | ✅           | ✅                  |
| `Count`                     | ✅           | ✅                  |
| `Keys`                      | ✅           | ✅                  |
| `Values`                    | ✅           | ✅                  |
| Kulcs szerint rendezett     | ❌           | ✅                  |
| Átlagos kulcs alapú keresés | O(1)         | O(log n)            |
| Belső szerkezet             | hash tábla   | kiegyensúlyozott fa |

A legfontosabb különbség tehát:

```text
Dictionary
    ↓
gyors kulcs alapú keresés

SortedDictionary
    ↓
kulcs alapú keresés
+
rendezett kulcsok
```

---

# 24. `SortedDictionary` és `SortedList`

Ez a két kollekció könnyen összekeverhető.

Mindkettő:

```csharp
SortedDictionary<TKey, TValue>
```

és:

```csharp
SortedList<TKey, TValue>
```

kulcs szerint rendezi az elemeket.

A belső működésük azonban eltér.

| Tulajdonság             | `SortedDictionary` | `SortedList`            |
| ----------------------- | ------------------ | ----------------------- |
| Kulcs szerint rendezett | ✅                 | ✅                      |
| Kulcs alapú keresés     | O(log n)           | O(log n)                |
| Index alapú elérés      | ❌                 | ✅                      |
| Beszúrás középre        | hatékonyabb        | elemek mozgatásával jár |
| Memóriahasználat        | általában nagyobb  | általában kisebb        |
| Belső szerkezet         | fa                 | tömbszerű struktúra     |

Egyszerűen:

> `SortedDictionary` → rendezett kulcs–érték párokhoz, gyakori módosításokhoz.

> `SortedList` → rendezett kulcs–érték párokhoz, amikor az index alapú hozzáférés vagy a kisebb memóriaigény fontos.

---

# 25. A `SortedDictionary` belső működése

A `SortedDictionary` belsőleg egy **kiegyensúlyozott keresőfát** használ.

Egyszerűsítve:

```text
             50
           /    \
         30      70
        /  \    /  \
      10   40  60   80
```

A kulcsok rendezett struktúrában helyezkednek el.

Ez biztosítja, hogy a keresés, beszúrás és törlés hatékony maradjon.

A műveletek tipikus időigénye:

```text
Add          O(log n)
Remove       O(log n)
ContainsKey  O(log n)
TryGetValue  O(log n)
```

---

# 26. Nincs index alapú hozzáférés

A `SortedDictionary` esetén ez:

```csharp
tanulok[0]
```

nem azt jelenti, hogy „add ide az első elemet”.

A `0` **kulcsként** értelmeződik.

Ha nincs `0` kulcs, akkor hibát kapunk.

Tehát a `SortedDictionary` nem olyan, mint egy tömb vagy `List<T>`.

A következő:

```csharp
tanulok[101]
```

azt jelenti:

> Add vissza a `101` kulcshoz tartozó értéket.

---

# 27. Mikor érdemes `SortedDictionary`-t használni?

Jó választás lehet, ha:

- kulcs–érték párokat szeretnénk tárolni;
- a kulcsoknak egyedinek kell lenniük;
- fontos, hogy a kulcsok rendezett sorrendben legyenek;
- gyakran végzünk beszúrást és törlést;
- szükség van kulcs alapú keresésre;
- nincs szükség index alapú elérésre.

Például egy eseménynaptár:

```text
2026-08-01 → "Kirándulás"
2026-08-05 → "Orvosi vizsgálat"
2026-08-10 → "Találkozó"
```

vagy pontszámok:

```text
10 → "Kezdő"
20 → "Haladó"
30 → "Expert"
```

---

# 28. A legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság | Feladat                          |
| --------------------- | -------------------------------- |
| `Add()`               | Új kulcs–érték pár hozzáadása    |
| `ContainsKey()`       | Kulcs keresése                   |
| `ContainsValue()`     | Érték keresése                   |
| `TryGetValue()`       | Biztonságos értéklekérés         |
| `Remove()`            | Elem törlése kulcs alapján       |
| `Clear()`             | Összes elem törlése              |
| `Count`               | Elemek száma                     |
| `Keys`                | Kulcsok elérése                  |
| `Values`              | Értékek elérése                  |
| `[key]`               | Érték lekérése/módosítása        |
| `Comparer`            | Használt összehasonlító lekérése |

---

# 29. Rövid összefoglalás

A `SortedDictionary<TKey, TValue>`:

```text
        SortedDictionary
               │
       ┌───────┴───────┐
       ↓               ↓
     KEY             VALUE
    kulcs             érték
       │
       ↓
   rendezett
   sorrend
```

Például:

```csharp
SortedDictionary<int, string> tanulok = new();

tanulok.Add(103, "Péter");
tanulok.Add(101, "Anna");
tanulok.Add(102, "János");
```

A bejárás:

```text
101 → Anna
102 → János
103 → Péter
```

A legfontosabb különbség a `Dictionary<TKey,TValue>`-hez képest:

> **A `SortedDictionary` kulcs szerint rendezve tartja az elemeket, miközben továbbra is kulcs alapján biztosít hatékony keresést.**

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `SortedDictionary<int, string>` kollekciót, amely tanulói azonosítókat és neveket tárol! Adj hozzá öt tanulót tetszőleges sorrendben, majd írd ki őket `foreach` segítségével!

**2.** Hozz létre egy `SortedDictionary<string, double>` kollekciót, amely termékneveket és árakat tárol! Adj hozzá legalább öt terméket, majd írd ki őket!

**3.** Hozz létre egy `SortedDictionary<int, string>` kollekciót, és szándékosan fordított sorrendben add hozzá az elemeket! Figyeld meg a kiíráskor tapasztalható sorrendet!

**4.** Hozz létre egy `SortedDictionary<string, string>` kollekciót, amely országkódokat és országneveket tartalmaz! Írd ki az összes kulcsot és értéket!

**5.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! A `Count` segítségével írd ki a kulcs–érték párok számát!

---

## Hozzáadás és módosítás

**6.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! Az `Add()` segítségével adj hozzá öt elemet, majd próbálj meg egy már létező kulccsal új elemet hozzáadni! Figyeld meg, mi történik!

**7.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! Az indexelő segítségével módosítsd egy meglévő kulcshoz tartozó értéket!

**8.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! Az indexelő segítségével adj hozzá egy új kulcs–érték párt, majd ellenőrizd, hogy az elem a megfelelő rendezett helyen jelenik-e meg!

**9.** Hozz létre egy `SortedDictionary<string, int>` kollekciót, amely tantárgyakat és osztályzatokat tárol! Módosítsd egy tantárgy osztályzatát az indexelő segítségével!

---

## Keresés

**10.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! A `ContainsKey()` segítségével vizsgáld meg, hogy létezik-e egy felhasználó által megadott tanulói azonosító!

**11.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! A `ContainsValue()` segítségével vizsgáld meg, hogy szerepel-e benne egy adott név!

**12.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! A `TryGetValue()` segítségével keresd meg egy adott azonosítóhoz tartozó nevet! Kezeld azt az esetet is, amikor az azonosító nem létezik!

**13.** Hozz létre egy `SortedDictionary<string, double>` kollekciót termékekkel és árakkal! Kérj be a felhasználótól egy terméknevet, majd `TryGetValue()` segítségével keresd meg az árát!

---

## Törlés

**14.** Hozz létre egy `SortedDictionary<int, string>` kollekciót öt tanulóval! A `Remove()` segítségével törölj egy tanulót az azonosítója alapján!

**15.** Hozz létre egy `SortedDictionary<string, int>` kollekciót, amely könyvek ISBN-azonosítóit és példányszámát tartalmazza! Törölj egy könyvet a kulcsa alapján!

**16.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! A `Clear()` segítségével töröld az összes elemet, majd a `Count` segítségével ellenőrizd az eredményt!

---

## `Keys`, `Values` és rendezés

**17.** Hozz létre egy `SortedDictionary<int, string>` kollekciót! A `Keys` segítségével írd ki az összes kulcsot! Figyeld meg, hogy milyen sorrendben jelennek meg!

**18.** Hozz létre egy `SortedDictionary<string, double>` kollekciót termékekkel és árakkal! A `Values` segítségével írd ki az összes árat!

---

## Összetett feladatok

**19.** Készíts egy **szótárprogramot** `SortedDictionary<string, string>` segítségével! A kulcs legyen az angol szó, az érték pedig a magyar jelentése. A program tudjon:

- új szót hozzáadni;
- szó jelentését módosítani;
- szót keresni;
- szót törölni;
- minden szót kilistázni;
- ellenőrizni egy szó létezését;
- megjeleníteni a szavakat rendezett sorrendben.

Figyeld meg, hogy a szavak a kulcsok miatt milyen sorrendben jelennek meg!

**20.** Készíts egy **telefonkönyv-programot** `SortedDictionary<string, string>` segítségével! A kulcs legyen a személy neve, az érték pedig a telefonszáma.

A program tudjon:

- új személyt hozzáadni;
- telefonszámot keresni név alapján;
- telefonszámot módosítani;
- személyt törölni;
- ellenőrizni, hogy egy személy szerepel-e a telefonkönyvben;
- az összes személyt és telefonszámot kilistázni;
- megadni a telefonkönyvben található személyek számát.

A program elkészítése után hasonlítsd össze a működését egy `Dictionary<string, string>` alapú megoldással, és figyeld meg, **miért és mikor előnyös a `SortedDictionary` használata**.
