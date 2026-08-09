# Mit értünk `C#` esetén `értéktípusok` (`Value Types`) alatt?

# Értéktípusok (Value Types) C#-ban

A C#-ban az **értéktípus (Value Type)** olyan adattípus, amelynek változója **magát az értéket tartalmazza**.

Például:

```csharp
int szam = 10;
```

A `szam` változó értéke közvetlenül `10`.

Az értéktípusok fontos jellemzője, hogy amikor egy értéktípusú változót egy másik változónak adunk át, **az érték másolódik**, nem pedig egy közös objektumra mutató referencia.

---

## 1. Egyszerű példa

```csharp
int a = 10;
int b = a;

b = 20;

Console.WriteLine(a);
Console.WriteLine(b);
```

Eredmény:

```text
10
20
```

Mi történt?

```text
a ──► 10

b ──► 10
```

Az értékadáskor a `10` érték lemásolódott:

```text
a ──► 10

b ──► 10
```

Ezután:

```csharp
b = 20;
```

csak `b` értéke változik:

```text
a ──► 10
b ──► 20
```

---

# 2. Melyek értéktípusok?

A C#-ban több fontos értéktípus-csoport létezik.

### Beépített értéktípusok

```text
bool
char

byte
sbyte
short
ushort
int
uint
long
ulong

float
double
decimal
```

Továbbá:

```text
nint
nuint
```

is értéktípus.

---

# 3. `struct` mint értéktípus

A saját `struct` típusaink szintén értéktípusok.

Például:

```csharp
struct Pont
{
    public int X;
    public int Y;
}
```

Használata:

```csharp
Pont p1 = new Pont();

p1.X = 10;
p1.Y = 20;
```

Ha ezt másoljuk:

```csharp
Pont p2 = p1;
```

akkor a teljes érték másolódik.

```text
p1                p2
┌──────────┐      ┌──────────┐
│ X = 10   │      │ X = 10   │
│ Y = 20   │      │ Y = 20   │
└──────────┘      └──────────┘
```

Ha:

```csharp
p2.X = 100;
```

akkor:

```text
p1.X → 10
p2.X → 100
```

---

# 4. `enum` is értéktípus

A felsorolásos típusok (`enum`) szintén értéktípusok.

```csharp
enum Nap
{
    Hetfo,
    Kedd,
    Szerda,
    Csutortok,
    Pentek
}
```

Használata:

```csharp
Nap maiNap = Nap.Hetfo;
```

A `maiNap` egy értéket tárol.

---

# 5. Értéktípusok és referencia típusok

A különbség különösen jól látható egy `struct` és egy `class` összehasonlításával.

### Értéktípus – `struct`

```csharp
struct Pont
{
    public int X;
}

Pont p1 = new Pont();
p1.X = 10;

Pont p2 = p1;
p2.X = 20;
```

Ekkor:

```text
p1.X → 10
p2.X → 20
```

### Referenciatípus – `class`

```csharp
class Pont
{
    public int X;
}

Pont p1 = new Pont();
p1.X = 10;

Pont p2 = p1;
p2.X = 20;
```

Itt:

```text
p1.X → 20
p2.X → 20
```

Miért?

Mert a két változó **ugyanarra az objektumra hivatkozik**.

```text
p1 ──────┐
         ▼
      ┌─────────┐
      │ X = 20  │
      └─────────┘
         ▲
p2 ──────┘
```

---

# 6. Értéktípusok metódusparaméterként

Alapesetben egy értéktípusú paraméter átadásakor az érték másolódik.

```csharp
static void Modosit(int szam)
{
    szam = 100;
}

int x = 10;

Modosit(x);

Console.WriteLine(x);
```

Az eredmény:

```text
10
```

A metódus a `x` értékének másolatát kapta:

```text
x → 10

     ↓ másolás

szam → 10
```

A `szam` módosítása nem változtatja meg az eredeti `x` értékét.

---

# 7. `ref` esetén más a helyzet

Ha `ref` paramétert használunk, akkor a metódus az eredeti változót módosíthatja.

```csharp
static void Modosit(ref int szam)
{
    szam = 100;
}

int x = 10;

Modosit(ref x);

Console.WriteLine(x);
```

Eredmény:

```text
100
```

Itt nem egyszerű értékmásolás történik.

```text
x ─────────► 10
      │
      │ ref
      ▼
  ugyanaz a
  változó
```

---

# 8. Értéktípusok és memória

Az értéktípusokkal kapcsolatban gyakran találkozunk ezzel a leegyszerűsítéssel:

> „Az értéktípusok a stacken vannak, a referenciatípusok pedig a heapen.”

Ez **nem általánosan igaz**.

Például:

```csharp
class Ember
{
    public int Eletkor;
}
```

Az `Eletkor` egy `int`, tehát értéktípus, de ha egy `Ember` objektum része, akkor az objektumon belül helyezkedik el:

```text
Heap
┌─────────────────┐
│ Ember objektum  │
│                 │
│ Eletkor = 25    │ ← int
└─────────────────┘
```

Tehát az értéktípus azt jelenti elsősorban, hogy **érték szemantikával rendelkezik**, nem pedig azt, hogy feltétlenül a stacken található.

---

# 9. Értéktípusok és `null`

A hagyományos értéktípusok alapértelmezés szerint nem tartalmazhatnak `null` értéket.

Ez például hibás:

```csharp
int szam = null;
```

Viszont a **nullable value type** segítségével ez megoldható:

```csharp
int? szam = null;
```

Az `int?` valójában a következő rövid formája:

```csharp
Nullable<int>
```

Így az érték lehet:

```text
10
```

vagy:

```text
null
```

Például:

```csharp
int? eletkor = null;

eletkor = 25;
```

---

# 10. Értéktípusok alapértelmezett értékei

Az értéktípusoknak van alapértelmezett értékük.

| Típus     | Alapértelmezett érték          |
| --------- | ------------------------------ |
| `int`     | `0`                            |
| `double`  | `0`                            |
| `decimal` | `0`                            |
| `bool`    | `false`                        |
| `char`    | `'\0'`                         |
| `enum`    | első érték / alapul szolgáló 0 |

Például:

```csharp
int szam = default;
bool aktiv = default;
```

Ekkor:

```text
szam → 0
aktiv → false
```

A `default` kifejezés az adott típus alapértelmezett értékét adja.

---

# 11. Értéktípusok és boxing

Az értéktípusok kapcsolatba kerülhetnek az `object` típussal is.

Például:

```csharp
int szam = 100;

object obj = szam;
```

Itt **boxing** történik.

```text
int
 │
 │ boxing
 ▼
object
```

Ha vissza akarjuk kapni az `int` értéket:

```csharp
int masik = (int)obj;
```

Ez **unboxing**.

```text
object
 │
 │ unboxing
 ▼
int
```

---

# 12. Az értéktípusok fő jellemzői

Érdemes a következőket megjegyezni:

### 1. Értéket képviselnek

```csharp
int a = 10;
```

### 2. Másoláskor az érték másolódik

```csharp
int b = a;
```

### 3. A másolat független

```csharp
b = 20;
```

nem módosítja `a` értékét.

### 4. A `struct` és az `enum` is értéktípus

### 5. Nem igaz, hogy minden értéktípus a stacken található

A memóriahelyzet attól is függ, hogyan és hol használjuk az adott értéket.

---

# Értéktípusok és referenciatípusok – összefoglalás

| Tulajdonság    | Értéktípus      | Referenciatípus      |
| -------------- | --------------- | -------------------- |
| Példa          | `int`           | `class`              |
| Másolás        | Érték másolódik | Referencia másolódik |
| `null` alapból | ❌              | ✅                   |
| `struct`       | ✅              | ❌                   |
| `enum`         | ✅              | ❌                   |
| `class`        | ❌              | ✅                   |
| `string`       | ❌              | ✅                   |
| `object`       | ❌              | ✅                   |

A legfontosabb különbséget így érdemes megjegyezni:

```text
Értéktípus:

a ──► 10
b = a

a ──► 10
b ──► 10

b módosítása
     ↓
a nem változik


Referenciatípus:

a ──────┐
        ▼
     objektum
        ▲
        │
b ──────┘

b módosíthatja
ugyanazt az objektumot
```

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egész szám másolása

Hozz létre egy `int` típusú `a` változót `10` értékkel. Másold az értékét egy `b` változóba, majd módosítsd `b` értékét `20`-ra.

Írd ki mindkét változó értékét.

---

## 2. Két `double` változó

Hozz létre egy `double` típusú változót, majd másold át egy másik `double` változóba.

Módosítsd a második változót, és figyeld meg az első értékét.

---

## 3. `bool` érték másolása

Hozz létre egy `bool` változót `true` értékkel.

Másold át egy másik változóba, majd módosítsd a második értékét `false`-ra.

Vizsgáld meg mindkét változót.

---

## 4. `char` érték másolása

Hozz létre egy `char` változót egy betűvel.

Másold át egy másik `char` változóba, majd módosítsd a második betűt.

Írd ki mindkettőt.

---

## 5. `decimal` értékek

Hozz létre egy `decimal` változót egy termék árával.

Másold át egy másik változóba, majd módosítsd az új változó értékét.

Figyeld meg, hogy az eredeti ár megváltozik-e.

---

## 6. Metódus paramétere

Készíts egy metódust, amely egy `int` paramétert kap, majd a paraméter értékét `100`-ra módosítja.

Hívd meg a metódust egy változóval, majd írd ki az eredeti változó értékét.

---

## 7. `ref` használata

Alakítsd át az előző feladat metódusát úgy, hogy `ref` paramétert használjon.

Vizsgáld meg, hogyan változik meg az eredeti változó értéke.

---

## 8. Egyszerű `struct`

Hozz létre egy `Pont` nevű `struct` típust két `int` mezővel:

```text
X
Y
```

Hozz létre egy példányt, és adj értéket a mezőinek.

---

## 9. `struct` másolása

Az előző feladatban létrehozott `Pont` példányt másold egy másik `Pont` változóba.

Módosítsd a második pont `X` koordinátáját.

Vizsgáld meg mindkét pont értékeit.

---

## 10. `struct` metódusparaméterként

Készíts egy metódust, amely egy `Pont` típusú paramétert kap.

A metódus módosítsa a pont `X` koordinátáját.

Vizsgáld meg, hogy az eredeti pont megváltozik-e.

---

## 11. `ref struct` paraméter

Alakítsd át az előző feladatot úgy, hogy a `Pont` paraméter `ref` legyen.

Vizsgáld meg a különbséget.

---

## 12. `enum` létrehozása

Hozz létre egy `HetNapja` nevű felsorolást az öt munkanappal.

Hozz létre egy változót ebből a típusból, és adj neki egy értéket.

---

## 13. `enum` másolása

Hozz létre két `HetNapja` típusú változót.

Másold az egyik értékét a másikba, majd módosítsd a másodikat.

Vizsgáld meg az eredményt.

---

## 14. `int?`

Hozz létre egy `int?` típusú változót `null` értékkel.

Ezután adj neki egy egész számot.

Írd ki mindkét állapotát.

---

## 15. `Nullable<int>` használata

Az előző feladatot oldd meg az `int?` rövid forma helyett a `Nullable<int>` típus explicit használatával.

---

## 16. `default` használata

Hozz létre a következő típusú változókat:

```text
int
double
bool
char
```

Használd a `default` kifejezést az inicializálásukhoz.

Írd ki az értékeiket.

---

## 17. Boxing

Hozz létre egy `int` változót.

Helyezd az értékét egy `object` változóba.

Állapítsd meg, milyen művelet történt.

---

## 18. Unboxing

Az előző feladat `object` változójából nyerd vissza az eredeti `int` értéket.

Használj explicit típusátalakítást.

---

## 19. Boxing több értéktípussal

Hozz létre:

```text
int
double
bool
char
```

típusú változókat.

Mindegyik értékét helyezd egy-egy `object` változóba.

Figyeld meg, hogy mely esetekben történik boxing.

---

## 20. Érték- vagy referenciatípus?

Készíts egy programot, amelyben az alábbi típusokat vizsgálod:

```text
int
double
bool
char
decimal
struct
enum
string
class
object
```

Mindegyikről állapítsd meg:

1. értéktípus vagy referenciatípus;
2. tartalmazhat-e alapértelmezés szerint `null` értéket;
3. másoláskor érték vagy referencia másolódik-e.

A válaszaidat próbáld meg egy táblázatban összefoglalni.
