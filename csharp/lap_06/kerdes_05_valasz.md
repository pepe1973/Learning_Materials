# Melyek a `legfontosabb metódusai` a `stringbuilder típusnak` `C#` esetén?

A `StringBuilder` legfontosabb metódusait érdemes a **szöveg hozzáadása, beszúrása, módosítása, törlése és lekérése** szerint csoportosítani. A `StringBuilder` a `System.Text` névtérben található.

```csharp
using System.Text;

StringBuilder sb = new StringBuilder();
```

## 1. `Append()`

Szöveget vagy más típusú értéket fűz a `StringBuilder` végéhez.

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Hello");
sb.Append(" ");
sb.Append("világ!");

Console.WriteLine(sb);
```

Eredmény:

```text
Hello világ!
```

Számokat is hozzáadhatunk:

```csharp
sb.Append(123);
sb.Append(45.6);
sb.Append(true);
```

### Lényeg

```text
Append() → hozzáadás a végére
```

---

## 2. `AppendLine()`

A `Append()`-hez hasonló, de a hozzáadott tartalom után **újsort** is elhelyez.

```csharp
StringBuilder sb = new StringBuilder();

sb.AppendLine("Első sor");
sb.AppendLine("Második sor");
sb.AppendLine("Harmadik sor");

Console.WriteLine(sb);
```

Eredmény:

```text
Első sor
Második sor
Harmadik sor
```

Ez az egyik **leggyakrabban használt `StringBuilder` metódus**.

---

## 3. `AppendFormat()`

Formázott szöveget fűz a `StringBuilder` végéhez.

```csharp
StringBuilder sb = new StringBuilder();

string nev = "Péter";
int kor = 30;

sb.AppendFormat("Név: {0}, Kor: {1}", nev, kor);
```

Eredmény:

```text
Név: Péter, Kor: 30
```

Modern C# esetén gyakran egyszerűbb az interpoláció:

```csharp
sb.Append($"Név: {nev}, Kor: {kor}");
```

---

## 4. `Insert()`

A megadott indexpozícióra szöveget vagy más értéket szúr be.

```csharp
StringBuilder sb = new StringBuilder("Hello!");

sb.Insert(5, " világ");
```

A tartalom:

```text
Hello világ!
```

A szintaxisa:

```csharp
sb.Insert(index, érték);
```

Például:

```csharp
sb.Insert(0, ">>> ");
```

Eredmény:

```text
>>> Hello világ!
```

---

## 5. `Remove()`

A megadott pozíciótól kezdve meghatározott számú karaktert töröl.

```csharp
StringBuilder sb = new StringBuilder("Hello világ!");

sb.Remove(5, 6);
```

Eredmény:

```text
Hello!
```

A szintaxisa:

```csharp
sb.Remove(index, hossz);
```

Például:

```csharp
sb.Remove(0, 5);
```

az első öt karaktert törli.

---

## 6. `Replace()`

Egy karaktert vagy szövegrészletet egy másikra cserél.

```csharp
StringBuilder sb =
    new StringBuilder("Szia Péter!");

sb.Replace("Péter", "János");
```

Eredmény:

```text
Szia János!
```

Karaktereket is cserélhetünk:

```csharp
sb.Replace('a', 'A');
```

A `string.Replace()`-hez hasonlóan használható, de itt **maga a `StringBuilder` tartalma módosul**.

---

## 7. `Clear()`

Teljesen törli a `StringBuilder` aktuális tartalmát.

```csharp
StringBuilder sb =
    new StringBuilder("Hello világ!");

sb.Clear();

Console.WriteLine(sb.Length);
```

Eredmény:

```text
0
```

A `Clear()` különösen akkor hasznos, ha ugyanazt a `StringBuilder` példányt szeretnénk újra felhasználni.

---

## 8. `AppendJoin()`

Egy sorozat elemeit egy elválasztó segítségével fűzi össze.

```csharp
StringBuilder sb = new StringBuilder();

string[] gyumolcsok =
{
    "alma",
    "körte",
    "szilva"
};

sb.AppendJoin(", ", gyumolcsok);
```

Eredmény:

```text
alma, körte, szilva
```

Ez nagyon hasznos tömbök és listák szöveggé alakításánál.

---

## 9. `AppendSpanFormattable()`

Ez egy speciálisabb, teljesítményorientált lehetőség formázott adatok hozzáadására. A hétköznapi C# programozás során kezdőként általában **nem szükséges megtanulni**.

A `StringBuilder` használatának alapjaihoz az `Append()` és az `AppendFormat()` bőven elegendő.

---

# A legfontosabb tulajdonságok

Bár nem metódusok, a `StringBuilder` használatakor fontosak.

## `Length`

Az aktuális tartalom karaktereinek számát adja meg.

```csharp
StringBuilder sb = new StringBuilder("Hello");

Console.WriteLine(sb.Length);
```

Eredmény:

```text
5
```

---

## `Capacity`

A belső karaktertároló aktuális kapacitását adja meg.

```csharp
StringBuilder sb = new StringBuilder();

Console.WriteLine(sb.Capacity);
```

A `Length` és a `Capacity` nem feltétlenül azonos.

Például:

```text
Length   = 50
Capacity = 100
```

Ez azt jelenti, hogy jelenleg 50 karakter van a `StringBuilder`-ben, de a belső kapacitása 100 karakter.

---

# `ToString()`

A `ToString()` technikailag a `StringBuilder` objektum tartalmának `string` formában történő lekérésére szolgál.

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Hello ");
sb.Append("világ!");

string szoveg = sb.ToString();
```

A folyamat:

```text
StringBuilder
      │
      │ ToString()
      ▼
    string
```

Ez általában akkor szükséges, amikor a felépített szöveget egy olyan metódusnak vagy objektumnak szeretnénk átadni, amely `string` típust vár.

---

# `StringBuilder` és `string` összehasonlítása

Fontos megérteni a különbséget.

### `string`

```csharp
string szoveg = "Hello";

szoveg += " világ";
szoveg += "!";
```

A `string` **immutable**, tehát minden ilyen módosítás új string létrehozásával járhat.

### `StringBuilder`

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Hello");
sb.Append(" világ");
sb.Append("!");
```

A `StringBuilder` **módosítható**, ezért sok egymás utáni szövegmódosítás esetén hatékonyabb lehet.

---

# A legfontosabb metódusok összefoglalva

| Metódus          | Feladat                          |
| ---------------- | -------------------------------- |
| `Append()`       | Adat hozzáadása a végéhez        |
| `AppendLine()`   | Adat hozzáadása és új sor        |
| `AppendFormat()` | Formázott adat hozzáadása        |
| `AppendJoin()`   | Sorozat elemeinek összefűzése    |
| `Insert()`       | Adat beszúrása adott pozícióra   |
| `Remove()`       | Karakterek törlése               |
| `Replace()`      | Karakterek/szövegek cseréje      |
| `Clear()`        | Teljes tartalom törlése          |
| `ToString()`     | A tartalom `string`-gé alakítása |

### Elsőként ezt a hatot érdemes megtanulni:

```text
Append()
AppendLine()
Insert()
Remove()
Replace()
Clear()
```

Utána:

```text
AppendFormat()
AppendJoin()
ToString()
```

A `Length` és `Capacity` pedig a két legfontosabb tulajdonság.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű szöveg összeállítása

Hozz létre egy `StringBuilder` objektumot, majd az `Append()` segítségével állítsd elő:

```text
C#
egy
programozási
nyelv.
```

---

## 2. Többsoros szöveg

Az `AppendLine()` segítségével hozz létre egy ötsoros szöveget.

Minden sor tartalmazzon egy különböző C#-fogalmat.

---

## 3. Számok hozzáadása

`for` ciklus segítségével adj hozzá egy `StringBuilder`-hez 1-től 20-ig minden egész számot.

Minden szám külön sorban szerepeljen.

---

## 4. Páros számok

Készíts programot, amely egy `StringBuilder` segítségével előállítja az 1 és 100 közötti páros számokat.

Minden szám külön sorban legyen.

---

## 5. Adatok összeállítása

Hozz létre változókat egy személy:

- neve;
- életkora;
- városa;
- foglalkozása

számára.

A `StringBuilder` segítségével állíts elő egy több soros bemutatkozást.

---

## 6. `Insert()` használata

Hozd létre:

```text
Hello!
```

Ezután az `Insert()` segítségével alakítsd át:

```text
Hello Péter!
```

---

## 7. `Remove()` használata

Hozd létre:

```text
Ez egy nagyon hosszú szöveg.
```

A `Remove()` segítségével távolítsd el belőle a `"nagyon "` szövegrészt.

---

## 8. `Replace()` használata

Hozz létre egy `StringBuilder` objektumot az alábbi szöveggel:

```text
A kutya és a kutya a kertben játszik.
```

A `Replace()` segítségével cseréld le az összes `"kutya"` szót `"macska"` szóra.

---

## 9. `Clear()` használata

Hozz létre egy `StringBuilder` objektumot, és töltsd fel néhány sorral.

Jelenítsd meg a tartalmát, majd használd a `Clear()` metódust.

Ezután ismét töltsd fel új adatokkal, és jelenítsd meg a tartalmát.

---

## 10. `AppendJoin()` használata

Hozz létre egy tömböt legalább öt gyümölccsel.

Az `AppendJoin()` segítségével készíts belőle egy vesszővel elválasztott szöveget.

---

## 11. `Length` vizsgálata

Kérj be egy mondatot.

Másold be egy `StringBuilder` objektumba, majd írd ki a `Length` segítségével, hogy hány karakterből áll.

---

## 12. `ToString()` használata

Hozz létre egy `StringBuilder` objektumot, építs fel benne egy szöveget, majd a `ToString()` segítségével alakítsd át `string` típusúvá.

Ellenőrizd a kapott változó típusát.

---

## 13. Terméklista

Hozz létre legalább öt terméket.

Minden termékhez tartozzon:

- név;
- ár;
- darabszám.

A `StringBuilder` segítségével készíts egy jól formázott terméklistát.

---

## 14. Konzolos táblázat

Készíts egy `StringBuilder` segítségével konzolos táblázatot:

```text
Név             Ár
--------------------
Alma            350 Ft
Körte           450 Ft
Szilva          550 Ft
```

Használj string interpolációt a megfelelő oszlopigazításhoz.

---

## 15. Mondat visszafelé

Kérj be egy mondatot.

A `StringBuilder` segítségével készítsd el a mondat karakterenként visszafelé olvasott változatát.

Például:

```text
alma
```

eredménye:

```text
amla
```

---

## 16. Szóközök eltávolítása

Kérj be egy szöveget.

A `StringBuilder` segítségével hozz létre egy új szöveget úgy, hogy abból minden szóköz eltűnjön.

Például:

```text
C# programozás alapjai
```

eredménye:

```text
C#programozásalapjai
```

---

## 17. HTML-lista

Hozz létre egy string tömböt, amely legalább öt könyvcímet tartalmaz.

`StringBuilder` segítségével generálj belőle:

```html
<ul>
    <li>...</li>
    <li>...</li>
    ...
</ul>
```

formátumú szöveget.

---

## 18. Egyszerű jelentés

Készíts programot, amely `StringBuilder` segítségével létrehoz egy jelentést.

A jelentés tartalmazza:

- címet;
- dátumot;
- legalább öt adatot;
- összesítést;
- záró sort.

A végén jelenítsd meg a teljes jelentést.

---

## 19. Szöveg szerkesztése

Hozz létre egy `StringBuilder` objektumot ezzel:

```text
C# egy programozási nyelv.
```

Ezután:

1. `Insert()` segítségével szúrj be egy szót;
2. `Replace()` segítségével cserélj ki egy szót;
3. `Remove()` segítségével törölj egy szövegrészt;
4. `Append()` segítségével egészítsd ki a mondatot.

A végén írd ki a módosított szöveget.

---

## 20. Komplex feladat – tanulói eredménylista

Készíts programot, amely több tanuló adataiból `StringBuilder` segítségével készít jelentést.

Minden tanulónál legyen:

- név;
- életkor;
- osztályzatok.

A program:

1. számítsa ki az egyes tanulók átlagát;
2. döntse el, hogy sikeres vagy sikertelen-e a tanuló;
3. készítsen egy táblázatos jelentést;
4. a jelentés minden sora `StringBuilder` segítségével készüljön;
5. a végén `ToString()` segítségével alakítsd át a teljes eredményt `string`-gé;
6. jelenítsd meg a konzolon.
