# Hogyan használja a `C#` a memóriát?

A C# memóriahasználatának megértéséhez elsősorban három fogalmat érdemes látni: **stack (verem)**, **heap (halom)** és **garbage collector (szemétgyűjtő)**. Fontos azonban, hogy a „minden értéktípus a stacken, minden referenciatípus a heapen” szabály csak leegyszerűsítés.

# 1. A C# memóriahasználata nagy vonalakban

Amikor egy C# program fut, a .NET futtatókörnyezet memóriát kezel a program számára.

Egyszerűsítve:

```text
C# program
    │
    ▼
.NET / CLR
    │
    ├── Stack
    │
    ├── Managed Heap
    │
    └── Garbage Collector
```

A program számára legfontosabb területek:

- **Stack (verem)** – elsősorban metódushívásokhoz és lokális adatokhoz kapcsolódik.
- **Managed Heap** – a .NET által kezelt objektumok jellemzően itt találhatók.
- **Garbage Collector** – automatikusan felszabadítja a már elérhetetlen objektumok memóriáját.

---

# 2. Stack – verem

A stack a **metódushívások kezelésében** játszik fontos szerepet.

Például:

```csharp
static void Main()
{
    int szam = 10;
    double atlag = 4.5;

    Szamol();
}

static void Szamol()
{
    int a = 20;
    int b = 30;
}
```

Amikor a `Main()` meghívja a `Szamol()` metódust, létrejön a `Szamol()` hívásához kapcsolódó stack-keret.

Egyszerűsítve:

```text
Stack
┌─────────────────┐
│ Szamol() adatai │
│ a = 20          │
│ b = 30          │
├─────────────────┤
│ Main() adatai   │
│ szam = 10       │
│ atlag = 4.5     │
└─────────────────┘
```

Amikor a `Szamol()` befejeződik, az ehhez kapcsolódó stack-keret eltűnik.

---

# 3. Heap – managed heap

A **managed heap** területén helyezkednek el jellemzően a dinamikusan létrehozott objektumok.

Például:

```csharp
class Person
{
    public string Name;
}

Person p = new Person();
p.Name = "Péter";
```

A `new Person()` létrehoz egy objektumot.

Egyszerűsített modell:

```text
Stack                 Heap

p ─────────────────► ┌───────────────┐
                     │ Person objektum│
                     │ Name ──────────┼──► "Péter"
                     └───────────────┘
```

A `p` változó egy **referenciát** tartalmaz az objektumhoz.

---

# 4. Értéktípusok és memória

Az értéktípusok közé tartoznak például:

```text
int
double
bool
char
struct
enum
```

Például:

```csharp
int szam = 10;
```

Fontos pontosítás:

> **Nem igaz általánosságban, hogy minden értéktípus mindig a stacken van.**

A helye attól is függ, hogy hol használjuk.

Lokális változóként például:

```csharp
void Metodus()
{
    int szam = 10;
}
```

a `szam` a metódus végrehajtásához kapcsolódó memóriában található.

Viszont ha egy osztály mezője:

```csharp
class Adatok
{
    public int Szam = 10;
}
```

akkor az `int` mező az objektum részeként a managed heapen található.

---

# 5. Referenciatípusok

Referenciatípus például:

```text
class
interface
delegate
array
string
```

Ha létrehozunk egy objektumot:

```csharp
Person p = new Person();
```

akkor egyszerűsítve:

```text
p
│
│ referencia
▼
┌──────────────┐
│ Person       │
│ objektum     │
└──────────────┘
```

A `p` nem maga az objektum, hanem egy **hivatkozás az objektumra**.

---

# 6. Mi történik a `new` használatakor?

Például:

```csharp
Person p = new Person();
```

A `new Person()` létrehoz egy új objektumot.

Egyszerűsítve:

```text
             new Person()
                  │
                  ▼
Heap:      ┌───────────────┐
           │ Person objektum│
           └───────────────┘
                  ▲
                  │
Stack:           p
```

A pontos implementációs részleteket a CLR és a JIT kezeli, ezért a stack/heap modell itt is szemléltető egyszerűsítés.

---

# 7. Mi történik, ha két változó ugyanarra az objektumra mutat?

Például:

```csharp
Person p1 = new Person();

Person p2 = p1;
```

Ekkor **nem két Person objektum** jön létre.

Egyetlen objektum van:

```text
p1 ──────┐
         │
         ▼
      ┌──────────┐
      │ Person   │
      └──────────┘
         ▲
         │
p2 ──────┘
```

Mindkét referencia ugyanarra az objektumra mutat.

---

# 8. Mi történik, amikor egy objektumra már nincs szükség?

Például:

```csharp
Person p = new Person();

p = null;
```

A létrehozott `Person` objektumra ezután már nincs elérhető referencia.

```text
Heap:

┌──────────────┐
│ Person       │
│ objektum     │
└──────────────┘
       ▲
       │
     nincs
   referencia
```

Az objektum **elérhetetlenné** vált.

Itt lép majd működésbe a Garbage Collector.

---

# 9. Garbage Collector – GC

A C# egyik nagy előnye, hogy a fejlesztőnek általában **nem kell manuálisan felszabadítania a managed heap objektumait**.

A .NET **Garbage Collector (GC)** automatikusan keresi a már nem elérhető objektumokat.

Egyszerűsítve:

```text
Heap

┌──────────┐      ┌──────────┐
│ Objektum │      │ Objektum │
│ használat│      │ nem kell │
└──────────┘      └──────────┘
                       │
                       ▼
                      GC
                       │
                       ▼
                  memória
                  felszabadítása
```

Ezért C#-ban általában nem kell ilyeneket írni:

```text
free(...)
delete ...
```

mint egyes manuális memóriakezelést használó nyelvekben.

---

# 10. Garbage Collector és generációk

A .NET GC generációs memóriakezelést alkalmaz.

Három fő generációval találkozhatunk:

```text
Gen 0
Gen 1
Gen 2
```

Egyszerűsítve:

```text
Új objektum
    │
    ▼
  Gen 0
    │
    │ túléli a GC-t
    ▼
  Gen 1
    │
    │ túléli a GC-t
    ▼
  Gen 2
```

Az alapelv:

> Azok az objektumok, amelyek hosszabb ideig életben maradnak, fokozatosan magasabb generációba kerülhetnek.

A GC így hatékonyabban tudja kezelni azt a gyakori helyzetet, hogy sok létrehozott objektum csak rövid ideig szükséges.

---

# 11. Mi a helyzet a `string`-gel?

A `string` referencia típus.

```csharp
string nev = "Péter";
```

A string objektum jellemzően a managed heapen található.

Fontos tulajdonsága, hogy a `string` **immutable**, vagyis a létrehozása után az értéke nem módosítható.

Például:

```csharp
string nev = "Péter";

nev = "János";
```

Itt nem a `"Péter"` stringet módosítjuk `"János"` értékre. Egy másik stringre változtatjuk a `nev` referenciáját.

---

# 12. Boxing és memória

A korábbi **boxing** témához is kapcsolódik a memóriahasználat.

```csharp
int szam = 100;

object obj = szam;
```

A `szam` értékét egy objektumba kell csomagolni.

Egyszerűsítve:

```text
int szam = 100
      │
      │ boxing
      ▼
┌─────────────────┐
│ object          │
│ boxed int = 100 │
└─────────────────┘
```

A boxing ezért memóriafoglalással és többletmunkával járhat.

---

# 13. `struct` és `class`

Ez egy fontos különbség.

### `class`

A `class` referencia típus:

```csharp
class Point
{
    public int X;
    public int Y;
}
```

Létrehozása:

```csharp
Point p = new Point();
```

### `struct`

A `struct` értéktípus:

```csharp
struct Point
{
    public int X;
    public int Y;
}
```

Létrehozása:

```csharp
Point p;
```

A `struct` értéke nem automatikusan egy külön heap objektumként viselkedik úgy, mint egy `class` példánya.

Viszont itt is igaz:

> Az értéktípus memóriahelyét nem lehet egyszerűen úgy meghatározni, hogy „mindig stack”.

---

# 14. Miért fontos mindez?

A memória működésének megértése segít megérteni például:

- az érték- és referenciatípusokat;
- az objektumok létrehozását;
- a `class` és `struct` különbségét;
- a boxing/unboxing működését;
- a Garbage Collectort;
- a memóriaszivárgás jellegű problémákat;
- a teljesítményoptimalizálást;
- a `using` és `IDisposable` szerepét.

---

# Rövid összefoglalás

A C# memóriahasználatát nagyon leegyszerűsítve így képzelhetjük el:

```text
                 C# program
                     │
                     ▼
                    CLR
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
       Stack                Managed Heap
          │                     │
    metódushívások         objektumok
    lokális adatok         tömbök
                            string-ek
                               │
                               ▼
                         Garbage Collector
                               │
                               ▼
                     elérhetetlen objektumok
                        memóriájának kezelése
```

A legfontosabb gondolat pedig:

> **A C#-ban a memória kezelésének nagy részét a .NET CLR és a Garbage Collector automatikusan végzi, ezért a programozónak általában nem kell manuálisan felszabadítania a managed memóriát.**

Ugyanakkor az **unmanaged erőforrásokat** – például fájlokat, hálózati kapcsolatokat vagy adatbázis-kapcsolatokat – továbbra is megfelelően kell kezelni. Ebben lesz fontos az `IDisposable` és a `using` használata.
