# Mi lehet tudni a `string`-ekről `C#` esetén?

Természetesen. A `string` a C# egyik leggyakrabban használt típusa, ezért érdemes külön megismerni a létrehozását, kezelését, összehasonlítását, formázását és a fontosabb metódusait.

# Stringek C# esetén

## 1. Mi az a `string`?

A `string` C#-ban **szövegek tárolására szolgáló típus**.

Például:

```csharp
string nev = "Péter";
string varos = "Szeged";
string uzenet = "Hello világ!";
```

A `string` valójában a .NET:

```csharp
System.String
```

típusának egy C#-os aliasa.

Tehát:

```csharp
string
```

és:

```csharp
System.String
```

ugyanazt a típust jelenti.

---

# 2. Hogyan adunk értéket egy stringnek?

A szöveget **idézőjelek (`" "`) közé** kell írni:

```csharp
string nev = "Péter";
```

Egy üres string is létrehozható:

```csharp
string szoveg = "";
```

Ez különbözik a `null` értéktől.

```csharp
string a = "";
string b = null;
```

Az `a` egy létező, de üres szöveg.

A `b` nem hivatkozik string objektumra.

---

# 3. A string referencia típus

A `string` technikailag **referencia típus**.

```csharp
string nev = "Péter";
```

A változó egy string objektumra hivatkozik.

Fontos azonban, hogy a `string` különleges referencia típus, mert **immutable**, vagyis módosíthatatlan.

---

# 4. A string immutable

Ez az egyik legfontosabb tulajdonsága.

Ha ezt írjuk:

```csharp
string szoveg = "Hello";

szoveg = szoveg + " világ";
```

akkor nem az eredeti `"Hello"` string módosul.

Egy **új string** jön létre:

```text
"Hello"
   ↓
"Hello világ"
```

A `szoveg` változó ezután az új stringre hivatkozik.

---

# 5. String összefűzése

A `+` operátorral stringeket lehet összefűzni.

```csharp
string vezeteknev = "Nagy";
string keresztnev = "Péter";

string teljesNev = vezeteknev + " " + keresztnev;
```

Eredmény:

```text
Nagy Péter
```

Számokat is hozzáfűzhetünk:

```csharp
int kor = 25;

string szoveg = "Életkor: " + kor;
```

Eredmény:

```text
Életkor: 25
```

---

# 6. String interpoláció

C#-ban nagyon gyakori és kényelmes megoldás a **string interpolation**.

A string elé `$` jelet teszünk:

```csharp
string nev = "Péter";
int kor = 25;

string uzenet = $"A nevem {nev}, és {kor} éves vagyok.";
```

Eredmény:

```text
A nevem Péter, és 25 éves vagyok.
```

Az `{}` között C# kifejezéseket is használhatunk:

```csharp
int a = 10;
int b = 20;

string eredmeny = $"Az összeg: {a + b}";
```

Eredmény:

```text
Az összeg: 30
```

---

# 7. Escape karakterek

A stringen belül speciális karaktereket is használhatunk.

Például új sor:

```csharp
string szoveg = "Első sor\nMásodik sor";
```

Eredmény:

```text
Első sor
Második sor
```

Néhány fontos escape szekvencia:

| Karakter | Jelentés         |
| -------- | ---------------- |
| `\n`     | új sor           |
| `\t`     | tabulátor        |
| `\"`     | idézőjel         |
| `\\`     | fordított perjel |
| `\r`     | carriage return  |
| `\0`     | null karakter    |

Például:

```csharp
string szoveg = "Ő azt mondta: \"Hello!\"";
```

---

# 8. Verbatim string

A `@` karakterrel **verbatim stringet** hozhatunk létre.

```csharp
string utvonal = @"C:\Users\Péter\Documents";
```

Ilyenkor nem kell minden `\` karaktert escape-elni.

Normál string esetén:

```csharp
string utvonal = "C:\\Users\\Péter\\Documents";
```

Verbatim string esetén:

```csharp
string utvonal = @"C:\Users\Péter\Documents";
```

Ez különösen fájlútvonalaknál hasznos.

---

# 9. Többsoros string

Verbatim stringgel több soros szöveget is létrehozhatunk:

```csharp
string szoveg = @"Első sor
Második sor
Harmadik sor";
```

A C# újabb verzióiban erre használhatók a **raw string literalok** is.

---

# 10. Raw string literal

A modern C# lehetővé teszi a három idézőjellel létrehozott raw stringeket:

```csharp
string json = """
{
    "nev": "Péter",
    "kor": 25
}
""";
```

Ez különösen hasznos például:

- JSON;
- XML;
- SQL;
- HTML;
- több soros szöveg

esetén.

---

# 11. A string karakterek sorozata

A string karakterekből áll.

Például:

```csharp
string nev = "Péter";
```

Karakterei:

```text
P é t e r
```

A karaktereket index alapján érhetjük el.

```csharp
Console.WriteLine(nev[0]);
```

Eredmény:

```text
P
```

A második karakter:

```csharp
Console.WriteLine(nev[1]);
```

Eredmény:

```text
é
```

Az indexelés **0-tól kezdődik**.

---

# 12. A `Length` tulajdonság

A `Length` segítségével megtudhatjuk a string hosszát.

```csharp
string nev = "Péter";

Console.WriteLine(nev.Length);
```

Eredmény:

```text
5
```

Fontos:

```text
P é t e r
0 1 2 3 4
```

Az indexek 0-tól indulnak, de a `Length` a karakterek számát adja meg.

---

# 13. String bejárása `for` ciklussal

Mivel a string karakterek sorozata, végigjárhatjuk:

```csharp
string nev = "Péter";

for (int i = 0; i < nev.Length; i++)
{
    Console.WriteLine(nev[i]);
}
```

---

# 14. String bejárása `foreach` segítségével

Még egyszerűbb:

```csharp
string nev = "Péter";

foreach (char karakter in nev)
{
    Console.WriteLine(karakter);
}
```

Itt a string minden karakterét egy `char` változóba kapjuk.

---

# 15. `char` és `string`

Fontos megkülönböztetni őket.

Egy karakter:

```csharp
char karakter = 'A';
```

Egy string:

```csharp
string szoveg = "A";
```

A különbség:

```text
'A'  → char
"A"  → string
```

A `char` esetén **aposztróf**, a `string` esetén **idézőjel** használatos.

---

# 16. String összehasonlítása

Két stringet a `==` operátorral is összehasonlíthatunk:

```csharp
string a = "alma";
string b = "alma";

if (a == b)
{
    Console.WriteLine("Azonosak");
}
```

Ez az esetek többségében azt vizsgálja, hogy a két string szöveges tartalma megegyezik-e.

---

# 17. `Equals()`

Stringek összehasonlítására használható az `Equals()` metódus is:

```csharp
string a = "alma";
string b = "alma";

bool azonos = a.Equals(b);
```

Az eredmény:

```text
true
```

---

# 18. Kis- és nagybetűk összehasonlítása

Alapesetben:

```csharp
"alma" == "Alma"
```

hamis.

Ha nem szeretnénk megkülönböztetni a kis- és nagybetűket, használhatjuk például:

```csharp
string a = "alma";
string b = "ALMA";

bool azonos = string.Equals(
    a,
    b,
    StringComparison.OrdinalIgnoreCase
);
```

Ez `true` lesz.

A `StringComparison` különböző összehasonlítási szabályokat tesz lehetővé.

---

# 19. `ToUpper()` és `ToLower()`

Nagybetűssé alakítás:

```csharp
string szoveg = "Hello Világ";

string nagy = szoveg.ToUpper();
```

Eredmény:

```text
HELLO VILÁG
```

Kisbetűssé alakítás:

```csharp
string kis = szoveg.ToLower();
```

Eredmény:

```text
hello világ
```

Fontos, hogy ezek sem módosítják az eredeti stringet.

---

# 20. `Trim()`

A `Trim()` eltávolítja a string elején és végén lévő whitespace karaktereket.

```csharp
string nev = "   Péter   ";

string tiszta = nev.Trim();
```

Eredmény:

```text
"Péter"
```

Hasznos például felhasználói adatbevitel feldolgozásakor.

---

# 21. `TrimStart()` és `TrimEnd()`

Csak az elejéről:

```csharp
string szoveg = "   Péter   ";

string eredmeny = szoveg.TrimStart();
```

Csak a végéről:

```csharp
string eredmeny = szoveg.TrimEnd();
```

---

# 22. `Contains()`

Megvizsgálhatjuk, hogy egy string tartalmaz-e egy adott szöveget:

```csharp
string szoveg = "Ez egy C# program.";

bool van = szoveg.Contains("C#");
```

Az eredmény:

```text
true
```

---

# 23. `StartsWith()` és `EndsWith()`

Megvizsgálhatjuk, hogy egy szöveg mivel kezdődik:

```csharp
string nev = "Péter";

bool eredmeny = nev.StartsWith("P");
```

És mivel végződik:

```csharp
bool eredmeny = nev.EndsWith("er");
```

---

# 24. `IndexOf()`

Megkereshetjük egy karakter vagy szövegrész helyét:

```csharp
string szoveg = "Hello világ";

int index = szoveg.IndexOf("világ");
```

Az `index` értéke:

```text
6
```

Ha a keresett szöveg nem található, az `IndexOf()` általában `-1` értéket ad.

---

# 25. `Substring()`

A `Substring()` segítségével egy string egy részét kérhetjük le.

```csharp
string szoveg = "Hello világ";

string resz = szoveg.Substring(0, 5);
```

Eredmény:

```text
Hello
```

A modern C#-ban azonban gyakran praktikusabb a **range** szintaxis:

```csharp
string resz = szoveg[0..5];
```

---

# 26. `Replace()`

Szövegrészt cserélhetünk:

```csharp
string szoveg = "Szia Péter!";

string uj = szoveg.Replace("Péter", "János");
```

Eredmény:

```text
Szia János!
```

Az eredeti string nem változik meg.

---

# 27. `Split()`

A `Split()` segítségével egy stringet több részre bonthatunk.

```csharp
string gyumolcsok = "alma;körte;szilva";

string[] tomb = gyumolcsok.Split(';');
```

Az eredmény:

```text
alma
körte
szilva
```

A visszatérési érték egy `string[]`.

---

# 28. `Join()`

A `Join()` ennek nagyjából a fordítottja.

```csharp
string[] gyumolcsok =
{
    "alma",
    "körte",
    "szilva"
};

string eredmeny = string.Join(", ", gyumolcsok);
```

Eredmény:

```text
alma, körte, szilva
```

---

# 29. String formázása

Az interpoláció mellett használható a `String.Format()` is:

```csharp
string nev = "Péter";
int kor = 25;

string szoveg = string.Format(
    "A nevem {0}, és {1} éves vagyok.",
    nev,
    kor
);
```

Manapság a string interpoláció általában olvashatóbb:

```csharp
string szoveg = $"A nevem {nev}, és {kor} éves vagyok.";
```

---

# 30. Számok formázása stringben

Az interpoláció segítségével a számok formázása is megoldható.

```csharp
double ar = 12345.6789;

Console.WriteLine($"{ar:F2}");
```

Eredmény például:

```text
12345.68
```

Az `F2` két tizedesjegyet jelent.

---

# 31. String és `null`

Egy string változó értéke lehet `null`:

```csharp
string nev = null;
```

Modern C# projektekben azonban a **nullable reference types** használata miatt a fordító figyelmeztethet.

Ha egy string lehet `null`:

```csharp
string? nev = null;
```

A `?` jel azt jelzi:

> ez a referencia lehet `null`.

---

# 32. `string.IsNullOrEmpty()`

Gyakori ellenőrzés:

```csharp
string szoveg = "";

if (string.IsNullOrEmpty(szoveg))
{
    Console.WriteLine("Üres vagy null.");
}
```

`true` lesz akkor, ha:

- `null`;
- `""`

az érték.

---

# 33. `string.IsNullOrWhiteSpace()`

Még hasznosabb lehet:

```csharp
string szoveg = "   ";

if (string.IsNullOrWhiteSpace(szoveg))
{
    Console.WriteLine("Nincs benne tényleges szöveg.");
}
```

Ez `true`, ha a string:

- `null`;
- üres;
- csak whitespace karaktereket tartalmaz.

Felhasználói adatbevitel ellenőrzésénél nagyon gyakori.

---

# 34. Stringek és memória

Mivel a string immutable, sok egymás utáni módosítás esetén sok új string objektum jöhet létre.

Például:

```csharp
string szoveg = "";

for (int i = 0; i < 1000; i++)
{
    szoveg += i;
}
```

Ez sok string létrehozását eredményezheti.

Nagy mennyiségű szöveg dinamikus építésére ezért gyakran jobb a:

```csharp
StringBuilder
```

használata.

---

# 35. `StringBuilder`

A `StringBuilder` a `System.Text` névtérben található.

```csharp
using System.Text;

StringBuilder sb = new StringBuilder();

sb.Append("Hello");
sb.Append(" ");
sb.Append("világ!");

string eredmeny = sb.ToString();
```

Eredmény:

```text
Hello világ!
```

A `StringBuilder` különösen akkor hasznos, ha sokszor módosítunk vagy építünk fel egy hosszú szöveget.

---

# 36. Stringek és Unicode

A C# stringek Unicode karaktereket képesek tárolni.

Ezért használhatunk például:

```csharp
string szoveg = "Árvíztűrő tükörfúrógép";
```

vagy:

```csharp
string szoveg = "こんにちは";
```

vagy:

```csharp
string szoveg = "😀";
```

A string karaktereinek kezelése azonban Unicode miatt összetettebb lehet, mint egyszerűen `char` elemek sorozataként kezelni.

---

# 37. A `char` nem mindig jelent teljes Unicode karaktert

A C# `char` típusa **16 bites UTF-16 kódpontot** tárol.

Ez azt jelenti, hogy bizonyos Unicode karakterek egyetlen `char` helyett **két `char` értéket** igényelnek.

Ezért egy string:

```csharp
string szoveg = "😀";
```

esetén a:

```csharp
szoveg.Length
```

értéke nem feltétlenül egyezik a felhasználó által érzékelt karakterek számával.

Ez egy fontos különbség:

```text
string.Length
    ↓
UTF-16 kódpontok száma

nem feltétlenül:

látható karakterek száma
```

---

# 38. Raw string és JSON

A raw string különösen hasznos JSON esetén:

```csharp
string json = """
{
    "nev": "Péter",
    "kor": 30,
    "varos": "Szeged"
}
""";
```

Ilyenkor nem kell minden idézőjelet escape-elni.

---

# 39. A legfontosabb string tulajdonságok és metódusok

Érdemes első körben ezeket megtanulni:

| Tag                    | Feladat                          |
| ---------------------- | -------------------------------- |
| `Length`               | string hossza                    |
| `ToUpper()`            | nagybetűsítés                    |
| `ToLower()`            | kisbetűsítés                     |
| `Trim()`               | whitespace eltávolítása          |
| `Contains()`           | tartalmazza-e                    |
| `StartsWith()`         | ezzel kezdődik-e                 |
| `EndsWith()`           | ezzel végződik-e                 |
| `IndexOf()`            | keresett elem pozíciója          |
| `Substring()`          | részstring                       |
| `Replace()`            | csere                            |
| `Split()`              | feldarabolás                     |
| `string.Join()`        | összefűzés                       |
| `Equals()`             | összehasonlítás                  |
| `IsNullOrEmpty()`      | null/üres ellenőrzése            |
| `IsNullOrWhiteSpace()` | null/üres/whitespace ellenőrzése |

---

# 40. Összefoglalás

A C# `string` típusa:

- szövegek tárolására szolgál;
- a `System.String` aliasa;
- referencia típus;
- **immutable**, vagyis módosíthatatlan;
- Unicode szöveget kezel;
- indexelhető;
- rendelkezik `Length` tulajdonsággal;
- számos beépített metódussal rendelkezik;
- támogatja a string interpolációt;
- támogatja a verbatim és raw stringeket;
- `null` értéket is kaphat;
- nagy mennyiségű szöveg építéséhez gyakran `StringBuilder` használható.

A legfontosabb gondolat:

> **A string módosításakor valójában nem az eredeti stringet változtatjuk meg, hanem egy új string jön létre.**

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Név kiírása

Kérd be a felhasználó nevét, majd írd ki:

```text
Szia, Péter!
```

formában.

---

## 2. String hossza

Kérj be egy tetszőleges szöveget, majd írd ki, hány karakterből áll.

---

## 3. Első és utolsó karakter

Kérj be egy szöveget, majd jelenítsd meg:

- az első karakterét;
- az utolsó karakterét.

---

## 4. Karakterek egyenként

Kérj be egy szót, majd `foreach` segítségével írd ki minden karakterét külön sorba.

---

## 5. Nagybetű és kisbetű

Kérj be egy mondatot, majd jelenítsd meg:

- csupa nagybetűvel;
- csupa kisbetűvel.

---

## 6. Whitespace eltávolítása

Kérj be egy szöveget, amelynek elején és végén szóközök lehetnek.

Használd a `Trim()` metódust, majd írd ki a megtisztított szöveget.

---

## 7. Szöveg keresése

Kérj be egy mondatot és egy keresett szót.

Vizsgáld meg `Contains()` segítségével, hogy a mondat tartalmazza-e a keresett szót.

---

## 8. Kezdő- és végződés vizsgálata

Kérj be egy fájlnevet.

Vizsgáld meg:

- `.txt` kiterjesztésű-e;
- `.pdf` kiterjesztésű-e.

Használd az `EndsWith()` metódust.

---

## 9. Karakter megszámolása

Kérj be egy szöveget és egy karaktert.

Számold meg, hogy a megadott karakter hányszor szerepel a szövegben.

---

## 10. Szöveg cseréje

Kérj be egy mondatot.

Minden `"kutya"` szót cserélj ki `"macska"` szóra.

---

## 11. Szó feldarabolása

Kérj be egy vesszővel elválasztott listát:

```text
alma,körte,szilva,barack
```

A `Split()` segítségével bontsd fel, majd írd ki az elemeket külön sorokba.

---

## 12. Szavak száma

Kérj be egy mondatot, majd `Split()` segítségével határozd meg, hány szóból áll.

Ügyelj arra, hogy az egymás után előforduló szóközöket megfelelően kezeld.

---

## 13. Név formázása

Kérd be külön:

- a vezetéknevet;
- a keresztnevet.

Ezekből állítsd elő:

```text
Vezetéknév Keresztnév
```

formátumú teljes nevet.

---

## 14. String interpoláció

Kérd be a felhasználó:

- nevét;
- életkorát;
- lakóhelyét.

Egyetlen interpolált string segítségével írd ki az adatokat egy mondatban.

---

## 15. Palindrom

Kérj be egy szót, és vizsgáld meg, hogy visszafelé olvasva ugyanaz-e.

Például:

```text
görög
```

palindrom.

---

## 16. Jelszó ellenőrzése

Kérj be egy jelszót.

Vizsgáld meg, hogy:

- legalább 8 karakter hosszú-e;
- tartalmaz-e számot;
- tartalmaz-e nagybetűt.

Az eredményt jelenítsd meg a képernyőn.

---

## 17. E-mail cím ellenőrzése

Kérj be egy e-mail címet.

Vizsgáld meg egyszerű stringműveletekkel, hogy:

- tartalmaz-e `@` karaktert;
- tartalmaz-e `.` karaktert;
- nem üres-e.

---

## 18. Szöveg statisztika

Kérj be egy hosszabb szöveget, majd számold meg:

- a karakterek számát;
- a szóközök számát;
- a magánhangzók számát;
- a számjegyek számát.

---

## 19. `StringBuilder`

Hozz létre egy `StringBuilder` objektumot.

Egy ciklus segítségével fűzz hozzá 1-től 100-ig minden egész számot, szóközzel elválasztva.

A végén alakítsd stringgé, és írd ki.

---

## 20. Komplex stringfeldolgozás

Kérj be egy teljes nevet az alábbi formában:

```text
Nagy Péter
```

A program:

1. távolítsa el a felesleges szóközöket;
2. bontsa fel a nevet vezetéknévre és keresztnévre;
3. ellenőrizze, hogy mindkét rész létezik-e;
4. írja ki a nevet nagybetűs formában;
5. írja ki a név hosszát;
6. írja ki az első és az utolsó karaktert;
7. jelenítse meg a nevet `Vezetéknév, Keresztnév` formában.
