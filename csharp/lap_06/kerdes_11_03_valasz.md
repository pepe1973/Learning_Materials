# Mi lehet tudni a `SortedList<TKey, TValue>`, kollekcióról `C#` esetén? Milyen fontos metódusai vannak?

A **`SortedList<TKey, TValue>`** egy generikus kollekció a C#-ban, amely **kulcs–érték párokat** tárol, és a párokat **a kulcsok alapján rendezett sorrendben** tartja.

A `System.Collections.Generic` névtérben található:

```csharp
using System.Collections.Generic;
```

Alapvető felépítése:

```text
kulcs → érték
  ↓       ↓
 TKey   TValue
```

Például:

```csharp
SortedList<int, string> tanulok = new();

tanulok.Add(3, "János");
tanulok.Add(1, "Péter");
tanulok.Add(2, "Anna");
```

A kulcsok alapján a kollekció logikai sorrendje:

```text
1 → Péter
2 → Anna
3 → János
```

Tehát hiába `3`, `1`, `2` sorrendben adtuk hozzá az elemeket, a `SortedList` **kulcs szerint rendezetten** kezeli őket.

---

# 1. Mit jelent a `TKey` és a `TValue`?

A `SortedList<TKey, TValue>` két generikus típusparamétert használ.

```csharp
SortedList<TKey, TValue>
```

A `TKey` a **kulcs típusa**, a `TValue` pedig az **érték típusa**.

Például:

```csharp
SortedList<int, string>
```

esetén:

```text
TKey   = int
TValue = string
```

Tehát:

```csharp
1 → "Péter"
2 → "Anna"
3 → "János"
```

Egy másik példa:

```csharp
SortedList<string, double> arak = new();
```

Itt:

```text
TKey   = string
TValue = double
```

például:

```text
"alma"  → 599.0
"kenyér" → 799.0
"tej"   → 449.0
```

---

# 2. A `SortedList` nem egyszerű lista

Fontos megérteni, hogy a `SortedList<TKey, TValue>` nem ugyanaz, mint:

```csharp
List<T>
```

A `List<T>` egyszerű értékeket tartalmaz:

```text
Péter
Anna
János
```

A `SortedList<TKey, TValue>` viszont **kulcs–érték párokat**:

```text
1 → Péter
2 → Anna
3 → János
```

Ezért a `SortedList` használata akkor célszerű, amikor az adatoknak van egy **egyedi azonosítójuk vagy kulcsuk**.

---

# 3. Kulcsok egyedisége

A `SortedList<TKey, TValue>` esetén minden kulcsnak egyedinek kell lennie.

Ez működik:

```csharp
SortedList<int, string> emberek = new();

emberek.Add(1, "Péter");
emberek.Add(2, "Anna");
emberek.Add(3, "János");
```

Ez viszont hibát okoz:

```csharp
emberek.Add(1, "Katalin");
```

mert az `1` kulcs már létezik.

A kulcsok tehát:

```text
1 → Péter
2 → Anna
3 → János
```

de nem lehet:

```text
1 → Péter
1 → Katalin
```

---

# 4. A `SortedList` létrehozása

Üres kollekció:

```csharp
SortedList<int, string> emberek = new();
```

Vagy hagyományosabb formában:

```csharp
SortedList<int, string> emberek =
    new SortedList<int, string>();
```

---

# 5. `Add()`

Az `Add()` segítségével új kulcs–érték párt adhatunk hozzá.

```csharp
SortedList<int, string> emberek = new();

emberek.Add(3, "János");
emberek.Add(1, "Péter");
emberek.Add(2, "Anna");
```

A kulcsok rendezett sorrendben lesznek:

```text
1 → Péter
2 → Anna
3 → János
```

Az `Add()` két argumentumot vár:

```csharp
Add(TKey key, TValue value)
```

---

# 6. Indexelő használata

A `SortedList` egyik fontos tulajdonsága, hogy **kulcs alapján indexelhető**.

```csharp
Console.WriteLine(emberek[2]);
```

Eredmény:

```text
Anna
```

Itt a `2` nem a lista indexét jelenti, hanem a **kulcsot**.

Ez nagyon fontos különbség.

```csharp
emberek[2]
```

jelentése:

> Add vissza a `2` kulcshoz tartozó értéket.

---

# 7. Érték módosítása

Az indexelővel egy kulcshoz tartozó értéket módosíthatunk:

```csharp
emberek[2] = "Katalin";
```

A kollekció:

```text
1 → Péter
2 → Katalin
3 → János
```

A kulcs nem változik, csak az érték.

---

# 8. Új elem hozzáadása indexelővel

A következő forma is használható:

```csharp
emberek[4] = "Tamás";
```

Ha a `4` kulcs még nem létezik, akkor új kulcs–érték pár jön létre.

Ha már létezik:

```csharp
emberek[4] = "Gábor";
```

akkor az érték módosul.

Ez különbözik az `Add()` működésétől.

Az `Add()` meglévő kulcs esetén hibát jelez, míg az indexelővel egy meglévő kulcs értékét módosíthatjuk.

---

# 9. `Count`

A `Count` megadja a kulcs–érték párok számát.

```csharp
Console.WriteLine(emberek.Count);
```

Ha három elem van:

```text
3
```

---

# 10. `ContainsKey()`

A `ContainsKey()` azt vizsgálja, hogy létezik-e egy adott kulcs.

```csharp
if (emberek.ContainsKey(2))
{
    Console.WriteLine("A kulcs létezik.");
}
```

Ez különösen hasznos, ha nem akarunk nem létező kulccsal hozzáférni az adathoz.

---

# 11. `ContainsValue()`

A `ContainsValue()` azt vizsgálja, hogy szerepel-e egy adott érték a kollekcióban.

```csharp
if (emberek.ContainsValue("Péter"))
{
    Console.WriteLine("Péter szerepel a listában.");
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

# 12. `Remove()`

A `Remove()` egy adott **kulcsot** töröl.

```csharp
emberek.Remove(2);
```

Ha eredetileg:

```text
1 → Péter
2 → Anna
3 → János
```

akkor:

```text
1 → Péter
3 → János
```

marad.

A `Remove()` paramétere a **kulcs**, nem az index.

---

# 13. `RemoveAt()`

A `RemoveAt()` viszont **index alapján** töröl.

Ez elsőre megtévesztő lehet, mert a `SortedList` esetén egyszerre beszélhetünk:

- kulcsról,
- értékről,
- indexről.

Például:

```csharp
emberek.RemoveAt(1);
```

az **1-es indexű elemet** törli.

Ez nem ugyanaz, mint:

```csharp
emberek.Remove(1);
```

Az:

```csharp
Remove(1)
```

az `1` **kulcsot** törli.

---

# 14. Kulcs és index közötti különbség

Tegyük fel:

```text
index       kulcs       érték
  0           10        Péter
  1           20        Anna
  2           30        János
```

Ekkor:

```csharp
emberek.Remove(20);
```

a `20` kulcsot törli.

Míg:

```csharp
emberek.RemoveAt(1);
```

az 1-es indexű elemet törli.

Ebben a példában ugyanazt az elemet érintik, de **más fogalom alapján**.

---

# 15. `Clear()`

A `Clear()` az összes elemet törli.

```csharp
emberek.Clear();
```

Ezután:

```csharp
emberek.Count
```

értéke:

```text
0
```

---

# 16. `Keys`

A `Keys` tulajdonsággal hozzáférhetünk az összes kulcshoz.

```csharp
foreach (int kulcs in emberek.Keys)
{
    Console.WriteLine(kulcs);
}
```

Ha a kollekció:

```text
1 → Péter
2 → Anna
3 → János
```

akkor:

```text
1
2
3
```

jelenik meg.

A kulcsok rendezett sorrendben érhetők el.

---

# 17. `Values`

A `Values` tulajdonsággal az összes értéket érhetjük el.

```csharp
foreach (string nev in emberek.Values)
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

A `Keys` és `Values` együtt:

```text
Keys       Values
 ↓           ↓
1         Péter
2         Anna
3         János
```

---

# 18. `TryGetValue()`

A `TryGetValue()` biztonságos módot biztosít egy kulcshoz tartozó érték lekérésére.

```csharp
if (emberek.TryGetValue(2, out string nev))
{
    Console.WriteLine(nev);
}
```

Ha a `2` kulcs létezik:

```text
Anna
```

Ha nem létezik, akkor a `TryGetValue()` `false` értéket ad vissza.

Ez sok esetben jobb, mint egyszerűen:

```csharp
emberek[2]
```

mert nem kell külön ellenőriznünk a kulcs meglétét.

---

# 19. `IndexOfKey()`

Megkeresi egy kulcs indexét.

```csharp
int index =
    emberek.IndexOfKey(20);
```

Ha például:

```text
index    key
  0       10
  1       20
  2       30
```

akkor:

```text
index = 1
```

Ha a kulcs nem létezik, az eredmény:

```text
-1
```

---

# 20. `IndexOfValue()`

Megkeresi egy érték első előfordulásának indexét.

```csharp
int index =
    emberek.IndexOfValue("Anna");
```

Ha Anna az 1-es indexen található:

```text
index = 1
```

---

# 21. `GetKeyAtIndex()`

A `GetKeyAtIndex()` segítségével egy adott indexhez tartozó kulcsot kérhetünk le.

```csharp
int kulcs =
    emberek.GetKeyAtIndex(1);
```

---

# 22. `GetValueAtIndex()`

Hasonlóan lekérhetjük az adott indexhez tartozó értéket:

```csharp
string nev =
    emberek.GetValueAtIndex(1);
```

Ez különösen akkor lehet hasznos, amikor index alapján szeretnénk végigjárni a `SortedList` elemeit.

---

# 23. `SetValueAtIndex()`

Egy adott indexen található értéket is módosíthatunk:

```csharp
emberek.SetValueAtIndex(1, "Katalin");
```

A kulcs változatlan marad, csak az érték módosul.

---

# 24. Bejárás `foreach` segítségével

A `SortedList<TKey,TValue>` egyik leggyakoribb használata:

```csharp
foreach (KeyValuePair<int, string> ember in emberek)
{
    Console.WriteLine(
        $"{ember.Key} → {ember.Value}");
}
```

Például:

```text
1 → Péter
2 → Anna
3 → János
```

A `KeyValuePair<TKey,TValue>` egyetlen kulcs–érték párt képvisel.

---

# 25. Rövidebb `foreach`

Modern C# esetén használhatunk `var`-t is:

```csharp
foreach (var ember in emberek)
{
    Console.WriteLine(
        $"{ember.Key} → {ember.Value}");
}
```

Itt az `ember` típusa:

```csharp
KeyValuePair<int, string>
```

---

# 26. Automatikus rendezés

A `SortedList` egyik legfontosabb tulajdonsága:

> A kulcsokat rendezett sorrendben tárolja.

Például:

```csharp
SortedList<int, string> emberek = new();

emberek.Add(50, "Péter");
emberek.Add(10, "Anna");
emberek.Add(30, "János");
emberek.Add(20, "Katalin");
```

Bejáráskor:

```text
10 → Anna
20 → Katalin
30 → János
50 → Péter
```

Nem szükséges külön:

```csharp
Sort();
```

A `SortedList` eleve kulcs szerint rendezett.

---

# 27. Mi alapján történik a rendezés?

Alapértelmezésben a kulcsokhoz tartozó összehasonlítás alapján történik a rendezés.

Számok esetén:

```text
1
2
3
10
20
```

Stringek esetén a stringek összehasonlítási szabályai érvényesülnek.

```csharp
SortedList<string, int> arak = new();

arak.Add("alma", 500);
arak.Add("banán", 600);
arak.Add("körte", 700);
```

A kulcsok a használt összehasonlító szerint lesznek rendezve.

---

# 28. Saját összehasonlító

A `SortedList<TKey,TValue>` konstruktorának megadhatunk egy `IComparer<TKey>` összehasonlítót is.

Például:

```csharp
SortedList<int, string> szamok =
    new SortedList<int, string>(
        Comparer<int>.Create(
            (a, b) => b.CompareTo(a)
        ));
```

Ebben az esetben a kulcsok csökkenő sorrendben lesznek rendezve.

Ez azonban már egy haladóbb használati mód.

---

# 29. `SortedList` és `Dictionary`

Nagyon fontos összehasonlítani a `SortedList<TKey,TValue>`-t a `Dictionary<TKey,TValue>` kollekcióval.

Mindkettő:

```text
kulcs → érték
```

párokat tárol.

A fő különbség:

| Tulajdonság             | `SortedList` | `Dictionary` |
| ----------------------- | ------------ | ------------ |
| Kulcs–érték             | ✅           | ✅           |
| Egyedi kulcs            | ✅           | ✅           |
| Kulcs szerint rendezett | ✅           | ❌           |
| Indexelhető             | ✅           | ❌           |
| `Keys`                  | ✅           | ✅           |
| `Values`                | ✅           | ✅           |
| `ContainsKey()`         | ✅           | ✅           |
| `TryGetValue()`         | ✅           | ✅           |

Ha **a rendezettség fontos**, a `SortedList` jó választás lehet.

Ha a fő cél a **nagyon gyors kulcs alapú keresés**, általában a `Dictionary<TKey,TValue>` a megfelelőbb választás.

---

# 30. `SortedList` és `List`

A két kollekció neve miatt könnyű összekeverni őket.

### `List<T>`

```csharp
List<string> nevek = new();
```

Egyszerű elemek:

```text
Péter
Anna
János
```

### `SortedList<TKey,TValue>`

```csharp
SortedList<int, string> nevek = new();
```

Kulcs–érték párok:

```text
1 → Péter
2 → Anna
3 → János
```

A `SortedList` tehát **nem a `List<T>` rendezett változata**.

Ez egy külön kollekciótípus.

---

# 31. A `SortedList` indexelése

A `SortedList` egyik érdekes tulajdonsága, hogy **kétféle módon gondolkodhatunk az elemek eléréséről**.

Kulccsal:

```csharp
string nev = emberek[20];
```

Itt:

```text
20 = kulcs
```

Indexszel pedig külön metódusokat használunk:

```csharp
string nev =
    emberek.GetValueAtIndex(1);
```

Itt:

```text
1 = index
```

Ezért nagyon fontos megkülönböztetni a kettőt.

---

# 32. Fontosabb metódusok összefoglalva

| Metódus / tulajdonság | Feladat                        |
| --------------------- | ------------------------------ |
| `Add()`               | Új kulcs–érték pár hozzáadása  |
| `Remove()`            | Kulcs alapján törlés           |
| `RemoveAt()`          | Index alapján törlés           |
| `Clear()`             | Minden elem törlése            |
| `ContainsKey()`       | Kulcs keresése                 |
| `ContainsValue()`     | Érték keresése                 |
| `TryGetValue()`       | Biztonságos értéklekérés       |
| `IndexOfKey()`        | Kulcs indexének megkeresése    |
| `IndexOfValue()`      | Érték indexének megkeresése    |
| `GetKeyAtIndex()`     | Kulcs lekérése index alapján   |
| `GetValueAtIndex()`   | Érték lekérése index alapján   |
| `SetValueAtIndex()`   | Érték módosítása index alapján |
| `Keys`                | Kulcsok gyűjteménye            |
| `Values`              | Értékek gyűjteménye            |
| `Count`               | Elemszám                       |

---

# 33. Egy komplett példa

```csharp
SortedList<int, string> tanulok = new();

tanulok.Add(103, "Kovács Péter");
tanulok.Add(101, "Nagy Anna");
tanulok.Add(102, "Kiss János");

Console.WriteLine("Tanulók:");

foreach (var tanulo in tanulok)
{
    Console.WriteLine(
        $"{tanulo.Key}: {tanulo.Value}");
}

if (tanulok.TryGetValue(102, out string nev))
{
    Console.WriteLine($"A 102-es tanuló: {nev}");
}

tanulok[102] = "Kiss Tamás";

tanulok.Remove(103);
```

A bejárás eredménye kezdetben:

```text
101: Nagy Anna
102: Kiss János
103: Kovács Péter
```

Látható, hogy a hozzáadás sorrendjétől függetlenül a kulcsok szerint rendezett sorrendet kapjuk.

---

# 34. Mikor érdemes `SortedList<TKey,TValue>`-t használni?

Jó választás lehet, ha:

- kulcs–érték párokat tárolunk;
- a kulcsoknak egyedinek kell lenniük;
- fontos a kulcsok rendezett sorrendje;
- szükségünk van kulcs alapú hozzáférésre;
- szükségünk van index alapú műveletekre is;
- az adathalmaz mérete és a műveletek jellege indokolja.

Például:

```text
Termékazonosító → Termék neve
```

```text
1001 → Laptop
1002 → Monitor
1003 → Billentyűzet
```

vagy:

```text
Pontszám → Játékos neve
```

```text
100 → Péter
150 → Anna
200 → János
```

---

# 35. Mikor válasszunk inkább `Dictionary<TKey,TValue>`-t?

Ha nincs szükségünk rendezett kulcsokra, és főként ezt szeretnénk:

```csharp
adatok[kulcs]
```

akkor általában a:

```csharp
Dictionary<TKey, TValue>
```

a természetesebb választás.

Egyszerűen:

```text
Dictionary
    ↓
gyors kulcs alapú keresés

SortedList
    ↓
kulcs alapú keresés
+
rendezett kulcsok
+
index alapú műveletek
```

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `SortedList<int, string>` kollekciót, amelyben tanulók azonosítóit és neveit tárolod! Adj hozzá legalább öt tanulót tetszőleges sorrendben, majd írd ki őket!

**2.** Hozz létre egy `SortedList<int, string>` kollekciót! Adj hozzá öt kulcs–érték párt nem növekvő kulcssorrendben! Írd ki az elemeket, és figyeld meg, milyen sorrendben jelennek meg!

**3.** Hozz létre egy `SortedList<int, string>` kollekciót! A kulcs legyen egy termékazonosító, az érték pedig a termék neve! Írd ki a `Count` segítségével a termékek számát!

**4.** Hozz létre egy `SortedList<string, double>` kollekciót, amely termékneveket és árakat tartalmaz! Írd ki az összes kulcs–érték párt!

**5.** Hozz létre egy `SortedList<int, string>` kollekciót! Egy kulcs alapján az indexelő segítségével kérd le a hozzá tartozó értéket, majd írd ki!

---

## Hozzáadás és módosítás

**6.** Hozz létre egy `SortedList<int, string>` kollekciót! Az `Add()` segítségével adj hozzá öt dolgozót azonosítóval és névvel! Próbálj meg egy már létező kulccsal is elemet hozzáadni! Figyeld meg a program működését!

**7.** Hozz létre egy `SortedList<int, string>` kollekciót! Egy már meglévő kulcshoz tartozó értéket módosíts az indexelő segítségével!

**8.** Hozz létre egy `SortedList<int, double>` kollekciót, amely termékazonosítókat és árakat tartalmaz! Az indexelő segítségével módosítsd egy termék árát!

**9.** Hozz létre egy `SortedList<int, string>` kollekciót! Az indexelő segítségével adj hozzá egy új kulcs–érték párt, majd írd ki a teljes kollekciót!

---

## Keresés

**10.** Hozz létre egy `SortedList<int, string>` kollekciót! A `ContainsKey()` segítségével vizsgáld meg, hogy létezik-e egy felhasználó által megadott azonosító!

**11.** Hozz létre egy `SortedList<int, string>` kollekciót! A `ContainsValue()` segítségével vizsgáld meg, hogy szerepel-e benne egy adott név!

**12.** Hozz létre egy `SortedList<int, string>` kollekciót! A `TryGetValue()` segítségével kérd le egy megadott azonosítóhoz tartozó nevet! Kezeld azt az esetet is, amikor az azonosító nem létezik!

**13.** Hozz létre egy `SortedList<int, string>` kollekciót! Az `IndexOfKey()` segítségével keresd meg egy adott kulcs indexét!

**14.** Hozz létre egy `SortedList<int, string>` kollekciót! Az `IndexOfValue()` segítségével keresd meg egy adott név indexét!

---

## Törlés

**15.** Hozz létre egy `SortedList<int, string>` kollekciót legalább öt elemmel! A `Remove()` segítségével törölj egy adott kulcsot!

**16.** Hozz létre egy `SortedList<int, string>` kollekciót! A `RemoveAt()` segítségével töröld a második elemet! Ezután írd ki a kollekciót!

**17.** Hozz létre egy `SortedList<int, string>` kollekciót! Írd ki az elemszámot, majd a `Clear()` segítségével töröld az összes elemet, végül ismét írd ki az elemszámot!

---

## Kulcsok, értékek és indexek

**18.** Hozz létre egy `SortedList<int, string>` kollekciót! A `Keys` segítségével írd ki az összes kulcsot, majd a `Values` segítségével az összes értéket!

**19.** Hozz létre egy `SortedList<int, string>` kollekciót! A `GetKeyAtIndex()` és `GetValueAtIndex()` segítségével járd végig a kollekciót index alapján, és minden indexnél írd ki a kulcsot és a hozzá tartozó értéket!

---

## Összetett feladat

**20.** Készíts egy egyszerű **diáknyilvántartó programot** `SortedList<int, string>` segítségével! A kulcs legyen a diák azonosítója, az érték pedig a neve. A program biztosítsa az alábbi műveleteket:

- új diák hozzáadása;
- diák keresése azonosító alapján;
- diák nevének módosítása;
- diák törlése;
- összes diák kilistázása;
- annak ellenőrzése, hogy egy azonosító már létezik-e.

A kilistázásnál figyeld meg, hogy a diákok **azonosító szerint rendezett sorrendben** jelennek meg.
