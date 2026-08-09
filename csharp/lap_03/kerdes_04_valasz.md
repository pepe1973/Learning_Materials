# Mit értünk `C#` esetén `beépített adattípusok` alatt? Milyenek vannak?

# C# beépített adattípusok

C# esetén **beépített adattípusoknak (built-in types)** nevezzük azokat az adattípusokat, amelyeket maga a C# nyelv biztosít a programozó számára.

Segítségükkel különböző típusú adatokat tudunk tárolni, például:

- egész számokat;
- tört számokat;
- karaktereket;
- szövegeket;
- logikai értékeket.

Például:

```csharp
int eletkor = 25;
double atlag = 4.75;
char betu = 'A';
string nev = "Péter";
bool aktiv = true;
```

A C# **erősen típusos nyelv**, ezért minden változónak van egy meghatározott típusa.

---

# 1. Egész szám típusok

A C# többféle egész szám típust biztosít.

| Típus    |  Méret |          Tartomány nagyjából |
| -------- | -----: | ---------------------------: |
| `byte`   |  8 bit |                      0 – 255 |
| `sbyte`  |  8 bit |                   -128 – 127 |
| `short`  | 16 bit |             -32 768 – 32 767 |
| `ushort` | 16 bit |                   0 – 65 535 |
| `int`    | 32 bit | -2,1 milliárd – 2,1 milliárd |
| `uint`   | 32 bit |            0 – 4,29 milliárd |
| `long`   | 64 bit |             kb. ±9,22 × 10¹⁸ |
| `ulong`  | 64 bit |          0 – kb. 1,84 × 10¹⁹ |

A leggyakrabban használt egész szám típus az:

```csharp
int
```

Például:

```csharp
int eletkor = 25;
int pontszam = 850;
```

---

# 2. Előjeles és előjel nélküli típusok

Az egész számok között vannak **előjeles** és **előjel nélküli** típusok.

### Előjeles

Negatív és pozitív értéket is tárolhat:

```csharp
int homerseklet = -10;
```

Ide tartozik például:

```text
sbyte
short
int
long
```

### Előjel nélküli

Csak nulla vagy pozitív értéket tárolhat:

```csharp
uint darabszam = 100;
```

Ide tartozik:

```text
byte
ushort
uint
ulong
```

A gyakorlatban az `int` sokkal gyakrabban használatos, mint például a `uint`.

---

# 3. Lebegőpontos számok

Tizedes értékek tárolására használhatjuk például a `float` és `double` típusokat.

### `float`

```csharp
float homerseklet = 23.5f;
```

A végén található `f` jelzi, hogy `float` literálról van szó.

### `double`

```csharp
double atlag = 4.75;
```

A `double` a legtöbb általános matematikai feladathoz megfelelő.

---

# 4. `decimal`

A `decimal` szintén tizedes számok tárolására szolgál, de különösen alkalmas **pénzügyi és üzleti számításokra**.

```csharp
decimal ar = 1299.99m;
```

Az `m` jelzi, hogy `decimal` literált használunk.

Például:

```csharp
decimal nettoAr = 10000m;
decimal afa = 0.27m;

decimal bruttoAr = nettoAr * (1 + afa);
```

A `decimal` nagyobb pontosságot biztosít olyan esetekben, ahol a lebegőpontos ábrázolás kerekítési sajátosságai problémát okozhatnak.

---

# 5. `bool`

A `bool` logikai értéket tárol.

Két lehetséges értéke van:

```csharp
true
false
```

Például:

```csharp
bool aktiv = true;
bool admin = false;
```

Leggyakrabban feltételekben találkozunk vele:

```csharp
int eletkor = 25;

bool felnott = eletkor >= 18;
```

Ebben az esetben:

```text
felnott → true
```

---

# 6. `char`

A `char` egyetlen Unicode karakter tárolására szolgál.

```csharp
char betu = 'A';
char szamjegy = '7';
char jel = '#';
```

Fontos:

```csharp
'A'
```

egy karakter, míg:

```csharp
"A"
```

egy szöveg (`string`).

Tehát:

```text
'A'     → char
"A"     → string
```

---

# 7. `string`

A `string` szöveg tárolására használható.

```csharp
string nev = "Péter";
string varos = "Szeged";
```

Egy `string` akár több karakterből is állhat:

```csharp
string uzenet = "Hello World!";
```

A string-ekkel különböző műveleteket végezhetünk:

```csharp
string nev = "Péter";

Console.WriteLine(nev.Length);
Console.WriteLine(nev.ToUpper());
Console.WriteLine(nev.ToLower());
```

---

# 8. `object`

Az `object` a C# típus rendszerének egyik alapvető típusa.

Például:

```csharp
object adat = 25;
```

vagy:

```csharp
object adat = "Hello";
```

vagy:

```csharp
object adat = true;
```

Az `object` minden C# típus közös őse.

Egyszerűsítve:

```text
object
├── int
├── double
├── bool
├── char
├── string
└── saját osztályok
```

Az `object` használatával kapcsolatban fontos megismerni a **boxing** és **unboxing** fogalmát is, amikor az értéktípusok és az `object` között történik átalakítás.

---

# 9. `dynamic`

A `dynamic` különleges típus.

```csharp
dynamic adat = 10;

adat = "Hello";
adat = true;
```

Ugyanaz a változó különböző típusú értékeket kaphat.

A különbség az, hogy a típusellenőrzés bizonyos része **futásidőre tolódik**.

Például:

```csharp
dynamic adat = "Hello";

Console.WriteLine(adat.Length);
```

Működik.

Viszont egy hibás művelet csak futáskor derülhet ki:

```csharp
dynamic adat = 10;

Console.WriteLine(adat.Length);
```

Ez futásidejű hibát okoz.

Ezért a `dynamic` használatával óvatosan kell bánni.

---

# 10. `nint` és `nuint`

A modernebb C#-ban léteznek natív egész szám típusok:

```csharp
nint
nuint
```

Ezek mérete a futtatási környezet architektúrájához igazodik.

Például:

```csharp
nint ertek = 100;
```

64 bites rendszeren jellemzően 64 bites, 32 bites rendszeren 32 bites.

Speciális, alacsony szintű vagy platformfüggő programozásnál lehet rájuk szükség.

Általános alkalmazásfejlesztés során általában az `int` vagy `long` használata a megszokott.

---

# 11. C# aliasok és .NET típusok

Érdekesség, hogy a C# beépített típusnevei valójában .NET típusokra mutatnak.

Például:

```csharp
int
```

a következő .NET típus aliasa:

```csharp
System.Int32
```

Hasonlóan:

| C# típus  | .NET típus       |
| --------- | ---------------- |
| `int`     | `System.Int32`   |
| `long`    | `System.Int64`   |
| `short`   | `System.Int16`   |
| `byte`    | `System.Byte`    |
| `bool`    | `System.Boolean` |
| `char`    | `System.Char`    |
| `float`   | `System.Single`  |
| `double`  | `System.Double`  |
| `decimal` | `System.Decimal` |
| `string`  | `System.String`  |
| `object`  | `System.Object`  |

Ezért például:

```csharp
int szam = 10;
```

és:

```csharp
System.Int32 szam = 10;
```

lényegében ugyanazt a típust jelenti.

A C#-os forma természetesen sokkal gyakoribb:

```csharp
int szam = 10;
```

---

# 12. Érték típusok és referencia típusok

A beépített típusok egy fontos szempont szerint is csoportosíthatók.

### Érték típusok

Például:

```text
int
double
decimal
bool
char
```

Ezek változói közvetlenül az értéket tárolják.

### Referencia típusok

Például:

```text
string
object
```

Ezek esetében a változó egy objektumra való hivatkozást tárol.

Egyszerűsítve:

```text
Érték típus:

a ──► 10


Referencia típus:

nev ──► "Péter"
```

A különbség az objektumok és a memória kezelésénél válik igazán fontossá.

---

# 13. A legfontosabb beépített típusok

A C# tanulásakor elsőként ezeket érdemes megtanulni:

```text
int
double
decimal
bool
char
string
```

Például:

```csharp
int eletkor = 25;
double magassag = 1.82;
decimal ar = 12999.99m;
bool aktiv = true;
char kezdobetű = 'P';
string nev = "Péter";
```

Ezek a mindennapi C# programozás során nagyon gyakran előfordulnak.

---

# Összefoglaló

A C# beépített adattípusai közül a legfontosabbak:

```text
Egész számok:
byte
sbyte
short
ushort
int
uint
long
ulong

Lebegőpontos számok:
float
double

Pontos tizedes:
decimal

Egyéb:
bool
char
string
object
dynamic
nint
nuint
```

A típusok közötti választás mindig attól függ, **milyen adatot szeretnénk tárolni és milyen műveleteket szeretnénk rajta végezni**.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egész számok

Hozz létre három `int` típusú változót, amelyek három egész számot tárolnak. Írd ki az értéküket, majd számítsd ki az összegüket.

---

## 2. Életkor

Hozz létre egy `int` típusú `eletkor` változót. Adj neki egy tetszőleges értéket, majd írd ki a konzolra.

---

## 3. Negatív szám

Hozz létre egy `int` változót, amely egy negatív számot tartalmaz. Ezután adj hozzá egy pozitív számot, és írd ki az eredményt.

---

## 4. Lebegőpontos számok

Hozz létre egy `float` és egy `double` változót. Mindkettőben tárolj tizedes értéket, majd írd ki őket.

Figyeld meg, hogyan kell megadni a `float` literált.

---

## 5. Pénzösszeg

Hozz létre egy `decimal` típusú változót egy termék árának tárolására. Számítsd ki egy 27%-os ÁFA összegét és a bruttó árat.

---

## 6. Logikai változó

Hozz létre egy `bool` típusú `bejelentkezve` változót.

Adj neki `true` értéket, majd írd ki a konzolra.

Ezután állítsd `false` értékre, és ismét írd ki.

---

## 7. Életkor vizsgálata

Hozz létre egy `int` típusú életkort tároló változót.

Hozz létre egy `bool` változót, amely azt tárolja, hogy az illető betöltötte-e a 18. életévét.

---

## 8. Karakterek

Hozz létre három `char` típusú változót, amelyek egy név három kezdőbetűjét tartalmazzák.

Írd ki őket egymás mellett.

---

## 9. `char` vagy `string`

Hozz létre egy `char` változót egyetlen karakterrel és egy `string` változót ugyanazzal a karakterrel.

Írd ki mindkettőt, majd vizsgáld meg, milyen típusúak.

---

## 10. String hossza

Hozz létre egy `string` változót, amely egy tetszőleges nevet tartalmaz.

Írd ki:

- a nevet;
- a név karaktereinek számát.

---

## 11. String műveletek

Hozz létre egy `string` változót egy mondattal.

Írd ki:

- nagybetűs formában;
- kisbetűs formában;
- a karakterek számát.

---

## 12. `object`

Hozz létre egy `object` típusú változót.

Adj neki először egy egész számot, majd egy szöveget, végül egy logikai értéket.

Minden értékadás után írd ki az aktuális értéket.

---

## 13. `dynamic`

Hozz létre egy `dynamic` változót.

Adj neki egymás után:

```text
egész számot
szöveget
logikai értéket
```

Figyeld meg, hogy a változó típusa hogyan viselkedik.

---

## 14. Típusok összehasonlítása

Hozz létre egy-egy változót a következő típusokból:

```text
int
double
decimal
bool
char
string
```

Írd ki mindegyik értékét.

---

## 15. `int` és `long`

Hozz létre egy `int` és egy `long` változót.

Adj nekik nagy egész számokat, és figyeld meg, milyen értékek férnek el bennük.

---

## 16. `byte`

Hozz létre egy `byte` típusú változót.

Próbálj meg olyan értéket adni neki, amely a `byte` megengedett tartományán belül van, majd próbálj meg egy annál nagyobb értéket is megadni.

Figyeld meg a fordító viselkedését.

---

## 17. Típusátalakítás

Hozz létre egy `int` és egy `double` változót.

Próbáld meg az `int` értékét `double` típusú változóba helyezni, majd fordítva.

Vizsgáld meg, melyik esetben szükséges explicit típusátalakítás.

---

## 18. Felhasználói adatbekérés

Kérd be a felhasználótól:

- nevét (`string`);
- életkorát (`int`);
- magasságát (`double`);
- bejelentkezési állapotát (`bool`).

A bekért adatokat tárold megfelelő típusú változókban, majd jelenítsd meg őket.

---

## 19. Egyszerű számológép

Kérj be két számot a felhasználótól.

Tárold őket megfelelő adattípusú változókban, majd számítsd ki:

```text
összeg
különbség
szorzat
hányados
```

Az eredményeket jelenítsd meg.

---

## 20. Adattípus-választás

Az alábbi adatokhoz válaszd ki a szerinted legmegfelelőbb C# adattípust:

- egy ember életkora;
- egy könyv címe;
- egy termék ára;
- egy igen/nem válasz;
- egy kezdőbetű;
- egy ország lakossága;
- egy átlagos vizsgajegy;
- egy fájl mérete bájtban;
- egy termék darabszáma;
- egy kör sugara.

Ezután mindegyikhez hozz létre egy megfelelő C# változót.
