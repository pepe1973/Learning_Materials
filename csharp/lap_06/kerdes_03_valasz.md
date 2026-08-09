# Melyek a `legfontosabb metódusai` a `string típusnak` `C#` esetén?

A `string` típusnak nagyon sok metódusa van, de kezdésként nem szükséges mindet megtanulni. Az alábbiak a **leggyakrabban használt és legfontosabb** metódusok.

# A string legfontosabb metódusai C# esetén

A `string` a .NET-ben a `System.String` típust jelenti:

```csharp
string szoveg = "Hello világ!";
```

A `string` **immutable**, vagyis a metódusok többsége nem módosítja az eredeti stringet, hanem egy új stringet ad vissza.

---

## 1. `ToUpper()`

A stringet nagybetűssé alakítja.

```csharp
string szoveg = "Hello világ";

string eredmeny = szoveg.ToUpper();

Console.WriteLine(eredmeny);
```

Eredmény:

```text
HELLO VILÁG
```

Az eredeti változó nem változik meg:

```csharp
Console.WriteLine(szoveg);
```

```text
Hello világ
```

---

## 2. `ToLower()`

A stringet kisbetűssé alakítja.

```csharp
string szoveg = "Hello Világ";

string eredmeny = szoveg.ToLower();
```

Eredmény:

```text
hello világ
```

A `ToUpper()` és `ToLower()` mellett érdemes tudni, hogy **kulturális szabályok is befolyásolhatják** a kis- és nagybetűsítést.

---

## 3. `Trim()`

Eltávolítja a string elején és végén található whitespace karaktereket.

```csharp
string nev = "   Péter   ";

string eredmeny = nev.Trim();

Console.WriteLine(eredmeny);
```

Eredmény:

```text
Péter
```

Nagyon hasznos felhasználói adatbevitel esetén.

---

## 4. `TrimStart()`

Csak a string **elejéről** távolítja el a whitespace karaktereket.

```csharp
string szoveg = "   Hello   ";

string eredmeny = szoveg.TrimStart();
```

Eredmény:

```text
"Hello   "
```

---

## 5. `TrimEnd()`

Csak a string **végéről** távolítja el a whitespace karaktereket.

```csharp
string szoveg = "   Hello   ";

string eredmeny = szoveg.TrimEnd();
```

Eredmény:

```text
"   Hello"
```

---

# Kereséssel kapcsolatos metódusok

## 6. `Contains()`

Megvizsgálja, hogy a string tartalmaz-e egy adott szöveget.

```csharp
string szoveg = "A C# egy programozási nyelv.";

bool eredmeny = szoveg.Contains("C#");

Console.WriteLine(eredmeny);
```

Eredmény:

```text
True
```

Nagyon gyakori például keresésnél:

```csharp
if (szoveg.Contains("C#"))
{
    Console.WriteLine("A szöveg tartalmazza a C# kifejezést.");
}
```

---

## 7. `StartsWith()`

Megvizsgálja, hogy a string egy adott szöveggel kezdődik-e.

```csharp
string fajl = "adatok.txt";

bool eredmeny = fajl.StartsWith("adat");
```

Eredmény:

```text
True
```

Hasznos például fájlnevek, URL-ek vagy előtagok ellenőrzésénél.

---

## 8. `EndsWith()`

Megvizsgálja, hogy a string egy adott szöveggel végződik-e.

```csharp
string fajl = "adatok.txt";

bool eredmeny = fajl.EndsWith(".txt");
```

Ez például fájlkiterjesztések ellenőrzésére használható.

---

## 9. `IndexOf()`

Megkeresi egy karakter vagy szövegrész **első előfordulási helyét**.

```csharp
string szoveg = "Hello világ";

int index = szoveg.IndexOf("világ");

Console.WriteLine(index);
```

Eredmény:

```text
6
```

Az indexelés 0-tól kezdődik:

```text
H e l l o   v i l á g
0 1 2 3 4 5 6 7 8 9 ...
```

Ha nem található meg a keresett rész, az eredmény `-1`.

```csharp
int index = szoveg.IndexOf("alma");
```

Eredmény:

```text
-1
```

---

## 10. `LastIndexOf()`

A keresett karakter vagy szövegrész **utolsó előfordulási helyét** adja vissza.

```csharp
string szoveg = "alma körte alma";

int index = szoveg.LastIndexOf("alma");
```

Ez különösen akkor hasznos, ha ugyanaz a karakter vagy szöveg többször szerepel.

---

# String módosítását utánzó metódusok

Fontos: ezek sem módosítják az eredeti stringet.

## 11. `Replace()`

Egy szövegrészt egy másikra cserél.

```csharp
string szoveg = "Szia Péter!";

string eredmeny = szoveg.Replace("Péter", "János");

Console.WriteLine(eredmeny);
```

Eredmény:

```text
Szia János!
```

Gyakori felhasználási területek:

- szöveg tisztítása;
- karakterek cseréje;
- formátumok átalakítása;
- speciális karakterek cseréje.

Például:

```csharp
string telefonszam = "30-123-4567";

string eredmeny = telefonszam.Replace("-", "");
```

Eredmény:

```text
301234567
```

---

## 12. `Remove()`

A string egy részét eltávolítja.

```csharp
string szoveg = "Hello világ";

string eredmeny = szoveg.Remove(5);
```

Eredmény:

```text
Hello
```

Megadhatjuk azt is, hogy honnan és hány karaktert szeretnénk eltávolítani:

```csharp
string szoveg = "Hello világ";

string eredmeny = szoveg.Remove(5, 1);
```

Ez az 5. indexű karaktertől kezdve 1 karaktert távolít el.

---

# String egy részének lekérése

## 13. `Substring()`

A string egy részét adja vissza.

```csharp
string szoveg = "Hello világ";

string eredmeny = szoveg.Substring(0, 5);
```

Eredmény:

```text
Hello
```

A paraméterek:

```text
Substring(kezdőIndex, hossz)
```

Például:

```csharp
string resz = szoveg.Substring(6, 5);
```

eredménye:

```text
világ
```

> Modern C#-ban a `Substring()` mellett gyakran érdemes megismerni a range (`..`) és index (`^`) szintaxist is.

Például:

```csharp
string resz = szoveg[0..5];
```

---

# 14. `Split()`

Egy stringet több részre bont.

Például egy vesszővel elválasztott lista:

```csharp
string gyumolcsok = "alma,körte,szilva";

string[] tomb = gyumolcsok.Split(',');
```

A `tomb` tartalma:

```text
alma
körte
szilva
```

Gyakori felhasználása:

- CSV-szerű adatok;
- vesszővel elválasztott értékek;
- szavak szétválasztása;
- sorok feldarabolása.

Például:

```csharp
string mondat = "Ez egy egyszerű mondat";

string[] szavak = mondat.Split(' ');
```

---

# 15. `Join()`

A `Split()` fordítottjához hasonló feladatot végez.

A `Join()` valójában a `string` osztály **statikus metódusa**.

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

Nagyon gyakran használható tömbök és listák szöveggé alakítására.

---

# Összehasonlítással kapcsolatos metódusok

## 16. `Equals()`

Két string értékét hasonlítja össze.

```csharp
string a = "alma";
string b = "alma";

bool eredmeny = a.Equals(b);
```

Eredmény:

```text
True
```

Használható például:

```csharp
if (nev.Equals("Péter"))
{
    Console.WriteLine("A név Péter.");
}
```

---

## 17. `string.Equals()`

Az `Equals()` statikus változata is használható:

```csharp
string a = "alma";
string b = "ALMA";

bool eredmeny =
    string.Equals(
        a,
        b,
        StringComparison.OrdinalIgnoreCase
    );
```

Így megadhatjuk azt is, hogy **hogyan történjen az összehasonlítás**.

---

## 18. `Compare()`

A `string.Compare()` két string összehasonlítására használható.

```csharp
int eredmeny = string.Compare("alma", "körte");
```

Az eredmény:

- `0`, ha a két string egyenlő;
- negatív, ha az első kisebb;
- pozitív, ha az első nagyobb.

Ez különösen rendezési műveleteknél lehet hasznos.

---

# Null és üres string kezelése

## 19. `string.IsNullOrEmpty()`

Ellenőrzi, hogy egy string:

- `null`;
- vagy üres string

-e.

```csharp
string szoveg = "";

if (string.IsNullOrEmpty(szoveg))
{
    Console.WriteLine("Nincs szöveg.");
}
```

Ez egy **statikus metódus**, ezért nem így használjuk:

```csharp
szoveg.IsNullOrEmpty()
```

hanem:

```csharp
string.IsNullOrEmpty(szoveg)
```

---

## 20. `string.IsNullOrWhiteSpace()`

Ez még hasznosabb lehet.

Azt vizsgálja, hogy a string:

- `null`;
- üres;
- vagy csak whitespace karaktereket tartalmaz

-e.

```csharp
string szoveg = "   ";

if (string.IsNullOrWhiteSpace(szoveg))
{
    Console.WriteLine("Nincs tényleges tartalom.");
}
```

Felhasználói adatbevitel ellenőrzésénél nagyon gyakori.

---

# 21. `ToCharArray()`

A string karaktereit `char[]` tömbbé alakítja.

```csharp
string szoveg = "Hello";

char[] karakterek = szoveg.ToCharArray();
```

A tömb:

```text
H
e
l
l
o
```

Egy egyszerű karakterfeldolgozási feladatnál hasznos lehet.

---

# 22. `Insert()`

Egy adott pozícióra új szöveget szúr be.

```csharp
string szoveg = "Hello!";

string eredmeny = szoveg.Insert(5, " világ");
```

Eredmény:

```text
Hello világ!
```

Az eredeti string itt sem változik.

---

# 23. `PadLeft()`

A string bal oldalát tölti fel megadott karakterekkel.

```csharp
string szam = "123";

string eredmeny = szam.PadLeft(6, '0');
```

Eredmény:

```text
000123
```

Nagyon hasznos például sorszámok vagy azonosítók formázásánál.

---

# 24. `PadRight()`

A string jobb oldalát tölti fel.

```csharp
string nev = "Péter";

string eredmeny = nev.PadRight(10, '.');
```

Eredmény:

```text
Péter.....
```

Konzolos táblázatok készítésénél is használható.

---

# 25. `GetEnumerator()` és `foreach`

A string bejárható `foreach` segítségével:

```csharp
string szoveg = "Hello";

foreach (char karakter in szoveg)
{
    Console.WriteLine(karakter);
}
```

A string ezért használható olyan helyeken, ahol egy karakterekből álló sorozatot kell feldolgozni.

A `GetEnumerator()` metódust azonban általában **nem közvetlenül használjuk**; a `foreach` elrejti ennek részleteit.

---

# A legfontosabbak egy táblázatban

| Metódus                       | Feladata                              |
| ----------------------------- | ------------------------------------- |
| `ToUpper()`                   | Nagybetűssé alakítás                  |
| `ToLower()`                   | Kisbetűssé alakítás                   |
| `Trim()`                      | Eleji és végi whitespace eltávolítása |
| `TrimStart()`                 | Eleji whitespace eltávolítása         |
| `TrimEnd()`                   | Végi whitespace eltávolítása          |
| `Contains()`                  | Tartalmazza-e a keresett szöveget     |
| `StartsWith()`                | Adott szöveggel kezdődik-e            |
| `EndsWith()`                  | Adott szöveggel végződik-e            |
| `IndexOf()`                   | Első előfordulás indexe               |
| `LastIndexOf()`               | Utolsó előfordulás indexe             |
| `Replace()`                   | Szövegrész cseréje                    |
| `Remove()`                    | Szövegrész eltávolítása               |
| `Insert()`                    | Szöveg beszúrása                      |
| `Substring()`                 | Részstring létrehozása                |
| `Split()`                     | String feldarabolása                  |
| `string.Join()`               | Több string összefűzése               |
| `Equals()`                    | Stringek összehasonlítása             |
| `string.Compare()`            | Stringek összehasonlítása/rendezése   |
| `string.IsNullOrEmpty()`      | `null` vagy üres-e                    |
| `string.IsNullOrWhiteSpace()` | `null`, üres vagy whitespace-e        |
| `ToCharArray()`               | Karaktertömb létrehozása              |
| `PadLeft()`                   | Bal oldali kitöltés                   |
| `PadRight()`                  | Jobb oldali kitöltés                  |

### Amit elsőként érdemes megtanulni

Ha nem akarod egyszerre az összeset megtanulni, ezt a sorrendet javaslom:

```text
1. Length
2. ToUpper()
3. ToLower()
4. Trim()
5. Contains()
6. StartsWith()
7. EndsWith()
8. IndexOf()
9. Replace()
10. Substring()
11. Split()
12. string.Join()
13. IsNullOrEmpty()
14. IsNullOrWhiteSpace()
15. Equals()
16. Remove()
17. Insert()
18. PadLeft()
19. PadRight()
20. ToCharArray()
```

A `Length` ugyan **tulajdonság**, nem metódus, de a string kezelésének egyik legfontosabb eleme, ezért mindenképpen érdemes a metódusokkal együtt megtanulni.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Nagybetűsítés

Kérj be egy mondatot, majd írd ki:

- eredeti formában;
- csupa nagybetűvel;
- csupa kisbetűvel.

---

## 2. Felesleges szóközök

Kérj be egy szöveget, amelynek elején és végén több szóköz is lehet.

A `Trim()` segítségével távolítsd el ezeket.

---

## 3. Tartalmazza-e?

Kérj be egy mondatot és egy keresett szót.

A `Contains()` segítségével döntsd el, hogy a mondat tartalmazza-e a megadott szót.

---

## 4. E-mail ellenőrzése

Kérj be egy e-mail címet.

Vizsgáld meg a `Contains()` segítségével, hogy tartalmaz-e:

- `@` karaktert;
- `.` karaktert.

---

## 5. Fájlkiterjesztés

Kérj be egy fájlnevet.

Az `EndsWith()` segítségével vizsgáld meg, hogy:

- `.txt`;
- `.pdf`;
- `.jpg`

fájlkiterjesztésű-e.

---

## 6. Kezdő karakter

Kérj be egy nevet.

A `StartsWith()` segítségével vizsgáld meg, hogy `"A"` betűvel kezdődik-e.

---

## 7. Karakter pozíciója

Kérj be egy szöveget és egy karaktert.

Az `IndexOf()` segítségével keresd meg a karakter első előfordulási helyét.

Ha nincs benne, jelezd ezt a felhasználónak.

---

## 8. Utolsó előfordulás

Kérj be egy szöveget és egy karaktert.

A `LastIndexOf()` segítségével keresd meg a karakter utolsó előfordulási helyét.

---

## 9. Szövegcsere

Kérj be egy mondatot.

Minden `"kutya"` szót cserélj `"macska"` szóra a `Replace()` segítségével.

---

## 10. Telefonszám tisztítása

Kérj be egy telefonszámot, például:

```text
+36-30-123-4567
```

A `Replace()` segítségével távolítsd el belőle a `-` karaktereket.

---

## 11. Részstring

Kérj be egy szót.

A `Substring()` segítségével jelenítsd meg:

- az első három karakterét;
- az utolsó három karakterét.

---

## 12. Szavak megszámlálása

Kérj be egy mondatot.

A `Split()` segítségével bontsd szavakra, majd határozd meg a szavak számát.

---

## 13. Vesszővel elválasztott lista

Kérj be egy ilyen formátumú adatot:

```text
alma,körte,szilva,barack
```

A `Split()` segítségével bontsd fel, majd írd ki az elemeket külön sorokban.

---

## 14. Lista összefűzése

Hozz létre egy `string[]` tömböt legalább öt gyümölccsel.

A `string.Join()` segítségével készíts belőle egy vesszővel elválasztott stringet.

---

## 15. Üres adat ellenőrzése

Kérj be egy szöveget.

A `string.IsNullOrEmpty()` segítségével vizsgáld meg, hogy a felhasználó adott-e meg szöveget.

---

## 16. Whitespace ellenőrzése

Kérj be egy szöveget.

A `string.IsNullOrWhiteSpace()` segítségével vizsgáld meg, hogy tartalmaz-e tényleges szöveget.

Teszteld például ezekkel:

```text
""
"   "
"Hello"
```

---

## 17. Palindrom

Kérj be egy szót.

A string megfelelő metódusainak segítségével vizsgáld meg, hogy visszafelé olvasva ugyanaz-e.

Például:

```text
görög
```

---

## 18. Jelszóellenőrzés

Kérj be egy jelszót.

Vizsgáld meg a string metódusaival, hogy:

- legalább 8 karakteres-e;
- tartalmaz-e nagybetűt;
- tartalmaz-e kisbetűt;
- tartalmaz-e számot.

---

## 19. Egyszerű szövegelemző

Kérj be egy mondatot, majd határozd meg:

- a karakterek számát;
- a szavak számát;
- az első szó hosszát;
- az utolsó szó hosszát;
- az `"a"` karakter első előfordulását.

A feladathoz használd a tanult string metódusokat.

---

## 20. Komplex stringfeldolgozás

Kérj be egy teljes nevet:

```text
   nagy péter
```

A program:

1. távolítsa el a felesleges szóközöket;
2. alakítsa megfelelő kis- és nagybetűs formára;
3. bontsa fel vezetéknévre és keresztnévre;
4. ellenőrizze, hogy mindkettő létezik-e;
5. írja ki a név hosszát;
6. írja ki az első és utolsó karakterét;
7. jelenítse meg `Vezetéknév, Keresztnév` formában;
8. ellenőrizze, hogy a név tartalmazza-e a `"Péter"` nevet.
