# Mit lehet tudni a `for vezérlési szerkezetről` `C#` esetén?

# A `for` vezérlési szerkezet C#-ban

A `for` egy **ciklusszerkezet**, amelyet akkor használunk, amikor egy utasítássorozatot **többször szeretnénk végrehajtani**, és általában előre tudjuk, hogy milyen feltétel mellett, illetve milyen számlálás alapján ismétlődjön.

A `for` különösen hasznos például:

- számlálásnál;
- tömbök és listák bejárásánál;
- ismétlődő műveleteknél;
- adott számú ismétlés végrehajtásánál.

---

# 1. A `for` alapvető felépítése

A szintaxisa:

```csharp
for (inicializálás; feltétel; iteráció)
{
    // ismétlendő utasítások
}
```

Például:

```csharp
for (int i = 0; i < 5; i++)
{
    Console.WriteLine(i);
}
```

A program eredménye:

```text
0
1
2
3
4
```

---

# 2. A `for` három része

A `for` zárójelében három rész található:

```csharp
for (int i = 0; i < 5; i++)
```

Ezek:

```text
int i = 0    → inicializálás
i < 5        → feltétel
i++          → iteráció
```

### 1. Inicializálás

```csharp
int i = 0
```

Létrehozza és inicializálja a ciklusváltozót.

### 2. Feltétel

```csharp
i < 5
```

A ciklus minden ismétlése előtt megvizsgálódik.

### 3. Iteráció

```csharp
i++
```

Az egyes ciklusok végrehajtása után módosítja a ciklusváltozót.

---

# 3. A `for` működésének sorrendje

A ciklus működése:

```text
1. inicializálás
       ↓
2. feltétel vizsgálata
       ↓
   igaz? ─── nem ──→ ciklus vége
       │
      igen
       ↓
3. ciklustörzs végrehajtása
       ↓
4. iteráció
       │
       └──────→ vissza a 2. lépéshez
```

Például:

```csharp
for (int i = 0; i < 3; i++)
{
    Console.WriteLine(i);
}
```

Lépései:

```text
i = 0
0 < 3 → igen → kiírja 0
i++ → 1

1 < 3 → igen → kiírja 1
i++ → 2

2 < 3 → igen → kiírja 2
i++ → 3

3 < 3 → nem → ciklus vége
```

---

# 4. A ciklusváltozó

A `for` ciklusban gyakran használunk egy úgynevezett **ciklusváltozót**.

Tipikus neve:

```csharp
i
```

Például:

```csharp
for (int i = 0; i < 10; i++)
{
    Console.WriteLine(i);
}
```

Az `i` értéke:

```text
0 → 1 → 2 → 3 → ... → 9
```

Az `i` változó azt mutatja, hogy a ciklus éppen hányadik iterációnál tart.

---

# 5. Mi az iteráció?

A ciklus egy-egy végrehajtását **iterációnak** nevezzük.

Például:

```csharp
for (int i = 0; i < 3; i++)
{
    Console.WriteLine("Hello");
}
```

Itt három iteráció történik:

```text
1. iteráció → Hello
2. iteráció → Hello
3. iteráció → Hello
```

---

# 6. Növekvő számlálás

A leggyakoribb forma:

```csharp
for (int i = 0; i < 10; i++)
{
    Console.WriteLine(i);
}
```

Az `i++` jelentése:

```csharp
i = i + 1;
```

Ezért az érték egyesével növekszik.

---

# 7. Csökkentő számlálás

A `for` segítségével visszafelé is számolhatunk.

```csharp
for (int i = 10; i > 0; i--)
{
    Console.WriteLine(i);
}
```

Eredmény:

```text
10
9
8
7
6
5
4
3
2
1
```

Az `i--` jelentése:

```csharp
i = i - 1;
```

---

# 8. Kettővel való növelés

Nem kötelező egyesével növelni.

```csharp
for (int i = 0; i <= 10; i += 2)
{
    Console.WriteLine(i);
}
```

Eredmény:

```text
0
2
4
6
8
10
```

Az:

```csharp
i += 2;
```

jelentése:

```csharp
i = i + 2;
```

---

# 9. Tetszőleges lépésköz

Például öttel is növelhetünk:

```csharp
for (int i = 0; i <= 50; i += 5)
{
    Console.WriteLine(i);
}
```

Eredmény:

```text
0
5
10
15
20
25
30
35
40
45
50
```

---

# 10. A ciklus feltétele

A második rész határozza meg, hogy meddig fusson a ciklus.

Például:

```csharp
i < 10
```

Ez azt jelenti:

> Amíg `i` kisebb, mint 10, hajtsd végre a ciklust.

Fontos különbség:

```csharp
i < 10
```

esetén a `10` már nem kerül feldolgozásra.

Míg:

```csharp
i <= 10
```

esetén a `10` még része a ciklusnak.

---

# 11. `i <` és `i <=` különbsége

### `i < 5`

```csharp
for (int i = 0; i < 5; i++)
{
    Console.WriteLine(i);
}
```

Eredmény:

```text
0
1
2
3
4
```

### `i <= 5`

```csharp
for (int i = 0; i <= 5; i++)
{
    Console.WriteLine(i);
}
```

Eredmény:

```text
0
1
2
3
4
5
```

Ez a különbség gyakori forrása az úgynevezett **off-by-one hibáknak**.

---

# 12. A `for` használata tömbökkel

A `for` egyik legfontosabb felhasználási területe a tömbök bejárása.

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

A `Length` megadja a tömb elemeinek számát.

Ebben az esetben:

```text
szamok.Length → 5
```

Az indexek:

```text
0  1  2  3  4
```

---

# 13. Miért `i < Length`?

Ez nagyon fontos:

```csharp
for (int i = 0; i < szamok.Length; i++)
```

és nem:

```csharp
for (int i = 0; i <= szamok.Length; i++)
```

Ha `Length` értéke `5`, az utolsó érvényes index:

```text
4
```

Ezért:

```text
i < 5
```

a helyes feltétel.

---

# 14. Tömb elemeinek módosítása

A `for` segítségével nemcsak kiolvashatjuk a tömb elemeit, hanem módosíthatjuk is őket.

```csharp
int[] szamok = { 1, 2, 3, 4, 5 };

for (int i = 0; i < szamok.Length; i++)
{
    szamok[i] *= 2;
}
```

Az eredmény:

```text
2
4
6
8
10
```

---

# 15. Összegzés `for` ciklussal

Például egy tömb elemeinek összegzése:

```csharp
int[] szamok = { 10, 20, 30, 40 };

int osszeg = 0;

for (int i = 0; i < szamok.Length; i++)
{
    osszeg += szamok[i];
}

Console.WriteLine(osszeg);
```

Az eredmény:

```text
100
```

---

# 16. `for` és `if` együtt

A cikluson belül feltételes szerkezetet is használhatunk.

```csharp
for (int i = 1; i <= 10; i++)
{
    if (i % 2 == 0)
    {
        Console.WriteLine(i);
    }
}
```

Ez az `1–10` közötti páros számokat írja ki:

```text
2
4
6
8
10
```

Ez egy nagyon gyakori programozási minta:

> **ciklus + feltétel**

---

# 17. Több utasítás a ciklus törzsében

A ciklus törzsében tetszőleges számú utasítás lehet:

```csharp
for (int i = 1; i <= 5; i++)
{
    Console.WriteLine($"Aktuális szám: {i}");

    int negyzet = i * i;

    Console.WriteLine($"Négyzete: {negyzet}");
}
```

---

# 18. Többszörös `for` ciklus – egymásba ágyazás

Egy `for` cikluson belül újabb `for` ciklus is szerepelhet.

```csharp
for (int i = 1; i <= 3; i++)
{
    for (int j = 1; j <= 3; j++)
    {
        Console.WriteLine($"{i}, {j}");
    }
}
```

Ilyenkor a belső ciklus minden külső ciklusiteráció során teljes egészében lefut.

Az eredmény:

```text
1, 1
1, 2
1, 3
2, 1
2, 2
2, 3
3, 1
3, 2
3, 3
```

A beágyazott ciklusokat gyakran használjuk például:

- táblázatok;
- mátrixok;
- kétdimenziós tömbök;
- kombinációk

feldolgozására.

---

# 19. Végtelen `for` ciklus

A `for` ciklusból végtelen ciklus is létrehozható.

```csharp
for (;;)
{
    Console.WriteLine("Fut...");
}
```

Mivel nincs feltétel, a ciklus folyamatosan fut.

Végtelen ciklus készíthető például így is:

```csharp
for (int i = 0; ; i++)
{
    Console.WriteLine(i);
}
```

Ilyenkor a ciklusból valamilyen más módon kell kilépni, például `break` segítségével.

---

# 20. A `break` használata

A `break` azonnal megszakítja a ciklust.

```csharp
for (int i = 0; i < 10; i++)
{
    if (i == 5)
    {
        break;
    }

    Console.WriteLine(i);
}
```

Eredmény:

```text
0
1
2
3
4
```

Amikor `i == 5`, a `break` miatt a ciklus befejeződik.

---

# 21. A `continue` használata

A `continue` nem állítja le a ciklust.

Csak az aktuális iteráció hátralévő részét hagyja ki, majd a ciklus folytatódik.

```csharp
for (int i = 1; i <= 5; i++)
{
    if (i == 3)
    {
        continue;
    }

    Console.WriteLine(i);
}
```

Eredmény:

```text
1
2
4
5
```

A `3` kimarad.

---

# 22. `break` és `continue` különbsége

| Utasítás   | Hatása                         |
| ---------- | ------------------------------ |
| `break`    | Teljesen kilép a ciklusból     |
| `continue` | Kihagyja az aktuális iterációt |

### `break`

```text
1 → 2 → 3 → BREAK → ciklus vége
```

### `continue`

```text
1 → 2 → 3 → CONTINUE → 4 → 5
```

---

# 23. Több változó a `for` ciklusban

A `for` inicializálási és iterációs részében több változó is kezelhető.

Például:

```csharp
for (int i = 0, j = 10; i < 5; i++, j--)
{
    Console.WriteLine($"{i} - {j}");
}
```

Eredmény:

```text
0 - 10
1 - 9
2 - 8
3 - 7
4 - 6
```

Ez azonban ritkábban szükséges, mint az egyszerű `for`.

---

# 24. A `for` részei elhagyhatók

A `for` három része technikailag külön is elhagyható.

Például:

```csharp
int i = 0;

for (; i < 5; )
{
    Console.WriteLine(i);
    i++;
}
```

Ez működik, de a hagyományos forma:

```csharp
for (int i = 0; i < 5; i++)
{
    Console.WriteLine(i);
}
```

általában sokkal áttekinthetőbb.

---

# 25. Mikor használjuk a `for` ciklust?

A `for` különösen jó választás, ha:

- ismert a ciklus számlálása;
- index alapján szeretnénk feldolgozni egy tömböt;
- meghatározott számú alkalommal akarunk végrehajtani valamit;
- lépésenként szeretnénk növelni vagy csökkenteni egy értéket.

Például:

```csharp
for (int i = 0; i < 10; i++)
{
    Console.WriteLine(i);
}
```

---

# 26. `for` vagy `while`?

A két ciklus hasonló célra használható, de általában más helyzetben kényelmesek.

### `for`

Akkor célszerű, amikor a ciklus **számlálása jól meghatározható**:

```csharp
for (int i = 0; i < 10; i++)
{
    // ...
}
```

### `while`

Akkor lehet természetesebb, amikor addig szeretnénk ismételni, amíg egy feltétel teljesül:

```csharp
while (feltetel)
{
    // ...
}
```

Például felhasználói bevitel esetén gyakran a `while` olvashatóbb.

---

# 27. `for` és `foreach`

Tömb vagy lista bejárására a `foreach` is használható.

### `for`

```csharp
int[] szamok = { 10, 20, 30 };

for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

### `foreach`

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

A `for` előnye, hogy rendelkezésünkre áll az **index**:

```csharp
szamok[i]
```

Ezért akkor is hasznos, amikor az elem pozíciójára szükségünk van.

---

# 28. Tipikus hiba: rossz kezdőérték

Például:

```csharp
int[] szamok = { 10, 20, 30 };

for (int i = 1; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

Ez csak:

```text
20
30
```

értékeket írja ki, mert az első index (`0`) kimarad.

Ha a teljes tömböt szeretnénk feldolgozni:

```csharp
for (int i = 0; i < szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

---

# 29. Tipikus hiba: túl nagy index

Hibás:

```csharp
for (int i = 0; i <= szamok.Length; i++)
{
    Console.WriteLine(szamok[i]);
}
```

Ha a tömb hossza `3`, az indexek:

```text
0
1
2
```

A `3` már nem érvényes index.

Ezért helyesen:

```csharp
i < szamok.Length
```

---

# 30. A `for` legfontosabb mintája

Érdemes ezt a szerkezetet nagyon jól megtanulni:

```csharp
for (int i = 0; i < valami.Length; i++)
{
    // valami[i]
}
```

Tömbök és listák feldolgozásánál rendkívül gyakran találkozhatunk vele.

---

# Összefoglalás

A `for` egy **ismétlődő végrehajtást megvalósító ciklusszerkezet**.

Alapformája:

```csharp
for (inicializálás; feltétel; iteráció)
{
    // ciklus törzse
}
```

Például:

```csharp
for (int i = 0; i < 10; i++)
{
    Console.WriteLine(i);
}
```

A három fontos része:

```text
int i = 0  → kezdőérték
i < 10     → meddig fusson
i++        → hogyan változzon
```

A `for` gyakran használható együtt:

- `if`-fel;
- `break`-kel;
- `continue`-val;
- tömbökkel;
- listákkal;
- beágyazott ciklusokkal.

A leggyakoribb tömbbejárási forma:

```csharp
for (int i = 0; i < tomb.Length; i++)
{
    Console.WriteLine(tomb[i]);
}
```

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Számok kiírása

Írd ki `for` ciklussal az `1–10` közötti egész számokat.

---

## 2. Visszaszámlálás

Készíts programot, amely `10`-től `1`-ig visszaszámol.

A végén írja ki:

```text
Indulás!
```

---

## 3. Páros számok

Írd ki `for` ciklus segítségével az `1–100` közötti páros számokat.

Próbáld meg úgy megoldani, hogy a ciklus lépésköze `2` legyen.

---

## 4. Páratlan számok

Írd ki az `1–100` közötti páratlan számokat.

---

## 5. Összegzés

Készíts programot, amely kiszámítja az `1–100` közötti egész számok összegét.

---

## 6. Szorzótábla

Kérj be egy egész számot.

Írd ki a szám `1–10` közötti szorzótábláját.

Például `5` esetén:

```text
5 * 1 = 5
5 * 2 = 10
...
```

---

## 7. Faktoriális

Kérj be egy pozitív egész számot.

`for` ciklus segítségével számítsd ki a szám faktoriálisát.

Például:

```text
5! = 120
```

---

## 8. Hatványozás

Kérj be két egész számot:

- alap;
- kitevő.

`for` ciklussal számítsd ki az alap megfelelő hatványát.

A `Math.Pow()` használata nélkül oldd meg.

---

## 9. Tömb elemeinek kiírása

Hozz létre egy egész számokat tartalmazó tömböt.

`for` segítségével írd ki az összes elemét.

Az indexet is jelenítsd meg.

Például:

```text
0. elem: 15
1. elem: 23
...
```

---

## 10. Tömb elemeinek összege

Hozz létre egy egész számokat tartalmazó tömböt.

`for` ciklussal számítsd ki az elemek összegét.

---

## 11. Tömb legnagyobb eleme

Hozz létre egy egész számokat tartalmazó tömböt.

`for` segítségével keresd meg a legnagyobb elemet.

A `Max()` metódust ne használd.

---

## 12. Tömb legkisebb eleme

Az előző feladathoz hasonlóan keresd meg egy egész számokat tartalmazó tömb legkisebb elemét.

A `Min()` metódust ne használd.

---

## 13. Páros elemek megszámlálása

Hozz létre egy egész számokat tartalmazó tömböt.

`for` és `if` segítségével számold meg, hány páros szám található benne.

---

## 14. Pozitív elemek összege

Hozz létre egy egész számokat tartalmazó tömböt, amelyben negatív, nulla és pozitív számok is vannak.

`for` és `if` segítségével számítsd ki csak a pozitív elemek összegét.

---

## 15. Tömb megfordítása

Hozz létre egy egész számokat tartalmazó tömböt.

`for` segítségével írd ki az elemeket fordított sorrendben.

Például:

```text
Eredeti:
1 2 3 4 5

Fordított:
5 4 3 2 1
```

---

## 16. Karakterek megszámlálása

Kérj be egy szöveget.

`for` ciklussal számold meg, hogy hány darab `a` betű található benne.

A megoldás legyen kis- és nagybetűérzékeny.

---

## 17. Szöveg megfordítása

Kérj be egy szöveget.

`for` ciklussal készítsd el a szöveg fordítottját.

Például:

```text
alma
```

eredménye:

```text
amla
```

---

## 18. Beágyazott ciklus – téglalap

Kérj be két számot:

- sorok száma;
- oszlopok száma.

Két egymásba ágyazott `for` ciklus segítségével rajzolj ki `*` karakterekből egy téglalapot.

Például:

```text
*****
*****
*****
```

---

## 19. Beágyazott ciklus – szorzótábla

Két egymásba ágyazott `for` ciklus segítségével készítsd el az `1–10` közötti teljes szorzótáblát.

---

## 20. Prímszámok keresése

Készíts programot, amely `for` ciklusok segítségével megkeresi és kiírja az `1–100` közötti prímszámokat.

A feladat megoldásához használj **egymásba ágyazott `for` ciklusokat és `if` feltételt**.
