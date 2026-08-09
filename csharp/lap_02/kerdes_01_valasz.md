# Hogyan épül fel `C# konzolos projekt`?

Egy **C# konzolos projekt** a .NET-ben egy viszonylag egyszerű projektstruktúrával indul. Érdemes először a legfontosabb fájlokat megérteni, majd később megismerni a bővebb projektstruktúrát.

## 1. Konzolos projekt létrehozása

A .NET SDK segítségével:

```bash
dotnet new console -n ElsoProgram
```

Ez létrehoz egy `ElsoProgram` nevű projektet.

A projekt könyvtárában kezdetben például ezt találjuk:

```text
ElsoProgram/
│
├── ElsoProgram.csproj
└── Program.cs
```

---

## 2. `Program.cs`

Ez a program **C# forráskódját** tartalmazza.

Egy újabb .NET projektben alapértelmezés szerint például:

```csharp
Console.WriteLine("Hello, World!");
```

A program futtatása:

```bash
dotnet run
```

Ekkor a konzolon megjelenik:

```text
Hello, World!
```

### Miért nincs `Main()`?

A modern C# támogatja a **top-level statements** használatát. Emiatt nem kötelező a hagyományos:

```csharp
class Program
{
    static void Main(string[] args)
    {
        Console.WriteLine("Hello, World!");
    }
}
```

szerkezetet kiírni.

A fordító a háttérben megfelelő programstruktúrát készít.

---

# 3. A `.csproj` fájl

Az `ElsoProgram.csproj` a projekt **konfigurációs fájlja**.

Például:

```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net10.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>

</Project>
```

A fontosabb elemek:

### `Project Sdk`

Meghatározza, hogy milyen .NET SDK alapján épül a projekt.

```xml
<Project Sdk="Microsoft.NET.Sdk">
```

### `OutputType`

Meghatározza a kimenet típusát.

```xml
<OutputType>Exe</OutputType>
```

Az `Exe` azt jelenti, hogy futtatható alkalmazást készítünk.

### `TargetFramework`

Megadja, hogy melyik .NET verziót célozza a projekt.

```xml
<TargetFramework>net10.0</TargetFramework>
```

A tényleges verzió természetesen attól függ, melyik SDK-val hoztad létre a projektet.

### `ImplicitUsings`

```xml
<ImplicitUsings>enable</ImplicitUsings>
```

Bizonyos gyakran használt namespace-eket automatikusan elérhetővé tesz.

### `Nullable`

```xml
<Nullable>enable</Nullable>
```

Bekapcsolja a nullable reference type ellenőrzést.

---

# 4. Mi történik a `dotnet build` során?

Ha kiadjuk:

```bash
dotnet build
```

a .NET SDK lefordítja a projektet.

Egyszerűsítve:

```text
Program.cs
    │
    ▼
C# fordító
    │
    ▼
IL kód
    │
    ▼
Assembly
```

A fordítás eredménye az `bin` könyvtárban jelenik meg.

---

# 5. A projekt könyvtárszerkezete fordítás után

Egy egyszerű projekt körülbelül így nézhet ki:

```text
ElsoProgram/
│
├── bin/
│   └── Debug/
│       └── net10.0/
│
├── obj/
│   └── ...
│
├── ElsoProgram.csproj
└── Program.cs
```

## `bin`

A **fordítás eredményeit** tartalmazza.

Például:

- `.dll`
- `.exe`
- `.deps.json`
- `.runtimeconfig.json`

---

## `obj`

A fordítás során létrehozott **ideiglenes és köztes fájlokat** tartalmazza.

Ezt általában nem módosítjuk kézzel.

---

# 6. Mi történik a `dotnet run` során?

Amikor kiadjuk:

```bash
dotnet run
```

egyszerűsítve:

```text
Program.cs
     │
     ▼
.NET SDK
     │
     ▼
Fordítás
     │
     ▼
Assembly
     │
     ▼
.NET Runtime / CLR
     │
     ▼
Program futása
```

---

# 7. Külső NuGet csomagok

Ha egy projekt külső csomagot használ, az bekerülhet a `.csproj` fájlba:

```xml
<ItemGroup>
    <PackageReference Include="ValamilyenCsomag" Version="1.0.0" />
</ItemGroup>
```

A csomagokhoz kapcsolódó információk a projektben létrejövő:

```text
obj/project.assets.json
```

fájlban is megjelennek.

A NuGet csomagokat a globális NuGet gyorsítótár kezeli, ezért a `node_modules`-hoz hasonló könyvtár nincs minden C# projektben.

---

# 8. A legfontosabb fájlok

| Elem         | Feladata                                 |
| ------------ | ---------------------------------------- |
| `Program.cs` | A C# program forráskódja                 |
| `.csproj`    | A projekt konfigurációja                 |
| `bin/`       | Fordítási/futtatási kimenetek            |
| `obj/`       | Köztes fordítási fájlok                  |
| `*.dll`      | .NET assembly                            |
| `*.exe`      | Windows esetén futtatható indítóállomány |

---

# 9. Egy nagyobb konzolos projekt

Ahogy növekszik a program, nem érdemes mindent a `Program.cs` fájlban tartani.

Például:

```text
ElsoProgram/
│
├── Models/
│   └── Person.cs
│
├── Services/
│   └── PersonService.cs
│
├── Utilities/
│   └── ConsoleHelper.cs
│
├── Program.cs
├── ElsoProgram.csproj
│
├── bin/
└── obj/
```

Például a `Person.cs`:

```csharp
namespace ElsoProgram.Models;

public class Person
{
    public string Name { get; set; }
    public int Age { get; set; }
}
```

A `Program.cs` pedig felhasználhatja:

```csharp
using ElsoProgram.Models;

Person person = new Person
{
    Name = "Péter",
    Age = 30
};

Console.WriteLine(person.Name);
```

---

# 10. A konzolos projekt működésének modellje

A legfontosabb összefüggést így érdemes megjegyezni:

```text
                 C# projekt
                     │
          ┌──────────┴──────────┐
          │                     │
      Program.cs            .csproj
          │                     │
     forráskód             konfiguráció
          │                     │
          └──────────┬──────────┘
                     │
                     ▼
                 .NET SDK
                     │
                     ▼
                  Fordítás
                     │
                     ▼
                    IL
                     │
                     ▼
                   CLR
                     │
                     ▼
                    JIT
                     │
                     ▼
              Gépi kód / CPU
```

### Röviden

Egy C# konzolos projekt **forráskódját** elsősorban a `.cs` fájlok tartalmazzák, a projekt **beállításait** pedig a `.csproj` fájl. A `dotnet build` a projektet lefordítja, a fordítás eredménye a `bin` könyvtárba kerül, míg az `obj` a fordítás köztes fájljait tartalmazza. A `dotnet run` a projektet szükség esetén lefordítja, majd elindítja a .NET futtatókörnyezetben.
