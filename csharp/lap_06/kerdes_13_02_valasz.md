# Mi lehet tudni a `HashTable kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A **`Hashtable`** egy régebbi, nem generikus kollekció a C#-ban, amely **kulcs–érték párokat** tárol.

A `System.Collections` névtérben található:

```csharp
using System.Collections;
```

Fontos megjegyezni, hogy a helyes elnevezés **`Hashtable`**, nem pedig `HashTable`.

A `Hashtable` működése hasonló a modern:

```csharp
Dictionary<TKey, TValue>
```

kollekcióéhoz, de a `Hashtable` **nem generikus**, ezért a kulcs és az érték típusa nincs fordítási időben meghatározva.

---

# 1. A `Hashtable` alapvető felépítése

A `Hashtable` kulcs–érték párokat tárol:

```text
kulcs → érték
```

Például:

```text
101 → "Péter"
102 → "Anna"
103 → "János"
```

Létrehozása:

```csharp
Hashtable tanulok = new Hashtable();
```

Ezután elemeket adhatunk hozzá:

```csharp
tanulok.Add(101, "Péter");
tanulok.Add(102, "Anna");
tanulok.Add(103, "János");
```

---

# 2. A `Hashtable` nem generikus

A `Dictionary<TKey, TValue>` esetén megadjuk a típusokat:

```csharp
Dictionary<int, string> tanulok = new();
```

A `Hashtable` esetén viszont:

```csharp
Hashtable tanulok = new();
```

nincs megadva, hogy:

```text
kulcs = int
érték = string
```

Ezért akár különböző típusú kulcsokat és értékeket is tárolhatunk:

```csharp
Hashtable adatok = new();

adatok.Add(101, "Péter");
adatok.Add("kor", 25);
adatok.Add(3.14, true);
```

Ez technikailag lehetséges, de **általában nem ajánlott**.

Modern C# programokban a `Dictionary<TKey, TValue>` általában jobb választás.

---

# 3. Miért létezik mégis a `Hashtable`?

A `Hashtable` a .NET régebbi kollekciói közé tartozik.

Mielőtt a generikus kollekciók, például:

```csharp
Dictionary<TKey, TValue>
List<T>
HashSet<T>
```

elérhetővé váltak, a `Hashtable` fontos szerepet töltött be.

A modern C# programozásban azonban általában:

```text
Hashtable
    ↓
régebbi, nem generikus megoldás

Dictionary<TKey,TValue>
    ↓
modernebb, típusbiztos megoldás
```

Ezért új programokban általában a `Dictionary<TKey,TValue>` használata javasolt.

---

# 4. `Add()` – elem hozzáadása

Az `Add()` új kulcs–érték párt ad a `Hashtable`-höz:

```csharp
Hashtable adatok = new();

adatok.Add("nev", "Péter");
adatok.Add("kor", 25);
adatok.Add("varos", "Szeged");
```

A kollekció:

```text
"nev"   → "Péter"
"kor"   → 25
"varos" → "Szeged"
```

---

# 5. Egy kulcs csak egyszer szerepelhet

A `Hashtable` esetében egy kulcsnak egyedinek kell lennie.

Ez hibát okoz:

```csharp
adatok.Add("kor", 25);
adatok.Add("kor", 30);
```

A második `Add()` során kivétel keletkezik, mert a `"kor"` kulcs már létezik.

Ha egy meglévő kulcshoz tartozó értéket szeretnénk módosítani, használjuk az indexelőt.

---

# 6. Indexelő használata

A `Hashtable` rendelkezik indexelővel:

```csharp
adatok["nev"]
```

Például:

```csharp
Console.WriteLine(adatok["nev"]);
```

eredménye:

```text
Péter
```

---

# 7. Érték módosítása

Az indexelő segítségével módosíthatjuk egy meglévő kulcshoz tartozó értéket:

```csharp
adatok["kor"] = 30;
```

Ezután:

```text
"kor" → 30
```

lesz.

---

# 8. Új elem hozzáadása indexelővel

Az indexelővel új kulcs–érték párt is létrehozhatunk:

```csharp
adatok["foglalkozas"] = "programozó";
```

Ha a kulcs még nem létezett, akkor létrejön.

Ha már létezett:

```csharp
adatok["kor"] = 31;
```

akkor az érték módosul.

Ez az egyik fontos különbség az `Add()` és az indexelő használata között:

```text
Add()
 ↓
létező kulcs esetén kivétel

[key] = value
 ↓
létező kulcs esetén módosít
nem létező kulcs esetén hozzáad
```

---

# 9. `ContainsKey()`

A `ContainsKey()` azt vizsgálja, hogy létezik-e egy adott kulcs.

```csharp
if (adatok.ContainsKey("nev"))
{
    Console.WriteLine("A név kulcs létezik.");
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

# 10. `ContainsValue()`

A `ContainsValue()` azt vizsgálja, hogy megtalálható-e egy adott érték:

```csharp
if (adatok.ContainsValue("Péter"))
{
    Console.WriteLine("Péter megtalálható.");
}
```

---

# 11. `Contains()`

A `Hashtable` rendelkezik `Contains()` metódussal is.

Ez a kulcs létezését vizsgálja:

```csharp
if (adatok.Contains("nev"))
{
    Console.WriteLine("A kulcs létezik.");
}
```

A modernebb kódban általában célszerűbb egyértelműen a:

```csharp
ContainsKey()
```

metódust használni.

---

# 12. `Remove()`

A `Remove()` egy adott kulcsot és a hozzá tartozó értéket töröl:

```csharp
adatok.Remove("kor");
```

Ezután a `"kor"` kulcs és a hozzá tartozó érték már nem lesz a kollekcióban.

---

# 13. `Clear()`

A `Clear()` minden elemet eltávolít:

```csharp
adatok.Clear();
```

Ezután a `Hashtable` üres lesz.

---

# 14. `Count`

A `Count` megadja a kulcs–érték párok számát:

```csharp
Console.WriteLine(adatok.Count);
```

Például:

```text
"nev"   → "Péter"
"kor"   → 25
"varos" → "Szeged"
```

esetén:

```text
3
```

---

# 15. `Keys`

A `Keys` tulajdonsággal hozzáférhetünk a kulcsokhoz:

```csharp
foreach (object kulcs in adatok.Keys)
{
    Console.WriteLine(kulcs);
}
```

Mivel a `Hashtable` nem generikus, a kulcs típusa általánosan `object`.

---

# 16. `Values`

A `Values` segítségével az értékeket kérhetjük le:

```csharp
foreach (object ertek in adatok.Values)
{
    Console.WriteLine(ertek);
}
```

Itt is `object` típusú elemekkel dolgozunk.

---

# 17. A `foreach` használata

A teljes `Hashtable` bejárására használhatjuk a `foreach` ciklust:

```csharp
foreach (DictionaryEntry elem in adatok)
{
    Console.WriteLine(
        $"{elem.Key} → {elem.Value}");
}
```

A `DictionaryEntry` a:

```csharp
System.Collections
```

névtérben található.

---

# 18. Mi az a `DictionaryEntry`?

Mivel a `Hashtable` kulcs–érték párokat tárol, a bejárás során egy-egy elem egy:

```csharp
DictionaryEntry
```

objektumként érhető el.

Két fontos tulajdonsága van:

```csharp
elem.Key
```

és:

```csharp
elem.Value
```

Például:

```csharp
foreach (DictionaryEntry elem in adatok)
{
    Console.WriteLine($"Kulcs: {elem.Key}");
    Console.WriteLine($"Érték: {elem.Value}");
}
```

---

# 19. Fontos: minden `object`

A `Hashtable` egyik hátránya, hogy a kulcsok és értékek `object` típusúak.

Például:

```csharp
Hashtable adatok = new();

adatok.Add("kor", 25);
```

A `25` valójában `int`, de a `Hashtable` általánosan `object`-ként kezeli.

Amikor lekérjük:

```csharp
object kor = adatok["kor"];
```

akkor az eredmény típusa:

```text
object
```

és nem:

```text
int
```

---

# 20. Boxing és unboxing a `Hashtable` esetén

Ez kapcsolódik a korábban tárgyalt **boxing/unboxing** fogalmához.

Ha értéktípust teszünk `Hashtable`-be:

```csharp
int kor = 25;

Hashtable adatok = new();
adatok.Add("kor", kor);
```

akkor a `25` érték **boxing** során `object`-be kerül.

Amikor visszaalakítjuk:

```csharp
int kor2 = (int)adatok["kor"];
```

akkor **unboxing** történik.

Ez a generikus:

```csharp
Dictionary<string, int>
```

esetén nem szükséges ilyen módon.

---

# 21. Típuskonverzió veszélye

A nem generikus működés miatt könnyű hibát okozni:

```csharp
Hashtable adatok = new();

adatok.Add("kor", 25);
```

Majd hibásan:

```csharp
string kor = (string)adatok["kor"];
```

Ez futásidejű hibához vezet, mert az érték valójában `int`.

Generikus `Dictionary` esetén ezt a problémát a fordító sokkal jobban képes kezelni:

```csharp
Dictionary<string, int> adatok = new();

adatok.Add("kor", 25);
```

---

# 22. A `Hashtable` nem rendezett

A `Hashtable` nem arra szolgál, hogy a kulcsokat rendezett sorrendben tárolja.

Nem szabad arra építeni, hogy:

```text
101
102
103
```

sorrendben kapjuk vissza az elemeket.

Ha rendezett kulcs–érték kollekcióra van szükségünk, inkább például:

```csharp
SortedDictionary<TKey, TValue>
```

vagy:

```csharp
SortedList<TKey, TValue>
```

használható.

---

# 23. A `Hashtable` és a `Dictionary` összehasonlítása

Ez az egyik legfontosabb összehasonlítás.

| Tulajdonság                     | `Hashtable`  | `Dictionary<TKey,TValue>` |
| ------------------------------- | ------------ | ------------------------- |
| Kulcs–érték párok               | ✅           | ✅                        |
| Generikus                       | ❌           | ✅                        |
| Típusbiztos                     | ❌           | ✅                        |
| `Add()`                         | ✅           | ✅                        |
| `Remove()`                      | ✅           | ✅                        |
| `ContainsKey()`                 | ✅           | ✅                        |
| `ContainsValue()`               | ✅           | ✅                        |
| `Clear()`                       | ✅           | ✅                        |
| `Count`                         | ✅           | ✅                        |
| `Keys`                          | ✅           | ✅                        |
| `Values`                        | ✅           | ✅                        |
| Boxing/unboxing szükséges lehet | ✅           | általában nem             |
| Modern C# kódban ajánlott       | általában ❌ | ✅                        |

Például `Hashtable`:

```csharp
Hashtable adatok = new();

adatok.Add(101, "Péter");
```

Modern generikus megoldás:

```csharp
Dictionary<int, string> adatok = new();

adatok.Add(101, "Péter");
```

A második megoldás általában előnyösebb.

---

# 24. Miért jobb általában a `Dictionary`?

A generikus `Dictionary<TKey,TValue>` használatakor a fordító ismeri a típusokat.

```csharp
Dictionary<int, string> tanulok = new();
```

Ez azt jelenti:

```text
kulcs → int
érték → string
```

Ezért például:

```csharp
tanulok.Add(101, "Péter");
```

helyes, míg:

```csharp
tanulok.Add("101", 25);
```

már fordítási hibát okoz.

`Hashtable` esetén a típusellenőrzés sokkal lazább, és problémák csak futás közben derülhetnek ki.

---

# 25. Mikor találkozhatunk még `Hashtable`-lel?

Új C# alkalmazás fejlesztésekor általában nem ezt választjuk.

Ennek ellenére találkozhatunk vele:

- régebbi .NET alkalmazásokban;
- örökölt kódbázisokban;
- régi oktatási anyagokban;
- olyan API-kban, amelyek még nem generikus kollekciókat használnak.

Ezért fontos ismerni, de **új kódnál általában `Dictionary<TKey,TValue>` a megfelelő választás**.

---

# 26. A legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság | Feladata                       |
| --------------------- | ------------------------------ |
| `Add()`               | Új kulcs–érték pár hozzáadása  |
| `[key]`               | Érték lekérése vagy módosítása |
| `ContainsKey()`       | Kulcs keresése                 |
| `ContainsValue()`     | Érték keresése                 |
| `Contains()`          | Kulcs létezésének vizsgálata   |
| `Remove()`            | Elem törlése kulcs alapján     |
| `Clear()`             | Összes elem törlése            |
| `Count`               | Elemek száma                   |
| `Keys`                | Kulcsok lekérése               |
| `Values`              | Értékek lekérése               |

A bejárásnál pedig fontos:

```csharp
DictionaryEntry
```

---

# 27. Egyszerű teljes példa

```csharp
using System;
using System.Collections;

class Program
{
    static void Main()
    {
        Hashtable tanulok = new Hashtable();

        tanulok.Add(101, "Péter");
        tanulok.Add(102, "Anna");
        tanulok.Add(103, "János");

        Console.WriteLine(tanulok[101]);

        tanulok[102] = "Katalin";

        if (tanulok.ContainsKey(103))
        {
            Console.WriteLine("A 103-as tanuló létezik.");
        }

        tanulok.Remove(101);

        foreach (DictionaryEntry elem in tanulok)
        {
            Console.WriteLine(
                $"{elem.Key} → {elem.Value}");
        }

        Console.WriteLine($"Elemek száma: {tanulok.Count}");
    }
}
```

---

# 28. Rövid összefoglalás

A `Hashtable`:

- kulcs–érték párokat tárol;
- a `System.Collections` névtérben található;
- **nem generikus**;
- kulcsai egyediek;
- `object` típusokkal dolgozik;
- emiatt boxing/unboxing is előfordulhat;
- gyors kulcs alapú keresést biztosít;
- nem garantál rendezett sorrendet;
- új C# programokban általában a `Dictionary<TKey,TValue>` az ajánlott alternatíva.

A legfontosabb különbség:

```text
Hashtable
    ↓
nem generikus
object → object
régebbi megoldás

Dictionary<TKey,TValue>
    ↓
generikus
típusbiztos
modernebb megoldás
```

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `Hashtable` kollekciót, amely tanulói azonosítókat és neveket tárol! Adj hozzá legalább öt tanulót, majd `foreach` segítségével írd ki az összes kulcs–érték párt!

**2.** Hozz létre egy `Hashtable` kollekciót, amely egy személy adatait tartalmazza! Tárold benne a nevét, életkorát, lakóhelyét és foglalkozását! Az indexelő segítségével írd ki az adatokat!

**3.** Hozz létre egy `Hashtable` kollekciót! Az `Add()` segítségével adj hozzá néhány elemet, majd próbálj meg egy már létező kulccsal új elemet hozzáadni! Figyeld meg, mi történik!

---

## Keresés és módosítás

**4.** Hozz létre egy `Hashtable` kollekciót terméknevekkel és árakkal! A `ContainsKey()` segítségével vizsgáld meg, hogy szerepel-e benne egy felhasználó által megadott termék!

**5.** Hozz létre egy `Hashtable` kollekciót nevekkel és életkorokkal! A `ContainsValue()` segítségével vizsgáld meg, hogy szerepel-e benne egy adott életkor!

**6.** Hozz létre egy `Hashtable` kollekciót! Az indexelő segítségével módosítsd egy meglévő kulcshoz tartozó értéket, majd írd ki a módosított értéket!

---

## Törlés és bejárás

**7.** Hozz létre egy `Hashtable` kollekciót öt országgal és fővárosaikkal! A `Remove()` segítségével törölj egy országot, majd írd ki a megmaradt elemeket!

**8.** Hozz létre egy `Hashtable` kollekciót! A `Keys` segítségével írd ki az összes kulcsot, majd a `Values` segítségével az összes értéket!

---

## Összetett feladatok

**9.** Készíts egy egyszerű **telefonkönyvet** `Hashtable` segítségével! A kulcs legyen a személy neve, az érték pedig a telefonszáma. A program tudjon:

- új személyt hozzáadni;
- telefonszámot keresni;
- telefonszámot módosítani;
- személyt törölni;
- ellenőrizni, hogy egy személy szerepel-e a telefonkönyvben;
- minden bejegyzést kilistázni.

**10.** Készíts egy **terméknyilvántartó programot** `Hashtable` segítségével! A kulcs legyen a termék azonosítója, az érték pedig a termék neve. A program tudjon legalább:

- új terméket hozzáadni;
- terméket keresni azonosító alapján;
- termék nevét módosítani;
- terméket törölni;
- ellenőrizni egy termék létezését;
- kilistázni az összes terméket;
- megjeleníteni a termékek számát.

A feladat elkészítése után **alakítsd át ugyanazt a programot `Dictionary<int, string>` használatára**, és hasonlítsd össze a két megoldást!
