# Hogyan lehet `lefordítani` és `futtatni` a `C# projekteket`?

A C# projekt **lefordítását (build)** és **futtatását (run)** többféleképpen is elvégezhetjük. Mivel eddig a Visual Studio 2022 és a .NET Framework/.NET témákat néztük, érdemes különválasztani a **Visual Studio** és a **.NET CLI** használatát.

## 1. Visual Studio 2022 használatával

A legegyszerűbb módszer, ha a projektet a Visual Studio 2022-ben nyitjuk meg.

### Fordítás – Build

A menüben:

**Build → Build Solution**

vagy billentyűzettel:

```text
Ctrl + Shift + B
```

A Visual Studio ekkor lefordítja a projektet.

Ha nincs fordítási hiba, a **Build succeeded** üzenetet kapjuk.

---

## 2. Futtatás hibakeresés nélkül

A program futtatásához választhatjuk:

**Debug → Start Without Debugging**

vagy:

```text
Ctrl + F5
```

Konzolos alkalmazás esetén megjelenik a konzolablak:

```text
Hello World!
```

---

## 3. Futtatás hibakereséssel

A:

```text
F5
```

billentyűvel indíthatjuk a programot **debug módban**.

Ez különösen hasznos, ha hibát keresünk a programban.

Ilyenkor használhatunk például:

- breakpointokat;
- változók vizsgálatát;
- lépésenkénti végrehajtást;
- Call Stack ablakot;
- Locals ablakot.

A folyamat:

```text
C# forráskód
      │
      ▼
   Build
      │
      ▼
  Fordítás
      │
      ▼
  Assembly
      │
      ▼
     Run
      │
      ▼
   Program
```

---

# 4. .NET CLI használata

A C# projektek nem csak Visual Studio segítségével kezelhetők.

Terminálból is használhatjuk a **.NET CLI-t**.

Ha például van egy projektünk:

```text
ElsoProgram/
│
├── Program.cs
└── ElsoProgram.csproj
```

lépjünk be a projekt könyvtárába:

```bash
cd ElsoProgram
```

### Fordítás

```bash
dotnet build
```

A `dotnet build` lefordítja a projektet.

---

## 5. Futtatás

A projekt futtatására:

```bash
dotnet run
```

A `dotnet run` általában szükség esetén előbb le is fordítja a projektet, majd elindítja.

Például:

```text
C:\Projektek\ElsoProgram> dotnet run

Hello World!
```

---

# 6. A `dotnet build` és `dotnet run` kapcsolata

Fontos különbség:

### `dotnet build`

**Lefordítja** a projektet.

```bash
dotnet build
```

### `dotnet run`

**Lefordítja, ha szükséges, majd futtatja**.

```bash
dotnet run
```

Tehát fejlesztés közben általában elegendő:

```bash
dotnet run
```

---

# 7. Mi történik fordításkor?

A C# forráskód:

```csharp
Console.WriteLine("Hello World!");
```

nem közvetlenül gépi kóddá alakul.

Egyszerűsítve:

```text
Program.cs
    │
    ▼
C# fordító
    │
    ▼
IL (Intermediate Language)
    │
    ▼
.NET Assembly
    │
    ▼
.NET Runtime
    │
    ▼
JIT fordító
    │
    ▼
Gépi kód
    │
    ▼
CPU
```

A fordítás eredménye többek között egy **assembly**, például egy `.dll` vagy megfelelő projektbeállítás mellett futtatható `.exe`.

---

# 8. Hová kerül a lefordított program?

A `dotnet build` után általában megjelenik a:

```text
bin
```

könyvtár.

Például:

```text
ElsoProgram/
│
├── bin/
│   └── Debug/
│       └── net8.0/
│           ├── ElsoProgram.dll
│           ├── ElsoProgram.exe
│           └── ...
│
├── obj/
├── Program.cs
└── ElsoProgram.csproj
```

A pontos fájlok és könyvtárak a .NET verziójától és a projekt típusától függhetnek.

---

# 9. Debug és Release mód

C# projektek esetén két gyakori konfiguráció:

```text
Debug
Release
```

### Debug

Fejlesztéshez használjuk:

```bash
dotnet build --configuration Debug
```

vagy:

```text
Visual Studio → Debug
```

Elsősorban hibakereséshez optimalizált.

### Release

A véglegesebb, terjesztésre szánt változathoz:

```bash
dotnet build --configuration Release
```

A kimenet például:

```text
bin/
└── Release/
    └── net8.0/
```

---

# 10. `dotnet run` és közvetlen futtatás

A projektből elkészült alkalmazás bizonyos esetekben közvetlenül is futtatható.

Például egy megfelelő konzolos alkalmazás esetén:

```bash
dotnet ElsoProgram.dll
```

Ez azt jelenti, hogy a `.dll`-t a .NET runtime segítségével futtatjuk.

---

# 11. Visual Studio esetén a legfontosabb billentyűk

| Művelet               | Billentyű          |
| --------------------- | ------------------ |
| Build Solution        | `Ctrl + Shift + B` |
| Futtatás debug módban | `F5`               |
| Futtatás debug nélkül | `Ctrl + F5`        |
| Debug indítása        | `F5`               |
| Debug leállítása      | `Shift + F5`       |

---

# 12. Konzolos és WinForms projekt

A fordítási folyamat alapvetően mindkét esetben hasonló.

### Console App

```text
C# kód
  ↓
Build
  ↓
Assembly
  ↓
Run
  ↓
Konzolablak
```

### WinForms

```text
C# kód
  ↓
Build
  ↓
Assembly
  ↓
Run
  ↓
Windows Form
```

A különbség elsősorban az alkalmazás típusában és működésében van, nem abban, hogy hogyan fordítja le a C# kódot a .NET.

---

## 13. A legfontosabb parancsok

Ha **.NET CLI**-t használunk, ezt a négyet érdemes elsőként megtanulni:

```bash
dotnet build
```

→ projekt lefordítása

```bash
dotnet run
```

→ projekt futtatása

```bash
dotnet clean
```

→ korábbi fordítási eredmények törlése

```bash
dotnet restore
```

→ NuGet-függőségek visszaállítása

A fejlesztés során a leggyakoribb páros:

```text
dotnet build
     ↓
  fordítás

dotnet run
     ↓
  futtatás
```

**Röviden:** Visual Studio 2022-ben a `Build Solution`/`Ctrl+Shift+B` fordít, az `F5` fordítás után hibakereséssel futtat, a `Ctrl+F5` pedig hibakeresés nélkül futtat. Terminálból ugyanezt elsősorban a `dotnet build` és `dotnet run` parancsokkal végezhetjük el.
