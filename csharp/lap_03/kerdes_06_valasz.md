# Mit értünk `C#` esetén `referencia típusok` (`Reference Types`) alatt?

# Referencia típusok (Reference Types) C#-ban

A C#-ban a **referencia típus (Reference Type)** olyan típus, amelynek változója egy objektumra való **hivatkozást (referenciát)** tartalmaz.

A legfontosabb referencia típusok:

- `class`
- `string`
- `object`
- `array`
- `interface`
- `delegate`

A referencia típusok megértéséhez érdemes összehasonlítani őket az előzőleg tanult **értéktípusokkal**.

---

# 1. Értéktípus és referencia típus közötti alapvető különbség

Értéktípus esetén:

```csharp
int a = 10;
int b = a;

b = 20;
```

Ekkor:

```text
a → 10
b → 20
```

A `b = a` értékadáskor az **érték másolódott**.

Referencia típus esetén viszont:

```csharp
class Ember
{
    public string Nev;
}
```

Majd:

```csharp
Ember ember1 = new Ember();
ember1.Nev = "Péter";

Ember ember2 = ember1;
```

Itt nem egy új `Ember` objektum jött létre.

A két változó ugyanarra az objektumra hivatkozik:

```text
ember1 ─────┐
            ▼
       ┌─────────────┐
       │ Ember       │
       │ Nev="Péter" │
       └─────────────┘
            ▲
            │
ember2 ─────┘
```

Ha ezután:

```csharp
ember2.Nev = "János";
```

akkor:

```csharp
Console.WriteLine(ember1.Nev);
```

eredménye:

```text
János
```

Ez a referencia típusok egyik legfontosabb tulajdonsága.

---

# 2. Mi történik a `new` használatakor?

Referencia típusú objektumokat gyakran a `new` operátorral hozunk létre:

```csharp
Ember ember = new Ember();
```

Egyszerűsítve:

```text
ember
  │
  │ referencia
  ▼
┌──────────────┐
│ Ember objektum│
│              │
│ Nev          │
└──────────────┘
```

A változó (`ember`) az objektumra való hivatkozást tartalmazza.

Az objektum pedig a .NET által kezelt memóriaterületen, a **managed heapen** található.

Fontos: a memória működését nem érdemes úgy leegyszerűsíteni, hogy „a referencia mindig a stacken, az objektum mindig a heapen van”. A pontos memóriaelhelyezést a CLR és a JIT kezeli.

---

# 3. Két referencia ugyanarra az objektumra

Ez az egyik legfontosabb eset:

```csharp
class Auto
{
    public string Marka;
}

Auto auto1 = new Auto();
auto1.Marka = "Toyota";

Auto auto2 = auto1;
```

Most:

```text
auto1 ──────┐
            │
            ▼
       ┌──────────────┐
       │ Auto         │
       │ Marka=Toyota │
       └──────────────┘
            ▲
            │
auto2 ──────┘
```

Ha módosítjuk:

```csharp
auto2.Marka = "Ford";
```

akkor mindkét referencia ugyanazt az objektumot látja:

```text
auto1.Marka → Ford
auto2.Marka → Ford
```

---

# 4. Mi történik értékadáskor?

Referencia típus esetén:

```csharp
Auto auto2 = auto1;
```

nem az objektum másolódik.

**A referencia másolódik.**

Ez nagyon fontos különbség:

```text
Értéktípus:

a = 10
b = a

a ──► 10
b ──► 10


Referencia típus:

auto2 = auto1

auto1 ──┐
        ▼
      objektum
        ▲
        │
auto2 ──┘
```

---

# 5. A `class` referencia típus

A saját osztályaink (`class`) referencia típusok.

Például:

```csharp
class Dolgozo
{
    public string Nev;
    public int Fizetes;
}
```

Létrehozás:

```csharp
Dolgozo d1 = new Dolgozo();

d1.Nev = "Péter";
d1.Fizetes = 500000;
```

Ha:

```csharp
Dolgozo d2 = d1;
```

akkor `d1` és `d2` ugyanarra a `Dolgozo` objektumra hivatkozik.

---

# 6. A `string` is referencia típus

A `string` is referencia típus:

```csharp
string nev = "Péter";
```

Ez elsőre megtévesztő lehet, mert a string viselkedése bizonyos helyzetekben hasonlít az értéktípusokéhoz.

Ennek egyik oka, hogy a `string` **immutable**, vagyis a létrehozása után nem módosítható.

Például:

```csharp
string a = "Péter";
string b = a;

b = "János";
```

Ekkor:

```text
a → "Péter"
b → "János"
```

Nem változtattuk meg a `"Péter"` string objektumot. A `b` referencia egy másik stringre került.

---

# 7. Az `object` referencia típus

Az `object` szintén referencia típus.

```csharp
object adat = new object();
```

Az `object` a .NET típus rendszerében az összes típus közös őse.

Ezért például:

```csharp
object adat1 = "Hello";
object adat2 = new Auto();
```

is lehetséges.

Az `object`-tel kapcsolatban fontos a korábban tanult **boxing** is:

```csharp
int szam = 10;

object obj = szam;
```

Itt az `int` érték típusú értékből egy boxed objektum jön létre.

---

# 8. A tömbök (`array`) referencia típusok

A C#-ban a tömbök is referencia típusok.

Például:

```csharp
int[] szamok = { 10, 20, 30 };
```

Ha egy másik változónak adjuk:

```csharp
int[] masik = szamok;
```

akkor nem másolódik le a teljes tömb.

Mindkét változó ugyanarra a tömbre hivatkozik:

```text
szamok ────┐
           ▼
      ┌─────────────┐
      │ 10 │ 20 │ 30│
      └─────────────┘
           ▲
           │
masik ─────┘
```

Ha:

```csharp
masik[0] = 100;
```

akkor:

```csharp
Console.WriteLine(szamok[0]);
```

eredménye:

```text
100
```

---

# 9. Az `interface` referencia típus

Az `interface` maga is referencia típus.

Például:

```csharp
interface IAllat
{
    void HangotAd();
}
```

Egy osztály megvalósíthatja:

```csharp
class Kutya : IAllat
{
    public void HangotAd()
    {
        Console.WriteLine("Vau!");
    }
}
```

Ezután:

```csharp
IAllat allat = new Kutya();
```

Az `allat` referencia egy `Kutya` objektumra mutat.

Ez teszi lehetővé a **polimorfizmust**.

---

# 10. A delegate is referencia típus

A `delegate` típusok szintén referencia típusok.

Például:

```csharp
delegate void Muvelet(int szam);
```

Létrehozhatunk hozzá egy metódust:

```csharp
static void Kiir(int szam)
{
    Console.WriteLine(szam);
}
```

Majd:

```csharp
Muvelet m = Kiir;
```

A delegate egy metódusra való hivatkozást képes tárolni.

---

# 11. Referencia típus és `null`

A referencia típusok egyik fontos tulajdonsága, hogy **tartalmazhatnak `null` értéket**.

Például:

```csharp
Ember ember = null;
```

Ez azt jelenti, hogy az `ember` változó jelenleg nem hivatkozik objektumra.

Szemléltetve:

```text
ember ─────► null
```

Ha ezután ezt írjuk:

```csharp
Console.WriteLine(ember.Nev);
```

akkor hibát kapunk, mert nincs objektum, amelynek a `Nev` mezőjét el lehetne érni.

Ez tipikusan:

```text
NullReferenceException
```

hibához vezet.

---

# 12. `null` és objektum

Például:

```csharp
Ember ember = new Ember();
```

Ekkor:

```text
ember ─────► Ember objektum
```

Ha:

```csharp
ember = null;
```

akkor:

```text
ember ─────► null
```

Az eredeti objektumra pedig – ha nincs más referencia – már nem mutat elérhető referencia.

Ilyenkor a Garbage Collector később felszabadíthatja a hozzá tartozó managed memóriát.

---

# 13. Referencia típus paraméterként

Egy referencia típusú objektumot átadhatunk metódusnak:

```csharp
static void Modosit(Ember ember)
{
    ember.Nev = "János";
}
```

Használat:

```csharp
Ember e = new Ember();
e.Nev = "Péter";

Modosit(e);

Console.WriteLine(e.Nev);
```

Eredmény:

```text
János
```

Miért?

Mert a metódus megkapta az objektumra vonatkozó referencia **másolatát**.

```text
e ──────────┐
            ▼
         objektum
            ▲
            │
       ember paraméter
```

Mindkét referencia ugyanarra az objektumra mutat.

---

# 14. Fontos pontosítás: a referencia is érték szerint kerül átadásra

Ez egy gyakran félreértett rész.

Azt mondjuk, hogy:

> „A referencia típusú objektum referencia szerint kerül átadásra.”

Ez hétköznapi értelemben érthető, de technikailag pontosabban:

> **A referencia értéke kerül átadásra érték szerint.**

Például:

```csharp
static void Modosit(Ember ember)
{
    ember.Nev = "János";
}
```

A `ember` paraméter a referencia másolatát kapja.

Ezért ugyanazt az objektumot tudja módosítani.

Viszont:

```csharp
static void Csere(Ember ember)
{
    ember = new Ember();
}
```

nem fogja lecserélni a hívó fél változóját.

Ha az eredeti referenciát is meg akarjuk változtatni, akkor `ref` szükséges.

---

# 15. Referencia típus `ref` nélkül és `ref`-fel

### `ref` nélkül

```csharp
static void Csere(Ember ember)
{
    ember = new Ember();
}
```

A hívó változója nem változik.

### `ref` használatával

```csharp
static void Csere(ref Ember ember)
{
    ember = new Ember();
}
```

Ebben az esetben már az eredeti referencia változó is módosítható.

---

# 16. Referencia típusok és memória

A referencia típusok objektumai jellemzően a **managed heapen** találhatók.

Például:

```csharp
Ember e = new Ember();
```

Egyszerűsítve:

```text
Stack                         Managed Heap

e ─────────────────────────► ┌──────────────┐
                             │ Ember        │
                             │ Nev          │
                             │ Eletkor      │
                             └──────────────┘
```

A `e` változó egy referenciát tartalmaz.

A `new Ember()` létrehozza az objektumot.

A Garbage Collector pedig később eltávolíthatja a már elérhetetlen objektumokat.

---

# 17. Értéktípus vs. referencia típus

Az eddigiek alapján:

| Tulajdonság                                    | Értéktípus      | Referencia típus     |
| ---------------------------------------------- | --------------- | -------------------- |
| Példa                                          | `int`           | `class`              |
| Változó tartalma                               | érték           | referencia           |
| Másolás                                        | érték másolódik | referencia másolódik |
| Több változó ugyanarra az objektumra mutathat? | ❌              | ✅                   |
| `null` lehet alapból?                          | ❌\*            | ✅                   |
| `struct`                                       | ✅              | ❌                   |
| `class`                                        | ❌              | ✅                   |
| `string`                                       | ❌              | ✅                   |
| `array`                                        | ❌              | ✅                   |
| `interface`                                    | ❌              | ✅                   |
| `delegate`                                     | ❌              | ✅                   |

- Nullable értéktípussal (`int?`, `Nullable<int>`) az értéktípus is képes `null` értéket reprezentálni.

---

# 18. A legfontosabb példa

Értéktípus:

```csharp
int a = 10;
int b = a;

b = 20;
```

```text
a → 10
b → 20
```

Referencia típus:

```csharp
Ember a = new Ember();
a.Nev = "Péter";

Ember b = a;

b.Nev = "János";
```

```text
a ──────┐
        ▼
     ┌─────────────┐
     │ Nev=János   │
     └─────────────┘
        ▲
        │
b ──────┘
```

Ez a különbség a **value semantics** és a **reference semantics** között.

---

# Összefoglalás

A C# referencia típusainak legfontosabb jellemzője:

> **A változó nem közvetlenül az objektumot tartalmazza, hanem egy objektumra vonatkozó hivatkozást.**

A legfontosabb referencia típusok:

```text
class
string
object
array
interface
delegate
```

Ha két referencia változó ugyanazt az objektumot tartalmazó referenciát kapja:

```csharp
Ember e1 = new Ember();
Ember e2 = e1;
```

akkor:

```text
e1 ──────┐
         ▼
      objektum
         ▲
         │
e2 ──────┘
```

Az egyik változón keresztül végrehajtott **objektummódosítás a másikon keresztül is látható**.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű `class`

Hozz létre egy `Ember` nevű osztályt, amelynek legyen:

- `Nev` nevű `string` tulajdonsága;
- `Eletkor` nevű `int` tulajdonsága.

Hozz létre egy példányt, és adj értéket a tulajdonságoknak.

---

## 2. Két referencia

Hozz létre egy `Ember` objektumot, majd add át egy második változónak.

Módosítsd a második változón keresztül az ember nevét.

Írd ki az első változón keresztül a nevet.

---

## 3. Két különálló objektum

Hozz létre két külön `Ember` objektumot.

Adj nekik különböző neveket és életkort.

Vizsgáld meg, hogy az egyik objektum módosítása hatással van-e a másikra.

---

## 4. Tömb másolása

Hozz létre egy `int[]` tömböt öt számmal.

Másold egy másik tömbváltozóba.

Módosítsd a második változón keresztül az első elemet.

Vizsgáld meg az eredeti tömböt.

---

## 5. Tömbök összehasonlítása

Hozz létre két külön `int[]` tömböt, amelyek azonos értékeket tartalmaznak.

Vizsgáld meg, hogy a két tömb referencia szempontjából azonos-e.

---

## 6. `null` referencia

Hozz létre egy `Ember` típusú változót `null` értékkel.

Vizsgáld meg, hogy `null`-e.

---

## 7. `NullReferenceException`

Hozz létre egy `Ember` változót `null` értékkel.

Próbáld meg elérni rajta keresztül a `Nev` tulajdonságot.

Figyeld meg, milyen kivételt kapsz.

---

## 8. `null` ellenőrzése

Módosítsd az előző programot úgy, hogy a `Nev` tulajdonság elérése előtt ellenőrizze, hogy a referencia `null`-e.

---

## 9. Metódus és referencia típus

Készíts egy metódust, amely egy `Ember` objektumot kap paraméterként.

A metódus módosítsa az ember nevét.

Vizsgáld meg a változást a metódus meghívása után.

---

## 10. Referencia új objektumra állítása

Készíts egy metódust, amely egy `Ember` paramétert kap.

A metóduson belül rendelj a paraméterhez egy új `Ember` objektumot.

Vizsgáld meg, hogy megváltozott-e a hívó oldalon lévő referencia.

---

## 11. `ref` referencia paraméter

Alakítsd át az előző feladat metódusát úgy, hogy `ref` paramétert használjon.

Vizsgáld meg a különbséget.

---

## 12. `string` változók

Hozz létre két `string` változót úgy, hogy a második megkapja az első értékét.

Ezután módosítsd a második változót.

Vizsgáld meg az első változót.

Próbáld megmagyarázni, miért nem változott meg.

---

## 13. Tömb és referencia

Hozz létre egy háromelemű `string[]` tömböt.

Másold egy másik változóba.

A második változón keresztül módosítsd az egyik elemet.

Írd ki az eredeti tömböt.

---

## 14. Saját `class` tömbben

Hozz létre egy `Ember[]` tömböt három emberrel.

Töltsd fel a tömböt különböző `Ember` objektumokkal.

Ezután módosítsd az egyik objektum nevét.

---

## 15. `object` referencia

Hozz létre egy `Ember` objektumot.

Tárold egy `object` típusú változóban.

Vizsgáld meg, hogyan tudod visszakapni az eredeti `Ember` típust.

---

## 16. Boxing és referencia

Hozz létre egy `int` változót.

Helyezd egy `object` változóba.

Vizsgáld meg, hogy ebben az esetben miért történik boxing.

Hasonlítsd össze egy `Ember` objektum `object` változóba helyezésével.

---

## 17. Interface referencia

Hozz létre egy `IAllat` interfészt egy `HangotAd()` metódussal.

Készíts egy `Kutya` osztályt, amely megvalósítja az interfészt.

Hozz létre egy `IAllat` típusú referenciát egy `Kutya` objektumra.

---

## 18. Polimorfizmus

Hozz létre egy `IAllat` interfészt.

Készíts `Kutya` és `Macska` osztályt, amelyek megvalósítják az interfészt.

Tárold az objektumokat `IAllat` típusú változókban, és hívd meg rajtuk a megfelelő metódust.

---

## 19. Referencia típus vagy értéktípus?

Az alábbi típusokról döntsd el, hogy érték- vagy referencia típusok:

```text
int
double
string
object
class
struct
array
enum
interface
delegate
```

Készíts erről egy táblázatot.

---

## 20. Érték- és referencia szemantika

Készíts két hasonló példát:

**A)** egy `struct` használatával;

**B)** egy `class` használatával.

Mindkét esetben:

1. hozz létre egy példányt;
2. másold egy másik változóba;
3. módosítsd a második változót;
4. írd ki mindkét változó értékét.

A feladat végén fogalmazd meg saját szavaiddal, **mi a különbség az érték másolása és a referencia másolása között**.
