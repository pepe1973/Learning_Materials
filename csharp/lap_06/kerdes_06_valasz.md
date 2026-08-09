# Mit értünk `reguláris kifejezés` alatt `C#` esetén?

A reguláris kifejezések (Regular Expressions, röviden **Regex**) segítségével C#-ban **szövegekben kereshetünk, mintákat ellenőrizhetünk, illetve szövegrészeket cserélhetünk vagy kinyerhetünk**.

# Reguláris kifejezések C# esetén

## 1. Mi a reguláris kifejezés?

A reguláris kifejezés egy **karakterekből és speciális szimbólumokból álló minta**, amely megadja, hogy milyen szöveget keresünk vagy milyen szöveget tekintünk érvényesnek.

Például:

```text
abc
```

azt jelenti, hogy pontosan az `abc` szöveget keressük.

Egy egyszerűbb minta:

```text
\d+
```

jelentése:

> egy vagy több számjegy.

Így például illeszkedik:

```text
123
42
2026
```

de nem illeszkedik:

```text
abc
12a
```

---

# 2. Mire használható a Regex?

A reguláris kifejezések leggyakoribb felhasználási területei:

- szöveg keresése;
- szöveg ellenőrzése;
- e-mail-címek vizsgálata;
- telefonszámok ellenőrzése;
- irányítószámok ellenőrzése;
- dátumformátumok ellenőrzése;
- számok keresése szövegben;
- szövegrészek kinyerése;
- szövegrészek cseréje;
- ismétlődő szóközök kezelése;
- bemeneti adatok formátumának ellenőrzése.

---

# 3. A Regex használata C#-ban

A reguláris kifejezésekhez a:

```csharp
System.Text.RegularExpressions
```

névteret használjuk.

Ezért általában:

```csharp
using System.Text.RegularExpressions;
```

szükséges.

A legfontosabb osztály:

```csharp
Regex
```

---

# 4. Az `IsMatch()` metódus

Az egyik legfontosabb Regex-metódus az `IsMatch()`.

Azt vizsgálja, hogy egy szöveg megfelel-e egy adott mintának.

```csharp
using System.Text.RegularExpressions;

string szoveg = "12345";

bool eredmeny = Regex.IsMatch(szoveg, @"^\d+$");

Console.WriteLine(eredmeny);
```

Eredmény:

```text
True
```

A minta:

```text
^\d+$
```

azt jelenti, hogy a teljes szöveg csak számjegyekből áll.

---

# 5. Miért van `@` a Regex-minta előtt?

C#-ban gyakran találkozunk ilyennel:

```csharp
@"^\d+$"
```

Az `@` egy **verbatim string literal**, vagyis egy olyan string, amelyben a backslash (`\`) nem működik hagyományos escape karakterként.

Regex esetén ez nagyon kényelmes.

Például:

```csharp
@"\d+"
```

helyett hagyományos C# stringgel:

```csharp
"\\d+"
```

kellene írni.

Ezért Regex esetén nagyon gyakori:

```csharp
@"\d+"
```

---

# 6. A Regex legfontosabb speciális karakterei

A reguláris kifejezések megtanulásának egyik legfontosabb része a metakarakterek megismerése.

## `.` – bármilyen karakter

A pont általában egy tetszőleges karaktert jelent.

```text
a.c
```

illeszkedik például:

```text
abc
a1c
a-c
```

de nem:

```text
ac
```

---

# 7. `\d` – számjegy

A:

```text
\d
```

egy számjegyet jelöl.

Például:

```text
\d\d\d
```

három számjegyet keres.

Illeszkedik:

```text
123
456
```

---

# 8. `\D` – nem számjegy

A:

```text
\D
```

egy olyan karaktert jelent, amely nem számjegy.

Például:

```text
\D+
```

egy vagy több nem számjegy karaktert keres.

---

# 9. `\w` – szókarakter

A:

```text
\w
```

szókaraktert jelöl.

Tipikusan:

- betűk;
- számjegyek;
- `_`

tartoznak ide.

Például:

```text
\w+
```

egy vagy több szókaraktert keres.

---

# 10. `\W` – nem szókarakter

A:

```text
\W
```

a `\w` ellentéte.

Nem szókaraktert keres.

Például ilyen lehet:

```text
!
?
.
-
```

---

# 11. `\s` – whitespace

A:

```text
\s
```

fehér karaktert jelenthet, például:

- szóköz;
- tabulátor;
- sortörés.

Például:

```text
\s+
```

egy vagy több whitespace karaktert keres.

---

# 12. `\S` – nem whitespace

A:

```text
\S
```

olyan karaktert jelöl, amely nem whitespace.

---

# 13. `+` – egy vagy több

A `+` azt jelenti:

> az előző elem legalább egyszer szerepel.

Például:

```text
\d+
```

illeszkedik:

```text
1
12
123
12345
```

---

# 14. `*` – nulla vagy több

A `*` azt jelenti:

> az előző elem nulla vagy több alkalommal szerepelhet.

Például:

```text
a*
```

illeszkedhet:

```text
""
"a"
"aa"
"aaa"
```

---

# 15. `?` – nulla vagy egy

A `?` azt jelenti:

> az előző elem nulla vagy egy alkalommal szerepelhet.

Például:

```text
colou?r
```

illeszkedhet:

```text
color
colour
```

---

# 16. `{n}` – pontos ismétlésszám

A kapcsos zárójelben megadhatjuk, hogy pontosan hányszor kell ismétlődnie az előző elemnek.

```text
\d{4}
```

Pontosan négy számjegyet keres.

Például:

```text
2026
1234
5678
```

illeszkedik.

---

# 17. `{n,m}` – minimum és maximum

```text
\d{2,4}
```

jelentése:

> legalább 2, legfeljebb 4 számjegy.

Illeszkedik például:

```text
12
123
1234
```

---

# 18. `{n,}` – legalább n

```text
\d{3,}
```

jelentése:

> legalább három számjegy.

Illeszkedik:

```text
123
1234
12345
```

---

# 19. `^` – szöveg eleje

A `^` a szöveg elejét jelöli.

Például:

```text
^Hello
```

csak akkor illeszkedik, ha a szöveg `Hello`-val kezdődik.

```text
Hello világ
```

esetén igen.

```text
Szia Hello
```

esetén nem.

---

# 20. `$` – szöveg vége

A `$` a szöveg végét jelöli.

Például:

```text
világ$
```

olyan szövegre illeszkedik, amely `világ` szóval végződik.

---

# 21. `^` és `$` együtt

Ez nagyon fontos a validáció során.

```text
^\d+$
```

Azt jelenti:

> a teljes szövegnek egy vagy több számjegyből kell állnia.

Tehát:

```text
12345
```

jó.

De:

```text
123abc
```

nem jó.

---

# 22. Karakterosztály: `[]`

Szögletes zárójelekkel karakterhalmazt adhatunk meg.

```text
[abc]
```

jelentése:

> `a`, `b` vagy `c` valamelyike.

Például:

```text
[aeiou]
```

egy magánhangzót keres.

---

# 23. Tartomány

Megadhatunk tartományt is.

```text
[a-z]
```

kisbetűs angol karakter.

```text
[A-Z]
```

nagybetűs angol karakter.

```text
[0-9]
```

számjegy.

Például:

```text
[0-9]{4}
```

négy számjegyet jelent.

---

# 24. Negált karakterosztály: `[^]`

A `^` szögletes zárójelen belül mást jelent.

```text
[^0-9]
```

jelentése:

> bármilyen karakter, ami nem számjegy.

Ez különbözik ettől:

```text
^
```

amely a szöveg elejét jelenti.

---

# 25. Csoportosítás: `()`

A kerek zárójel segítségével csoportosíthatjuk a Regex egy részét.

Például:

```text
(ab)+
```

illeszkedik:

```text
ab
abab
ababab
```

A `+` ebben az esetben az egész `ab` csoportra vonatkozik.

---

# 26. Vagy kapcsolat: `|`

A `|` jelentése:

> vagy.

Például:

```text
alma|körte
```

illeszkedik:

```text
alma
```

vagy:

```text
körte
```

Összetettebb esetben:

```text
^(alma|körte)$
```

---

# 27. `Regex.Match()`

Az `IsMatch()` csak azt mondja meg, hogy van-e egyezés.

Ha magát az egyezést is szeretnénk megkapni, használhatjuk a `Match()` metódust.

```csharp
string szoveg = "A termék ára 2500 Ft.";

Match match = Regex.Match(szoveg, @"\d+");

Console.WriteLine(match.Value);
```

Eredmény:

```text
2500
```

---

# 28. `Match.Success`

Ezzel ellenőrizhetjük, hogy sikeres volt-e a keresés.

```csharp
Match match = Regex.Match(szoveg, @"\d+");

if (match.Success)
{
    Console.WriteLine(match.Value);
}
```

---

# 29. `Regex.Matches()`

Ha nem csak az első, hanem **az összes egyezést** szeretnénk megtalálni:

```csharp
string szoveg = "10 alma, 20 körte, 30 szilva.";

MatchCollection matches =
    Regex.Matches(szoveg, @"\d+");

foreach (Match match in matches)
{
    Console.WriteLine(match.Value);
}
```

Eredmény:

```text
10
20
30
```

---

# 30. `Regex.Replace()`

A Regex segítségével szövegrészeket is lecserélhetünk.

Például minden számot `#` karakterre cserélünk:

```csharp
string szoveg = "Alma 10 db, körte 20 db.";

string eredmeny =
    Regex.Replace(szoveg, @"\d+", "#");

Console.WriteLine(eredmeny);
```

Eredmény:

```text
Alma # db, körte # db.
```

---

# 31. `Regex.Split()`

A `Split()` segítségével egy Regex-minta alapján darabolhatunk fel szöveget.

Például szóközök alapján:

```csharp
string szoveg = "alma körte szilva";

string[] szavak =
    Regex.Split(szoveg, @"\s+");
```

A kapott tömb:

```text
alma
körte
szilva
```

---

# 32. E-mail-cím ellenőrzése

Egy egyszerű Regex például:

```csharp
string minta = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";
```

Ez alapvető formátumellenőrzésre használható:

```csharp
string email = "peter@example.com";

bool jo =
    Regex.IsMatch(email, minta);

Console.WriteLine(jo);
```

Fontos: egy valóban teljes és szabványos e-mail-validáló Regex ennél jóval bonyolultabb lehet, és sok alkalmazásban nem is célszerű mindent Regexszel megoldani.

---

# 33. Telefonszám ellenőrzése

Például egy egyszerű, 9–11 számjegyű telefonszám:

```csharp
string minta = @"^\d{9,11}$";

string telefon = "301234567";

bool eredmeny =
    Regex.IsMatch(telefon, minta);
```

Ez csak egy egyszerű példa; valódi telefonszámoknál az országkódok, szóközök, kötőjelek stb. miatt összetettebb mintára lehet szükség.

---

# 34. Dátumformátum ellenőrzése

Például a:

```text
2026-08-09
```

formátum ellenőrzésére:

```csharp
string minta = @"^\d{4}-\d{2}-\d{2}$";

bool eredmeny =
    Regex.IsMatch("2026-08-09", minta);
```

Fontos azonban, hogy ez csak **formátumot** ellenőriz.

Például:

```text
2026-99-99
```

formailag megfelel a mintának, de nem valódi dátum.

Dátumok valódi ellenőrzésére ezért inkább `DateTime.TryParse()` vagy `DateTime.TryParseExact()` használható.

---

# 35. Regex és a C# stringek

A Regex használatakor kétféle escape-eléssel találkozhatunk.

### Normál C# string

```csharp
"\\d+"
```

### Verbatim string

```csharp
@"\d+"
```

Regex esetén általában a második forma olvashatóbb.

---

# 36. Gyakran használt Regex-elemek

| Minta   | Jelentés               |      |
| ------- | ---------------------- | ---- |
| `.`     | Tetszőleges karakter   |      |
| `\d`    | Számjegy               |      |
| `\D`    | Nem számjegy           |      |
| `\w`    | Szókarakter            |      |
| `\W`    | Nem szókarakter        |      |
| `\s`    | Whitespace             |      |
| `\S`    | Nem whitespace         |      |
| `+`     | Egy vagy több          |      |
| `*`     | Nulla vagy több        |      |
| `?`     | Nulla vagy egy         |      |
| `{n}`   | Pontosan n             |      |
| `{n,m}` | n és m között          |      |
| `^`     | Szöveg eleje           |      |
| `$`     | Szöveg vége            |      |
| `[]`    | Karakterosztály        |      |
| `[^]`   | Negált karakterosztály |      |
| `()`    | Csoport                |      |
| `       | `                      | Vagy |

---

# 37. A Regex legfontosabb metódusai

| Metódus           | Feladat                 |
| ----------------- | ----------------------- |
| `Regex.IsMatch()` | Van-e egyezés?          |
| `Regex.Match()`   | Első egyezés lekérése   |
| `Regex.Matches()` | Összes egyezés lekérése |
| `Regex.Replace()` | Egyező részek cseréje   |
| `Regex.Split()`   | Szöveg feldarabolása    |

---

# 38. Mikor érdemes Regexet használni?

A Regex különösen hasznos, amikor **egy szöveg szerkezetét vagy mintáját** szeretnénk vizsgálni.

Például:

```text
"12345"
```

→ csak számokból áll-e?

```text
"peter@example.com"
```

→ e-mail-szerű formátumú-e?

```text
"2026-08-09"
```

→ megfelel-e egy adott dátumformátumnak?

```text
"Termék: Alma, Ár: 3500 Ft"
```

→ ki tudjuk-e nyerni belőle az árat?

Viszont egyszerű stringműveletekhez általában **nem kell Regex**. Például:

```csharp
szoveg.Contains("alma");
```

sokkal egyszerűbb, mint egy Regex használata, ha csak azt akarjuk eldönteni, hogy szerepel-e benne az `"alma"` szó.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Csak számjegyek

Kérj be egy szöveget, majd Regex segítségével vizsgáld meg, hogy **csak számjegyeket** tartalmaz-e.

Például:

```text
123456
```

érvényes, míg:

```text
123abc
```

nem.

---

## 2. Négyjegyű szám

Ellenőrizd Regex segítségével, hogy a felhasználó által megadott érték pontosan **négy számjegyből** áll-e.

---

## 3. Háromjegyű vagy nagyobb szám

Ellenőrizd, hogy egy szöveg legalább három számjegyet tartalmaz-e, és kizárólag számjegyekből álljon.

---

## 4. Kisbetűs szó

Készíts Regexet, amely csak olyan szöveget fogad el, amely kizárólag az angol ábécé kisbetűit tartalmazza.

Például:

```text
programozas
```

legyen érvényes.

---

## 5. Irányítószám

Ellenőrizd, hogy egy magyar irányítószám pontosan **négy számjegyből** áll-e.

Például:

```text
6720
```

legyen megfelelő.

---

## 6. Telefonszám

Készíts egy egyszerű Regexet, amely egy kilenc számjegyből álló telefonszámot fogad el.

---

## 7. E-mail-cím

Készíts egy alapvető Regexet, amely ellenőrzi, hogy egy szöveg e-mail-címhez hasonló formátumú-e.

Teszteld legalább öt különböző bemenettel.

---

## 8. Számok keresése

Az alábbi szövegből Regex segítségével keresd ki az összes számot:

```text
Az első termék ára 1200 Ft, a másodiké 3500 Ft, a harmadiké 890 Ft.
```

A program jelenítse meg külön sorban a megtalált számokat.

---

## 9. Szavak keresése

Egy mondatból keresd ki Regex segítségével az összes olyan szót, amely legalább **5 karakter hosszú**.

---

## 10. Szóközök keresése

Ellenőrizd, hogy egy szöveg tartalmaz-e legalább egy whitespace karaktert.

Használd a `\s` metakaraktert.

---

## 11. Többszörös szóközök

Egy szövegben előfordulhatnak egymás után több szóközök:

```text
Ez   egy    teszt.
```

Regex segítségével cseréld le az egymást követő szóközöket egyetlen szóközre.

---

## 12. Telefonszámok kinyerése

Az alábbi szövegben több telefonszám található:

```text
Hívj minket a 301234567 vagy a 201112233 számon.
```

Regex segítségével keresd ki az összes telefonszámot.

---

## 13. Dátumok keresése

Az alábbi szövegből keresd ki az összes `YYYY-MM-DD` formátumú dátumot:

```text
A tanfolyam 2026-08-10-én kezdődik,
a következő vizsga pedig 2026-09-15-én lesz.
```

---

## 14. HTML tagek keresése

Az alábbi HTML-szövegből Regex segítségével keresd ki a HTML tageket:

```html
<p>Hello</p>
<div>Szöveg</div>
```

A feladat célja a Regex használatának gyakorlása, nem egy teljes HTML-parser készítése.

---

## 15. Szövegrész cseréje

Egy szövegben minden számot cserélj ki a következő szövegre:

```text
[szám]
```

Például:

```text
Alma 10 db, körte 20 db.
```

eredménye:

```text
Alma [szám] db, körte [szám] db.
```

---

## 16. Szavak kezdőbetűjének keresése

Egy mondatból keresd ki azokat a szavakat, amelyek nagybetűvel kezdődnek.

Teszteld például:

```text
Péter Budapesten találkozott Jánossal.
```

---

## 17. Hexadecimális színkód

Ellenőrizd Regex segítségével, hogy egy szöveg megfelel-e a következő formátumnak:

```text
#RRGGBB
```

Például legyen érvényes:

```text
#FF0000
#00FF00
#123ABC
```

---

## 18. Felhasználónév

Készíts Regexet egy felhasználónév ellenőrzésére.

A szabályok:

- 5–15 karakter;
- csak angol betűk;
- számok;
- `_` karakter használható.

Teszteld több különböző bemenettel.

---

## 19. Jelszó ellenőrzése

Készíts Regexet egy jelszó alapvető ellenőrzésére.

A jelszó:

- legalább 8 karakter hosszú legyen;
- tartalmazzon legalább egy nagybetűt;
- tartalmazzon legalább egy kisbetűt;
- tartalmazzon legalább egy számjegyet.

A feladat célja a Regex lookahead-ek megismerése.

---

## 20. Komplex szövegfeldolgozás

Adott az alábbi szöveg:

```text
Péter e-mail címe peter@example.com,
telefonszáma 301234567,
lakcíme pedig 6720 Szeged.
```

Regex segítségével külön-külön keresd ki:

1. az e-mail-címet;
2. a telefonszámot;
3. az irányítószámot;
4. a várost.

A program minden megtalált adatot külön sorban jelenítsen meg.
