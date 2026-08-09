# Milyen `aritmetikai operátorok` léteznek `C#` esetén?

# Aritmetikai operátorok C#-ban

Az **aritmetikai operátorok** segítségével matematikai műveleteket végezhetünk a C# programokban.

A legfontosabb aritmetikai operátorok:

| Operátor | Művelet             | Példa    |            Eredmény |
| -------- | ------------------- | -------- | ------------------: |
| `+`      | összeadás           | `10 + 3` |                `13` |
| `-`      | kivonás             | `10 - 3` |                 `7` |
| `*`      | szorzás             | `10 * 3` |                `30` |
| `/`      | osztás              | `10 / 3` | `3` vagy `3.333...` |
| `%`      | maradékos osztás    | `10 % 3` |                 `1` |
| `++`     | növelés eggyel      | `x++`    |             `x + 1` |
| `--`     | csökkentés eggyel   | `x--`    |             `x - 1` |
| `+`      | előjel megtartása   | `+x`     |                 `x` |
| `-`      | előjel megfordítása | `-x`     |                `-x` |

---

## 1. Összeadás – `+`

Az összeadás két szám összeadására használható:

```csharp
int a = 10;
int b = 5;

int eredmeny = a + b;

Console.WriteLine(eredmeny);
```

Eredmény:

```text
15
```

A `+` azonban nemcsak számoknál használható. Szövegek összefűzésére is alkalmas:

```csharp
string nev = "Péter";
string uzenet = "Szia, " + nev + "!";

Console.WriteLine(uzenet);
```

Eredmény:

```text
Szia, Péter!
```

---

# 2. Kivonás – `-`

Két szám különbségét számíthatjuk ki:

```csharp
int a = 20;
int b = 7;

int eredmeny = a - b;
```

Az eredmény:

```text
13
```

A `-` egyoperandusú operátorként is használható:

```csharp
int szam = 10;

int eredmeny = -szam;
```

Ekkor:

```text
-10
```

---

# 3. Szorzás – `*`

Szorzást a `*` operátorral végzünk:

```csharp
int a = 6;
int b = 7;

int eredmeny = a * b;
```

Eredmény:

```text
42
```

---

# 4. Osztás – `/`

Az osztás operátora a `/`.

```csharp
int a = 20;
int b = 4;

int eredmeny = a / b;
```

Eredmény:

```text
5
```

### Fontos: egész számok osztása

Ha mindkét operandus `int`, akkor **egész osztás** történik:

```csharp
int eredmeny = 10 / 3;
```

Az eredmény:

```text
3
```

Nem:

```text
3.333333...
```

A tört rész elveszik.

---

# 5. Lebegőpontos osztás

Ha legalább az egyik operandus lebegőpontos típusú, akkor lebegőpontos eredményt kaphatunk:

```csharp
double eredmeny = 10.0 / 3;
```

Eredmény körülbelül:

```text
3.3333333333333335
```

Vagy:

```csharp
double eredmeny = (double)10 / 3;
```

Itt az explicit konverzió biztosítja, hogy lebegőpontos osztás történjen.

---

# 6. Maradékos osztás – `%`

A `%` operátor az osztás **maradékát** adja vissza.

```csharp
int eredmeny = 10 % 3;
```

Mivel:

```text
10 = 3 × 3 + 1
```

ezért:

```text
1
```

az eredmény.

Másik példa:

```csharp
int eredmeny = 20 % 5;
```

Eredmény:

```text
0
```

Ez azt jelenti, hogy a `20` maradék nélkül osztható `5`-tel.

---

# 7. A `%` gyakorlati használata

Nagyon gyakran használjuk annak eldöntésére, hogy egy szám **páros vagy páratlan**.

```csharp
int szam = 17;

if (szam % 2 == 0)
{
    Console.WriteLine("Páros");
}
else
{
    Console.WriteLine("Páratlan");
}
```

Ha egy szám `2`-vel osztva `0` maradékot ad, akkor páros.

---

# 8. Növelés – `++`

A `++` operátor egy változó értékét eggyel növeli:

```csharp
int szam = 10;

szam++;
```

Ezután:

```text
szam = 11
```

Gyakorlatilag:

```csharp
szam = szam + 1;
```

rövidített formája.

---

# 9. Csökkentés – `--`

A `--` egy változó értékét eggyel csökkenti:

```csharp
int szam = 10;

szam--;
```

Ezután:

```text
szam = 9
```

Ugyanazt jelenti, mint:

```csharp
szam = szam - 1;
```

---

# 10. Prefix és postfix `++`

A `++` kétféleképpen használható.

### Prefix

```csharp
int x = 5;

int y = ++x;
```

Először növeli `x` értékét:

```text
x = 6
```

majd ezt az értéket adja `y`-nak:

```text
y = 6
```

### Postfix

```csharp
int x = 5;

int y = x++;
```

Először `y` megkapja az eredeti értéket:

```text
y = 5
```

majd `x` növekszik:

```text
x = 6
```

Tehát:

```text
++x → előbb növel, utána használja
x++ → előbb használja, utána növel
```

Ugyanez érvényes a `--` operátorra is.

---

# 11. Összetett értékadó operátorok

Az aritmetikai műveletekhez kapcsolódnak az **összetett értékadó operátorok** is.

Például:

```csharp
int szam = 10;

szam += 5;
```

Ez ugyanaz, mint:

```csharp
szam = szam + 5;
```

Hasonlóan:

```csharp
szam -= 5;
```

jelentése:

```csharp
szam = szam - 5;
```

És:

```csharp
szam *= 5;
```

jelentése:

```csharp
szam = szam * 5;
```

Valamint:

```csharp
szam /= 5;
```

és:

```csharp
szam %= 5;
```

---

# 12. Az összetett operátorok áttekintése

| Operátor | Jelentés                      | Példa    |
| -------- | ----------------------------- | -------- |
| `+=`     | hozzáadás és értékadás        | `x += 5` |
| `-=`     | kivonás és értékadás          | `x -= 5` |
| `*=`     | szorzás és értékadás          | `x *= 5` |
| `/=`     | osztás és értékadás           | `x /= 5` |
| `%=`     | maradékos osztás és értékadás | `x %= 5` |

Ezek nem új matematikai műveletek, hanem az aritmetikai művelet és az értékadás kombinációi.

---

# 13. Operátorok és adattípusok

Az eredmény típusa függ az operandusok típusától.

Például:

```csharp
int a = 10;
int b = 3;

int eredmeny = a / b;
```

eredménye:

```text
3
```

Viszont:

```csharp
double a = 10;
double b = 3;

double eredmeny = a / b;
```

eredménye:

```text
3.333333...
```

Ezért az aritmetikai műveleteknél mindig figyelni kell az operandusok típusára.

---

# 14. Műveleti sorrend

A C# a matematikai szabályokhoz hasonló **operátorprecedenciát** alkalmaz.

Például:

```csharp
int eredmeny = 2 + 3 * 4;
```

Nem:

```text
(2 + 3) × 4 = 20
```

hanem:

```text
2 + (3 × 4) = 14
```

A szorzás előbb hajtódik végre, mint az összeadás.

---

# 15. Zárójelek használata

A zárójelekkel megváltoztathatjuk a műveletek sorrendjét:

```csharp
int eredmeny = (2 + 3) * 4;
```

Eredmény:

```text
20
```

Ezért összetettebb kifejezéseknél a zárójelek használata nemcsak a sorrend szabályozására, hanem a kód érthetőségének javítására is jó.

---

# 16. A legfontosabb műveleti sorrend

Az aritmetikai műveleteknél leegyszerűsítve:

```text
1. zárójelek
2. ++ és --
3. előjel: + és -
4. szorzás, osztás, maradékos osztás
5. összeadás és kivonás
```

Például:

```csharp
int eredmeny = 10 + 5 * 2 - 4;
```

Először:

```text
5 × 2 = 10
```

majd:

```text
10 + 10 - 4 = 16
```

---

# 17. Túlcsordulás

Egész számoknál előfordulhat **túlcsordulás**, ha az eredmény kívül esik az adattípus által tárolható tartományon.

Például egy `byte` maximális értéke:

```text
255
```

Ezért problémás lehet:

```csharp
byte szam = 255;
szam++;
```

A túlcsordulás kezelésére használható például a `checked`:

```csharp
byte szam = 255;

checked
{
    szam++;
}
```

Így a program jelezheti a túlcsordulást.

---

# 18. Az aritmetikai operátorok összefoglalása

A legfontosabbak:

```text
+     összeadás
-     kivonás
*     szorzás
/     osztás
%     maradékos osztás
++    növelés
--    csökkentés
```

Az értékadással kombinálva:

```text
+=
-=
*=
/=
%=
```

Ezekkel a C#-ban gyakorlatilag minden alapvető numerikus számítás megvalósítható.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Alapműveletek

Hozz létre két egész számot.

Végezd el velük az alábbi műveleteket:

- összeadás;
- kivonás;
- szorzás;
- osztás;
- maradékos osztás.

Írd ki az eredményeket.

---

## 2. Téglalap

Kérd be egy téglalap szélességét és magasságát.

Számítsd ki:

- a kerületét;
- a területét.

---

## 3. Kör

Kérd be egy kör sugarát.

Számítsd ki:

- a kör kerületét;
- a kör területét.

Az eredményhez használj `double` típust.

---

## 4. Egész osztás

Hozz létre két `int` változót:

```text
10
3
```

Oszd el őket egymással.

Írd ki az eredményt.

Ezután alakítsd ki úgy a kifejezést, hogy lebegőpontos eredményt kapj.

---

## 5. Páros vagy páratlan

Kérj be egy egész számot.

A `%` operátor segítségével döntsd el, hogy a szám páros vagy páratlan.

---

## 6. `++` és `--`

Hozz létre egy `int` változót.

Növeld az értékét `++` segítségével háromszor, majd csökkentsd `--` segítségével kétszer.

Írd ki az eredményt minden művelet után.

---

## 7. Prefix és postfix

Készíts programot, amely bemutatja a következő kifejezések különbségét:

```csharp
++x
x++
--x
x--
```

Használj külön változókat, és írd ki az eredményeket.

---

## 8. Összetett értékadás

Hozz létre egy `szam` változót `100` értékkel.

Használd egymás után:

```text
+=
-=
*=
/=
%=
```

operátorokat.

Minden művelet után írd ki a változó értékét.

---

## 9. Műveleti sorrend

Számítsd ki a következő kifejezést C# segítségével:

```text
10 + 5 * 3 - 8 / 2
```

Ezután zárójelek segítségével alakítsd át úgy, hogy a műveletek más sorrendben történjenek.

Hasonlítsd össze az eredményeket.

---

## 10. Másodperc átalakítása

Kérj be egy egész számot, amely egy időtartamot jelent másodpercben.

Alakítsd át:

- órára;
- percre;
- másodpercre.

Használd a `/` és `%` operátorokat.

---

## 11. Pénz visszaadása

Egy vásárlás értéke legyen például `7350` Ft.

A vásárló `10000` Ft-tal fizet.

Számítsd ki a visszajárót.

Ezután határozd meg, hogy a visszajáró hány darab:

- 5000 Ft-os;
- 2000 Ft-os;
- 500 Ft-os;
- 100 Ft-os;
- 50 Ft-os;

címletből állhat.

---

## 12. Átlag számítása

Kérj be három egész számot.

Számítsd ki az átlagukat.

Figyelj arra, hogy az eredmény ne egész szám legyen, hanem tartalmazhassa a törtrészt is.

---

## 13. Celsius → Fahrenheit

Kérj be egy Celsiusban megadott hőmérsékletet.

Alakítsd át Fahrenheitre a következő képlet alapján:

```text
F = C × 9 / 5 + 32
```

---

## 14. Fahrenheit → Celsius

Kérj be egy Fahrenheitben megadott hőmérsékletet.

Alakítsd át Celsiusra:

```text
C = (F - 32) × 5 / 9
```

---

## 15. Háromjegyű szám számjegyei

Kérj be egy háromjegyű pozitív egész számot.

A `/` és `%` operátorok segítségével határozd meg külön:

- a százas;
- a tízes;
- az egyes

helyiértéken álló számjegyet.

---

## 16. Időpont felbontása

Kérj be egy egész számot, amely egy nap kezdete óta eltelt másodperceket jelenti.

Számítsd ki:

- hány óra;
- hány perc;
- hány másodperc

telt el.

---

## 17. Kamatszámítás

Kérd be:

- a kezdő tőkét;
- az éves kamatlábat;
- az évek számát.

Számítsd ki az egyszerű kamatozás esetén a végösszeget.

---

## 18. BMI kiszámítása

Kérd be:

- a testtömeget kilogrammban;
- a testmagasságot méterben.

Számítsd ki a BMI értékét a következő képlettel:

```text
BMI = testsúly / magasság²
```

---

## 19. Zsebpénz számítása

Kérd be egy tanuló heti zsebpénzét.

Számítsd ki:

- a havi zsebpénzét 4 héttel számolva;
- az éves zsebpénzét 52 héttel számolva;
- az egy napra jutó átlagos összeget.

---

## 20. Egyszerű számológép

Készíts egyszerű számológépet.

A program kérjen be:

- két számot;
- egy műveleti jelet (`+`, `-`, `*`, `/`, `%`).

A program végezze el a kiválasztott műveletet, és írja ki az eredményt.

Kezeld külön azt az esetet is, amikor a felhasználó `0`-val szeretne osztani.
