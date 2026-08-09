# A `.NET Framework sablonnal` készült projektek esetén mi a `Main() metódus` szerepe?

A **.NET Framework sablonnal készült C# projektekben** a `Main()` metódus az alkalmazás **belépési pontja (entry point)**. A program végrehajtása innen indul.

Ez különösen fontos különbség a modern .NET projektekhez képest, ahol a **top-level statements** miatt sokszor nem látjuk közvetlenül a `Main()` metódust.

## 1. Egyszerű példa

Egy hagyományos .NET Framework konzolos alkalmazásban például:

```csharp
using System;

namespace ElsoProgram
{
    class Program
    {
        static void Main(string[] args)
        {
            Console.WriteLine("Hello World!");
        }
    }
}
```

Amikor elindítjuk a programot, a futtatókörnyezet megkeresi:

```csharp
static void Main(...)
```

metódust, és **innen kezdi el végrehajtani a programot**.

---

## 2. Miért `static`?

A `Main()` metódust az alkalmazás indításakor még **nem kell egy `Program` objektumon keresztül meghívni**.

Ezért:

```csharp
static void Main()
```

A `static` azt jelenti, hogy a metódus az osztályhoz tartozik, nem pedig egy példányához.

Így a futtatókörnyezet közvetlenül el tudja indítani.

---

## 3. Mit jelent a `string[] args`?

A `Main()` kaphat egy paramétert:

```csharp
static void Main(string[] args)
```

Az `args` a program **parancssori argumentumait** tartalmazza.

Ha például így indítjuk:

```text
ElsoProgram.exe Péter 25
```

akkor:

```text
args[0] → "Péter"
args[1] → "25"
```

Például:

```csharp
static void Main(string[] args)
{
    Console.WriteLine(args[0]);
}
```

eredménye:

```text
Péter
```

---

## 4. A `Main()` visszatérési értéke

A `Main()` lehet `void`:

```csharp
static void Main()
{
    Console.WriteLine("Hello");
}
```

de visszaadhat egész számot is:

```csharp
static int Main()
{
    return 0;
}
```

A visszatérési érték az operációs rendszer felé jelzi a program befejezésének eredményét.

Általában:

```text
0 → sikeres végrehajtás
nem 0 → valamilyen hiba vagy eltérő befejezés
```

---

# 5. WinForms esetén is van `Main()`

.NET Framework WinForms alkalmazásban például:

```csharp
using System;
using System.Windows.Forms;

namespace ElsoWinForms
{
    static class Program
    {
        [STAThread]
        static void Main()
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            Application.Run(new Form1());
        }
    }
}
```

Itt is a `Main()` az alkalmazás belépési pontja.

A lényeg:

```csharp
Application.Run(new Form1());
```

elindítja a `Form1` ablakot és a WinForms eseménykezelését.

---

## 6. Hogyan kapcsolódik ehhez a modern .NET?

A régebbi, hagyományos szerkezetben:

```csharp
class Program
{
    static void Main(string[] args)
    {
        Console.WriteLine("Hello");
    }
}
```

A modern .NET Console App esetében viszont gyakran csak ezt látjuk:

```csharp
Console.WriteLine("Hello");
```

Ez az úgynevezett **top-level statements** használata.

A fordító a háttérben létrehozza a szükséges `Main()` metódust.

Vagyis a két megoldás lényegében:

```text
Hagyományos .NET Framework
        │
        ▼
static void Main()
        │
        ▼
Program végrehajtása
```

és:

```text
Modern .NET
        │
        ▼
Top-level statements
        │
        ▼
Fordító létrehozza a Main()-t
        │
        ▼
Program végrehajtása
```

### Röviden

A **`.NET Framework` projektben a `Main()` az alkalmazás belépési pontja**. A futtatás innen indul, és innen hívjuk meg az alkalmazás további részeit. Konzolos programnál például a konzolos műveleteket, WinForms esetén pedig az `Application.Run()` segítségével a grafikus felületet indítjuk el.
