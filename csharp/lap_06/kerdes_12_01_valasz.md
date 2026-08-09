# Mi lehet tudni a `Dictionary<TKey, TValue> kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A **`Dictionary<TKey, TValue>`** a C# egyik legfontosabb és leggyakrabban használt generikus kollekciója.

Segítségével **kulcs–érték párokat** (`key-value pairs`) tárolhatunk. Minden értékhez tartozik egy **egyedi kulcs**, amelynek segítségével gyorsan megkereshetjük az értéket.

A `System.Collections.Generic` névtérben található:

```csharp
using System.Collections.Generic;
```

A legegyszerűbb példa:

```csharp
Dictionary<int, string> tanulok = new();

tanulok.Add(101, "Péter");
tanulok.Add(102, "Anna");
tanulok.Add(103, "János");
```

A kollekció logikailag:

```text
101 → "Péter"
102 → "Anna"
103 → "János"
```

Itt:

```text
int    → TKey
string → TValue
```

---

# 1. Mit jelent a `TKey` és a `TValue`?

A `Dictionary` két generikus típusparamétert használ:

```csharp
Dictionary<TKey, TValue>
```

A `TKey` a **kulcs típusa**, a `TValue` pedig az **érték típusa**.

Például:

```csharp
Dictionary<int, string>
```

esetén:

```text
TKey   = int
TValue = string
```

Tehát:

```text
1 → "Péter"
2 → "Anna"
3 → "János"
```

Egy másik példa:

```csharp
Dictionary<string, double> arak = new();
```

Itt:

```text
TKey   = string
TValue = double
```

például:

```text
"alma"  → 599
"tej"   → 449
"kenyér" → 799
```

---

# 2. Mire használjuk a `Dictionary`-t?

A `Dictionary` akkor különösen hasznos, amikor egy értéket **egyedi kulcs alapján szeretnénk gyorsan megtalálni**.

Például egy tanuló azonosítója alapján:

```text
azonosító → név
```

```text
1001 → Péter
1002 → Anna
1003 → János
```

Vagy egy termék cikkszáma alapján:

```text
cikkszám → ár
```

```text
A001 → 12990
A002 → 8990
A003 → 24990
```

Vagy egy ország kódja alapján:

```text
kód → ország
```

```text
HU → Magyarország
DE → Németország
AT → Ausztria
```

---

# 3. `Dictionary` létrehozása

Üres `Dictionary`:

```csharp
Dictionary<int, string> tanulok = new();
```

Hagyományosabb szintaxissal:

```csharp
Dictionary<int, string> tanulok =
    new Dictionary<int, string>();
```

Kezdőértékekkel is létrehozható:

```csharp
Dictionary<int, string> tanulok = new()
{
    { 101, "Péter" },
    { 102, "Anna" },
    { 103, "János" }
};
```

Modern collection expression segítségével:

```csharp
Dictionary<int, string> tanulok = new()
{
    [101] = "Péter",
    [102] = "Anna",
    [103] = "János"
};
```

---

# 4. A kulcsok egyedisége

A `Dictionary` egyik legfontosabb szabálya:

> **Egy kulcs csak egyszer szerepelhet a Dictionary-ben.**

Ez működik:

```csharp
tanulok.Add(101, "Péter");
tanulok.Add(102, "Anna");
tanulok.Add(103, "János");
```

Ez viszont hibát eredményez:

```csharp
tanulok.Add(101, "Katalin");
```

mert a `101` kulcs már létezik.

Logikailag:

```text
101 → Péter
101 → Katalin   ❌
```

nem megengedett.

---

# 5. Az értékek viszont lehetnek azonosak

A kulcsoknak egyedinek kell lenniük, de az értékeknek nem.

Ez teljesen szabályos:

```csharp
Dictionary<int, string> emberek = new();

emberek.Add(1, "Péter");
emberek.Add(2, "Péter");
emberek.Add(3, "Anna");
```

A kulcsok:

```text
1
2
3
```

egyediek, miközben két érték ugyanaz:

```text
1 → Péter
2 → Péter
3 → Anna
```

---

# 6. `Add()`

Az `Add()` új kulcs–érték párt ad a `Dictionary`-hez.

```csharp
Dictionary<int, string> tanulok = new();

tanulok.Add(101, "Péter");
tanulok.Add(102, "Anna");
tanulok.Add(103, "János");
```

A metódus formája:

```csharp
Add(TKey key, TValue value)
```

Például:

```text
101 → Péter
102 → Anna
103 → János
```

---

# 7. Indexelő használata

A `Dictionary` egyik legfontosabb tulajdonsága az indexelő:

```csharp
tanulok[101]
```

Ez nem hagyományos tömbindexelést jelent.

Itt:

```text
101 = kulcs
```

és a hozzá tartozó értéket kapjuk meg.

```csharp
Console.WriteLine(tanulok[101]);
```

eredménye:

```text
Péter
```

---

# 8. Érték módosítása

Az indexelő segítségével egy meglévő kulcshoz tartozó érték módosítható:

```csharp
tanulok[101] = "Kovács Péter";
```

Ezután:

```text
101 → Kovács Péter
102 → Anna
103 → János
```

A kulcs változatlan marad, csak az érték módosul.

---

# 9. Új elem hozzáadása indexelővel

Az indexelővel új kulcs–érték pár is létrehozható:

```csharp
tanulok[104] = "Katalin";
```

Ha a `104` kulcs még nem létezett, új elem jön létre.

Ha már létezett:

```csharp
tanulok[104] = "Tamás";
```

akkor a meglévő érték módosul.

Ez fontos különbség az `Add()`-hoz képest.

### `Add()`

```csharp
tanulok.Add(101, "Katalin");
```

meglévő kulcs esetén hibát okoz.

### Indexelő

```csharp
tanulok[101] = "Katalin";
```

meglévő kulcs esetén módosítja az értéket.

---

# 10. `ContainsKey()`

A `ContainsKey()` azt vizsgálja, hogy létezik-e egy adott kulcs.

```csharp
if (tanulok.ContainsKey(101))
{
    Console.WriteLine("A tanuló létezik.");
}
```

A visszatérési értéke `bool`:

```text
true
```

vagy:

```text
false
```

Ez nagyon hasznos, mielőtt egy kulccsal megpróbálnánk lekérni az értéket.

---

# 11. `ContainsValue()`

A `ContainsValue()` azt vizsgálja, hogy szerepel-e egy adott érték.

```csharp
if (tanulok.ContainsValue("Péter"))
{
    Console.WriteLine("Péter megtalálható.");
}
```

A két metódust érdemes megjegyezni:

```text
ContainsKey()
      ↓
kulcsot keres

ContainsValue()
      ↓
értéket keres
```

---

# 12. `TryGetValue()`

A `TryGetValue()` az egyik legfontosabb `Dictionary` metódus.

Segítségével biztonságosan kérhetünk le egy értéket.

```csharp
if (tanulok.TryGetValue(101, out string nev))
{
    Console.WriteLine(nev);
}
```

Ha létezik a kulcs:

```text
Péter
```

Ha nem létezik:

```text
TryGetValue() → false
```

Ez sok esetben jobb, mint:

```csharp
tanulok[999]
```

mert egy nem létező kulcs indexelővel történő lekérése `KeyNotFoundException` kivételt okoz.

---

# 13. Mi történik nem létező kulccsal?

Ez:

```csharp
Console.WriteLine(tanulok[999]);
```

hibát okoz, ha a `999` kulcs nincs a dictionary-ben.

Ezért célszerű:

```csharp
if (tanulok.ContainsKey(999))
{
    Console.WriteLine(tanulok[999]);
}
```

vagy még egyszerűbben:

```csharp
if (tanulok.TryGetValue(999, out string nev))
{
    Console.WriteLine(nev);
}
```

---

# 14. `Remove()`

A `Remove()` egy kulcs alapján töröl egy elemet.

```csharp
tanulok.Remove(102);
```

Ha eredetileg:

```text
101 → Péter
102 → Anna
103 → János
```

volt, akkor:

```text
101 → Péter
103 → János
```

marad.

A `Remove()` visszatérési értéke `bool`, amely jelzi, hogy sikerült-e a törlés.

```csharp
if (tanulok.Remove(102))
{
    Console.WriteLine("Sikeres törlés.");
}
```

---

# 15. `Clear()`

A `Clear()` törli a dictionary összes elemét.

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

A `Count` a kulcs–érték párok számát adja meg.

```csharp
Console.WriteLine(tanulok.Count);
```

Ha:

```text
101 → Péter
102 → Anna
103 → János
```

van a dictionary-ben, akkor:

```text
3
```

az eredmény.

---

# 17. `Keys`

A `Keys` segítségével hozzáférhetünk az összes kulcshoz.

```csharp
foreach (int kulcs in tanulok.Keys)
{
    Console.WriteLine(kulcs);
}
```

Például:

```text
101
102
103
```

---

# 18. `Values`

A `Values` segítségével az összes értéket érhetjük el.

```csharp
foreach (string nev in tanulok.Values)
{
    Console.WriteLine(nev);
}
```

Például:

```text
Péter
Anna
János
```

---

# 19. Kulcs–érték párok bejárása

A leggyakoribb használat a `foreach`:

```csharp
foreach (KeyValuePair<int, string> tanulo in tanulok)
{
    Console.WriteLine(
        $"{tanulo.Key} → {tanulo.Value}");
}
```

Eredmény például:

```text
101 → Péter
102 → Anna
103 → János
```

---

# 20. `var` használata `foreach` esetén

A kód rövidebb lehet:

```csharp
foreach (var tanulo in tanulok)
{
    Console.WriteLine(
        $"{tanulo.Key} → {tanulo.Value}");
}
```

A `tanulo` típusa:

```csharp
KeyValuePair<int, string>
```

---

# 21. Mi az a `KeyValuePair<TKey, TValue>`?

A `Dictionary` elemei valójában kulcs–érték párok.

Egy ilyen pár:

```text
101 → Péter
```

egy:

```csharp
KeyValuePair<int, string>
```

objektumként kezelhető.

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
foreach (var tanulo in tanulok)
{
    Console.WriteLine(tanulo.Key);
    Console.WriteLine(tanulo.Value);
}
```

---

# 22. `Dictionary` és a rendezettség

Fontos különbséget tenni a `Dictionary` és a `SortedList` között.

A `Dictionary` elsődleges célja:

> **gyors kulcs alapú keresés.**

A `SortedList<TKey,TValue>` elsődleges sajátossága:

> **kulcs szerint rendezett adatok kezelése.**

Ha kifejezetten rendezett kulcsokra van szükségünk, más kollekció lehet megfelelőbb, például:

```csharp
SortedDictionary<TKey, TValue>
```

vagy:

```csharp
SortedList<TKey, TValue>
```

A `Dictionary`-re ezért **nem szabad általános rendezett kollekcióként tekinteni**.

---

# 23. `Dictionary` és `List<T>` összehasonlítása

### `List<T>`

Egyszerű értékeket tárol:

```text
Péter
Anna
János
```

Elérés:

```csharp
nevek[1]
```

### `Dictionary<TKey,TValue>`

Kulcs–érték párokat tárol:

```text
101 → Péter
102 → Anna
103 → János
```

Elérés:

```csharp
tanulok[102]
```

A `102` itt **kulcs**, nem listaindex.

---

# 24. A `Dictionary` teljesítménye

A `Dictionary` egyik legnagyobb előnye a gyors kulcs alapú keresés.

Átlagos esetben a következő műveletek:

```text
Add
Remove
ContainsKey
TryGetValue
kulcs alapú lekérés
```

**O(1)** átlagos időben hajthatók végre.

Ez azt jelenti, hogy egy nagy dictionary esetén sem kell általában az összes elemet végignézni ahhoz, hogy egy kulcshoz tartozó értéket megtaláljunk.

---

# 25. Hogyan működik nagy vonalakban?

A `Dictionary` belső működése **hashing** alapú.

Egy kulcshoz egy hash érték kapcsolódik:

```text
kulcs
  ↓
GetHashCode()
  ↓
hash
  ↓
megfelelő belső hely
  ↓
érték
```

Például:

```text
"HU"
 ↓
hash
 ↓
belső struktúra
 ↓
"Magyarország"
```

Ez teszi lehetővé a nagyon gyors kulcs alapú keresést.

A részletes működés a **hash table / hash tábla** fogalmához kapcsolódik.

---

# 26. Mi az a hash collision?

Előfordulhat, hogy két különböző kulcshoz azonos hash érték tartozik.

Ezt **hash collisionnek**, azaz hash-ütközésnek nevezzük.

A `Dictionary` ezt megfelelő belső mechanizmussal kezeli, ezért a programozónak általában nem kell ezzel közvetlenül foglalkoznia.

---

# 27. Milyen típus lehet a kulcs?

A `TKey` gyakorlatilag sokféle típus lehet.

Például:

```csharp
Dictionary<int, string>
```

```csharp
Dictionary<string, double>
```

```csharp
Dictionary<Guid, string>
```

vagy akár saját osztály:

```csharp
Dictionary<Termek, double>
```

Saját referenciatípusú kulcsoknál azonban fontos, hogy a kulcsok egyenlőségének és hash-elésének megfelelő működése biztosított legyen.

---

# 28. Milyen típus lehet az érték?

A `TValue` szintén tetszőleges megfelelő típus lehet.

Például:

```csharp
Dictionary<int, string>
```

```csharp
Dictionary<int, double>
```

```csharp
Dictionary<int, bool>
```

vagy saját osztály:

```csharp
Dictionary<int, Termek>
```

Így például egy termékazonosítóhoz egy teljes `Termek` objektum tartozhat.

```text
1001 → Termek objektum
1002 → Termek objektum
1003 → Termek objektum
```

---

# 29. Összetett értékek

A `TValue` lehet például egy saját osztály:

```csharp
class Termek
{
    public string Nev { get; set; }
    public double Ar { get; set; }
}
```

Ezután:

```csharp
Dictionary<int, Termek> termekek = new();
```

például:

```csharp
termekek.Add(1001, new Termek
{
    Nev = "Laptop",
    Ar = 250000
});
```

A kulcs:

```text
1001
```

az érték pedig egy teljes `Termek` objektum.

---

# 30. Null értékek

A `Dictionary` értéke lehet `null`, ha a `TValue` ezt megengedi.

Például referencia típus esetén:

```csharp
Dictionary<int, string?> adatok = new();

adatok.Add(1, null);
```

A kulcs azonban nem lehet tetszőlegesen `null`: a `Dictionary` kulcskezelése és a választott `TKey` típusa meghatározza, hogy ez megengedett-e. Például nullable értéktípus (`int?`) kulcsként nem használható úgy, mint egy normál értéktípus.

---

# 31. `Dictionary` vs. `SortedList` vs. `SortedDictionary`

Ezeket érdemes egymás mellett látni:

| Tulajdonság               | `Dictionary`  | `SortedList`      | `SortedDictionary` |
| ------------------------- | ------------- | ----------------- | ------------------ |
| Kulcs–érték               | ✅            | ✅                | ✅                 |
| Egyedi kulcs              | ✅            | ✅                | ✅                 |
| Kulcs szerint rendezett   | ❌\*          | ✅                | ✅                 |
| Index alapú elérés        | ❌            | ✅                | ❌                 |
| Gyors kulcs alapú keresés | ✅            | ✅                | ✅                 |
| Átlagos `Add`             | O(1)          | O(n)              | O(log n)           |
| Tipikus cél               | gyors keresés | rendezett + index | rendezett kulcsok  |

- A `Dictionary` bejárási sorrendjére ne építsünk üzleti logikát.

---

# 32. Legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság | Feladata                       |
| --------------------- | ------------------------------ |
| `Add()`               | Új kulcs–érték pár hozzáadása  |
| `ContainsKey()`       | Kulcs létezésének vizsgálata   |
| `ContainsValue()`     | Érték létezésének vizsgálata   |
| `TryGetValue()`       | Biztonságos értéklekérés       |
| `Remove()`            | Kulcs alapján törlés           |
| `Clear()`             | Összes elem törlése            |
| `Count`               | Párok száma                    |
| `Keys`                | Kulcsok elérése                |
| `Values`              | Értékek elérése                |
| `[key]`               | Érték lekérése vagy módosítása |

---

# 33. Egy komplett példa

```csharp
Dictionary<int, string> tanulok = new();

tanulok.Add(103, "Kovács Péter");
tanulok.Add(101, "Nagy Anna");
tanulok.Add(102, "Kiss János");

Console.WriteLine($"Tanulók száma: {tanulok.Count}");

if (tanulok.TryGetValue(102, out string nev))
{
    Console.WriteLine($"A 102-es tanuló: {nev}");
}

tanulok[102] = "Kiss Tamás";

if (tanulok.ContainsKey(103))
{
    Console.WriteLine("A 103-as tanuló megtalálható.");
}

tanulok.Remove(101);

foreach (var tanulo in tanulok)
{
    Console.WriteLine(
        $"{tanulo.Key} → {tanulo.Value}");
}
```

---

# 34. A legfontosabb gondolat

A `Dictionary<TKey,TValue>` használatakor ezt érdemes megjegyezni:

```text
              Dictionary
                   │
          ┌────────┴────────┐
          ↓                 ↓
        KEY               VALUE
       kulcs              érték
          │                 │
       egyedi             tetszőleges
```

Például:

```text
      1001 ─────────→ "Laptop"
       ↑
      kulcs            érték
```

A legfontosabb előnye, hogy a kulcs segítségével **nagyon gyorsan megtalálhatjuk a hozzá tartozó értéket**.

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `Dictionary<int, string>` kollekciót, amely tanulók azonosítóját és nevét tárolja! Adj hozzá legalább öt tanulót, majd írd ki az összes kulcs–érték párt!

**2.** Hozz létre egy `Dictionary<string, double>` kollekciót, amely termékneveket és árakat tartalmaz! Adj hozzá legalább öt terméket, majd írd ki őket!

**3.** Hozz létre egy `Dictionary<string, string>` kollekciót, amely országkódokat és országneveket tárol! Például `HU → Magyarország`. Írd ki az összes elemet!

**4.** Hozz létre egy `Dictionary<int, string>` kollekciót! A `Count` segítségével írd ki, hány kulcs–érték pár található benne!

**5.** Hozz létre egy `Dictionary<int, string>` kollekciót! Az indexelő segítségével kérd le egy adott kulcshoz tartozó értéket, majd írd ki!

---

## Hozzáadás és módosítás

**6.** Hozz létre egy `Dictionary<int, string>` kollekciót! Az `Add()` segítségével adj hozzá öt tanulót! Próbálj meg egy már létező kulccsal is elemet hozzáadni, és figyeld meg a program működését!

**7.** Hozz létre egy `Dictionary<int, string>` kollekciót! Egy meglévő kulcshoz tartozó értéket módosíts az indexelő segítségével!

**8.** Hozz létre egy `Dictionary<string, int>` kollekciót, amely termékneveket és készletmennyiségeket tartalmaz! Módosítsd egy termék készletét az indexelő segítségével!

**9.** Hozz létre egy `Dictionary<int, string>` kollekciót! Új kulcs–érték párt adj hozzá az indexelő segítségével, majd írd ki a teljes kollekciót!

---

## Keresés

**10.** Hozz létre egy `Dictionary<int, string>` kollekciót! A `ContainsKey()` segítségével vizsgáld meg, hogy létezik-e egy felhasználó által megadott tanulói azonosító!

**11.** Hozz létre egy `Dictionary<int, string>` kollekciót! A `ContainsValue()` segítségével vizsgáld meg, hogy szerepel-e benne egy megadott név!

**12.** Hozz létre egy `Dictionary<int, string>` kollekciót! A `TryGetValue()` segítségével kérd le egy megadott kulcshoz tartozó értéket! Kezeld azt az esetet is, amikor a kulcs nem létezik!

**13.** Hozz létre egy `Dictionary<string, double>` kollekciót, amely termékneveket és árakat tartalmaz! Kérj be egy terméknevet, majd keresd meg a hozzá tartozó árat `TryGetValue()` segítségével!

---

## Törlés

**14.** Hozz létre egy `Dictionary<int, string>` kollekciót öt tanulóval! A `Remove()` segítségével törölj egy adott azonosítóhoz tartozó tanulót!

**15.** Hozz létre egy `Dictionary<string, int>` kollekciót, amely termékneveket és készletmennyiségeket tartalmaz! Törölj egy terméket a neve alapján!

**16.** Hozz létre egy `Dictionary<int, string>` kollekciót! A `Clear()` segítségével töröld az összes elemet, majd ellenőrizd a `Count` értékét!

---

## `Keys`, `Values` és `foreach`

**17.** Hozz létre egy `Dictionary<int, string>` kollekciót! A `Keys` segítségével írd ki az összes kulcsot, majd a `Values` segítségével az összes értéket!

**18.** Hozz létre egy `Dictionary<string, double>` kollekciót termékekkel és árakkal! `foreach` segítségével írd ki minden termék nevét és árát az alábbi formában:

```text
Laptop → 250000 Ft
Monitor → 85000 Ft
```

---

## Összetett feladatok

**19.** Készíts egy egyszerű **szótárprogramot** `Dictionary<string, string>` segítségével! A kulcs legyen az angol szó, az érték pedig a magyar jelentése. A program tudjon:

- új szót hozzáadni;
- meglévő szó jelentését módosítani;
- szót keresni;
- szót törölni;
- minden szót kilistázni;
- ellenőrizni, hogy egy szó szerepel-e a szótárban.

**20.** Készíts egy egyszerű **telefonkönyv-programot** `Dictionary<string, string>` segítségével! A kulcs legyen a személy neve, az érték pedig a telefonszáma. A program biztosítsa az alábbi műveleteket:

- új név és telefonszám hozzáadása;
- telefonszám keresése név alapján;
- telefonszám módosítása;
- név törlése;
- annak ellenőrzése, hogy egy név szerepel-e a telefonkönyvben;
- az összes név és telefonszám kilistázása;
- a telefonkönyv elemszámának megjelenítése.

A programnál különösen figyelj arra, hogy **egy név csak egyszer szerepelhet kulcsként**, és a kereséshez használd a `TryGetValue()` metódust!
