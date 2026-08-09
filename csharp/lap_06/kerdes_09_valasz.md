# Mit értünk `generikusok` alatt `C#` esetén?

# Generikusok (Generics) C# esetén

A **generikusok (Generics)** segítségével olyan osztályokat, metódusokat, interfészeket és egyéb típusokat készíthetünk, amelyek **típusparaméterekkel működnek**.

Egyszerűbben:

> A generikusok lehetővé teszik, hogy egy kódot többféle adattípussal is használjunk anélkül, hogy ugyanazt a kódot újra meg kellene írni.

A generikusok a C# egyik legfontosabb eszközei, különösen a **kollekciók**, például a `List<T>`, `Dictionary<TKey,TValue>` és `Queue<T>` használatakor.

---

# 1. Miért van szükség generikusokra?

Tegyük fel, hogy szeretnénk egy olyan metódust, amely két szám közül visszaadja az elsőt.

```csharp
static int Elso(int a, int b)
{
    return a;
}
```

Ez azonban csak `int` értékekkel működik.

Ha `double` értékekkel is szeretnénk használni, újabb metódust kellene írni:

```csharp
static double Elso(double a, double b)
{
    return a;
}
```

Ha `string` értékekkel is:

```csharp
static string Elso(string a, string b)
{
    return a;
}
```

Ez felesleges kódismétléshez vezet.

Generikus metódussal:

```csharp
static T Elso<T>(T a, T b)
{
    return a;
}
```

ugyanezt egyetlen metódussal megoldhatjuk.

Használata:

```csharp
Console.WriteLine(Elso<int>(10, 20));

Console.WriteLine(Elso<double>(10.5, 20.5));

Console.WriteLine(Elso<string>("Alma", "Körte"));
```

---

# 2. Mit jelent a `T`?

A:

```csharp
T
```

egy **típusparaméter**.

A `T` nem egy konkrét adattípus, hanem egy helyőrző, amelyet a program használatakor egy konkrét típus helyettesít.

Például:

```csharp
Elso<int>(10, 20)
```

esetén:

```text
T = int
```

Míg:

```csharp
Elso<string>("Alma", "Körte")
```

esetén:

```text
T = string
```

A `T` elnevezés hagyományos, a **Type** szóra utal.

Más neveket is használhatunk:

```csharp
T
TKey
TValue
TItem
TResult
```

---

# 3. Generikus metódus

A legegyszerűbb példa:

```csharp
static void Kiir<T>(T ertek)
{
    Console.WriteLine(ertek);
}
```

Használata:

```csharp
Kiir<int>(100);
Kiir<string>("Hello");
Kiir<double>(12.5);
Kiir<bool>(true);
```

A C# sok esetben képes **kikövetkeztetni a típust**, ezért a `<T>` elhagyható:

```csharp
Kiir(100);
Kiir("Hello");
Kiir(12.5);
Kiir(true);
```

---

# 4. Generikus osztály

Nemcsak metódusok lehetnek generikusak.

Osztályt is létrehozhatunk:

```csharp
class Tarolo<T>
{
    public T Ertek { get; set; }
}
```

Használata:

```csharp
Tarolo<int> szamTarolo = new Tarolo<int>();

szamTarolo.Ertek = 100;
```

Egy másik példány:

```csharp
Tarolo<string> szovegTarolo =
    new Tarolo<string>();

szovegTarolo.Ertek = "Hello";
```

Itt két különböző típusú tárolónk van:

```text
Tarolo<int>
Tarolo<string>
```

de ugyanazt a generikus osztályt használjuk.

---

# 5. Generikus osztály több típusparaméterrel

Egyszerre több típust is megadhatunk.

```csharp
class Par<T1, T2>
{
    public T1 Elso { get; set; }
    public T2 Masodik { get; set; }
}
```

Használata:

```csharp
Par<string, int> adat = new Par<string, int>();

adat.Elso = "Péter";
adat.Masodik = 25;
```

Ebben az esetben:

```text
T1 = string
T2 = int
```

---

# 6. A `List<T>` generikus kollekció

A generikusok egyik legfontosabb gyakorlati alkalmazása a `List<T>`.

```csharp
List<int> szamok = new List<int>();
```

Ez azt jelenti:

> Hozz létre egy listát, amely kizárólag `int` értékeket tartalmaz.

Például:

```csharp
szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

Nem adhatunk hozzá `string` értéket:

```csharp
szamok.Add("Hello");
```

Ez fordítási hibát eredményez.

---

# 7. Miért hasznos a generikus `List<T>`?

Régebbi megoldásoknál például az `ArrayList` különböző típusú objektumokat is tárolhatott.

```csharp
ArrayList lista = new ArrayList();

lista.Add(10);
lista.Add("Hello");
lista.Add(12.5);
```

Ez problémákhoz vezethet, mert a lista nem garantálja, hogy minden elem azonos típusú.

A generikus:

```csharp
List<int>
```

viszont típusbiztos.

```csharp
List<int> lista = new List<int>();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

A fordító már a program fordításakor ellenőrzi a típust.

---

# 8. Generikusok és típusbiztonság

Ez az egyik legfontosabb előny.

```csharp
List<int> szamok = new List<int>();

szamok.Add(10);
szamok.Add(20);
```

A lista csak `int` értékeket fogadhat.

Ez nem fordulhat elő:

```csharp
szamok.Add("alma");
```

A fordító jelzi a hibát.

Így a generikusok segítségével **fordítási időben** számos típushibát ki tudunk szűrni.

---

# 9. Generikus interfészek

Interfészek is lehetnek generikusak.

Például a .NET-ben:

```csharp
IEnumerable<T>
```

nagyon fontos generikus interfész.

Egy `List<int>` például megvalósítja:

```csharp
IEnumerable<int>
```

Egy `List<string>` pedig:

```csharp
IEnumerable<string>
```

---

# 10. Generikus metódus tömbbel

Írhatunk olyan metódust, amely bármilyen tömb elemeit kiírja:

```csharp
static void TombKiir<T>(T[] tomb)
{
    foreach (T elem in tomb)
    {
        Console.WriteLine(elem);
    }
}
```

Használata:

```csharp
int[] szamok = { 10, 20, 30 };

string[] nevek =
{
    "Péter",
    "Anna",
    "János"
};

TombKiir(szamok);
TombKiir(nevek);
```

Ugyanaz a metódus működik:

```text
int[]
string[]
```

és akár más típusú tömbökkel is.

---

# 11. Generikus metódus visszatérési értékkel

Egy generikus metódus visszatérési értéke is lehet `T`.

```csharp
static T ElsoElem<T>(T[] tomb)
{
    return tomb[0];
}
```

Használata:

```csharp
int[] szamok = { 10, 20, 30 };

int eredmeny = ElsoElem(szamok);
```

Vagy:

```csharp
string[] nevek =
{
    "Péter",
    "Anna"
};

string nev = ElsoElem(nevek);
```

A fordító kikövetkezteti a `T` típust a paraméter alapján.

---

# 12. Generikus típuskorlátozás

Előfordulhat, hogy nem szeretnénk **bármilyen típust** elfogadni.

Erre szolgálnak a **generic constraints**, vagyis generikus típuskorlátozások.

Például:

```csharp
static void Valami<T>() where T : class
{
}
```

Ez azt jelenti:

> `T` csak referencia típus lehet.

---

# 13. `where T : struct`

```csharp
static void Valami<T>() where T : struct
{
}
```

Ebben az esetben:

> `T` csak értéktípus lehet.

Például:

```text
int
double
bool
DateTime
```

megfelelő lehet.

---

# 14. `where T : class`

```csharp
where T : class
```

A `T` referencia típus kell legyen.

Például:

```text
string
object
saját osztályok
```

---

# 15. `where T : new()`

Ez azt követeli meg, hogy a típusnak legyen **paraméter nélküli publikus konstruktora**.

```csharp
static T Letrehoz<T>() where T : new()
{
    return new T();
}
```

Ezután:

```csharp
SajatOsztaly objektum =
    Letrehoz<SajatOsztaly>();
```

A `new T()` azért lehetséges, mert a `where T : new()` biztosítja ezt a feltételt.

---

# 16. Több constraint egyszerre

Több feltételt is megadhatunk:

```csharp
static void Feldolgoz<T>()
    where T : class, new()
{
}
```

Ez azt jelenti, hogy `T`:

- referencia típus;
- rendelkezik publikus paraméter nélküli konstruktorral.

---

# 17. Generikusok és boxing

A generikusok egyik fontos előnye, hogy bizonyos esetekben elkerülhető a felesleges **boxing/unboxing**.

Nem generikus megoldás:

```csharp
object ertek = 10;
int szam = (int)ertek;
```

Itt az `int` értékből `object` lett, majd visszaalakítottuk.

Generikus megoldás:

```csharp
List<int> szamok = new List<int>();

szamok.Add(10);
```

A `List<int>` közvetlenül `int` értékekkel dolgozik.

Ez hatékonyabb és típusbiztosabb megoldást jelenthet.

---

# 18. Generikusok a .NET-ben

A .NET rengeteg generikus típust biztosít.

Néhány fontos példa:

```text
List<T>
Dictionary<TKey, TValue>
Queue<T>
Stack<T>
HashSet<T>
IEnumerable<T>
ICollection<T>
IList<T>
IComparable<T>
```

Például:

```csharp
Dictionary<int, string> emberek =
    new Dictionary<int, string>();
```

Itt:

```text
TKey   = int
TValue = string
```

---

# 19. `Dictionary<TKey, TValue>`

Például:

```csharp
Dictionary<int, string> emberek =
    new Dictionary<int, string>();

emberek.Add(1, "Péter");
emberek.Add(2, "Anna");
emberek.Add(3, "János");
```

A generikus paraméterek jelentése:

```text
Dictionary<int, string>
           ↓       ↓
         kulcs    érték
```

A kulcs `int`, az érték `string`.

---

# 20. Miért fontosak a generikusok?

A generikusok legfontosabb előnyei:

### 1. Kódújrahasznosítás

Egy algoritmust több típushoz használhatunk.

### 2. Típusbiztonság

A fordító ellenőrzi a használatot.

### 3. Kevesebb típuskonverzió

Nem kell folyamatosan `object`-ből visszaalakítani az értékeket.

### 4. Jobb teljesítmény

Értéktípusok esetén sok esetben elkerülhető a boxing/unboxing.

### 5. Olvashatóbb kód

Például:

```csharp
List<int>
```

egyértelműen megmutatja, hogy egész számokat tartalmazó listáról van szó.

---

# Röviden összefoglalva

A generikusok segítségével **típusfüggetlen, újrahasznosítható kódot** készíthetünk úgy, hogy közben a C# erős típusossága megmarad.

A legfontosabb forma:

```csharp
class Tarolo<T>
{
    public T Ertek { get; set; }
}
```

A `T` egy típusparaméter.

Használat:

```csharp
Tarolo<int> szam = new Tarolo<int>();
Tarolo<string> szoveg = new Tarolo<string>();
```

A generikusokkal a következő témák szorosan összefüggnek:

```text
Generics
   │
   ├── List<T>
   ├── Dictionary<TKey, TValue>
   ├── Queue<T>
   ├── Stack<T>
   ├── IEnumerable<T>
   ├── generikus metódusok
   ├── generikus osztályok
   └── generic constraints
```

**A legfontosabb gondolat:** a `T` nem konkrét típust jelent, hanem egy **helyet, ahová a program használatakor egy konkrét típus kerül**.
