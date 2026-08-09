# Milyen `bitműveletek` léteznek `C#` esetén?

# Bitműveletek C#-ban

A **bitműveletek** során az egész számok bináris alakjának egyes bitjeivel dolgozunk. Ezek az operátorok közvetlenül az értékek **bitjeit** módosítják vagy hasonlítják össze.

A legfontosabb bitenkénti operátorok:

| Operátor | Megnevezés                   | Példa       |
| -------- | ---------------------------- | ----------- |
| `&`      | bitenkénti ÉS (AND)          | `5 & 3`     |
| `\| `    | bitenkénti VAGY (OR)         | `5 \| 3`    |
| `^`      | bitenkénti kizáró VAGY (XOR) | `5 ^ 3`     |
| `~`      | bitenkénti negálás (NOT)     | `~5`        |
| `<<`     | balra tolás                  | `5 << 2`    |
| `>>`     | jobbra tolás                 | `20 >> 2`   |
| `>>>`    | előjel nélküli jobbra tolás  | `-20 >>> 2` |

A bitműveletek elsősorban **egész szám típusokon** (`int`, `uint`, `long`, stb.) használhatók.

---

# 1. Bitek és bináris számrendszer

Ahhoz, hogy megértsük a bitműveleteket, először nézzük meg a bináris számrendszert.

A számítógép az egész számokat többek között bitek segítségével tárolja.

Egy bit két értéket vehet fel:

```text
0
1
```

Például a `5` binárisan:

```text
5 = 0101
```

A `10`:

```text
10 = 1010
```

A `15`:

```text
15 = 1111
```

A C#-ban egy számot bináris formában például így írhatunk:

```csharp
int szam = 0b0101;
```

A `0b` prefix jelzi, hogy **bináris számot** adunk meg.

---

# 2. Bitenkénti ÉS – `&`

A `&` operátor minden egyes bitpárt külön-külön hasonlít össze.

Az eredmény `1`, ha **mindkét bit 1**.

Igazságtábla:

| A   | B   | `A & B` |
| --- | --- | ------- |
| 0   | 0   | 0       |
| 0   | 1   | 0       |
| 1   | 0   | 0       |
| 1   | 1   | 1       |

Nézzük:

```text
  0101   → 5
& 0011   → 3
------
  0001   → 1
```

Tehát:

```csharp
int eredmeny = 5 & 3;
```

eredménye:

```text
1
```

---

# 3. Bitenkénti VAGY – `|`

A `|` operátor eredménye egy adott bitpozíción `1`, ha **legalább az egyik bit 1**.

```text
  0101   → 5
| 0011   → 3
------
  0111   → 7
```

Tehát:

```csharp
int eredmeny = 5 | 3;
```

eredménye:

```text
7
```

Igazságtábla:

| A   | B   | `A \| B` |
| --- | --- | -------- |
| 0   | 0   | 0        |
| 0   | 1   | 1        |
| 1   | 0   | 1        |
| 1   | 1   | 1        |

---

# 4. Bitenkénti XOR – `^`

A `^` operátor eredménye `1`, ha a két bit **különbözik**.

```text
  0101   → 5
^ 0011   → 3
------
  0110   → 6
```

Tehát:

```csharp
int eredmeny = 5 ^ 3;
```

eredménye:

```text
6
```

Igazságtábla:

| A   | B   | `A ^ B` |
| --- | --- | ------- |
| 0   | 0   | 0       |
| 0   | 1   | 1       |
| 1   | 0   | 1       |
| 1   | 1   | 0       |

A XOR-t úgy érdemes megjegyezni:

> **Akkor 1, ha a két bit különbözik.**

---

# 5. Bitenkénti negálás – `~`

A `~` minden bitet megfordít:

```text
0 → 1
1 → 0
```

Például egy egyszerűsített 8 bites példában:

```text
  00000101
       ↓ ~
  11111010
```

C#:

```csharp
int szam = 5;
int eredmeny = ~szam;
```

Az eredmény nem egyszerűen `250`, mert a C# előjeles egész számokat **kettes komplemens** reprezentációval kezel.

Ezért például:

```csharp
Console.WriteLine(~5);
```

eredménye:

```text
-6
```

Egy hasznos összefüggés:

```text
~x = -(x + 1)
```

Tehát:

```text
~5 = -6
~10 = -11
~100 = -101
```

---

# 6. Balra tolás – `<<`

A `<<` operátor a biteket **balra tolja**.

Például:

```text
00000101
```

kettővel balra tolva:

```text
00010100
```

Ez:

```text
5 << 2
```

eredménye:

```text
20
```

C#:

```csharp
int eredmeny = 5 << 2;

Console.WriteLine(eredmeny);
```

Eredmény:

```text
20
```

Pozitív egész számoknál egy bitpozícióval történő balra tolás általában **kettővel való szorzásnak** felel meg.

```text
5 << 1 = 10
5 << 2 = 20
5 << 3 = 40
```

Természetesen túlcsordulás esetén ez az egyszerű összefüggés már nem alkalmazható korlátlanul.

---

# 7. Jobbra tolás – `>>`

A `>>` a biteket **jobbra tolja**.

Például:

```text
00101000
```

kettővel jobbra:

```text
00001010
```

Tehát:

```csharp
int eredmeny = 40 >> 2;
```

eredménye:

```text
10
```

Pozitív egész számoknál a jobbra tolás nagyjából **2-vel való osztásnak** felel meg minden egyes tolásnál.

```text
40 >> 1 = 20
40 >> 2 = 10
40 >> 3 = 5
```

---

# 8. Előjeles számok és a `>>`

A `>>` operátor előjeles egész számoknál **előjelkiterjesztést** végez.

Például negatív számnál a bal oldalra `1` bitek kerülhetnek:

```text
11110000
```

jobbra tolva:

```text
11111000
```

Ez lehetővé teszi a negatív szám előjelének megtartását.

Például:

```csharp
int eredmeny = -16 >> 2;
```

eredménye:

```text
-4
```

---

# 9. Előjel nélküli jobbra tolás – `>>>`

A modern C# egyik bitenkénti eltoló operátora a:

```text
>>>
```

Ez a **logikai, előjel nélküli jobbra tolás**.

A `>>` és a `>>>` között különösen negatív számoknál van jelentős különbség.

A `>>` megtartja az előjelet, míg a `>>>` a bal oldalon **nullákkal tölti fel** a megüresedett biteket.

Például:

```csharp
int szam = -8;

Console.WriteLine(szam >> 2);
Console.WriteLine(szam >>> 2);
```

Az első esetben az előjel megmarad, a második esetben viszont a bitek nullákkal töltődnek fel.

Ezért a `>>>` különösen akkor hasznos, amikor a biteket **előjeltől függetlenül** szeretnénk kezelni.

---

# 10. Bitenkénti és logikai operátorok különbsége

Nagyon fontos különbség:

### Logikai operátor

```csharp
bool a = true;
bool b = false;

bool eredmeny = a && b;
```

Itt logikai értékekkel dolgozunk.

### Bitenkénti operátor

```csharp
int a = 5;
int b = 3;

int eredmeny = a & b;
```

Itt a számok egyes bitjeit hasonlítjuk össze.

Tehát:

```text
&& → logikai ÉS
&  → bitenkénti ÉS
```

Hasonlóan:

```text
|| → logikai VAGY
|  → bitenkénti VAGY
```

---

# 11. A `^` két szerepe

A `^` különösen érdekes, mert kétféle műveletben is használható.

### `bool` értékeknél

Logikai XOR:

```csharp
bool eredmeny = true ^ false;
```

Eredmény:

```text
true
```

### Egész számoknál

Bitenkénti XOR:

```csharp
int eredmeny = 5 ^ 3;
```

Eredmény:

```text
6
```

---

# 12. Bitek vizsgálata `&` segítségével

A bitenkénti ÉS egyik nagyon fontos felhasználási területe egy adott bit vizsgálata.

Például:

```csharp
int szam = 5;
```

Binárisan:

```text
0101
```

Vizsgáljuk meg a legkisebb helyiértékű bitet:

```csharp
if ((szam & 1) != 0)
{
    Console.WriteLine("Páratlan.");
}
```

Miért működik?

```text
  0101
& 0001
------
  0001
```

Az eredmény nem `0`, tehát az utolsó bit `1`.

Ez azt jelenti, hogy a szám **páratlan**.

---

# 13. Bitek beállítása

A `|` operátorral egy adott bitet `1` értékre állíthatunk.

Például:

```text
0000
```

Az első bit beállítása:

```text
0000
| 0001
------
0001
```

C#:

```csharp
int szam = 0;

szam = szam | 1;
```

Az eredmény:

```text
1
```

---

# 14. Bitek törlése

Az `&` és a `~` kombinációjával egy adott bitet `0` értékre állíthatunk.

Például:

```text
1111
```

A legkisebb helyiértékű bit törlése:

```text
  1111
& 1110
------
  1110
```

C#:

```csharp
int szam = 15;

szam = szam & ~1;
```

Eredmény:

```text
14
```

---

# 15. Bitek megfordítása XOR-ral

A `^` segítségével egy adott bitet megfordíthatunk.

Például:

```text
  0101
^ 0001
------
  0100
```

C#:

```csharp
int szam = 5;

szam = szam ^ 1;
```

Eredmény:

```text
4
```

Ha újra végrehajtjuk:

```csharp
szam = szam ^ 1;
```

akkor visszakapjuk:

```text
5
```

Ez a XOR egyik érdekes tulajdonsága.

---

# 16. Bitek eltolása

Tegyük fel:

```csharp
int szam = 8;
```

Binárisan:

```text
1000
```

Balra tolás:

```csharp
szam << 1
```

eredménye:

```text
10000
```

ami decimálisan:

```text
16
```

Jobbra tolás:

```csharp
szam >> 1
```

eredménye:

```text
0100
```

ami:

```text
4
```

---

# 17. Bitenkénti értékadás

A bitműveletekhez kapcsolódóan összetett értékadó operátorokat is használhatunk:

```text
&=
|=
^=
<<=
>>=
>>>=
```

Például:

```csharp
int szam = 5;

szam &= 3;
```

Ez lényegében:

```csharp
szam = szam & 3;
```

Ugyanígy:

```csharp
szam |= 3;
```

megfelel ennek:

```csharp
szam = szam | 3;
```

---

# 18. Mikor használunk bitműveleteket?

A bitműveletek nem feltétlenül szükségesek egy átlagos üzleti alkalmazás elkészítéséhez, de bizonyos területeken nagyon fontosak.

Például:

- hardverközeli programozás;
- hálózati programozás;
- fájlformátumok feldolgozása;
- tömörítés;
- titkosítási algoritmusok;
- grafikai programozás;
- teljesítményoptimalizálás;
- jogosultságok és flag-ek kezelése;
- protokollok megvalósítása;
- beágyazott rendszerek.

---

# 19. Flag-ek kezelése

A bitműveletek egyik nagyon gyakori alkalmazása több **beállítás egyetlen egész számban történő tárolása**.

Például:

```text
0001 → Olvasás
0010 → Írás
0100 → Törlés
1000 → Adminisztrátor
```

Ezek kombinálhatók:

```text
0001
| 0010
------
0011
```

Az `0011` azt jelenti, hogy:

```text
Olvasás + Írás
```

C#-ban ezt gyakran a `[Flags]` attribútummal és enumokkal valósítjuk meg.

---

# 20. Összefoglaló

A legfontosabb bitműveleti operátorok:

```text
&      Bitenkénti ÉS
|      Bitenkénti VAGY
^      Bitenkénti XOR
~      Bitenkénti negálás
<<     Balra tolás
>>     Jobbra tolás
>>>    Előjel nélküli jobbra tolás
```

Érdemes különösen megjegyezni:

```text
&   → mindkét bit 1 → 1
|   → legalább az egyik bit 1 → 1
^   → a két bit különbözik → 1
~   → minden bit megfordul
<<  → bitek balra tolása
>>  → bitek jobbra tolása, előjel megtartásával
>>> → bitek jobbra tolása, nullákkal feltöltve
```

A bitműveletek megértéséhez érdemes mindig **bináris formában is elképzelni a számokat**.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Bitenkénti ÉS

Hozz létre két egész számot:

```text
5
3
```

Végezz rajtuk bitenkénti ÉS műveletet a `&` operátorral.

Írd ki az eredményt decimális formában.

---

## 2. Bitenkénti VAGY

Hozz létre két egész számot:

```text
5
3
```

Végezz rajtuk bitenkénti VAGY műveletet a `|` operátorral.

Írd ki az eredményt.

---

## 3. XOR

Hozz létre két egész számot:

```text
5
3
```

Végezz rajtuk bitenkénti XOR műveletet a `^` operátorral.

Írd ki az eredményt.

---

## 4. Bitenkénti negálás

Hozz létre egy `int` változót `5` értékkel.

A `~` operátor segítségével negáld a biteket.

Írd ki az eredményt.

Próbáld meg megmagyarázni, hogy miért negatív számot kapsz.

---

## 5. Balra tolás

Hozz létre egy `int` változót `5` értékkel.

Toldd a bitjeit:

- 1 pozícióval;
- 2 pozícióval;
- 3 pozícióval

balra.

Írd ki mindhárom eredményt.

---

## 6. Jobbra tolás

Hozz létre egy `int` változót `40` értékkel.

Toldd a bitjeit:

- 1 pozícióval;
- 2 pozícióval;
- 3 pozícióval

jobbra.

Írd ki az eredményeket.

---

## 7. Páros vagy páratlan bitművelettel

Kérj be egy egész számot.

A `%` operátor használata nélkül, kizárólag bitművelet segítségével állapítsd meg, hogy a szám páros vagy páratlan.

---

## 8. Egy adott bit vizsgálata

Kérj be egy egész számot és egy bitpozíciót.

A program döntse el, hogy a megadott pozíción lévő bit `0` vagy `1`.

Használd a `&` és a `<<` operátorokat.

---

## 9. Bit beállítása és törlése

Kérj be egy egész számot és egy bitpozíciót.

Készíts programot, amely:

1. `1`-re állítja a megadott bitet;
2. kiírja az eredményt;
3. `0`-ra állítja ugyanazt a bitet;
4. ismét kiírja az eredményt.

Használd a `|`, `&`, `~` és `<<` operátorokat.

---

## 10. Egyszerű jogosultságkezelés

Hozz létre egy egész számot, amelyben bitekkel tárolod az alábbi jogosultságokat:

```text
0001 → Olvasás
0010 → Írás
0100 → Törlés
1000 → Adminisztrátor
```

A program:

1. állítson be egy felhasználónak több jogosultságot;
2. vizsgálja meg, hogy rendelkezik-e olvasási jogosultsággal;
3. vizsgálja meg, hogy rendelkezik-e törlési jogosultsággal;
4. adja hozzá az adminisztrátori jogosultságot;
5. végül törölje az írási jogosultságot.

A megoldáshoz használd a `&`, `|`, `~` és `<<` bitműveleteket.
