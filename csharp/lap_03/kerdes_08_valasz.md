# Mit értünk `C#` esetén `nullabla típusok` (`Nullable Types`) alatt?

# Nullable típusok (Nullable Types) C#-ban

A C#-ban a **nullable típusok** lehetővé teszik, hogy egy olyan **értéktípus** is felvegye a `null` értéket, amely normál esetben nem képes erre.

Ez azért hasznos, mert a valós programokban gyakran előfordul, hogy egy adat **nincs megadva**, **nem ismert**, vagy **nincs értéke**.

Például egy ember életkora lehet:

```text
25
```

de lehet az is, hogy:

```text
nincs megadva
```

Egy hagyományos `int` változó ezt nem tudja kifejezni:

```csharp id="0q7v5g"
int eletkor = null;   // Hiba
```

Nullable típussal viszont:

```csharp id="w3y8z5"
int? eletkor = null;
```

Ez már teljesen szabályos.

---

# 1. Mi az a `null`?

A `null` azt jelenti, hogy **nincs érték**, illetve referencia típusoknál azt, hogy a változó **nem hivatkozik objektumra**.

Például:

```csharp id="f7m9d3"
string nev = null;
```

A `nev` nem hivatkozik string objektumra.

Értéktípusok esetében azonban hagyományosan nem lehetett `null`-t használni:

```csharp id="3g4b1n"
int szam = null;   // Hiba
```

Erre nyújt megoldást a nullable value type.

---

# 2. Nullable értéktípus létrehozása

A legegyszerűbb szintaxis:

```csharp id="5b3u9r"
int? szam = null;
```

Az `int?` valójában a következő rövid formája:

```csharp id="q0m9ny"
Nullable<int> szam = null;
```

A két forma ugyanazt jelenti.

Más típusokkal is használható:

```csharp id="9f4r2x"
double? homerseklet = null;
decimal? ar = null;
bool? aktiv = null;
DateTime? datum = null;
```

Tehát például a `bool?` három állapotot képes reprezentálni:

```text id="k8d0v2"
true
false
null
```

---

# 3. Miért hasznos?

Képzeljük el, hogy egy adatbázisból olvasunk adatokat.

Egy személynek lehet ismert életkora:

```text id="2oj0w5"
25
```

de lehet, hogy az adatbázisban nincs megadva.

Ezt egy egyszerű `int` változóval nehéz megfelelően kifejezni.

Nullable típussal:

```csharp id="h0y0g7"
int? eletkor = null;
```

vagy:

```csharp id="f3m1nd"
int? eletkor = 25;
```

mindkét állapot reprezentálható.

---

# 4. A `HasValue` tulajdonság

A nullable típusok egyik fontos tulajdonsága a:

```csharp id="w3q4v1"
HasValue
```

Ezzel megvizsgálhatjuk, hogy van-e érték.

Például:

```csharp id="3w5y8c"
int? eletkor = 25;

Console.WriteLine(eletkor.HasValue);
```

Eredmény:

```text id="1bq5h8"
True
```

Ha:

```csharp id="4z3n7p"
int? eletkor = null;

Console.WriteLine(eletkor.HasValue);
```

akkor:

```text id="0y6z4x"
False
```

---

# 5. A `Value` tulajdonság

A nullable típus tényleges értékét a:

```csharp id="s7x8c2"
Value
```

tulajdonsággal érhetjük el.

Például:

```csharp id="z5q1x9"
int? szam = 100;

Console.WriteLine(szam.Value);
```

Eredmény:

```text id="3w1h5z"
100
```

Viszont vigyázni kell!

Ha:

```csharp id="q2c6m7"
int? szam = null;

Console.WriteLine(szam.Value);
```

akkor kivétel keletkezik, mert nincs tényleges érték, amit vissza lehetne adni.

Ezért általában célszerű előbb ellenőrizni:

```csharp id="c1n7r8"
if (szam.HasValue)
{
    Console.WriteLine(szam.Value);
}
```

---

# 6. Nullable típus vizsgálata `if` segítségével

A leggyakoribb megoldás:

```csharp id="9k2m4v"
int? eletkor = null;

if (eletkor.HasValue)
{
    Console.WriteLine($"Életkor: {eletkor.Value}");
}
else
{
    Console.WriteLine("Az életkor nincs megadva.");
}
```

Ha:

```csharp id="7v8n2x"
eletkor = 25;
```

akkor:

```text id="d2m6q9"
Életkor: 25
```

Ha:

```csharp id="b4r8t1"
eletkor = null;
```

akkor:

```text id="m0p7x3"
Az életkor nincs megadva.
```

---

# 7. Nullable típus és `null` összehasonlítása

Egyszerűbben közvetlenül is ellenőrizhetjük:

```csharp id="9c2v8a"
int? eletkor = null;

if (eletkor == null)
{
    Console.WriteLine("Nincs életkor.");
}
```

Vagy:

```csharp id="5j7m3p"
if (eletkor != null)
{
    Console.WriteLine(eletkor);
}
```

Ez nagyon gyakori programozási minta.

---

# 8. A null-coalescing operátor `??`

Nullable értékeknél nagyon hasznos a `??` operátor.

Például:

```csharp id="6x3p9k"
int? eletkor = null;

int eredmeny = eletkor ?? 0;
```

Jelentése:

> Ha `eletkor` nem `null`, használd az értékét, egyébként használd a `0` értéket.

Tehát:

```text id="1x7m5c"
eletkor = 25
      ↓
eredmeny = 25


eletkor = null
      ↓
eredmeny = 0
```

Másik példa:

```csharp id="2k8v1m"
decimal? ar = null;

decimal veglegesAr = ar ?? 0m;
```

---

# 9. A null-coalescing assignment `??=`

A `??=` operátor azt jelenti:

> Csak akkor adjunk értéket a változónak, ha jelenleg `null`.

Például:

```csharp id="4z6n2p"
int? szam = null;

szam ??= 100;
```

Ekkor:

```text id="h8j1q4"
szam → 100
```

Ha azonban:

```csharp id="3v9m5r"
int? szam = 50;

szam ??= 100;
```

akkor az eredmény:

```text id="x6p2k7"
szam → 50
```

A `100` nem kerül bele, mert a változónak már volt értéke.

---

# 10. Nullable típus és `GetValueOrDefault()`

A nullable típus rendelkezik egy:

```csharp id="2r7m9x"
GetValueOrDefault()
```

metódussal is.

Például:

```csharp id="8c4v1m"
int? szam = null;

int eredmeny = szam.GetValueOrDefault();
```

Az eredmény:

```text id="7k2n5p"
0
```

Megadhatunk saját alapértelmezett értéket is:

```csharp id="3m8q1v"
int eredmeny = szam.GetValueOrDefault(100);
```

Ebben az esetben:

```text id="w6p4r9"
100
```

lesz az eredmény.

---

# 11. Nullable típus és implicit konverzió

Egy hagyományos értéktípus értékét általában problémamentesen nullable változóba helyezhetjük:

```csharp id="p5x8m2"
int szam = 10;

int? nullableSzam = szam;
```

Ez működik:

```text id="c4v7n1"
int
 │
 ▼
int?
```

Fordítva viszont nem lehet automatikusan:

```csharp id="a9k3m5"
int? nullableSzam = 10;

int szam = nullableSzam;  // Hiba
```

Miért?

Mert a nullable változó akár `null` is lehet.

---

# 12. Nullable → hagyományos típus

Ha biztosak vagyunk benne, hogy van érték, használhatjuk például a `Value` tulajdonságot:

```csharp id="x3q7m8"
int? nullableSzam = 10;

int szam = nullableSzam.Value;
```

Vagy a `??` operátort:

```csharp id="r6v2k9"
int szam = nullableSzam ?? 0;
```

Ez általában biztonságosabb megoldás.

---

# 13. Nullable `bool`

A `bool?` különösen érdekes, mert három lehetséges állapota van:

```text id="n8c4x1"
true
false
null
```

Például:

```csharp id="t7m3p9"
bool? valasz = null;
```

Ezt úgy is elképzelhetjük, hogy:

```text id="k4v8m2"
true  → igen
false → nem
null  → nincs válasz
```

Ez például adatbázisokban nagyon hasznos lehet.

---

# 14. Nullable `DateTime`

Dátumok esetében gyakori probléma, hogy egy dátum **nincs megadva**.

Például:

```csharp id="m5x2q8"
DateTime? szuletesiDatum = null;
```

Ha ismert:

```csharp id="c7n4v1"
DateTime? szuletesiDatum =
    new DateTime(1990, 5, 10);
```

Ez sokkal jobb megoldás, mint egy speciális dátumot, például `DateTime.MinValue` értéket használni a „nincs adat” jelentésére.

---

# 15. Nullable típusok és adatbázisok

Az adatbázisokban nagyon gyakori, hogy egy mező értéke `NULL` lehet.

Például egy adatbázisban:

```text id="w2j8k5"
Nev       | Eletkor
----------|--------
Péter     | 35
János     | NULL
Anna      | 28
```

C# oldalon az életkort például így reprezentálhatjuk:

```csharp id="v6m1q9"
int? eletkor;
```

Így az adatbázis `NULL` értéke megfelelően reprezentálható C#-ban is.

---

# 16. Nullable value type és nullable reference type

Itt fontos egy terminológiai különbséget megérteni.

A:

```csharp id="j8m4q2"
int?
```

egy **nullable value type**.

Viszont a modern C#-ban létezik a **nullable reference types (NRT)** fogalma is.

Például:

```csharp id="x3v7m1"
string? nev;
```

Ez **nem ugyanaz**, mint az `int?`.

A `string?` azt jelzi a fordító számára, hogy a referencia változó `null` értéket is tartalmazhat.

```csharp id="p8k2r6"
string? nev = null;
```

Ezzel szemben:

```csharp id="q4m9v1"
int? eletkor = null;
```

egy tényleges nullable értéktípust jelent.

---

# 17. `int?` és `string?` közötti különbség

```csharp id="n2v6x8"
int? szam = null;
string? nev = null;
```

Mindkettőben szerepelhet `null`, de más okból:

```text id="h7k3m1"
int?
 │
 └── Nullable<int>
      → nullable értéktípus


string?
 │
 └── nullable referencia típus
      → a fordító null-ellenőrzést segít
```

A `string` eleve referencia típus, míg az `int` értéktípus.

---

# 18. A `?` jelentése

A `?` két különböző esetben is előfordulhat.

### Értéktípusnál

```csharp id="q7m2x5"
int?
double?
bool?
DateTime?
```

Ez nullable értéktípust jelent.

### Referencia típusnál

```csharp id="c8v4n1"
string?
Person?
```

Ez nullable referencia típust jelent.

A két fogalom összefügg, de **nem ugyanaz a mechanizmus**.

---

# 19. Nullable érték lekérdezése mintázattal

Modern C#-ban használhatjuk például:

```csharp id="w6k2m8"
int? eletkor = 25;

if (eletkor is int ertek)
{
    Console.WriteLine($"Az életkor: {ertek}");
}
```

Ha `eletkor` `null`, akkor a blokk nem hajtódik végre.

Ez különösen hasznos összetettebb feltételeknél.

---

# 20. Összefoglalás

A nullable értéktípusok lehetővé teszik, hogy egy hagyományos értéktípus **valós értéket vagy `null` értéket** tartalmazzon.

Például:

```csharp id="v2m8q4"
int? eletkor = 25;
```

vagy:

```csharp id="p9x3k7"
int? eletkor = null;
```

A legfontosabb eszközök:

| Kifejezés             | Jelentése                        |
| --------------------- | -------------------------------- |
| `int?`                | nullable `int`                   |
| `Nullable<int>`       | az `int?` teljes formája         |
| `HasValue`            | van-e érték?                     |
| `Value`               | a tárolt érték                   |
| `??`                  | alapértelmezett érték, ha `null` |
| `??=`                 | értékadás csak `null` esetén     |
| `GetValueOrDefault()` | érték vagy alapértelmezett érték |
| `null`                | nincs érték                      |

A legfontosabb példa:

```csharp id="r4n8x2"
int? eletkor = null;

if (eletkor.HasValue)
{
    Console.WriteLine(eletkor.Value);
}
else
{
    Console.WriteLine("Nincs megadva.");
}
```

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű nullable `int`

Hozz létre egy `int?` típusú változót `null` értékkel.

Írd ki, hogy van-e értéke.

---

## 2. Nullable `int` értékadással

Hozz létre egy `int?` változót, amelynek kezdeti értéke `25`.

Vizsgáld meg a `HasValue` tulajdonságát, majd írd ki az értékét.

---

## 3. `HasValue`

Hozz létre egy `int?` változót.

Vizsgáld meg `if` segítségével, hogy tartalmaz-e értéket.

Ha igen, írd ki az értéket, ha nem, jeleníts meg egy megfelelő üzenetet.

---

## 4. `Value` használata

Hozz létre egy `double?` változót `12.5` értékkel.

A `Value` tulajdonság segítségével írd ki a benne tárolt értéket.

---

## 5. `Value` és `null`

Hozz létre egy `int?` változót `null` értékkel.

Próbáld meg elérni a `Value` tulajdonságát.

Figyeld meg, milyen kivétel keletkezik.

---

## 6. `null` ellenőrzése

Hozz létre egy `decimal?` típusú termékárat.

Írj olyan programot, amely eldönti, hogy az ár meg van-e adva.

---

## 7. `??` operátor

Hozz létre egy `int?` változót `null` értékkel.

A `??` operátor segítségével adj neki egy alapértelmezett `0` értéket egy másik `int` változóban.

---

## 8. `??` nem null értékkel

Ismételd meg az előző feladatot úgy, hogy a nullable változó értéke `50` legyen.

Figyeld meg, hogy az alapértelmezett `0` felhasználásra kerül-e.

---

## 9. `??=` használata

Hozz létre egy `int?` változót `null` értékkel.

A `??=` operátor segítségével adj neki `100` értéket.

---

## 10. `??=` meglévő értékkel

Hozz létre egy `int?` változót `25` értékkel.

Használd a `??=` operátort `100` értékkel.

Vizsgáld meg az eredményt.

---

## 11. `GetValueOrDefault()`

Hozz létre egy `double?` változót `null` értékkel.

Használd a `GetValueOrDefault()` metódust, és írd ki az eredményt.

---

## 12. Saját alapértelmezett érték

Hozz létre egy `int?` változót `null` értékkel.

A `GetValueOrDefault()` segítségével adj neki `-1` alapértelmezett értéket.

---

## 13. Nullable `bool`

Hozz létre egy `bool?` változót.

Vizsgáld meg külön a következő három esetet:

```text id="6k2p8m"
true
false
null
```

Írj programot, amely mindhárom állapotot megfelelően kezeli.

---

## 14. Nullable `DateTime`

Hozz létre egy `DateTime?` változót egy személy születési dátumának tárolására.

A változó kezdetben legyen `null`.

Írj programot, amely ezt megfelelő üzenettel jelzi.

---

## 15. Nullable `DateTime` értékkel

Az előző feladatot egészítsd ki úgy, hogy ha a születési dátum meg van adva, akkor a program írja ki a dátumot.

---

## 16. `int` → `int?`

Hozz létre egy hagyományos `int` változót.

Másold át az értékét egy `int?` változóba.

Vizsgáld meg, hogyan működik ez az átalakítás.

---

## 17. `int?` → `int`

Hozz létre egy `int?` változót `50` értékkel.

Alakítsd át `int` típussá úgy, hogy a `null` esetet is biztonságosan kezeld.

---

## 18. `string?`

Hozz létre egy `string?` típusú változót `null` értékkel.

Vizsgáld meg, hogyan viselkedik egy nullable referencia típusú változó.

Hasonlítsd össze az `int?` típussal.

---

## 19. Adatbázis-szerű adatok

Készíts egy osztályt, amely egy személy adatait tárolja:

```text id="q8m3x6"
Nev
Eletkor
SzuletesiDatum
Fizetes
```

Az `Eletkor`, `SzuletesiDatum` és `Fizetes` mezőket úgy alakítsd ki, hogy az adatok hiányát is képesek legyenek reprezentálni.

---

## 20. Nullable adatok feldolgozása

Készíts egy programot, amely három nullable adatot kezel:

```text id="m7x2k9"
int? eletkor
decimal? fizetes
DateTime? belepes
```

A program mindhárom esetében döntse el:

1. van-e érték;
2. ha van, írja ki az értéket;
3. ha nincs, írja ki, hogy az adat nincs megadva.

A megoldás során használd legalább egyszer a:

```text id="f4k8n2"
HasValue
??
??
=
```

kifejezéseket.
