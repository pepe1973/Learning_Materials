# Mit lehet tudni az `if vezérlési szerkezetről` `C#` esetén?

# Az `if` vezérlési szerkezet C#-ban

Az `if` a C# egyik legalapvetőbb **vezérlési szerkezete**. Segítségével a program egy feltétel teljesülése alapján különböző utasításokat tud végrehajtani.

Egyszerűen:

> **Ha a feltétel igaz, hajtsd végre a hozzá tartozó kódot.**

Az `if` feltétele mindig egy `bool` értéket eredményező kifejezés.

---

## 1. Az `if` alapvető szintaxisa

```csharp
if (feltétel)
{
    // végrehajtandó utasítások
}
```

Például:

```csharp
int eletkor = 20;

if (eletkor >= 18)
{
    Console.WriteLine("Nagykorú.");
}
```

Mivel:

```text
20 >= 18
```

eredménye `true`, ezért a program végrehajtja a `Console.WriteLine()` utasítást.

---

# 2. Az `if` működése

Az `if` működését három lépésben lehet elképzelni:

```text
        Feltétel
           │
       ┌───▼───┐
       │ true? │
       └───┬───┘
        igen│
           ▼
    Utasítások végrehajtása
```

Ha a feltétel `false`, az `if` törzsét a program átugorja.

Például:

```csharp
int szam = 5;

if (szam > 10)
{
    Console.WriteLine("A szám nagyobb, mint 10.");
}

Console.WriteLine("Program vége.");
```

A `szam > 10` feltétel hamis, ezért csak:

```text
Program vége.
```

jelenik meg.

---

# 3. Az `if` feltétele

Az `if` zárójelében **`bool` értéket eredményező kifejezésnek** kell szerepelnie.

Például:

```csharp
int szam = 10;

if (szam == 10)
{
    Console.WriteLine("A szám 10.");
}
```

A:

```csharp
szam == 10
```

kifejezés eredménye `true` vagy `false`.

Használhatunk összehasonlító operátorokat is:

```text
==    egyenlő
!=    nem egyenlő
>     nagyobb
<     kisebb
>=    nagyobb vagy egyenlő
<=    kisebb vagy egyenlő
```

---

# 4. `if` és `bool` változó

Nem szükséges közvetlenül összehasonlítást írni.

Használhatunk `bool` változót is:

```csharp
bool bejelentkezve = true;

if (bejelentkezve)
{
    Console.WriteLine("A felhasználó be van jelentkezve.");
}
```

Mivel `bejelentkezve` értéke `true`, a blokk végrehajtódik.

---

# 5. Az `else` ág

Gyakran nemcsak azt szeretnénk meghatározni, mi történjen igaz feltétel esetén, hanem azt is, hogy mi történjen akkor, ha a feltétel hamis.

Erre használható az `else`.

```csharp
if (feltétel)
{
    // ha true
}
else
{
    // ha false
}
```

Például:

```csharp
int eletkor = 16;

if (eletkor >= 18)
{
    Console.WriteLine("Nagykorú.");
}
else
{
    Console.WriteLine("Kiskorú.");
}
```

Mivel `16 >= 18` hamis, az `else` ág fut le.

---

# 6. `if`–`else` működése

A szerkezet:

```text
             Feltétel
                │
          ┌─────┴─────┐
        true         false
         │              │
         ▼              ▼
       if ág         else ág
```

**Pontosan az egyik ág hajtódik végre.**

---

# 7. Több feltétel – `else if`

Ha több lehetőséget szeretnénk kezelni, használhatunk `else if` ágakat.

```csharp
if (feltetel1)
{
    // 1. eset
}
else if (feltetel2)
{
    // 2. eset
}
else if (feltetel3)
{
    // 3. eset
}
else
{
    // egyik feltétel sem teljesült
}
```

Például egy osztályzat esetén:

```csharp
int jegy = 4;

if (jegy == 5)
{
    Console.WriteLine("Jeles");
}
else if (jegy == 4)
{
    Console.WriteLine("Jó");
}
else if (jegy == 3)
{
    Console.WriteLine("Közepes");
}
else if (jegy == 2)
{
    Console.WriteLine("Elégséges");
}
else
{
    Console.WriteLine("Elégtelen");
}
```

---

# 8. Az `else if` sorrendje fontos

Az `if`–`else if` szerkezetnél a program **felülről lefelé** vizsgálja a feltételeket.

Amint talál egy igaz feltételt, végrehajtja annak törzsét, majd kilép a teljes `if`–`else if`–`else` szerkezetből.

Például:

```csharp
int szam = 15;

if (szam > 0)
{
    Console.WriteLine("Pozitív.");
}
else if (szam > 10)
{
    Console.WriteLine("10-nél nagyobb.");
}
```

Az első feltétel már igaz:

```text
15 > 0
```

ezért a második feltételt már nem vizsgálja.

Ezért a feltételek sorrendje nagyon fontos.

---

# 9. Több feltétel `&&` segítségével

Az `if` feltételében logikai operátorokat is használhatunk.

Például:

```csharp
int eletkor = 25;

if (eletkor >= 18 && eletkor <= 65)
{
    Console.WriteLine("Az életkor a megadott tartományban van.");
}
```

Itt **mindkét feltételnek igaznak kell lennie**.

---

# 10. Több feltétel `||` segítségével

A `||` esetén elegendő, ha legalább az egyik feltétel igaz.

```csharp
int nap = 6;

if (nap == 6 || nap == 7)
{
    Console.WriteLine("Hétvége.");
}
```

Ha `nap` értéke `6`, akkor:

```text
nap == 6 → true
nap == 7 → false
```

A teljes feltétel:

```text
true || false → true
```

---

# 11. A `!` használata

A logikai NEM operátorral megfordíthatjuk egy `bool` értékét.

```csharp
bool bejelentkezve = false;

if (!bejelentkezve)
{
    Console.WriteLine("Kérjük, jelentkezzen be!");
}
```

Mivel:

```text
!false → true
```

az `if` törzse végrehajtódik.

---

# 12. Beágyazott `if`

Egy `if` szerkezeten belül is lehet újabb `if`.

```csharp
int eletkor = 25;
bool vanJogositvany = true;

if (eletkor >= 18)
{
    if (vanJogositvany)
    {
        Console.WriteLine("Vezethet.");
    }
}
```

Ez működik, de egyszerűbb lehet egyetlen összetett feltétellel:

```csharp
if (eletkor >= 18 && vanJogositvany)
{
    Console.WriteLine("Vezethet.");
}
```

Ezért nem érdemes szükségtelenül sok egymásba ágyazott `if`-et használni.

---

# 13. Több utasítás az `if` törzsében

Az `if` után álló blokkban több utasítás is lehet:

```csharp
if (eletkor >= 18)
{
    Console.WriteLine("Nagykorú.");
    Console.WriteLine("Beléphet.");
    Console.WriteLine("Szavazhat.");
}
```

Mindhárom utasítás végrehajtódik, ha a feltétel igaz.

---

# 14. Kapcsos zárójelek

Ha több utasítást szeretnénk az `if`-hez kapcsolni, kapcsos zárójelet kell használni:

```csharp
if (szam > 0)
{
    Console.WriteLine("Pozitív.");
    Console.WriteLine("A szám nagyobb nullánál.");
}
```

Egyetlen utasítás esetén a kapcsos zárójel technikailag elhagyható:

```csharp
if (szam > 0)
    Console.WriteLine("Pozitív.");
```

A gyakorlatban azonban **célszerű mindig használni a kapcsos zárójeleket**, mert így áttekinthetőbb és kevésbé hibalehetős a kód.

---

# 15. Az `if` és az értékadás különbsége

Nagyon gyakori kezdő hiba az `=` és `==` összekeverése.

### Értékadás:

```csharp
int szam = 10;
```

### Összehasonlítás:

```csharp
if (szam == 10)
{
    Console.WriteLine("10");
}
```

Tehát:

```text
=   → értékadás
==  → összehasonlítás
```

---

# 16. `if` és null-kezelés

Nullable értékekkel is használható:

```csharp
int? kor = 20;

if (kor.HasValue)
{
    Console.WriteLine($"Az életkor: {kor}");
}
```

Vagy:

```csharp
if (kor != null)
{
    Console.WriteLine($"Az életkor: {kor}");
}
```

Modern C#-ban használhatunk mintázatvizsgálatot is:

```csharp
if (kor is not null)
{
    Console.WriteLine($"Az életkor: {kor}");
}
```

---

# 17. `if` és mintázatvizsgálat

A modern C# egyik fontos képessége a **pattern matching**.

Például:

```csharp
object adat = 25;

if (adat is int szam)
{
    Console.WriteLine($"Egész szám: {szam}");
}
```

Az `if` itt nem egyszerű összehasonlítást végez, hanem azt vizsgálja, hogy az `adat` `int` típusú-e.

---

# 18. `if` és feltételes operátor `?:`

Egyszerű esetekben az `if` helyett használható a feltételes operátor:

```csharp
int eletkor = 20;

string eredmeny = eletkor >= 18
    ? "Nagykorú"
    : "Kiskorú";
```

Ez nagyjából ennek felel meg:

```csharp
string eredmeny;

if (eletkor >= 18)
{
    eredmeny = "Nagykorú";
}
else
{
    eredmeny = "Kiskorú";
}
```

Az `if` azonban sokkal alkalmasabb összetettebb műveletekhez.

---

# 19. Az `if` és a `switch` különbsége

Mindkettő vezérlési szerkezet, de más esetekben praktikusak.

### `if`

Akkor különösen hasznos, amikor **összetett feltételeket** vizsgálunk:

```csharp
if (eletkor >= 18 && vanJogositvany)
{
    // ...
}
```

### `switch`

Akkor lehet előnyös, amikor egy érték **több konkrét esetét** kezeljük:

```csharp
switch (nap)
{
    case 1:
        Console.WriteLine("Hétfő");
        break;

    case 2:
        Console.WriteLine("Kedd");
        break;
}
```

A `switch`-ről külön érdemes részletesen tanulni.

---

# 20. Az `if` általános felépítése

Egy összetettebb `if` szerkezet például így nézhet ki:

```csharp
if (feltetel1)
{
    // első eset
}
else if (feltetel2)
{
    // második eset
}
else if (feltetel3)
{
    // harmadik eset
}
else
{
    // egyik feltétel sem igaz
}
```

A végrehajtás logikája:

```text
feltétel1?
   │
   ├── igen → 1. blokk
   │
   └── nem
        ↓
     feltétel2?
        │
        ├── igen → 2. blokk
        │
        └── nem
             ↓
          feltétel3?
             │
             ├── igen → 3. blokk
             │
             └── nem → else blokk
```

---

# Összefoglalás

Az `if` segítségével a program **feltételes végrehajtást** tud megvalósítani.

Alapformája:

```csharp
if (feltétel)
{
    // utasítások
}
```

Az `else` segítségével kezelhetjük a hamis esetet:

```csharp
if (feltétel)
{
    // igaz
}
else
{
    // hamis
}
```

Több lehetőséghez:

```csharp
if (feltetel1)
{
    // ...
}
else if (feltetel2)
{
    // ...
}
else
{
    // ...
}
```

Az `if` feltételeiben gyakran használjuk:

```text
Összehasonlító operátorok:
==  !=  >  <  >=  <=

Logikai operátorok:
&&  ||  !
```

Az `if` tehát a programok egyik **legfontosabb vezérlési szerkezete**, amelyre később a ciklusok, a `switch` és az összetettebb vezérlési logikák tanulásakor is építeni fogunk.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Pozitív vagy negatív

Kérj be egy egész számot.

`if` segítségével döntsd el, hogy:

- pozitív;
- negatív;
- vagy nulla.

---

## 2. Páros vagy páratlan

Kérj be egy egész számot.

Az `if` és a `%` operátor segítségével döntsd el, hogy páros vagy páratlan.

---

## 3. Nagykorúság

Kérd be a felhasználó életkorát.

Ha legalább 18 éves, írd ki:

```text
Nagykorú.
```

Ellenkező esetben:

```text
Kiskorú.
```

---

## 4. Két szám közül a nagyobb

Kérj be két egész számot.

`if` segítségével határozd meg, melyik a nagyobb.

Kezeld azt az esetet is, amikor egyenlők.

---

## 5. Osztályzat

Kérj be egy jegyet `1–5` között.

Az `if`–`else if` szerkezet segítségével írd ki a hozzá tartozó szöveges értékelést:

```text
1 → elégtelen
2 → elégséges
3 → közepes
4 → jó
5 → jeles
```

---

## 6. Hőmérséklet

Kérj be egy hőmérsékletet.

A program írja ki:

- `0` alatt: **Fagy**
- `0–20`: **Hűvös**
- `20` felett: **Meleg**

---

## 7. Három szám legnagyobbika

Kérj be három egész számot.

`if` segítségével határozd meg a három szám közül a legnagyobbat.

---

## 8. Tartományvizsgálat

Kérj be egy egész számot.

Vizsgáld meg, hogy a szám `10` és `100` között található-e, beleértve a határértékeket is.

Használj `&&` operátort.

---

## 9. Jelszó ellenőrzése

Hozz létre egy előre megadott jelszót.

Kérd be a felhasználó jelszavát.

`if` segítségével döntsd el, hogy helyes-e.

---

## 10. Belépési rendszer

Kérd be:

- a felhasználónevet;
- a jelszót.

A belépés csak akkor legyen sikeres, ha mindkettő helyes.

Használj `&&` operátort.

---

## 11. Jogosítvány

Kérd be:

- az életkort;
- rendelkezik-e jogosítvánnyal.

A program írja ki, hogy vezethet-e.

A vezetés feltétele:

- legalább 18 éves;
- és van jogosítványa.

---

## 12. Kedvezmény

Kérd be a vásárló életkorát és azt, hogy diák-e.

A vásárló kedvezményt kap, ha:

- 18 év alatti;
- vagy diák.

---

## 13. Számjegy vizsgálata

Kérj be egy egész számot.

Döntsd el, hogy:

- egyjegyű;
- kétjegyű;
- háromjegyű;
- vagy háromnál több számjegyből áll.

---

## 14. Legkisebb érték

Kérj be három egész számot.

`if` segítségével határozd meg a legkisebb értéket.

---

## 15. Vizsgára bocsátás

Kérd be:

- a hiányzások számát;
- a dolgozat eredményét százalékban.

A tanuló akkor bocsátható vizsgára, ha:

- legfeljebb 10 hiányzása van;
- és legalább 50%-os eredményt ért el.

---

## 16. Érvényes életkor

Kérj be egy életkort.

Vizsgáld meg, hogy az érték:

```text
0 és 120
```

közé esik-e.

Ha nem, jelezd, hogy érvénytelen életkort adott meg a felhasználó.

---

## 17. Hétvége

Kérj be egy számot `1–7` között, ahol:

```text
1 → hétfő
2 → kedd
...
7 → vasárnap
```

`if` segítségével döntsd el, hogy hétvége van-e.

---

## 18. Egyszerű számkitaláló játék

A program tartalmazzon egy titkos számot.

Kérj be egy tippet.

A program jelezze:

- ha a tipp kisebb a titkos számnál;
- ha nagyobb;
- ha sikerült eltalálni.

---

## 19. Vásárlási kedvezmény

Kérd be egy vásárlás végösszegét.

A szabályok:

- `10 000 Ft` alatt nincs kedvezmény;
- `10 000–49 999 Ft` között 5%;
- `50 000 Ft` felett 10%.

Számítsd ki és írd ki a fizetendő összeget.

---

## 20. Komplex jogosultságvizsgálat

Készíts programot, amely három adatot kér be:

- életkor;
- diák státusz;
- van-e érvényes igazolványa.

A felhasználó akkor jogosult kedvezményre, ha:

- 18 év alatti és van érvényes igazolványa;
- **vagy** diák és van érvényes igazolványa;
- **vagy** 65 év feletti.

Az eredmény kiírását kizárólag `if`, `else if` és `else` segítségével oldd meg.
