# Milyen `összehasonlító operátorok` léteznek `C#` esetén?

# Logikai operátorok C#-ban

A **logikai operátorok** segítségével `bool` értékeket (`true` és `false`) kapcsolhatunk össze, illetve módosíthatjuk a feltételek logikai értékét.

Legfontosabb logikai operátorok:

| Operátor | Megnevezés   | Jelentés                        |
| -------- | ------------ | ------------------------------- |
| `&&`     | logikai ÉS   | mindkét feltétel igaz           |
| `\|\|`   | logikai VAGY | legalább az egyik feltétel igaz |
| `!`      | logikai NEM  | megfordítja az értéket          |
| `&`      | logikai ÉS   | mindkét operandust kiértékeli   |
| `\|`     | logikai VAGY | mindkét operandust kiértékeli   |
| `^`      | logikai XOR  | pontosan az egyik feltétel igaz |

A mindennapi programozásban elsősorban a **`&&`, `||` és `!`** operátorokkal találkozunk.

---

# 1. Logikai ÉS – `&&`

A `&&` akkor ad `true` eredményt, ha **mindkét feltétel igaz**.

Például:

```csharp
int eletkor = 25;

bool eredmeny = eletkor >= 18 && eletkor <= 65;
```

Mindkét feltétel igaz:

```text
25 >= 18 → true
25 <= 65 → true
```

ezért:

```text
true && true → true
```

Az `eredmeny` értéke `true`.

### Igazságtábla

| A       | B       | `A && B` |
| ------- | ------- | -------- |
| `false` | `false` | `false`  |
| `false` | `true`  | `false`  |
| `true`  | `false` | `false`  |
| `true`  | `true`  | `true`   |

**Csak akkor igaz, ha mindkettő igaz.**

---

# 2. Logikai VAGY – `||`

A `||` akkor ad `true` eredményt, ha **legalább az egyik feltétel igaz**.

```csharp
int nap = 6;

bool hetvege = nap == 6 || nap == 7;
```

Ha `nap` értéke `6`:

```text
nap == 6 → true
nap == 7 → false
```

ezért:

```text
true || false → true
```

### Igazságtábla

| A       | B       | A `\|\|` B |
| ------- | ------- | ---------- |
| `false` | `false` | `false`    |
| `false` | `true`  | `true`     |
| `true`  | `false` | `true`     |
| `true`  | `true`  | `true`     |

**Csak akkor hamis, ha mindkettő hamis.**

---

# 3. Logikai NEM – `!`

A `!` operátor megfordítja egy `bool` értékét.

```csharp
bool igaz = true;

bool eredmeny = !igaz;
```

Ekkor:

```text
!true → false
```

Másik példa:

```csharp
bool hamis = false;

Console.WriteLine(!hamis);
```

Eredmény:

```text
true
```

### Igazságtábla

| A       | `!A`    |
| ------- | ------- |
| `false` | `true`  |
| `true`  | `false` |

---

# 4. Logikai ÉS – `&`

A `&` operátor `bool` operandusokkal logikai ÉS műveletet is végezhet:

```csharp
bool a = true;
bool b = false;

bool eredmeny = a & b;
```

Eredmény:

```text
false
```

A legfontosabb különbség a `&&` és a `&` között a **kiértékelés módja**.

A `&&` használatakor a C# alkalmazhat **rövidzáras kiértékelést**.

---

# 5. Rövidzáras kiértékelés – `&&`

Nézzük:

```csharp
bool a = false;
bool b = true;

bool eredmeny = a && b;
```

Mivel `a` már `false`, a teljes kifejezés csak `false` lehet.

Ezért a C#-nak nem szükséges kiértékelnie a `b` oldalt.

Ez a **short-circuit evaluation**, vagyis rövidzáras kiértékelés.

Például:

```csharp
if (szam != 0 && 100 / szam > 5)
{
    Console.WriteLine("...");
}
```

Ha `szam` értéke `0`, akkor a második feltétel nem kerül kiértékelésre, így elkerülhető a nullával való osztás.

---

# 6. `&` és `&&` különbsége

A következő két operátor tehát nem teljesen ugyanaz:

```text
&& → rövidzáras logikai ÉS
&  → mindkét operandust kiértékeli
```

Például:

```csharp
bool eredmeny = false && Valami();
```

esetén a `Valami()` nem feltétlenül kerül meghívásra.

Viszont:

```csharp
bool eredmeny = false & Valami();
```

esetén a `Valami()` kiértékelése megtörténik.

Ezért feltételek kombinálásakor általában a **`&&` az ajánlott**.

---

# 7. Logikai VAGY – `|`

A `|` operátor `bool` operandusokkal logikai VAGY műveletet is végez:

```csharp
bool a = true;
bool b = false;

bool eredmeny = a | b;
```

Eredmény:

```text
true
```

A `||`-hoz hasonlóan:

```text
|| → rövidzáras logikai VAGY
|  → mindkét operandust kiértékeli
```

---

# 8. Rövidzáras VAGY – `||`

Ha a `||` bal oldala már `true`, akkor a teljes kifejezés biztosan `true`.

Ezért a jobb oldalt a C# nem feltétlenül értékeli ki.

Például:

```csharp
bool a = true;

if (a || Valami())
{
    Console.WriteLine("Igaz");
}
```

A `Valami()` meghívására nincs szükség a feltétel eldöntéséhez.

---

# 9. XOR – `^`

A `^` logikai XOR művelet esetén akkor ad `true` eredményt, ha **pontosan az egyik operandus igaz**.

```csharp
bool a = true;
bool b = false;

bool eredmeny = a ^ b;
```

Eredmény:

```text
true
```

### Igazságtábla

| A       | B       | `A ^ B` |
| ------- | ------- | ------- |
| `false` | `false` | `false` |
| `false` | `true`  | `true`  |
| `true`  | `false` | `true`  |
| `true`  | `true`  | `false` |

Tehát:

**XOR → pontosan az egyik legyen igaz.**

---

# 10. A `^` kétféle szerepe

A `^` operátor nemcsak `bool` értékeknél használható.

Egész számoknál **bitenkénti XOR** műveletet jelent:

```csharp
int eredmeny = 5 ^ 3;
```

Itt nem logikai XOR-ról van szó, hanem bitenkénti műveletről.

Ezért a `^` jelentése az operandusok típusától függ:

```text
bool → logikai XOR
egész szám → bitenkénti XOR
```

---

# 11. Több logikai operátor kombinálása

A logikai operátorokat egymással is kombinálhatjuk:

```csharp
int eletkor = 25;
bool vanJogositvany = true;

if (eletkor >= 18 && vanJogositvany)
{
    Console.WriteLine("Vezethet.");
}
```

Itt:

```text
eletkor >= 18
```

és:

```text
vanJogositvany
```

is `true`, ezért az `&&` eredménye is `true`.

---

# 12. Zárójelek használata

Összetett logikai feltételeknél érdemes zárójeleket használni.

Például:

```csharp
if ((eletkor >= 18 && vanJogositvany) || kulonEngedely)
{
    Console.WriteLine("Engedélyezett.");
}
```

A zárójelek egyértelművé teszik, hogy mely feltételeket szeretnénk együtt kezelni.

---

# 13. Logikai operátorok precedenciája

Egyszerűsítve a sorrend:

```text
!
&&
||
```

Tehát:

```csharp
!a && b || c
```

értelmezése:

```text
((!a) && b) || c
```

Ennek ellenére összetett kifejezéseknél célszerű zárójeleket használni:

```csharp
(!a && b) || c
```

Ez sokkal könnyebben olvasható.

---

# 14. Logikai operátorok `if` utasításban

Egy tipikus példa:

```csharp
int eletkor = 25;
bool diak = true;

if (eletkor < 30 && diak)
{
    Console.WriteLine("Jár a kedvezmény.");
}
```

Itt két feltételnek kell teljesülnie:

1. az életkor legyen 30 év alatt;
2. a személy legyen diák.

---

# 15. `||` használata több lehetőség esetén

Ha több lehetőség közül bármelyik elfogadható:

```csharp
char valasz = 'i';

if (valasz == 'i' || valasz == 'I')
{
    Console.WriteLine("Igen.");
}
```

Itt elegendő, ha az egyik feltétel igaz.

---

# 16. `!` használata feltétel megfordítására

Például:

```csharp
bool bejelentkezve = false;

if (!bejelentkezve)
{
    Console.WriteLine("A felhasználó nincs bejelentkezve.");
}
```

A:

```csharp
!bejelentkezve
```

jelentése:

```text
nem bejelentkezve
```

---

# 17. A legfontosabb három

Kezdőként elsősorban ezt a három operátort érdemes megtanulni:

```text
&&    ÉS
||    VAGY
!     NEM
```

Ezekkel a legtöbb hétköznapi logikai feltétel megfogalmazható.

---

# 18. Összefoglaló táblázat

| Operátor | Név          | Igaz eredmény                                 |
| -------- | ------------ | --------------------------------------------- |
| `&&`     | logikai ÉS   | mindkettő igaz                                |
| `\|\|`   | logikai VAGY | legalább az egyik igaz                        |
| `!`      | logikai NEM  | megfordítja az értéket                        |
| `&`      | logikai ÉS   | mindkettő igaz; mindkettőt kiértékeli         |
| `\|`     | logikai VAGY | legalább az egyik igaz; mindkettőt kiértékeli |
| `^`      | XOR          | pontosan az egyik igaz                        |

A **`&&`, `||`, `!`** a legfontosabbak a mindennapi feltételkezelésben.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Két feltétel teljesülése

Kérd be egy személy életkorát és azt, hogy rendelkezik-e jogosítvánnyal.

A személy akkor vezethet, ha:

- legalább 18 éves;
- és rendelkezik jogosítvánnyal.

Használd a `&&` operátort.

---

## 2. Hétvége vizsgálata

Kérj be egy napot jelölő számot `1–7` között.

A program döntse el, hogy szombat vagy vasárnap van-e.

Használd a `||` operátort.

---

## 3. Negatív szám

Kérj be egy számot.

A `!` operátor segítségével vizsgáld meg, hogy **nem pozitív-e**.

---

## 4. Tartományvizsgálat

Kérj be egy egész számot.

Vizsgáld meg, hogy a szám `10` és `50` között van-e úgy, hogy mindkét határérték számít.

Használd a `&&` operátort.

---

## 5. Kedvezmény

Kérd be:

- az életkort;
- azt, hogy diák-e.

Kedvezményt kapjon, ha:

- 18 év alatti;
- **vagy** diák.

Használd a `||` operátort.

---

## 6. Belépés ellenőrzése

Legyen két `bool` változó:

```text
felhasznalonevHelyes
jelszoHelyes
```

A felhasználó akkor léphet be, ha mindkettő igaz.

Használd a `&&` operátort.

---

## 7. Hétköznap vagy hétvége

Kérj be egy számot `1–7` között.

A program állapítsa meg, hogy:

- hétköznap;
- vagy hétvége.

Használd a `||` operátort a hétvége meghatározására.

---

## 8. Páros és pozitív

Kérj be egy egész számot.

Vizsgáld meg, hogy a szám:

- pozitív;
- és páros-e.

Használd a `&&` operátort.

---

## 9. Nem nulla

Kérj be egy számot.

A `!` és egy összehasonlító operátor segítségével vizsgáld meg, hogy a szám nem nulla-e.

---

## 10. XOR gyakorlása

Hozz létre két `bool` változót.

Vizsgáld meg a `^` operátorral, hogy **pontosan az egyik** érték `true`-e.

Próbáld ki mind a négy lehetséges kombinációt.

---

## 11. Többszörös feltétel

Kérd be:

- az életkort;
- a jövedelmet;
- a diák státuszt.

A kedvezmény akkor járjon, ha:

- a személy 25 év alatti **és** diák;
- **vagy** a jövedelme egy meghatározott érték alatt van.

Használj `&&` és `||` operátorokat.

---

## 12. Hőmérséklet

Kérj be egy hőmérsékletet.

Vizsgáld meg, hogy:

```text
-10 ≤ hőmérséklet ≤ 30
```

teljesül-e.

Használd a `&&` operátort.

---

## 13. Számvizsgálat

Kérj be egy egész számot.

Írd ki, hogy a szám:

- pozitív és páros;
- pozitív és páratlan;
- vagy nem pozitív.

Használj több logikai operátort.

---

## 14. Belépési rendszer

Készíts három `bool` változót:

```text
admin
aktivFelhasznalo
tiltva
```

A felhasználó akkor léphet be, ha:

- admin **vagy** aktív felhasználó;
- és nincs letiltva.

---

## 15. Vizsgára bocsátás

Kérd be:

- a hiányzások számát;
- a dolgozat eredményét.

A tanuló akkor bocsátható vizsgára, ha:

- legfeljebb 10 hiányzása van;
- és a dolgozat eredménye legalább 50%.

---

## 16. Érvényes életkor

Kérj be egy életkort.

Vizsgáld meg, hogy az életkor:

- legalább 0;
- és legfeljebb 120.

Használd a `&&` operátort.

---

## 17. Három lehetőség

Kérj be egy karaktert.

A program fogadja el az alábbiakat:

```text
i
I
y
```

Ha bármelyik igaz, írja ki:

```text
Igen.
```

Használj `||` operátort.

---

## 18. Nem jogosult

Legyen egy `jogosult` nevű `bool` változó.

Ha a felhasználó **nem jogosult**, írja ki:

```text
A felhasználó nem jogosult.
```

Használd a `!` operátort.

---

## 19. Egyszerű beléptető rendszer

Kérd be:

- a felhasználónevet;
- a jelszót.

A belépés csak akkor legyen sikeres, ha:

- a felhasználónév helyes;
- és a jelszó helyes;
- és a felhasználó nincs letiltva.

Használj `&&`, `!` és `==` operátorokat.

---

## 20. Komplex feltétel

Készíts programot, amely eldönti, hogy egy személy jogosult-e egy speciális kedvezményre.

A kedvezmény akkor járjon, ha:

- 18 év alatti és diák;
- **vagy** 65 év feletti;
- de **nem** letiltott.

A programban használd mindhárom alapvető logikai operátort:

```text
&&
||
!
```

Ügyelj a **zárójelek megfelelő használatára**.
