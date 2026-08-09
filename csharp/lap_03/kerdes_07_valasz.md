# Mit értünk `C#` esetén `típuskonverzió` alatt?

# Típuskonverzió C#-ban

**Típuskonverzió** alatt azt értjük, amikor egy értéket az egyik adattípusból egy másik adattípusba alakítunk át.

Erre azért van szükség, mert egy programban gyakran találkozunk különböző típusú adatokkal, és ezek között kapcsolatot kell teremtenünk.

Például:

```csharp
int szam = 10;
double eredmeny = szam;
```

Itt az `int` típusú `10` értékből `double` érték lesz.

---

# 1. Miért van szükség típuskonverzióra?

Különböző adattípusokkal különböző műveleteket végzünk.

Például egy felhasználó által beírt adat mindig szövegként érkezik:

```csharp
string szoveg = "123";
```

Ha ezzel matematikai műveletet szeretnénk végezni, előbb számmá kell alakítani:

```csharp
int szam = int.Parse(szoveg);
```

Ez típuskonverzió.

---

# 2. Implicit típuskonverzió

Az **implicit konverzió** olyan átalakítás, amelyet a C# automatikusan el tud végezni.

Például:

```csharp
int szam = 100;

double eredmeny = szam;
```

A C# automatikusan átalakítja:

```text
int
 ↓
double
```

Azért lehetséges ez, mert a `double` képes az `int` értékét reprezentálni.

Ezt nevezhetjük **szélesítő konverziónak** is.

---

# 3. Néhány tipikus implicit konverzió

Például:

```csharp
int → long
int → float
int → double
long → double
float → double
```

Egy egyszerű példa:

```csharp
int a = 25;
long b = a;
double c = b;
```

Itt mindhárom átalakítás automatikusan történik.

---

# 4. Explicit típuskonverzió

Előfordul, hogy a C# nem végzi el automatikusan az átalakítást.

Ilyenkor **explicit konverziót**, vagyis **típuscastot** kell alkalmaznunk.

Például:

```csharp
double szam = 12.8;

int eredmeny = (int)szam;
```

Az eredmény:

```text
12
```

A `(int)` jelzi a C# számára, hogy az értéket `int` típusra szeretnénk alakítani.

---

# 5. Mi történik tört értéknél?

Fontos, hogy az explicit konverzió **nem kerekít**.

```csharp
double szam = 12.9;

int eredmeny = (int)szam;
```

Az eredmény:

```text
12
```

Tehát a törtrész elveszik.

Ugyanez:

```csharp
double szam = -12.9;

int eredmeny = (int)szam;
```

eredménye:

```text
-12
```

A konverzió tehát a nullához közelítve elhagyja a törtrészt.

---

# 6. Szűkítő konverzió

Az explicit konverziót gyakran **szűkítő konverziónak** nevezzük.

Például:

```text
double
  ↓
int
```

A `double` többféle értéket tud reprezentálni, mint az `int`, ezért az átalakítás során információ veszhet el.

Például:

```csharp
double szam = 123.45;

int eredmeny = (int)szam;
```

A `0.45` elveszik.

---

# 7. Túlcsordulás explicit konverziónál

A szűkítő konverzió másik veszélye, hogy az érték kívül eshet a cél típus tartományán.

Például:

```csharp
int szam = 300;

byte eredmeny = (byte)szam;
```

A `byte` csak:

```text
0–255
```

közötti értékeket tud tárolni.

Ilyen esetekben az eredmény nem feltétlenül az lesz, amit várnánk.

---

# 8. A `checked` használata

A túlcsordulás ellenőrzésére használhatjuk a `checked` kulcsszót:

```csharp
int szam = 300;

byte eredmeny = checked((byte)szam);
```

Ilyenkor túlcsordulás esetén kivétel keletkezik.

Ez hasznos lehet olyan programokban, ahol fontos, hogy az értékvesztést ne hagyjuk észrevétlenül.

---

# 9. Típuskonverzió a `Convert` osztállyal

A C# rendelkezik egy `Convert` osztállyal is.

Például:

```csharp
string szoveg = "123";

int szam = Convert.ToInt32(szoveg);
```

Vagy:

```csharp
double szam = 12.7;

int eredmeny = Convert.ToInt32(szam);
```

A `Convert` több adattípus közötti átalakításra is használható.

---

# 10. `Parse()` és típuskonverzió

Szöveg számértékké alakítására használhatjuk a `Parse()` metódust:

```csharp
string szoveg = "123";

int szam = int.Parse(szoveg);
```

Itt:

```text
string
   ↓
Parse()
   ↓
int
```

Fontos, hogy a `Parse()` hibás szöveg esetén kivételt okozhat.

Például:

```csharp
int szam = int.Parse("alma");
```

Ez hibát eredményez.

---

# 11. `TryParse()`

Ha a bemenet bizonytalan, például a felhasználótól származik, használhatjuk a `TryParse()` metódust:

```csharp
string szoveg = "123";

if (int.TryParse(szoveg, out int szam))
{
    Console.WriteLine(szam);
}
else
{
    Console.WriteLine("Hibás szám.");
}
```

A `TryParse()` előnye, hogy sikertelen konverzió esetén nem kivétellel jelzi a hibát.

---

# 12. `string` → `int`

Ez az egyik leggyakoribb típuskonverzió:

```csharp
string szoveg = "25";

int szam = int.Parse(szoveg);
```

vagy biztonságosabban:

```csharp
int.TryParse(szoveg, out int szam);
```

---

# 13. `int` → `string`

Fordított irányban:

```csharp
int szam = 25;

string szoveg = szam.ToString();
```

Eredmény:

```text
"25"
```

Ez is típuskonverzió.

Gyakran használjuk például akkor, amikor egy számot ki akarunk írni vagy szöveggel szeretnénk összekapcsolni.

---

# 14. `double` → `int`

Explicit konverzió:

```csharp
double szam = 15.75;

int eredmeny = (int)szam;
```

Eredmény:

```text
15
```

A törtrész elveszik.

---

# 15. `int` → `double`

Ez általában implicit konverzió:

```csharp
int szam = 15;

double eredmeny = szam;
```

Eredmény:

```text
15.0
```

---

# 16. Karakter és szám

A `char` típus egyetlen karaktert tárol.

Például:

```csharp
char karakter = 'A';
```

A karakterhez tartozó numerikus érték explicit konverzióval lekérhető:

```csharp
int kod = (int)karakter;
```

Az eredmény az adott karakter Unicode kódpontja.

Fordítva:

```csharp
int kod = 65;

char karakter = (char)kod;
```

---

# 17. `bool` és számok

A C# nem engedi meg automatikusan, hogy `bool` értéket számmá alakítsunk:

```csharp
bool igaz = true;

// int szam = (int)igaz;  // nem megengedett
```

Ha például `true → 1` és `false → 0` átalakítást szeretnénk, azt nekünk kell megvalósítanunk:

```csharp
bool igaz = true;

int szam = igaz ? 1 : 0;
```

---

# 18. Típuskonverzió és öröklődés

Referencia típusoknál is beszélhetünk típuskonverzióról.

Például:

```csharp
class Allat
{
}

class Kutya : Allat
{
}
```

Ekkor:

```csharp
Kutya kutya = new Kutya();

Allat allat = kutya;
```

Ez **implicit referencia-konverzió**.

Az objektum továbbra is `Kutya`, csak egy `Allat` típusú változón keresztül hivatkozunk rá.

---

# 19. Downcasting

Fordított irányban explicit konverzióra lehet szükség:

```csharp
Allat allat = new Kutya();

Kutya kutya = (Kutya)allat;
```

Ezt **downcastingnak** nevezzük.

Ha az objektum valójában nem `Kutya`, a cast kivételt okozhat.

Ezért ilyen esetekben gyakran használjuk az `is` vagy `as` operátort is.

---

# 20. Az `is` operátor

Az `is` segítségével megvizsgálhatjuk, hogy egy objektum egy adott típushoz tartozik-e:

```csharp
if (allat is Kutya)
{
    Console.WriteLine("Az objektum egy kutya.");
}
```

Modern C#-ban ezt gyakran típusmintával együtt használjuk:

```csharp
if (allat is Kutya kutya)
{
    kutya.Vakkant();
}
```

---

# 21. Az `as` operátor

Referencia típusoknál használható az `as` operátor:

```csharp
Kutya kutya = allat as Kutya;
```

Ha az átalakítás sikerül, `kutya` egy `Kutya` objektumra fog hivatkozni.

Ha nem sikerül, az eredmény:

```text
null
```

lesz.

Ez különbözik a hagyományos casttól:

```csharp
Kutya kutya = (Kutya)allat;
```

mert sikertelen cast esetén ez kivételt okozhat.

---

# 22. Boxing

A típuskonverzióhoz kapcsolódó fontos fogalom a **boxing**.

Egy értéktípust `object` típusú referencia mögé helyezhetünk:

```csharp
int szam = 100;

object objektum = szam;
```

Itt az `int` érték bekerül egy objektumba.

```text
int
 ↓
boxing
 ↓
object
```

---

# 23. Unboxing

Az `object` mögött lévő értéktípus visszanyerése az **unboxing**:

```csharp
object objektum = 100;

int szam = (int)objektum;
```

```text
object
   ↓
unboxing
   ↓
int
```

Az unboxingnál a megfelelő típusra kell visszaalakítani az értéket.

---

# 24. Típuskonverzió összefoglalása

A C#-ban többféle módon történhet konverzió:

| Módszer            | Példa                | Jellemző                    |
| ------------------ | -------------------- | --------------------------- |
| Implicit konverzió | `int → double`       | automatikus                 |
| Explicit cast      | `double → int`       | `(int)`                     |
| `Parse()`          | `string → int`       | hibánál kivétel             |
| `TryParse()`       | `string → int`       | `true/false`                |
| `Convert`          | `string → int`       | általános konverzió         |
| `ToString()`       | `int → string`       | szöveggé alakítás           |
| Boxing             | `int → object`       | értéktípus → referencia     |
| Unboxing           | `object → int`       | visszaalakítás              |
| `is`               | típusvizsgálat       | biztonságos ellenőrzés      |
| `as`               | referencia-konverzió | sikertelenség esetén `null` |

---

# 25. A legfontosabb különbségek

Érdemes megjegyezni ezt a néhány alapvető esetet:

```csharp
// Implicit
int a = 10;
double b = a;

// Explicit
double c = 10.5;
int d = (int)c;

// Parse
int e = int.Parse("100");

// TryParse
int.TryParse("100", out int f);

// Convert
int g = Convert.ToInt32("100");

// ToString
string h = g.ToString();
```

Vagyis a **típuskonverzió nem egyetlen módszert jelent**, hanem különböző típusok közötti átalakítások összességét.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. `int` → `double`

Hozz létre egy `int` változót `25` értékkel.

Alakítsd át `double` típussá implicit konverzió segítségével, majd írd ki az eredményt.

---

## 2. `double` → `int`

Hozz létre egy `double` változót `19.75` értékkel.

Alakítsd át `int` típussá explicit cast segítségével.

Vizsgáld meg, mi történik a törtrésszel.

---

## 3. `string` → `int`

Hozz létre egy `"250"` értékű `string` változót.

Alakítsd át `int` típusú értékké `Parse()` segítségével.

---

## 4. `string` → `int` `TryParse()` segítségével

Kérj be egy számot a felhasználótól.

A `TryParse()` segítségével ellenőrizd, hogy valóban egész számot adott-e meg.

---

## 5. `int` → `string`

Hozz létre egy `int` változót.

Alakítsd át `string` típussá a `ToString()` metódussal.

Írd ki a kapott szöveget.

---

## 6. `double` → `decimal`

Hozz létre egy `double` változót.

Alakítsd át `decimal` típussá explicit konverzióval.

Vizsgáld meg az eredményt.

---

## 7. `char` → `int`

Hozz létre egy `char` változót, amely az `'A'` karaktert tartalmazza.

Alakítsd át `int` típussá, és írd ki a kapott Unicode kódértéket.

---

## 8. `int` → `char`

Hozz létre egy `int` változót, amelynek értéke `65`.

Alakítsd át `char` típussá.

Írd ki a kapott karaktert.

---

## 9. `Convert` használata

Kérj be egy egész számot szövegként.

A `Convert.ToInt32()` segítségével alakítsd át egész számmá.

Ezután számítsd ki a szám háromszorosát.

---

## 10. `Parse()` és hibás adat

Készíts programot, amely egy szöveget próbál `int` típussá alakítani `Parse()` segítségével.

Próbáld ki helyes és hibás bemenettel is.

Figyeld meg a különbséget.

---

## 11. `TryParse()` és ismételt bekérés

Készíts programot, amely addig kéri a felhasználótól egy egész szám megadását, amíg érvényes értéket nem ad.

Használj `while` ciklust és `TryParse()` metódust.

---

## 12. Szűkítő konverzió

Hozz létre egy `double` változót `123.987` értékkel.

Alakítsd át `int` típussá explicit konverzióval.

Írd ki mindkét értéket, és figyeld meg a különbséget.

---

## 13. `checked` használata

Próbálj meg egy `int` értéket `byte` típussá alakítani úgy, hogy az érték nagyobb legyen `255`-nél.

Használd a `checked` kulcsszót, és kezeld a keletkező kivételt.

---

## 14. `bool` → `int`

Hozz létre egy `bool` változót.

Készíts olyan programot, amely:

```text
true  → 1
false → 0
```

értékre alakítja.

---

## 15. `int` → `bool`

Hozz létre egy `int` változót.

Készíts olyan logikát, amely eldönti:

- `0` esetén `false`;
- nem nulla érték esetén `true`.

---

## 16. `object` és boxing

Hozz létre egy `int` változót.

Helyezd el egy `object` típusú változóban.

Figyeld meg, hogy milyen típuskonverzió történik.

---

## 17. Unboxing

Hozz létre egy `object` típusú változót, amely egy `int` értéket tartalmaz.

Alakítsd vissza `int` típussá explicit cast segítségével.

---

## 18. `is` használata

Hozz létre egy `object` típusú változót.

Tárolj benne egy `string` értéket.

Az `is` operátor segítségével ellenőrizd, hogy valóban `string` típusú értéket tartalmaz-e.

---

## 19. `as` használata

Hozz létre egy `object` változót, amely egy `string` értéket tartalmaz.

Használd az `as` operátort a `string` típusra történő konverzióhoz.

Ellenőrizd, hogy sikerült-e az átalakítás.

---

## 20. Komplex konverziós feladat

Készíts programot, amely bekéri a felhasználótól:

- a nevét;
- életkorát;
- magasságát;
- havi fizetését.

A bemenetek kezdetben mind `string` típusúak.

A megfelelő `TryParse()` metódusok segítségével alakítsd át:

```text
életkor      → int
magasság     → double
fizetés      → decimal
```

Hibás bemenet esetén jeleníts meg megfelelő hibaüzenetet, helyes adatok esetén pedig írd ki az összes adatot.
