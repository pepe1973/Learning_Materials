# Mik azok a `top-level statements`-ek?

A **top-level statements** a modern C# egyik kényelmi funkciója, amely lehetővé teszi, hogy a program fő kódját **közvetlenül a `.cs` fájlban** írjuk meg anélkül, hogy külön `Program` osztályt és `Main()` metódust kellene létrehoznunk.

Elsősorban **.NET 6+** projektekben találkozhatsz vele.

## 1. Hagyományos megoldás

Régebben egy egyszerű konzolprogram így nézett ki:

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

Itt jól látható a program felépítése:

```text
Program
  │
  └── Main()
        │
        └── Console.WriteLine()
```

---

## 2. Top-level statements használatával

Modern C# esetén elegendő:

```csharp
Console.WriteLine("Hello World!");
```

Nincs szükség:

```csharp
class Program
```

osztályra, és nem kell kiírni:

```csharp
static void Main()
```

metódust sem.

Ezt nevezzük **top-level statements** használatának.

---

## 3. Mi történik a háttérben?

Fontos megérteni, hogy a `Main()` **nem tűnik el**.

A C# fordító a háttérben létrehozza a szükséges programstruktúrát.

Te ezt írod:

```csharp
Console.WriteLine("Hello!");
```

A fordító pedig lényegében egy ehhez hasonló szerkezetet állít elő:

```csharp
class Program
{
    static void Main()
    {
        Console.WriteLine("Hello!");
    }
}
```

Tehát a top-level statements **nem egy másik programozási modellt jelentenek**, hanem egy egyszerűbb szintaxist.

---

# 4. Több utasítás is írható

Nem csak egyetlen utasítást lehet használni:

```csharp
Console.WriteLine("Mi a neved?");

string? nev = Console.ReadLine();

Console.WriteLine($"Szia, {nev}!");
```

Ez egy teljes konzolprogram lehet.

---

# 5. Változókat is létrehozhatunk

Például:

```csharp
int a = 10;
int b = 20;

int eredmeny = a + b;

Console.WriteLine(eredmeny);
```

Ezek az utasítások a program legfelső szintjén helyezkednek el.

---

# 6. Metódusokat is definiálhatunk

Top-level statements mellett saját metódust is létrehozhatunk:

```csharp
Console.WriteLine(Osszead(10, 20));

int Osszead(int a, int b)
{
    return a + b;
}
```

A fordító ezt is a háttérben létrehozott programstruktúrához kapcsolja.

---

# 7. Namespace is használható

Például:

```csharp
using System;

Console.WriteLine("Hello!");
```

Modern C# esetén azonban az **implicit usings** miatt sok alapvető namespace-t nem kell külön megadni.

---

# 8. Miért találták ki?

A cél elsősorban a **felesleges kód csökkentése**.

Egy kezdőnek például sokkal egyszerűbb ezt megérteni:

```csharp
Console.WriteLine("Hello World!");
```

mint ezt:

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

A második változatban rengeteg olyan kód van, amely egy egyszerű program működésének megértéséhez kezdetben nem feltétlenül szükséges.

---

# 9. Van azonban egy fontos szabály

Egy projektben a top-level statements **egy adott `.cs` fájlban használhatók**, és annak kell a program belépési pontját biztosítania.

Tehát nem írhatunk több különálló fájlban ilyen programkezdést:

```csharp
// Program.cs
Console.WriteLine("Program 1");
```

és:

```csharp
// Masik.cs
Console.WriteLine("Program 2");
```

egyazon projektben úgy, mintha két külön `Main()` lenne.

A fordító számára egyetlen alkalmazás belépési pontjára van szükség.

---

# 10. Top-level statements és `Main()` kapcsolata

A korábbi kérdésedhez kapcsolódva:

```text
Hagyományos C#
│
├── Program osztály
│
└── Main()
     │
     └── programkód
```

Top-level statements esetén:

```text
Program.cs
│
└── programkód
       │
       ▼
C# fordító
       │
       ▼
Main() létrehozása
```

Ezért amikor egy modern .NET projektben ezt látod:

```csharp
Console.WriteLine("Hello World!");
```

**ne gondold azt, hogy nincs `Main()`**.

A `Main()` csak **nincs explicit módon megírva a forráskódban**; a fordító gondoskodik róla.

---

## Összefoglalva

A **top-level statements** lehetővé teszi, hogy a C# program fő utasításait közvetlenül a `.cs` fájlban írjuk:

```csharp
Console.WriteLine("Hello World!");
```

a hagyományos:

```csharp
class Program
{
    static void Main()
    {
        Console.WriteLine("Hello World!");
    }
}
```

helyett.

**Lényeg:** a top-level statements elsősorban **egyszerűbb és rövidebb szintaxist** biztosít, miközben a fordító a háttérben továbbra is létrehozza az alkalmazás belépési pontját, vagyis a `Main()`-t.
