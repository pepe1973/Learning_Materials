# Milyen `összehasonlító operátorok` léteznek `C#` esetén?

# Összehasonlító operátorok C#-ban

Az **összehasonlító operátorok** segítségével két értéket hasonlíthatunk össze. Az összehasonlítás eredménye általában egy **`bool` érték**, vagyis:

```text
true
```

vagy

```text
false
```

A C# legfontosabb összehasonlító operátorai:

| Operátor | Jelentése            | Példa    | Eredmény |
| -------- | -------------------- | -------- | -------- |
| `==`     | egyenlő              | `5 == 5` | `true`   |
| `!=`     | nem egyenlő          | `5 != 3` | `true`   |
| `>`      | nagyobb              | `5 > 3`  | `true`   |
| `<`      | kisebb               | `5 < 3`  | `false`  |
| `>=`     | nagyobb vagy egyenlő | `5 >= 5` | `true`   |
| `<=`     | kisebb vagy egyenlő  | `5 <= 3` | `false`  |

Ezeket nagyon gyakran használjuk például **`if` feltételekben és ciklusokban**.

---

# 1. Egyenlőség – `==`

A `==` operátor azt vizsgálja, hogy két érték egyenlő-e.

```csharp
int a = 10;
int b = 10;

bool eredmeny = a == b;

Console.WriteLine(eredmeny);
```

Eredmény:

```text
true
```

Ha:

```csharp
int a = 10;
int b = 20;
```

akkor:

```csharp
a == b
```

eredménye:

```text
false
```

### Fontos!

Az `=` és a `==` nem ugyanaz:

```csharp
int x = 10;    // értékadás

x == 10        // összehasonlítás
```

Tehát:

```text
=   → értékadás
==  → egyenlőség vizsgálata
```

---

# 2. Nem egyenlő – `!=`

A `!=` azt vizsgálja, hogy két érték **különbözik-e**.

```csharp
int a = 10;
int b = 20;

bool eredmeny = a != b;
```

Az eredmény:

```text
true
```

Mivel `10` nem egyenlő `20`-szal.

Ha:

```csharp
int a = 10;
int b = 10;

bool eredmeny = a != b;
```

akkor:

```text
false
```

---

# 3. Nagyobb – `>`

A `>` azt vizsgálja, hogy a bal oldali érték **nagyobb-e**, mint a jobb oldali.

```csharp
int a = 10;
int b = 5;

bool eredmeny = a > b;
```

Eredmény:

```text
true
```

Mert:

```text
10 > 5
```

---

# 4. Kisebb – `<`

A `<` azt vizsgálja, hogy a bal oldali érték **kisebb-e**, mint a jobb oldali.

```csharp
int a = 5;
int b = 10;

bool eredmeny = a < b;
```

Eredmény:

```text
true
```

---

# 5. Nagyobb vagy egyenlő – `>=`

A `>=` akkor ad `true` értéket, ha a bal oldali érték:

- nagyobb a jobb oldalinál, **vagy**
- egyenlő vele.

Például:

```csharp
int a = 10;

Console.WriteLine(a >= 5);
Console.WriteLine(a >= 10);
Console.WriteLine(a >= 20);
```

Eredmény:

```text
true
true
false
```

---

# 6. Kisebb vagy egyenlő – `<=`

A `<=` akkor ad `true` értéket, ha a bal oldali érték:

- kisebb a jobb oldalinál, **vagy**
- egyenlő vele.

Például:

```csharp
int a = 10;

Console.WriteLine(a <= 20);
Console.WriteLine(a <= 10);
Console.WriteLine(a <= 5);
```

Eredmény:

```text
true
true
false
```

---

# 7. Összehasonlítás `if` utasításban

Az összehasonlító operátorokat nagyon gyakran használjuk feltételekben.

```csharp
int eletkor = 20;

if (eletkor >= 18)
{
    Console.WriteLine("Nagykorú.");
}
```

A feltétel:

```csharp
eletkor >= 18
```

egy `bool` értéket eredményez.

Ebben az esetben:

```text
20 >= 18
```

ezért az eredmény `true`.

---

# 8. Több érték összehasonlítása

Például eldönthetjük, hogy egy szám egy adott tartományban található-e.

```csharp
int szam = 15;

if (szam >= 10 && szam <= 20)
{
    Console.WriteLine("A szám 10 és 20 között van.");
}
```

Itt két összehasonlítás történik:

```text
szam >= 10
szam <= 20
```

A `&&` logikai operátor biztosítja, hogy **mindkét feltételnek igaznak kell lennie**.

---

# 9. Szövegek összehasonlítása

A `==` és `!=` operátorok szövegek összehasonlítására is használhatók.

```csharp
string nev = "Péter";

if (nev == "Péter")
{
    Console.WriteLine("A név Péter.");
}
```

Itt a két `string` tartalmát hasonlítjuk össze.

Fontos azonban, hogy összetettebb szöveg-összehasonlításoknál, például kis- és nagybetűk figyelmen kívül hagyásakor, érdemes a `string.Equals()` metódust és megfelelő `StringComparison` beállítást használni.

Például:

```csharp
string a = "Péter";
string b = "péter";

bool azonos = string.Equals(
    a,
    b,
    StringComparison.OrdinalIgnoreCase
);
```

---

# 10. Karakterek összehasonlítása

A `char` típusú értékek is összehasonlíthatók.

```csharp
char a = 'A';
char b = 'B';

Console.WriteLine(a < b);
```

Az eredmény:

```text
true
```

A karakterek mögött numerikus Unicode-kódpontok állnak, ezért ilyen összehasonlítások lehetségesek.

---

# 11. Lebegőpontos számok összehasonlítása

`double` és `float` értékeknél óvatosnak kell lenni a közvetlen `==` használatával.

Például:

```csharp
double a = 0.1 + 0.2;
double b = 0.3;

Console.WriteLine(a == b);
```

Nem feltétlenül kapunk `true` eredményt.

Ennek oka, hogy a lebegőpontos számok bináris ábrázolása miatt bizonyos tizedes törtek nem ábrázolhatók pontosan.

Ilyenkor gyakran **tűréshatárral** érdemes összehasonlítani:

```csharp
double kulonbseg = Math.Abs(a - b);

if (kulonbseg < 0.000001)
{
    Console.WriteLine("A két érték gyakorlatilag azonos.");
}
```

---

# 12. Az összehasonlító operátorok eredménye

Az összehasonlító operátorok eredménye `bool`.

Például:

```csharp
int a = 10;
int b = 20;

bool eredmeny = a < b;
```

Az `eredmeny` értéke:

```text
true
```

Ezért az összehasonlításokat közvetlenül is használhatjuk:

```csharp
if (a < b)
{
    Console.WriteLine("a kisebb b-nél.");
}
```

---

# 13. Összehasonlító operátorok és logikai operátorok

Az összehasonlító operátorokkal egyetlen feltételt hozhatunk létre, a logikai operátorokkal pedig ezeket kombinálhatjuk.

Például:

```csharp
int eletkor = 25;

if (eletkor >= 18 && eletkor <= 65)
{
    Console.WriteLine("Az életkor a megadott tartományban van.");
}
```

Itt:

```text
eletkor >= 18
```

és:

```text
eletkor <= 65
```

összehasonlítások, míg:

```text
&&
```

logikai ÉS operátor.

---

# 14. Összehasonlítás és feltételes operátor

Az összehasonlítás eredményét a feltételes (`?:`) operátorban is használhatjuk:

```csharp
int eletkor = 20;

string eredmeny = eletkor >= 18
    ? "Nagykorú"
    : "Kiskorú";
```

A `eletkor >= 18` összehasonlítás eredménye dönti el, melyik szöveget kapja az `eredmeny`.

---

# 15. A hat összehasonlító operátor

Érdemes ezt a hat operátort biztosan megtanulni:

```text
==    egyenlő
!=    nem egyenlő
>     nagyobb
<     kisebb
>=    nagyobb vagy egyenlő
<=    kisebb vagy egyenlő
```

Például, ha:

```text
a = 10
b = 20
```

akkor:

| Kifejezés | Eredmény |
| --------- | -------- |
| `a == b`  | `false`  |
| `a != b`  | `true`   |
| `a > b`   | `false`  |
| `a < b`   | `true`   |
| `a >= b`  | `false`  |
| `a <= b`  | `true`   |

---

# 16. Fontos megjegyzés: referencia típusok

Referencia típusoknál a `==` jelentése az adott típus implementációjától függhet.

A `string` például speciálisan kezeli az egyenlőségvizsgálatot, ezért:

```csharp
string a = "alma";
string b = "alma";

Console.WriteLine(a == b);
```

`true` eredményt ad.

Saját osztályoknál viszont az egyenlőség kezelése eltérhet, és szükség lehet az `Equals()`, illetve a `IEquatable<T>` megfelelő használatára.

Ez egy későbbi, **objektumorientált programozási** témakör.

---

# Összefoglalás

A C# összehasonlító operátorai:

```text
==    egyenlő
!=    nem egyenlő
>     nagyobb
<     kisebb
>=    nagyobb vagy egyenlő
<=    kisebb vagy egyenlő
```

Ezek használatával általában egy `bool` eredményt kapunk:

```csharp
int a = 10;
int b = 20;

bool eredmeny = a < b;
```

Az `eredmeny` értéke:

```text
true
```

Az összehasonlító operátorok ezért a **feltételes utasítások (`if`, `else`), ciklusok (`while`, `for`) és logikai kifejezések** egyik legfontosabb építőelemei.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Két szám összehasonlítása

Kérj be két egész számot.

Írd ki, hogy:

- egyenlők-e;
- melyik a nagyobb;
- melyik a kisebb.

---

## 2. Pozitív, negatív vagy nulla

Kérj be egy egész számot.

Összehasonlító operátorok segítségével döntsd el, hogy:

- pozitív;
- negatív;
- vagy nulla.

---

## 3. Nagykorúság vizsgálata

Kérd be a felhasználó életkorát.

Ha legalább `18`, írd ki:

```text
Nagykorú.
```

Egyébként:

```text
Kiskorú.
```

---

## 4. Páros szám

Kérj be egy egész számot.

A `%` és az összehasonlító operátor segítségével döntsd el, hogy páros vagy páratlan.

---

## 5. Egyenlő számok

Kérj be két számot.

A `==` operátor segítségével vizsgáld meg, hogy azonosak-e.

---

## 6. Nem egyenlő

Kérj be két számot.

A `!=` operátor segítségével állapítsd meg, hogy különböznek-e.

---

## 7. Három szám közül a legnagyobb

Kérj be három egész számot.

Összehasonlító operátorok segítségével határozd meg a legnagyobb értéket.

---

## 8. Három szám közül a legkisebb

Kérj be három egész számot.

Határozd meg a legkisebb értéket.

---

## 9. Tartományvizsgálat

Kérj be egy számot.

Vizsgáld meg, hogy a szám `10` és `100` közé esik-e.

A `10` és `100` értékeket is tekintsd a tartomány részének.

---

## 10. Vizsgajegy

Kérj be egy egész számot `1` és `5` között.

Vizsgáld meg összehasonlító operátorok segítségével, hogy a tanuló:

- elégtelen;
- elégséges;
- közepes;
- jó;
- jeles

osztályzatot kapott-e.

---

## 11. Jelszó ellenőrzése

Hozz létre egy előre megadott jelszót.

Kérd be a felhasználó által megadott jelszót.

`==` segítségével ellenőrizd, hogy a két szöveg megegyezik-e.

---

## 12. Belépési korhatár

Kérd be a felhasználó életkorát.

Vizsgáld meg, hogy betöltötte-e a `16` éves kort.

Írd ki az eredményt.

---

## 13. Hőmérséklet

Kérj be egy hőmérsékletet.

Írd ki:

- `0` alatt: **Fagyos idő**
- `0` és `20` között: **Hűvös idő**
- `20` felett: **Meleg idő**

---

## 14. Számjegy vizsgálata

Kérj be egy egész számot.

Vizsgáld meg, hogy az érték egyjegyű, kétjegyű vagy háromjegyű szám-e.

---

## 15. Életkor tartomány

Kérd be egy személy életkorát.

Vizsgáld meg, hogy az életkor:

```text
18 ≤ életkor ≤ 65
```

tartományba esik-e.

---

## 16. Két szöveg összehasonlítása

Kérj be két szöveget.

Vizsgáld meg a `==` segítségével, hogy teljesen azonosak-e.

Írd ki az eredményt.

---

## 17. Minimum és maximum

Kérj be két `double` értéket.

Határozd meg összehasonlító operátorok segítségével:

- a kisebbiket;
- a nagyobbikat.

---

## 18. Vásárlási kedvezmény

Kérd be egy termék árát.

Ha az ár legalább `50000` Ft, adj `10%` kedvezményt.

Ha ennél kevesebb, ne adj kedvezményt.

---

## 19. Belépőjegy

Kérd be a látogató életkorát.

A szabályok:

- `6` év alatt ingyenes;
- `6–17` év között gyermekjegy;
- `18` éves kortól felnőttjegy.

Az összehasonlító operátorok segítségével döntsd el, melyik kategóriába tartozik.

---

## 20. Számkitaláló játék

A program tartalmazzon egy előre meghatározott titkos számot.

Kérj be egy tippet a felhasználótól.

A program írja ki:

- **„A keresett szám nagyobb.”**, ha a tipp kisebb;
- **„A keresett szám kisebb.”**, ha a tipp nagyobb;
- **„Eltaláltad!”**, ha a két szám egyenlő.

Használd a `<`, `>` és `==` operátorokat.
