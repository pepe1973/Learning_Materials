# Mit lehet tudni a `stringbuilder`-ekről `C#` esetén?

A `StringBuilder` a C#-ban akkor válik igazán hasznossá, amikor **sokszor és egymás után szeretnénk egy szöveget felépíteni vagy módosítani**.

# StringBuilder C# esetén

## 1. Mi a `StringBuilder`?

A `StringBuilder` egy .NET-beli osztály, amelyet **dinamikusan változó szövegek hatékony felépítésére és módosítására** használunk.

A `string` típussal ellentétben a `StringBuilder` tartalma módosítható.

A `StringBuilder` a:

```csharp
System.Text
```

névtérben található.

Ezért általában:

```csharp
using System.Text;
```

szükséges.

---

# 2. Miért van szükség StringBuilderre?

A `string` C# esetén **immutable**, vagyis módosíthatatlan.

Például:

```csharp
string szoveg = "Hello";

szoveg += " világ";
```

Ilyenkor nem a `"Hello"` stringet módosítjuk.

Egy új string jön létre:

```text
"Hello"
   ↓
"Hello világ"
```

Ha ezt nagyon sokszor egymás után tesszük:

```csharp
string szoveg = "";

for (int i = 0; i < 10000; i++)
{
    szoveg += i;
}
```

akkor sok köztes string objektum keletkezhet.

Nagy mennyiségű szöveg építésénél ez felesleges memória- és teljesítményköltséget okozhat.

Erre kínál megoldást a `StringBuilder`.

---

# 3. StringBuilder létrehozása

Először importáljuk a `System.Text` névteret:

```csharp
using System.Text;
```

Ezután:

```csharp
StringBuilder sb = new StringBuilder();
```

Most létrejött egy üres `StringBuilder`.

---

# 4. Szöveg hozzáadása – `Append()`

A legfontosabb metódus az `Append()`.

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Hello");
sb.Append(" ");
sb.Append("világ!");

Console.WriteLine(sb);
```

Eredmény:

```text
Hello világ!
```

A `StringBuilder` tartalma folyamatosan változik.

---

# 5. Több adat hozzáadása

Nem csak stringet adhatunk hozzá.

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Név: ");
sb.Append("Péter");

sb.Append(", Kor: ");
sb.Append(30);

sb.Append(", Magasság: ");
sb.Append(1.82);
```

A `StringBuilder` különböző típusú értékeket is képes szöveggé alakítva hozzáadni.

---

# 6. `AppendLine()`

Ha egy új sort is szeretnénk hozzáadni, használhatjuk az `AppendLine()` metódust.

```csharp
StringBuilder sb = new StringBuilder();

sb.AppendLine("Első sor");
sb.AppendLine("Második sor");
sb.AppendLine("Harmadik sor");

Console.WriteLine(sb);
```

Eredmény:

```text
Első sor
Második sor
Harmadik sor
```

Ez különösen hasznos:

- jelentések;
- listák;
- fájltartalmak;
- HTML;
- SQL;
- naplófájlok

előállításakor.

---

# 7. `Append()` és `AppendLine()` különbsége

### `Append()`

Nem tesz automatikusan új sort:

```csharp
sb.Append("Hello");
sb.Append("világ");
```

Eredmény:

```text
Hello világ
```

### `AppendLine()`

A hozzáadott szöveg után sortörést helyez el:

```csharp
sb.AppendLine("Hello");
sb.AppendLine("világ");
```

Eredmény:

```text
Hello
világ
```

---

# 8. `ToString()`

A `StringBuilder` tartalmát stringgé a `ToString()` metódussal alakítjuk.

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Hello ");
sb.Append("világ!");

string eredmeny = sb.ToString();
```

Az `eredmeny` típusa:

```csharp
string
```

Ez nagyon fontos:

```text
StringBuilder
      ↓
   ToString()
      ↓
    string
```

---

# 9. Miért nem egyszerűen `Console.WriteLine(sb)`?

Ez is működik:

```csharp
Console.WriteLine(sb);
```

A háttérben a `StringBuilder` szöveges reprezentációja kerül felhasználásra.

Ha azonban egy valódi `string` változóra van szükségünk, akkor használjuk:

```csharp
string szoveg = sb.ToString();
```

---

# 10. `Append()` láncolása

Az `Append()` visszaadja magát a `StringBuilder` objektumot, ezért a műveletek láncolhatók.

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Hello ")
  .Append("világ")
  .Append("!");
```

Ez ugyanazt eredményezi, mint:

```csharp
sb.Append("Hello ");
sb.Append("világ");
sb.Append("!");
```

---

# 11. `AppendFormat()`

Formázott szöveget is hozzáadhatunk.

```csharp
StringBuilder sb = new StringBuilder();

string nev = "Péter";
int kor = 30;

sb.AppendFormat(
    "Név: {0}, Kor: {1}",
    nev,
    kor
);
```

Eredmény:

```text
Név: Péter, Kor: 30
```

Modern C# esetén azonban sok esetben egyszerűbb az interpoláció:

```csharp
sb.Append($"Név: {nev}, Kor: {kor}");
```

---

# 12. StringBuilder és string interpoláció

A kettő nagyon jól együtt használható.

```csharp
StringBuilder sb = new StringBuilder();

string nev = "Péter";
int kor = 30;

sb.AppendLine($"Név: {nev}");
sb.AppendLine($"Kor: {kor}");
```

Ez egy nagyon gyakori és jól olvasható megoldás.

---

# 13. `Insert()`

A `StringBuilder` tartalmába egy adott pozícióra szöveget szúrhatunk.

```csharp
StringBuilder sb = new StringBuilder("Hello!");

sb.Insert(5, " világ");
```

A tartalom:

```text
Hello világ!
```

A `string.Insert()` és a `StringBuilder.Insert()` hasonló feladatot lát el, de fontos különbség, hogy a `StringBuilder` saját tartalma módosul.

---

# 14. `Remove()`

A `StringBuilder` egy részét eltávolíthatjuk.

```csharp
StringBuilder sb = new StringBuilder("Hello világ!");

sb.Remove(5, 6);
```

Az eredmény:

```text
Hello!
```

A forma:

```csharp
sb.Remove(kezdőIndex, karakterekSzáma);
```

---

# 15. `Replace()`

A `StringBuilder` esetén is használható a `Replace()`.

```csharp
StringBuilder sb =
    new StringBuilder("Szia Péter!");

sb.Replace("Péter", "János");
```

Eredmény:

```text
Szia János!
```

A fontos különbség a `string.Replace()`-hez képest:

### `string`

```csharp
string uj = szoveg.Replace("Péter", "János");
```

Új stringet kapunk.

### `StringBuilder`

```csharp
sb.Replace("Péter", "János");
```

A `StringBuilder` saját tartalma módosul.

---

# 16. `Clear()`

A `Clear()` teljesen kiüríti a `StringBuilder` tartalmát.

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("Hello világ!");

sb.Clear();

Console.WriteLine(sb);
```

A `StringBuilder` ezután üres.

Ez akkor lehet hasznos, ha ugyanazt a `StringBuilder` példányt újra szeretnénk használni.

---

# 17. `Length`

A `StringBuilder` aktuális tartalmának hosszát a `Length` tulajdonsággal kérhetjük le.

```csharp
StringBuilder sb = new StringBuilder("Hello");

Console.WriteLine(sb.Length);
```

Eredmény:

```text
5
```

---

# 18. `Capacity`

A `StringBuilder` rendelkezik egy `Capacity` tulajdonsággal is.

```csharp
StringBuilder sb = new StringBuilder();

Console.WriteLine(sb.Capacity);
```

A `Capacity` azt mutatja meg, hogy a `StringBuilder` mekkora belső kapacitással rendelkezik anélkül, hogy újra kellene foglalnia a belső tárolót.

Ez különbözik a `Length` értékétől.

### `Length`

A tényleges tartalom hossza.

### `Capacity`

A jelenleg rendelkezésre álló belső kapacitás.

Például:

```text
Length   = 50
Capacity = 100
```

Ebben az esetben 50 karakter van benne, de a belső kapacitás 100 karakter.

---

# 19. Kapacitás előre beállítása

Ha előre tudjuk, hogy körülbelül mekkora szöveget fogunk létrehozni, megadhatjuk a kezdő kapacitást:

```csharp
StringBuilder sb = new StringBuilder(10000);
```

Ez azt jelzi, hogy körülbelül 10 000 karakterre számítunk.

Nagy mennyiségű szöveg esetén ez csökkentheti a szükséges újrafoglalásokat.

---

# 20. `MaxCapacity`

A `StringBuilder` maximális kapacitással is rendelkezhet.

```csharp
StringBuilder sb =
    new StringBuilder(
        100,
        10000
    );
```

Itt:

```text
100    → kezdeti kapacitás
10000  → maximális kapacitás
```

A legtöbb hétköznapi programban azonban erre nincs szükség.

---

# 21. StringBuilder használata ciklusban

Ez az egyik legfontosabb felhasználási területe.

```csharp
StringBuilder sb = new StringBuilder();

for (int i = 1; i <= 10; i++)
{
    sb.AppendLine($"Szám: {i}");
}

Console.WriteLine(sb.ToString());
```

Eredmény:

```text
Szám: 1
Szám: 2
Szám: 3
...
Szám: 10
```

Ha nagyon sok iteráción keresztül építünk fel szöveget, a `StringBuilder` különösen hasznos.

---

# 22. StringBuilder használata HTML előállítására

Például egy egyszerű HTML-listát is felépíthetünk:

```csharp
StringBuilder html = new StringBuilder();

html.AppendLine("<ul>");
html.AppendLine("    <li>Alma</li>");
html.AppendLine("    <li>Körte</li>");
html.AppendLine("    <li>Szilva</li>");
html.AppendLine("</ul>");

string eredmeny = html.ToString();
```

Ezután az `eredmeny` tartalmazza a teljes HTML-szöveget.

---

# 23. StringBuilder használata fájl tartalmának előállítására

Például egy jelentést készíthetünk:

```csharp
StringBuilder jelentés = new StringBuilder();

jelentés.AppendLine("Jelentés");
jelentés.AppendLine("========");
jelentés.AppendLine("Név: Péter");
jelentés.AppendLine("Kor: 30");
jelentés.AppendLine("Város: Szeged");

string tartalom = jelentés.ToString();
```

Ezt a kapott stringet később akár fájlba is írhatjuk.

---

# 24. StringBuilder és memória

A legfontosabb különbség:

### `string`

```csharp
string szoveg = "";

szoveg += "A";
szoveg += "B";
szoveg += "C";
```

Minden módosításnál új stringek jöhetnek létre.

### `StringBuilder`

```csharp
StringBuilder sb = new StringBuilder();

sb.Append("A");
sb.Append("B");
sb.Append("C");
```

A `StringBuilder` a saját belső tartalmát módosítja.

Ezért sok egymást követő módosításnál hatékonyabb lehet.

---

# 25. Mikor használjunk StringBuildert?

**Érdemes használni**, ha:

- ciklusban sokszor módosítjuk a szöveget;
- nagy mennyiségű szöveget építünk fel;
- sok `Append()` művelet történik;
- HTML-t, XML-t, SQL-t vagy más szöveges formátumot generálunk;
- nagyobb jelentéseket, dokumentumokat állítunk elő.

Például:

```csharp
StringBuilder sb = new StringBuilder();

for (int i = 0; i < 100000; i++)
{
    sb.AppendLine($"Sor: {i}");
}
```

Itt már kifejezetten indokolt lehet a használata.

---

# 26. Mikor nem szükséges?

Nem kell minden string összefűzéshez `StringBuilder`.

Például:

```csharp
string nev = "Péter";
string varos = "Szeged";

string eredmeny = $"{nev} - {varos}";
```

Ehhez felesleges lenne:

```csharp
StringBuilder sb = new StringBuilder();
```

Néhány egyszerű stringművelet esetén a sima `string` és a string interpoláció egyszerűbb és olvashatóbb.

---

# 27. String vagy StringBuilder?

| `string`                          | `StringBuilder`                       |
| --------------------------------- | ------------------------------------- |
| Immutable                         | Módosítható                           |
| Egyszerű szövegekhez kiváló       | Sok módosításhoz kiváló               |
| Interpolációval kényelmes         | `Append()`-del építhető               |
| Új string keletkezik módosításkor | Saját tartalmát módosítja             |
| Kis mennyiségű szöveghez ideális  | Nagyobb dinamikus szövegekhez ideális |
| Egyszerűbb használni              | Kicsit összetettebb                   |

---

# 28. A legfontosabb StringBuilder-metódusok

| Metódus/tulajdonság | Feladat                     |
| ------------------- | --------------------------- |
| `Append()`          | Szöveg hozzáadása           |
| `AppendLine()`      | Szöveg hozzáadása új sorral |
| `AppendFormat()`    | Formázott szöveg hozzáadása |
| `Insert()`          | Szöveg beszúrása            |
| `Remove()`          | Szövegrész eltávolítása     |
| `Replace()`         | Szövegrész cseréje          |
| `Clear()`           | Teljes tartalom törlése     |
| `ToString()`        | Stringgé alakítás           |
| `Length`            | Aktuális hossz              |
| `Capacity`          | Belső kapacitás             |

---

# 29. Egy összetettebb példa

Tegyük fel, hogy egy egyszerű terméklistát szeretnénk létrehozni.

```csharp
using System.Text;

StringBuilder sb = new StringBuilder();

sb.AppendLine("TERMÉKLISTA");
sb.AppendLine("-----------");

sb.AppendLine($"{"Alma",-15}  {"350 Ft",10}");
sb.AppendLine($"{"Körte",-15}  {"450 Ft",10}");
sb.AppendLine($"{"Szilva",-15}  {"550 Ft",10}");

string eredmeny = sb.ToString();

Console.WriteLine(eredmeny);
```

A `StringBuilder` itt azért előnyös, mert **sok egymás utáni sorból építünk fel egyetlen nagy szöveget**.

---

# 30. A legfontosabb gondolat

A `StringBuilder` lényegét így érdemes megjegyezni:

> **A `string` változatlan szöveget reprezentál, míg a `StringBuilder` egy módosítható szövegpuffer, amelyet elsősorban sok egymást követő szövegművelet hatékony elvégzésére használunk.**

Egy egyszerű stringhez:

```csharp
string szoveg = $"Név: {nev}";
```

Nagyobb, dinamikusan épülő szöveghez:

```csharp
StringBuilder sb = new StringBuilder();

sb.AppendLine($"Név: {nev}");
sb.AppendLine($"Kor: {kor}");
sb.AppendLine($"Város: {varos}");

string szoveg = sb.ToString();
```

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű StringBuilder

Hozz létre egy `StringBuilder` objektumot, majd az `Append()` segítségével építsd fel az alábbi szöveget:

```text
Hello világ!
```

A végén alakítsd `string` típusúvá.

---

## 2. Több sor létrehozása

`AppendLine()` segítségével hozz létre egy háromsoros szöveget:

```text
Első sor
Második sor
Harmadik sor
```

---

## 3. Számok hozzáadása

Egy `for` ciklus segítségével add hozzá egy `StringBuilder` objektumhoz az 1-től 100-ig terjedő számokat.

Minden szám külön sorban szerepeljen.

---

## 4. Páratlan számok

Egy `for` ciklus segítségével építs fel egy stringet `StringBuilder` segítségével, amely az 1 és 100 közötti páratlan számokat tartalmazza.

Minden szám külön sorban jelenjen meg.

---

## 5. Személy adatainak összeállítása

Hozz létre:

- nevet;
- életkort;
- lakóhelyet;
- foglalkozást.

A `StringBuilder` segítségével készíts belőlük egy több soros bemutatkozó szöveget.

---

## 6. Szöveg módosítása

Hozz létre egy `StringBuilder` objektumot az alábbi tartalommal:

```text
Szia Péter!
```

A `Replace()` segítségével cseréld ki a `Péter` nevet `János` névre.

---

## 7. Lista létrehozása

Hozz létre egy legalább 10 elemből álló gyümölcslistát.

`foreach` ciklussal és `StringBuilder` segítségével készíts belőle ilyen formátumú szöveget:

```text
1. Alma
2. Körte
3. Szilva
...
```

---

## 8. Egyszerű táblázat

Készíts egy `StringBuilder` segítségével konzolos táblázatot, amely tartalmazza legalább öt termék:

- nevét;
- árát;
- darabszámát.

Használj interpolációt és megfelelő igazítást.

---

## 9. HTML lista

`StringBuilder` segítségével állíts elő egy HTML-listát legalább öt elemmel:

```html
<ul>
    <li>...</li>
    <li>...</li>
    ...
</ul>
```

Az elemeket egy tömbből vagy listából vedd.

---

## 10. Komplex feladat – jelentés készítése

Készíts programot, amely egy `StringBuilder` segítségével állít elő egy több részből álló jelentést.

A jelentés tartalmazza:

- a jelentés címét;
- az aktuális dátumot;
- legalább öt személy adatait;
- minden személy nevét és életkorát;
- az életkorok átlagát;
- a legidősebb személy nevét és életkorát.

A jelentés legyen jól tagolt, több sorból álló szöveg.

A végén a teljes `StringBuilder` tartalmát alakítsd `string` típusúvá, és jelenítsd meg a konzolon.
