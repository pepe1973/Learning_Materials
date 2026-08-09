# Mit értünk `string interpoláció` alatt `C#` esetén?

# String interpoláció C# esetén

A **string interpoláció** egy olyan C# nyelvi lehetőség, amellyel **változók és kifejezések értékeit egyszerűen beilleszthetjük egy szövegbe**.

A string elé egy `$` jelet kell tenni, a beillesztendő értékeket pedig `{}` kapcsos zárójelek közé írjuk.

### Egyszerű példa

```csharp
string nev = "Péter";
int kor = 30;

string szoveg = $"A nevem {nev}, és {kor} éves vagyok.";

Console.WriteLine(szoveg);
```

Eredmény:

```text
A nevem Péter, és 30 éves vagyok.
```

A:

```csharp
$"A nevem {nev}, és {kor} éves vagyok."
```

kifejezésben a `{nev}` és `{kor}` helyére a változók aktuális értéke kerül.

---

## 1. Miért hasznos a string interpoláció?

Stringek összefűzésére hagyományosan használhatnánk a `+` operátort:

```csharp
string nev = "Péter";
int kor = 30;

string szoveg = "A nevem " + nev + ", és " + kor + " éves vagyok.";
```

Ez működik, de hosszabb szövegeknél nehezebben olvasható.

String interpolációval:

```csharp
string szoveg = $"A nevem {nev}, és {kor} éves vagyok.";
```

sokkal áttekinthetőbb.

**Lényegében azt írjuk le, ahogyan a kész mondatot látni szeretnénk.**

---

# 2. A `$` jel szerepe

A `$` jel mondja meg a C# fordítónak, hogy **interpolált stringről van szó**.

Helyes:

```csharp
string nev = "Péter";

string szoveg = $"Szia {nev}!";
```

Ha elhagyjuk a `$` jelet:

```csharp
string szoveg = "Szia {nev}!";
```

akkor a `{nev}` nem kerül kiértékelésre.

Az eredmény szó szerint:

```text
Szia {nev}!
```

lenne.

---

# 3. Változó behelyettesítése

Bármilyen megfelelő típusú változó értékét beilleszthetjük.

```csharp
string nev = "Péter";
int kor = 30;
double magassag = 1.82;
bool aktiv = true;

Console.WriteLine(
    $"Név: {nev}, Kor: {kor}, Magasság: {magassag}, Aktív: {aktiv}"
);
```

A különböző típusokat a C# automatikusan szöveggé alakítja a string létrehozásakor.

---

# 4. Kifejezések használata

Nem csak változónevet írhatunk a `{}` közé.

**C# kifejezést is megadhatunk.**

Például:

```csharp
int a = 10;
int b = 20;

Console.WriteLine($"Összeg: {a + b}");
```

Eredmény:

```text
Összeg: 30
```

Másik példa:

```csharp
int a = 10;
int b = 20;

Console.WriteLine($"Szorzat: {a * b}");
```

Eredmény:

```text
Szorzat: 200
```

---

# 5. Metódusok használata

Metódust is meghívhatunk az interpolációban:

```csharp
string nev = "Péter";

Console.WriteLine($"A név hossza: {nev.Length}");
```

Eredmény:

```text
A név hossza: 5
```

Akár metódushívás is szerepelhet:

```csharp
string nev = "péter";

Console.WriteLine($"Nagybetűvel: {nev.ToUpper()}");
```

Eredmény:

```text
Nagybetűvel: PÉTER
```

---

# 6. Matematikai kifejezések

Az interpolációban matematikai műveleteket is végezhetünk:

```csharp
int a = 15;
int b = 4;

Console.WriteLine($"Összeg: {a + b}");
Console.WriteLine($"Különbség: {a - b}");
Console.WriteLine($"Szorzat: {a * b}");
Console.WriteLine($"Hányados: {(double)a / b}");
```

---

# 7. Feltételes kifejezés

A ternáris operátor is használható:

```csharp
int kor = 20;

Console.WriteLine(
    $"A személy {(kor >= 18 ? "nagykorú" : "kiskorú")}."
);
```

Eredmény:

```text
A személy nagykorú.
```

Ez különösen kényelmes rövid feltételek esetén.

---

# 8. Formázás interpolációval

Az interpoláció egyik fontos előnye, hogy az értékek **formázhatók**.

A formázási részt kettőspont után adjuk meg:

```text
{változó:formátum}
```

Például:

```csharp
double ar = 1234.5678;

Console.WriteLine($"Ár: {ar:F2}");
```

Eredmény:

```text
Ár: 1234.57
```

Az `F2` azt jelenti, hogy két tizedesjegyet szeretnénk.

---

# 9. Szám formázása

Például:

```csharp
double szam = 12.34567;

Console.WriteLine($"{szam:F1}");
Console.WriteLine($"{szam:F2}");
Console.WriteLine($"{szam:F3}");
```

Eredmény:

```text
12.3
12.35
12.346
```

---

# 10. Százalék formázása

A `P` formátum százalékos megjelenítést tesz lehetővé.

```csharp
double arany = 0.75;

Console.WriteLine($"{arany:P}");
```

Eredmény például:

```text
75.00%
```

Két tizedesjegy helyett más pontosság is megadható:

```csharp
Console.WriteLine($"{arany:P1}");
```

Eredmény:

```text
75.0%
```

---

# 11. Pénzösszeg formázása

A `C` formátum pénznem formázására használható:

```csharp
double ar = 12500.50;

Console.WriteLine($"{ar:C}");
```

A tényleges megjelenés a használt kulturális beállításoktól függ.

---

# 12. Dátum formázása

Az interpoláció dátumok formázására is használható.

```csharp
DateTime datum = new DateTime(2026, 8, 5);

Console.WriteLine($"{datum:yyyy-MM-dd}");
```

Eredmény:

```text
2026-08-05
```

Más formátum:

```csharp
Console.WriteLine($"{datum:yyyy. MM. dd.}");
```

Eredmény:

```text
2026. 08. 05.
```

---

# 13. Idő formázása

```csharp
DateTime most = DateTime.Now;

Console.WriteLine($"{most:HH:mm:ss}");
```

Például:

```text
14:35:27
```

---

# 14. Igazítás

Az interpolációban az értékek szélessége és igazítása is szabályozható.

Például:

```csharp
string nev = "Péter";

Console.WriteLine($"|{nev,10}|");
```

Az eredményben a név egy 10 karakter széles mezőben jelenik meg, jobbra igazítva.

Balra igazítás:

```csharp
Console.WriteLine($"|{nev,-10}|");
```

Ez különösen hasznos táblázatszerű konzolos kiírásoknál.

---

# 15. Igazítás és formázás együtt

A kettő együtt is használható:

```csharp
double ar = 1234.5678;

Console.WriteLine($"|{ar,10:F2}|");
```

Itt:

```text
10
```

a mező szélessége, míg:

```text
F2
```

a szám formázása.

---

# 16. Kapcsos zárójelek kiírása

Mi történik akkor, ha ténylegesen `{` vagy `}` karaktert szeretnénk kiírni?

Interpolált stringben dupla kapcsos zárójelet kell használni:

```csharp
Console.WriteLine($"{{Hello}}");
```

Eredmény:

```text
{Hello}
```

Tehát:

```text
{{ → {
}} → }
```

---

# 17. Több változó egy stringben

Természetesen tetszőleges számú változót használhatunk:

```csharp
string nev = "Péter";
int kor = 30;
string varos = "Szeged";
double atlag = 4.7;

string adat =
    $"Név: {nev}, Kor: {kor}, Város: {varos}, Átlag: {atlag}";

Console.WriteLine(adat);
```

---

# 18. Több soros interpolált string

Az interpoláció többsoros stringgel is használható.

Például:

```csharp
string nev = "Péter";
int kor = 30;

string adat = $"""
Név: {nev}
Kor: {kor}
""";
```

Ez a **raw string literal** és a **string interpoláció** kombinációja.

---

# 19. Interpoláció és metódus visszatérési értéke

Egy metódus visszatérési értékét is közvetlenül használhatjuk:

```csharp
string nev = "Péter";

Console.WriteLine(
    $"A név nagybetűvel: {nev.ToUpper()}"
);
```

Vagy:

```csharp
Console.WriteLine(
    $"A név hossza: {nev.Length}"
);
```

---

# 20. Interpoláció objektumokkal

Objektumok esetében alapértelmezés szerint a `ToString()` metódus eredménye kerül a stringbe.

```csharp
DateTime datum = DateTime.Now;

Console.WriteLine($"A dátum: {datum}");
```

A háttérben lényegében egy objektum szöveges reprezentációja kerül felhasználásra.

Saját osztályok esetén ezért gyakran érdemes megfelelő `ToString()` metódust megvalósítani.

---

# 21. String interpoláció és `String.Format()`

A string interpoláció előtt gyakran ezt használták:

```csharp
string nev = "Péter";
int kor = 30;

string szoveg = string.Format(
    "A nevem {0}, és {1} éves vagyok.",
    nev,
    kor
);
```

Interpolációval:

```csharp
string szoveg =
    $"A nevem {nev}, és {kor} éves vagyok.";
```

A második változat általában:

- rövidebb;
- könnyebben olvasható;
- kevésbé hibalehetőséges.

---

# 22. String interpoláció és `+`

Három gyakori megoldás ugyanarra a feladatra.

### `+` operátor

```csharp
string nev = "Péter";
int kor = 30;

string szoveg =
    "A nevem " + nev + ", és " + kor + " éves.";
```

### `String.Format()`

```csharp
string szoveg =
    string.Format(
        "A nevem {0}, és {1} éves.",
        nev,
        kor
    );
```

### Interpoláció

```csharp
string szoveg =
    $"A nevem {nev}, és {kor} éves.";
```

Modern C# programokban az interpoláció nagyon gyakori választás.

---

# 23. Interpoláció `null` értékkel

Például:

```csharp
string? nev = null;

Console.WriteLine($"Név: {nev}");
```

A `null` interpolálása esetén a szöveges eredmény tipikusan üres helyet eredményez az adott helyen.

Ha pontosan szeretnénk kezelni a `null` esetét, használhatunk például null-koaleszciós operátort:

```csharp
Console.WriteLine($"Név: {nev ?? "Nincs megadva"}");
```

---

# 24. Összetettebb kifejezés

A `{}` között akár összetettebb C# kifejezés is szerepelhet:

```csharp
int a = 10;
int b = 20;

Console.WriteLine(
    $"A nagyobb szám: {(a > b ? a : b)}"
);
```

A kapcsos zárójelek között tehát nem feltétlenül csak egy változónév állhat.

---

# 25. Mire használjuk leggyakrabban?

A string interpoláció különösen hasznos:

- konzolos kiírásoknál;
- hibakeresési üzeneteknél;
- naplózásnál;
- felhasználónak szánt üzeneteknél;
- HTML vagy más szöveg előállításánál;
- fájlnevek és útvonalak összeállításánál;
- dátumok és számok formázásánál.

Például:

```csharp
string fajlnev = "adatok";
int sorszam = 15;

string teljesNev = $"{fajlnev}_{sorszam}.txt";
```

Eredmény:

```text
adatok_15.txt
```

---

# 26. A legfontosabb szintaxis

Érdemes ezt a mintát megjegyezni:

```csharp
$"Szöveg {kifejezés}"
```

Formázással:

```csharp
$"Szöveg {kifejezés:formátum}"
```

Igazítással:

```csharp
$"Szöveg {kifejezés,szélesség}"
```

Igazítással és formázással:

```csharp
$"Szöveg {kifejezés,szélesség:formátum}"
```

---

# Összefoglalás

A **string interpoláció** segítségével változókat és kifejezéseket illeszthetünk egy stringbe.

Az alapvető forma:

```csharp
$"A nevem {nev}."
```

Kifejezéssel:

```csharp
$"Az eredmény: {a + b}"
```

Formázással:

```csharp
$"Ár: {ar:F2}"
```

Dátummal:

```csharp
$"Dátum: {datum:yyyy-MM-dd}"
```

Igazítással:

```csharp
$"|{nev,10}|"
```

A legfontosabb, amit meg kell jegyezni:

> **A `$` jel teszi lehetővé, hogy a `{}` közé írt változók és kifejezések értékei bekerüljenek a stringbe.**

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű interpoláció

Hozz létre egy `nev` és egy `kor` változót, majd string interpoláció segítségével írd ki:

```text
A nevem Péter, 30 éves vagyok.
```

---

## 2. Három változó

Hozz létre:

- `nev`
- `varos`
- `kor`

változókat, majd egyetlen interpolált string segítségével jelenítsd meg mindhárom értéket.

---

## 3. Matematikai kifejezés

Hozz létre két egész számot, majd interpoláció segítségével jelenítsd meg:

- az összeget;
- a különbséget;
- a szorzatot;
- a hányadost.

---

## 4. Téglalap adatai

Kérd be a téglalap szélességét és magasságát.

Interpoláció segítségével jelenítsd meg:

```text
Szélesség: ...
Magasság: ...
Terület: ...
Kerület: ...
```

---

## 5. String hossza

Kérj be egy szöveget, majd interpoláció segítségével írd ki:

```text
A szöveg hossza: 15 karakter.
```

A konkrét szám természetesen a bekért szövegtől függjön.

---

## 6. Nagybetűsítés

Kérj be egy nevet, majd interpoláció segítségével írd ki:

```text
Nagybetűvel: PÉTER
```

---

## 7. Ternáris operátor

Hozz létre egy `kor` változót.

Interpoláció és ternáris operátor segítségével írd ki:

```text
Nagykorú.
```

vagy:

```text
Kiskorú.
```

---

## 8. Tizedesjegyek formázása

Hozz létre egy `double` változót több tizedesjeggyel.

Interpoláció segítségével jelenítsd meg:

- 1 tizedesjeggyel;
- 2 tizedesjeggyel;
- 3 tizedesjeggyel.

---

## 9. Százalék formázása

Hozz létre egy `double` változót, amely egy arányt tartalmaz.

Interpoláció segítségével jelenítsd meg százalékos formában.

---

## 10. Dátum formázása

Hozz létre egy `DateTime` változót.

Interpoláció segítségével jelenítsd meg az alábbi formában:

```text
2026-08-05
```

---

## 11. Idő formázása

A `DateTime.Now` segítségével jelenítsd meg az aktuális időt:

```text
14:35:27
```

formában.

---

## 12. Igazítás

Készíts egy programot, amely három nevet és három életkort jelenít meg egymás alatt.

Az adatokat interpoláció segítségével úgy igazítsd, hogy táblázatszerűen jelenjenek meg.

---

## 13. Számformázás és igazítás

Jeleníts meg öt különböző számot úgy, hogy:

- minden szám egy 10 karakter széles mezőben legyen;
- két tizedesjeggyel jelenjen meg.

---

## 14. Kapcsos zárójelek

Interpolált string segítségével jelenítsd meg pontosan:

```text
{Hello World}
```

Az eredményben valódi kapcsos zárójeleknek kell szerepelniük.

---

## 15. Metódus eredménye

Készíts egy `Negyzet()` nevű metódust, amely visszaadja egy szám négyzetét.

A metódus eredményét közvetlenül interpolációban használd:

```text
A szám négyzete: ...
```

---

## 16. Felhasználói adatok

Kérd be:

- a felhasználó nevét;
- életkorát;
- lakóhelyét;
- foglalkozását.

Egyetlen interpolált string segítségével készíts egy rövid bemutatkozó mondatot.

---

## 17. Termékadatok

Hozz létre egy termék:

- nevét;
- árát;
- darabszámát.

Interpolációval jelenítsd meg:

```text
Termék: ...
Egységár: ...
Darabszám: ...
Összérték: ...
```

Az árat két tizedesjeggyel formázd.

---

## 18. Dátum és idő

A `DateTime.Now` segítségével készíts olyan kiírást, amely tartalmazza:

- az aktuális dátumot;
- az aktuális időt.

Használj megfelelő dátum- és időformátumokat.

---

## 19. Raw string + interpoláció

Készíts egy többsoros interpolált raw stringet, amely egy személy adatait JSON-szerű formában jeleníti meg:

```text
{
    "nev": "...",
    "kor": ...,
    "varos": "..."
}
```

---

## 20. Komplex feladat – számla

Készíts programot, amely bekéri:

- a termék nevét;
- az egységárat;
- a vásárolt mennyiséget;
- az ÁFA százalékos értékét.

Számítsd ki:

- nettó értéket;
- ÁFA összegét;
- bruttó értéket.

Az eredményt **string interpolációval**, megfelelő számformázással jelenítsd meg egy egyszerű számla formájában.

A végső kiírás legyen áttekinthető és táblázatszerű.
