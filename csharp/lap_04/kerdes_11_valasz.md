# Mit lehet tudni a `foreach vezérlési szerkezetről` `C#` esetén?

# A `foreach` vezérlési szerkezet C#-ban

A `foreach` egy **iterációs vezérlési szerkezet**, amelyet elsősorban **kollekciók (gyűjtemények) elemeinek egymás utáni bejárására** használunk.

Segítségével egy tömb, lista vagy más bejárható adatszerkezet minden elemét feldolgozhatjuk anélkül, hogy nekünk kellene az indexekkel foglalkoznunk.

A `foreach` jelentése leegyszerűsítve:

> **Menj végig a kollekció minden elemén, és minden elemre hajtsd végre a megadott utasításokat.**

---

# 1. A `foreach` alapvető felépítése

A szintaxisa:

```csharp
foreach (típus változó in kollekció)
{
    // végrehajtandó utasítások
}
```

Például egy tömb esetén:

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

Eredmény:

```text
10
20
30
40
50
```

A `foreach` automatikusan végigmegy a tömb összes elemén.

---

# 2. Hogyan működik?

Ha van egy tömbünk:

```csharp
int[] szamok = { 10, 20, 30 };
```

akkor:

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

nagyjából ezt jelenti:

```text
1. elem → szam = 10
2. elem → szam = 20
3. elem → szam = 30
```

A ciklus minden iterációjában a `szam` változó az aktuális elemet tartalmazza.

---

# 3. A `foreach` részei

Nézzük meg:

```csharp
foreach (int szam in szamok)
```

Ennek három fontos része van.

### `int`

Az aktuális elem típusa.

### `szam`

Az aktuális elemhez tartozó változó.

### `in szamok`

Megadja, hogy melyik kollekción kell végigmenni.

Tehát:

```text
foreach (típus változó in kollekció)
```

---

# 4. A `foreach` nem használ indexet

A `for` ciklusnál gyakran szükségünk van indexre:

```csharp
int[] szamok = { 10, 20, 30 };

for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

`foreach` esetén nincs szükségünk erre:

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

Ezért a `foreach` sok esetben **egyszerűbb és olvashatóbb**.

---

# 5. `for` és `foreach` összehasonlítása

Ugyanaz a feladat `for` segítségével:

```csharp
int[] szamok = { 10, 20, 30, 40 };

for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

`foreach` segítségével:

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

A `foreach` változatban nem kell foglalkoznunk:

- az indexszel;
- a `Length` tulajdonsággal;
- a ciklusváltozó növelésével.

---

# 6. Mikor előnyös a `foreach`?

A `foreach` különösen akkor kényelmes, amikor:

- minden elemet fel akarunk dolgozni;
- nincs szükségünk az elem indexére;
- csak olvasni szeretnénk az elemeket;
- egyszerűbb, olvashatóbb kódot szeretnénk.

Például:

```csharp
string[] nevek = { "Péter", "Anna", "János" };

foreach (string nev in nevek)
{
    Console.WriteLine($"Üdvözöllek, {nev}!");
}
```

---

# 7. Tömb bejárása

A `foreach` egyik leggyakoribb felhasználása a tömbök bejárása.

```csharp
double[] arak = { 1290.50, 2490.00, 899.99 };

foreach (double ar in arak)
{
    Console.WriteLine(ar);
}
```

A `foreach` minden elemet egymás után átad az `ar` változónak.

---

# 8. String bejárása

A `string` is bejárható karakterenként.

```csharp
string szoveg = "Hello";

foreach (char karakter in szoveg)
{
    Console.WriteLine(karakter);
}
```

Eredmény:

```text
H
e
l
l
o
```

Ez hasznos lehet például karakterek vizsgálatánál.

---

# 9. Lista bejárása

A `foreach` nagyon gyakran használható `List<T>` esetén is.

```csharp
List<string> nevek = new List<string>
{
    "Péter",
    "Anna",
    "János"
};

foreach (string nev in nevek)
{
    Console.WriteLine(nev);
}
```

Az eredmény:

```text
Péter
Anna
János
```

---

# 10. `var` használata

A típus helyett használhatjuk a `var` kulcsszót is:

```csharp
foreach (var nev in nevek)
{
    Console.WriteLine(nev);
}
```

A C# a kollekció eleme alapján meghatározza az `nev` változó típusát.

Például ha:

```csharp
List<string> nevek
```

akkor a `var` esetén az aktuális elem típusa `string`.

---

# 11. Objektumok bejárása

A `foreach` saját osztályok példányainál is használható.

Például:

```csharp
class Book
{
    public string Cim { get; set; }
    public string Szerzo { get; set; }
}
```

Ezután:

```csharp
List<Book> books = new List<Book>
{
    new Book { Cim = "Az arany ember", Szerzo = "Jókai Mór" },
    new Book { Cim = "Egri csillagok", Szerzo = "Gárdonyi Géza" }
};
```

A könyvek bejárása:

```csharp
foreach (Book book in books)
{
    Console.WriteLine($"{book.Cim} - {book.Szerzo}");
}
```

---

# 12. A `foreach` változója

Fontos megérteni, hogy:

```csharp
foreach (Book book in books)
```

esetén a `book` mindig **az aktuálisan feldolgozott elemre hivatkozik**.

Az első iterációban:

```text
book → Az arany ember
```

A másodikban:

```text
book → Egri csillagok
```

---

# 13. A `foreach` változót általában nem módosítjuk

A ciklusváltozó az aktuális elem elérésére szolgál.

Például:

```csharp
foreach (int szam in szamok)
{
    szam = szam * 2;
}
```

Ez nem megengedett, mert a `foreach` iterációs változója **nem írható felül**.

Helyette, ha a kollekció elemeit ténylegesen módosítani szeretnénk, gyakran `for` ciklusra van szükség.

Például tömb esetén:

```csharp
for (int i = 0; i < szamok.Length; i++)
{
    szamok[i] *= 2;
}
```

---

# 14. Referencia típusú elemek módosítása

Van azonban egy fontos különbség.

Ha a kollekció referencia típusú objektumokat tartalmaz, akkor az objektum **tulajdonságait módosíthatjuk**.

Például:

```csharp
foreach (Book book in books)
{
    book.Cim = book.Cim.ToUpper();
}
```

Itt nem a `book` változót cseréljük le, hanem az általa hivatkozott `Book` objektum tulajdonságát módosítjuk.

---

# 15. `break` használata

A `foreach` ciklusból is kiléphetünk `break` segítségével.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

foreach (int szam in szamok)
{
    if (szam == 30)
    {
        break;
    }

    Console.WriteLine(szam);
}
```

Eredmény:

```text
10
20
```

Amikor a program eléri a `30` értéket, a `break` megszakítja a ciklust.

---

# 16. `continue` használata

A `continue` a `foreach` esetén is használható.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

foreach (int szam in szamok)
{
    if (szam == 30)
    {
        continue;
    }

    Console.WriteLine(szam);
}
```

Eredmény:

```text
10
20
40
50
```

A `30` feldolgozása kimarad, de a ciklus folytatódik.

---

# 17. `break` és `continue`

| Utasítás   | Hatás                              |
| ---------- | ---------------------------------- |
| `break`    | Kilép a teljes `foreach` ciklusból |
| `continue` | Kihagyja az aktuális iterációt     |

---

# 18. Null értékek kezelése

Ha egy kollekció `null` elemeket is tartalmazhat, ezeket kezelni kell.

Például:

```csharp
List<string?> nevek = new List<string?>
{
    "Péter",
    null,
    "Anna"
};

foreach (string? nev in nevek)
{
    if (nev != null)
    {
        Console.WriteLine(nev);
    }
}
```

Így a `null` érték nem okoz problémát a feldolgozás során.

---

# 19. Többdimenziós tömb

A `foreach` többdimenziós tömbök esetén is használható.

```csharp
int[,] matrix =
{
    { 1, 2, 3 },
    { 4, 5, 6 }
};

foreach (int szam in matrix)
{
    Console.WriteLine(szam);
}
```

Eredmény:

```text
1
2
3
4
5
6
```

A `foreach` ilyenkor nem nekünk kell kezelni a sor- és oszlopindexeket.

---

# 20. Mikor jobb a `for`, mint a `foreach`?

A `foreach` nem minden esetben jobb.

Ha szükségünk van az **indexre**, akkor gyakran a `for` a megfelelőbb.

Például:

```csharp
string[] nevek = { "Péter", "Anna", "János" };

for (int i = 0; i < nevek.Length; i++)
{
    Console.WriteLine($"{i}: {nevek[i]}");
}
```

`foreach` esetén az indexet külön kellene előállítanunk.

---

# 21. Mikor használjuk a `foreach`-t?

Általános szabályként:

### Használj `foreach`-t, ha:

```text
"Csak végig akarok menni az elemeken."
```

Például:

```csharp
foreach (var book in books)
{
    Console.WriteLine(book.Cim);
}
```

### Használj `for`-t, ha:

```text
"Szükségem van az indexre vagy az elem pozíciójára."
```

Például:

```csharp
for (int i = 0; i < books.Count; i++)
{
    Console.WriteLine($"{i}: {books[i].Cim}");
}
```

---

# 22. Mi történik a háttérben?

A `foreach` nem egyszerűen egy rövidebb `for` ciklus.

A C# a `foreach` mögött egy **enumerációs mechanizmust** használ. A kollekciónak lehetővé kell tennie, hogy az elemein sorban végig lehessen haladni.

Ehhez kapcsolódik az:

```csharp
IEnumerable
```

és generikus változata:

```csharp
IEnumerable<T>
```

interfész.

Ezért működik a `foreach` nagyon sok különböző adatszerkezettel.

---

# 23. `IEnumerable<T>`

Például egy:

```csharp
List<string>
```

bejárható `foreach` segítségével, mert megvalósítja az `IEnumerable<T>` interfészt.

Ez teszi lehetővé az olyan kódot, mint:

```csharp
foreach (string nev in nevek)
{
    Console.WriteLine(nev);
}
```

Az `IEnumerable<T>` fogalmával később különösen fontos lesz megismerkedni, amikor a **LINQ** használatát tanuljuk.

---

# 24. `foreach` és LINQ

A `foreach` és a LINQ jól kiegészítheti egymást.

Például:

```csharp
var eredmenyek = szamok
    .Where(x => x > 10)
    .OrderBy(x => x);
```

Ezután:

```csharp
foreach (var szam in eredmenyek)
{
    Console.WriteLine(szam);
}
```

A `foreach` tehát nem csak tömbök és listák feldolgozásánál használható, hanem gyakorlatilag bármilyen megfelelően bejárható adatszerkezetnél.

---

# 25. `foreach` és `Dictionary`

A `Dictionary<TKey, TValue>` elemei kulcs-érték párok.

Például:

```csharp
Dictionary<string, int> pontszamok = new Dictionary<string, int>
{
    { "Péter", 85 },
    { "Anna", 92 },
    { "János", 78 }
};
```

Bejárhatjuk így:

```csharp
foreach (var elem in pontszamok)
{
    Console.WriteLine($"{elem.Key}: {elem.Value}");
}
```

Az `elem` egy `KeyValuePair<TKey, TValue>` objektum.

Külön is kezelhetjük a kulcsot és az értéket:

```csharp
foreach (var (nev, pont) in pontszamok)
{
    Console.WriteLine($"{nev}: {pont}");
}
```

Ez a modern C# egyik kényelmesebb megoldása.

---

# 26. Összehasonlítás

| Tulajdonság           | `for`       | `foreach`           |
| --------------------- | ----------- | ------------------- |
| Index elérése         | Igen        | Közvetlenül nem     |
| Minden elem bejárása  | Igen        | Igen                |
| Egyszerű szintaxis    | Közepes     | Igen                |
| Tömb bejárása         | Igen        | Igen                |
| Lista bejárása        | Igen        | Igen                |
| `Dictionary` bejárása | Igen        | Igen                |
| Elemsorrend kezelése  | Rugalmasabb | Automatikus         |
| Elemcsere             | Könnyebb    | Korlátozott         |
| Olvashatóság          | Jó          | Általában nagyon jó |

---

# Összefoglalás

A `foreach` egy olyan ciklus, amely egy **bejárható kollekció minden elemén végigmegy**.

Alapvető szintaxisa:

```csharp
foreach (típus elem in kollekció)
{
    // feldolgozás
}
```

Például:

```csharp
int[] szamok = { 10, 20, 30, 40 };

foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

A `foreach` legfontosabb előnye, hogy **nem kell az indexekkel foglalkoznunk**.

A `for` inkább akkor előnyös, ha:

```text
szükségünk van az indexre
```

A `foreach` pedig akkor, ha:

```text
egyszerűen végig akarunk menni a kollekció elemein
```

A `foreach` használható többek között:

- tömbökkel;
- `List<T>` kollekciókkal;
- `Dictionary<TKey,TValue>` típusokkal;
- `string` karaktereivel;
- saját objektumok kollekcióival;
- többdimenziós tömbökkel;
- általában `IEnumerable<T>` típusú bejárható adatszerkezetekkel.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Számok kiírása

Hozz létre egy egész számokat tartalmazó tömböt, majd `foreach` segítségével írd ki az összes elemét.

---

## 2. Nevek kiírása

Hozz létre egy `string` tömböt legalább öt névvel.

`foreach` segítségével írd ki a neveket egymás alá.

---

## 3. Összegzés

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` segítségével számítsd ki az elemek összegét.

---

## 4. Átlag számítása

Hozz létre egy `double` értékeket tartalmazó tömböt.

`foreach` segítségével számítsd ki az elemek átlagát.

---

## 5. Páros számok

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` és `if` segítségével írd ki csak a páros számokat.

---

## 6. Páratlan számok

Az előző feladathoz hasonlóan írd ki csak a páratlan számokat.

---

## 7. Legnagyobb elem

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` segítségével keresd meg a legnagyobb értéket.

A `Max()` metódust ne használd.

---

## 8. Legkisebb elem

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` segítségével keresd meg a legkisebb értéket.

A `Min()` metódust ne használd.

---

## 9. Pozitív számok

Hozz létre egy tömböt, amely negatív, nulla és pozitív számokat is tartalmaz.

`foreach` segítségével írd ki csak a pozitív számokat.

---

## 10. Negatív számok összege

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` segítségével számítsd ki a negatív számok összegét.

---

## 11. Karakterek kiírása

Kérj be egy szöveget.

`foreach` segítségével írd ki a szöveg minden karakterét külön sorba.

---

## 12. Magánhangzók megszámlálása

Kérj be egy szöveget.

`foreach` segítségével számold meg, hány magánhangzó található benne.

A feladatot kis- és nagybetűkre is kezeld.

---

## 13. Szóközök megszámlálása

Kérj be egy szöveget.

`foreach` segítségével számold meg, hány szóköz található benne.

---

## 14. Könyvek listája

Hozz létre egy `Book` osztályt legalább az alábbi tulajdonságokkal:

```text
Cim
Szerzo
```

Hozz létre több könyvből álló listát.

`foreach` segítségével írd ki minden könyv címét és szerzőjét.

---

## 15. Könyvek szűrése

Az előző feladatban létrehozott könyvlistából `foreach` segítségével írd ki csak azokat a könyveket, amelyek szerzőjének neve megfelel egy általad meghatározott feltételnek.

---

## 16. Árlista

Hozz létre egy `double` értékeket tartalmazó árlistát.

`foreach` segítségével:

- írd ki az árakat;
- számítsd ki az összértéket;
- számítsd ki az átlagárat.

---

## 17. `Dictionary` feldolgozása

Hozz létre egy `Dictionary<string, int>` kollekciót, amely személyek nevét és pontszámát tartalmazza.

`foreach` segítségével írd ki:

```text
Név: pontszám
```

formában az összes elemet.

---

## 18. `break` használata

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` segítségével keresd meg egy adott szám első előfordulását.

Ha megtaláltad, `break` segítségével állítsd le a ciklust.

---

## 19. `continue` használata

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` segítségével írd ki az összes elemet, **kivéve a negatív számokat**.

A negatív értékek kihagyásához használj `continue` utasítást.

---

## 20. Komplex feladat – könyvlista

Hozz létre egy `Book` osztályt:

```text
Cim
Szerzo
Ar
```

Hozz létre legalább 8 könyvből álló listát.

`foreach` segítségével készíts programot, amely:

1. kiírja az összes könyvet;
2. kiírja az 5000 Ft-nál drágább könyveket;
3. kiszámítja a könyvek átlagárát;
4. megkeresi a legdrágább könyvet;
5. megszámolja, hány könyv van a listában;
6. kiírja azokat a könyveket, amelyek címe egy megadott szöveggel kezdődik.

A feladatot **`foreach` használatával** oldd meg.
