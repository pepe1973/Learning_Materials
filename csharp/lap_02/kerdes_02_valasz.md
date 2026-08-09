# Hogyan hozunk létre egy `C# konzolos alkalmazást` a `Visual Studio 2022`-ben `Console App sablonnal` (template)?

A **Visual Studio 2022-ben** egy C# konzolos alkalmazás létrehozása néhány lépésből áll. Az alábbi útmutató a **.NET-alapú Console App** létrehozását mutatja be.

![Image](https://images.openai.com/static-rsc-4/DZjKb2KSCfjD1nAZxBme0snK9AWA8nhzt2XYf-sDlTJ6U1MvWAxU8Tqa4Ktjismd1_gm2u6RhPDu3i4z2ykWrrvUD5_G1NJvvEb_emhG9pYrcO_RuUgJ-aZ4SNDfJD9Cg_mFBzgcb7QGYJHt8TfxR7c8iximbz-Zj301UfD12Rh4gRYBR0Oe7L7dOUeL4o34?purpose=fullsize)

![Image](https://images.openai.com/static-rsc-4/cIQO2OaA5ThzhRTnDYDB3meTI7XRgir94RLhXY_JdmgZzdjFXqeO7-PWYg9rhY3U5644qX_hTiIyLGQ35ROKIxrbzJYVayXMmRd7Gebx5GcvCtUKJaBb6TX4fdhnn-RjeCGcdL6jdmoUpfviOZT1cHH-otiIUdljelM4mbZdfPKf-0lDvDb6dp7rGHq_-tPr?purpose=fullsize)

## 1. A Visual Studio 2022 indítása

Indítsd el a **Visual Studio 2022** programot.

A kezdőképernyőn válaszd:

**Create a new project**
→ **Új projekt létrehozása**

---

## 2. A Console App sablon kiválasztása

A keresőmezőbe írd be:

```text
Console App
```

A találatok között keresd meg:

> **Console App**

A nyelvnél legyen:

```text
C#
```

A platformnál:

```text
All platforms
```

Ezután kattints a **Next** gombra.

![Image](https://images.openai.com/static-rsc-4/DZjKb2KSCfjD1nAZxBme0snK9AWA8nhzt2XYf-sDlTJ6U1MvWAxU8Tqa4Ktjismd1_gm2u6RhPDu3i4z2ykWrrvUD5_G1NJvvEb_emhG9pYrcO_RuUgJ-aZ4SNDfJD9Cg_mFBzgcb7QGYJHt8TfxR7c8iximbz-Zj301UfD12Rh4gRYBR0Oe7L7dOUeL4o34?purpose=fullsize)

![Image](https://images.openai.com/static-rsc-4/GWfu0YIyRbJmkRwcTozRzyGLwCiaPD9t8vz4WzVfCSYRLNOkrtVIT9YObJRcAk0GOtdWJY-6VCAx-8o3ha4UkrqXbfJtGWQc4ubUcOsqrTc3h-c2LLO9yp8nRwBn0SxI23_dAGcWXkY66jxLjHsb3xc0-3E2ZIOFRQ6BzY9ailkJsxlOF7fB67BlupeF-XMs?purpose=fullsize)

---

## 3. A projekt adatainak megadása

A következő ablakban a projekt alapvető adatait kell megadni.

### Project name

Például:

```text
ElsoProgram
```

### Location

Itt választhatod ki, hogy a projekt melyik mappába kerüljön.

Például:

```text
C:\Projects
```

A Visual Studio létrehozza:

```text
C:\Projects\ElsoProgram
```

Ezután kattints a **Next** gombra.

---

## 4. A .NET verzió kiválasztása

A következő képernyőn a **Framework** mezőnél választhatod ki a használni kívánt .NET verziót.

Például:

```text
.NET 8.0 (Long Term Support)
```

vagy az adott Visual Studio által felajánlott újabb stabil verziót.

Kezdőként érdemes **LTS (Long Term Support)** verziót választani, ha elérhető.

Ezután:

**Create**

![Image](https://images.openai.com/static-rsc-4/8F0lVBW3TW5l7nB1i506URqIk919VfZy9ui189xbHfA1Bw3INa8-CQxCoL22dh07e6bTg6rmcURzeejBm8zA80sbUbsqRazqKXsGXYg--WlhsDR_7y29e4gAB08nJ3YXQXkj6VRnBtMuVO8iUusrggUJtBPJ59H5enesO7SpiyxyLiFWJIQFZc8XFGcCz3AI?purpose=fullsize)

---

# 5. A Visual Studio létrehozza a projektet

A Solution Explorerben nagyjából ezt fogod látni:

```text
Solution 'ElsoProgram'
│
└── ElsoProgram
    │
    ├── Dependencies
    │
    ├── Program.cs
    │
    └── ElsoProgram.csproj
```

A legfontosabb fájl:

```text
Program.cs
```

Ebben található a program C# forráskódja.

---

# 6. Az első program

A Visual Studio az új projektben általában létrehoz egy ehhez hasonló kódot:

```csharp
Console.WriteLine("Hello, World!");
```

Ez a következőt jelenti:

> Írd ki a `"Hello, World!"` szöveget a konzolra.

---

# 7. A program futtatása

A programot többféleképpen is elindíthatod.

### ▶ Start gomb

A Visual Studio felső részén kattints a zöld:

**▶ Start**

gombra.

Vagy használhatod az:

```text
Ctrl + F5
```

billentyűkombinációt.

A program egy konzolablakban fog elindulni.

Az eredmény:

```text
Hello, World!
```

---

# 8. Saját program készítése

Cseréld le a `Program.cs` tartalmát például erre:

```csharp
Console.WriteLine("Mi a neved?");

string? nev = Console.ReadLine();

Console.WriteLine($"Szia, {nev}!");
```

Futtatás után:

```text
Mi a neved?
Péter
Szia, Péter!
```

Itt már megjelenik a **bemenet és kimenet** fogalma:

```text
Felhasználó
     │
     │ beírja
     ▼
Console.ReadLine()
     │
     ▼
   nev változó
     │
     ▼
Console.WriteLine()
     │
     ▼
Konzol
```

---

# 9. Mi történik a háttérben?

Amikor létrehozod a projektet, a Visual Studio valójában egy **.NET projektet** hoz létre.

A projekt egyik legfontosabb fájlja:

```text
ElsoProgram.csproj
```

Ebben például szerepelhet:

```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>

</Project>
```

A legfontosabb rész:

```xml
<TargetFramework>net8.0</TargetFramework>
```

Ez mondja meg, hogy a projekt a **.NET 8** keretrendszert célozza.

A tényleges verzió természetesen attól függ, hogy a Visual Studio 2022-ben milyen .NET SDK-k vannak telepítve.

---

# 10. A projekt felépítése

A legegyszerűbb konzolos projekt tehát:

```text
ElsoProgram/
│
├── Program.cs
│
└── ElsoProgram.csproj
```

A későbbi fordítás során további könyvtárak is megjelennek:

```text
ElsoProgram/
│
├── bin/
│
├── obj/
│
├── Program.cs
│
└── ElsoProgram.csproj
```

### `Program.cs`

A C# forráskód.

### `.csproj`

A projekt konfigurációja.

### `bin`

A lefordított alkalmazás kimenete.

### `obj`

A fordítás során létrehozott köztes fájlok.

---

# 11. Visual Studio és .NET CLI

Fontos megérteni, hogy a Visual Studio nem egy különleges, csak Visual Studio számára létező projektformátumot használ.

Ugyanezt a projektet a terminálból is létrehozhatnád:

```bash
dotnet new console -n ElsoProgram
```

Majd:

```bash
cd ElsoProgram
```

és:

```bash
dotnet run
```

A Visual Studio lényegében egy grafikus fejlesztői környezetet biztosít a .NET projektek kezeléséhez.

---

## A teljes folyamat röviden

```text
Visual Studio 2022
        │
        ▼
Create a new project
        │
        ▼
Console App
        │
        ▼
C#
        │
        ▼
.NET verzió kiválasztása
        │
        ▼
Create
        │
        ▼
Program.cs
        │
        ▼
C# kód megírása
        │
        ▼
Build
        │
        ▼
Run
        │
        ▼
Konzolablak
```

**A legfontosabb, amit érdemes megjegyezni:** a Visual Studio 2022-ben a **Console App** sablon kiválasztásával egy `.NET` alapú C# projektet hozunk létre. A program kiindulópontja általában a `Program.cs`, a projekt beállításait pedig a `.csproj` fájl tartalmazza.
