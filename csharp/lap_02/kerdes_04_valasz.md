# Hogyan hozunk létre egy `C# winformos alkalmazást` a `Visual Studio 2022`-ben `Windows Forms App sablonnal` (template)?

Természetesen. A **C# WinForms alkalmazás** létrehozásához a Visual Studio 2022-ben a **Windows Forms App** sablont használjuk. Az alábbi lépések a modern, **.NET-alapú WinForms** projektre vonatkoznak.

## 1. A Visual Studio 2022 indítása

Indítsd el a **Visual Studio 2022**-t.

A kezdőképernyőn válaszd a:

**Create a new project**
(_Új projekt létrehozása_) lehetőséget.

![Image](https://images.openai.com/static-rsc-4/7HXt9xPYOnrb0jvCoPHty3OTNGwex2a-9Zln8VdFzsj4mbC5OpPs7thgwBkCjBl7uqVkY0xqkJkOJL0iHRuG7JCSBbp22nFjaBHWH908JFHWVEvPqpV5f8dOrlQ_dA0NaEEqpiY734rPCZTaTO3isiDg9zwGDPRhLn4deoWdMT3Y0uv8x8NJlpyxur9d_RB-?purpose=fullsize)

---

## 2. A Windows Forms App sablon kiválasztása

A **Create a new project** ablak keresőmezőjébe írd be:

```text
Windows Forms App
```

A találatok között válaszd ki:

**Windows Forms App**

Ellenőrizd, hogy:

- **Language:** C#
- **Platform:** Windows
- **Project type:** Desktop

Ezután kattints a **Next** gombra.

![Image](https://images.openai.com/static-rsc-4/odNUIunJZ-6SmMo8ljDIE17FG8dFKuCktyQGIv6ifh5pY2J6pt_LncSKbgYtQbtLRWz-ybUIPhqgpl4zvlJi-NKw7PHaWVMLrYeVE3sseBfUFIDr8vCaRgmOhEP1lSqOEXnm9OhvmhzbhwqVt5yWyO-PT39NvijFTMxooDNbMfUGgH5BGQoBVxu16MonDpz0?purpose=fullsize)

### Fontos

Ha modern .NET alkalmazást szeretnél készíteni, a **Windows Forms App** sablont válaszd.

Ne keverd össze a:

```text
Windows Forms App
```

és a:

```text
Windows Forms App (.NET Framework)
```

sablonokat.

A második a régebbi **.NET Framework** technológiát használja.

---

# 3. A projekt adatainak megadása

Megjelenik a **Configure your new project** ablak.

### Project name

Adj nevet a projektnek.

Például:

```text
ElsoWinForms
```

### Location

Itt adhatod meg, hogy hová kerüljön a projekt.

Például:

```text
C:\Projektek
```

### Solution name

Például:

```text
ElsoWinForms
```

Egyszerű projektnél a Project és a Solution neve lehet azonos.

Ezután kattints a **Next** gombra.

![Image](https://images.openai.com/static-rsc-4/Z1q4f3vthHFXlDWlXuZ-wgdEqqEe9leKUZGBgiJ1pPSy_WrY-RKZN8ps5jKQYO52qWbA3VaL3A0Tpn2iGYkS7uNTvAjcvxAeTzkOBxP8OmqXv5s0SWpxr4SH2z4YpbNIvYDphTWBuMVRudSCbVoeqF4sDKIe54_Y-CXdLGLCyGTDHPC7I-91uzTahLH_KYZG?purpose=fullsize)

---

# 4. A .NET verzió kiválasztása

A következő képernyőn az **Additional information** résznél találod a **Framework** mezőt.

Például:

```text
.NET 8.0 (Long Term Support)
```

vagy a Visual Studio 2022 által felajánlott újabb stabil .NET-verziót.

Ha több verzió közül választhatsz, tanulási célra egy **LTS (Long Term Support)** verzió jó választás.

Ezután kattints a:

**Create**

gombra.

![Image](https://images.openai.com/static-rsc-4/uYrlZQcYdLKxQylSaTq0blDVrvbZS7kSJTYEQJJIPkX6H8aUSlWYWysUy8qUClIHe5butVcnpGg9pr11WyXYByf9_Cf6gLMQ_LHWkK8cyR7U0QIgK0f6eb4wPhkmagEp7p0PyBZONKBJcUhD7TFZGabgT1dzUlehVw99kX-R0gVzWPMwhVfogt-TraKxXz9R?purpose=fullsize)

---

# 5. A WinForms projekt létrejön

A Visual Studio létrehozza a projektet, és megjelenik a **Windows Forms Designer**.

A **Solution Explorerben** körülbelül ezt láthatod:

```text
Solution 'ElsoWinForms'
│
└── ElsoWinForms
    │
    ├── Dependencies
    │
    ├── Form1.cs
    ├── Form1.Designer.cs
    ├── Form1.resx
    ├── Program.cs
    │
    └── ElsoWinForms.csproj
```

![Image](https://images.openai.com/static-rsc-4/trc_4v8up3iS3I-DA7s2GVYtTZclQIRdUQ9dLgKpcEKPl-w27TVf6qRFk0WbYSZd9ZvdBblfYxp18MIFtHmZ7RjfyxZKRIdNcFftkXwHZhX3knOmIcyDKtH-4B3RzNeZeoE6rIhd6CfqBybVXQ5f8_aWGwMbMLxI6GHIMYeqltq3QeQkLqDJQGYoJ2F4daSX?purpose=fullsize)

---

# 6. A `Form1` – az alkalmazás ablaka

A Visual Studio megnyitja a:

```text
Form1.cs [Design]
```

nézetet.

Ez a **Windows Forms Designer**.

Itt vizuálisan megtervezheted az alkalmazás ablakát.

Például a Toolboxból ráhúzhatsz:

- `Button`
- `Label`
- `TextBox`
- `CheckBox`
- `RadioButton`
- `ComboBox`
- `ListBox`
- `PictureBox`
- `DataGridView`

vezérlőket.

Például:

```text
┌─────────────────────────────────┐
│          Első program           │
├─────────────────────────────────┤
│                                 │
│ Név: ┌──────────────────────┐   │
│      │                      │   │
│      └──────────────────────┘   │
│                                 │
│          ┌──────────┐           │
│          │  OK      │           │
│          └──────────┘           │
│                                 │
└─────────────────────────────────┘
```

---

# 7. Vezérlő hozzáadása

A **Toolbox** ablakból húzz egy `Button` vezérlőt a formra.

A **Properties** ablakban módosíthatod például:

```text
Name = btnOK
Text = OK
```

A `Name` a programból használható azonosító.

A `Text` pedig a gombon megjelenő szöveg.

---

# 8. Eseménykezelő létrehozása

A gombra **duplán kattintva** a Visual Studio létrehoz egy `Click` eseménykezelőt.

Például:

```csharp
private void btnOK_Click(object sender, EventArgs e)
{
}
```

Írjuk bele:

```csharp
private void btnOK_Click(object sender, EventArgs e)
{
    MessageBox.Show("Hello, WinForms!");
}
```

Most, amikor a felhasználó rákattint a gombra, megjelenik az üzenetablak.

Ez a WinForms egyik legfontosabb működési elve:

```text
Felhasználó
     │
     ▼
Gombra kattint
     │
     ▼
Click esemény
     │
     ▼
btnOK_Click()
     │
     ▼
MessageBox.Show()
```

---

# 9. A `Form1.cs` szerepe

A:

```text
Form1.cs
```

elsősorban az alkalmazás saját logikáját tartalmazza.

Például:

```csharp
namespace ElsoWinForms;

public partial class Form1 : Form
{
    public Form1()
    {
        InitializeComponent();
    }

    private void btnOK_Click(object sender, EventArgs e)
    {
        MessageBox.Show("Hello, WinForms!");
    }
}
```

A:

```csharp
InitializeComponent();
```

hívás inicializálja a Designer által létrehozott vezérlőket.

---

# 10. A `Form1.Designer.cs` szerepe

A:

```text
Form1.Designer.cs
```

tartalmazza a grafikus felület létrehozásának kódját.

Például:

```csharp
this.btnOK = new Button();
```

és:

```csharp
this.btnOK.Text = "OK";
```

valamint a gomb:

- pozícióját;
- méretét;
- nevét;
- egyéb tulajdonságait;
- eseményeit.

### Fontos!

Ezt a fájlt általában **nem kézzel szerkesztjük**.

Ha a Designerben megváltoztatod a formot, a Visual Studio módosítja ezt a fájlt.

---

# 11. Miért van két `Form1` fájl?

A két fájl:

```text
Form1.cs
Form1.Designer.cs
```

ugyanahhoz az osztályhoz tartozik.

A `partial` kulcsszó teszi ezt lehetővé:

```csharp
public partial class Form1 : Form
```

Egyszerűsítve:

```text
             Form1 osztály
                  │
          ┌───────┴────────┐
          │                │
     Form1.cs       Form1.Designer.cs
          │                │
    saját program-     GUI létre-
       logika             hozása
```

Ez lehetővé teszi, hogy a Visual Studio által generált kód elkülönüljön a saját programkódodtól.

---

# 12. A `Program.cs` szerepe

A `Program.cs` az alkalmazás **belépési pontját** tartalmazza.

Egy modern WinForms projektben például:

```csharp
namespace ElsoWinForms;

internal static class Program
{
    [STAThread]
    static void Main()
    {
        ApplicationConfiguration.Initialize();
        Application.Run(new Form1());
    }
}
```

A legfontosabb sor:

```csharp
Application.Run(new Form1());
```

Ez elindítja a `Form1` ablakot és a WinForms alkalmazás eseménykezelését.

---

# 13. A `.csproj` fájl

A:

```text
ElsoWinForms.csproj
```

a projekt konfigurációs fájlja.

Egy modern WinForms projektben például:

```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>WinExe</OutputType>
    <TargetFramework>net8.0-windows</TargetFramework>
    <Nullable>enable</Nullable>
    <UseWindowsForms>true</UseWindowsForms>
    <ImplicitUsings>enable</ImplicitUsings>
  </PropertyGroup>

</Project>
```

A legfontosabb beállítások:

### `OutputType`

```xml
<OutputType>WinExe</OutputType>
```

Windows grafikus alkalmazás kimenetét jelzi.

### `TargetFramework`

```xml
<TargetFramework>net8.0-windows</TargetFramework>
```

Azt jelzi, hogy Windows-specifikus .NET alkalmazást készítünk.

### `UseWindowsForms`

```xml
<UseWindowsForms>true</UseWindowsForms>
```

Engedélyezi a Windows Forms használatát.

---

# 14. Az alkalmazás futtatása

A Visual Studio felső részén kattints a:

**▶ Start**

gombra.

Vagy használhatod:

```text
F5
```

billentyűt.

A form megjelenik egy külön Windows-ablakban.

![Image](https://images.openai.com/static-rsc-4/UZLP-TMS511PpNOsyRnR-uU7Tz4Hm1Hpyr5_ugfUBfHuGqzrbyKFacS4bW4RtqLwLaFsPOwn8h_Eb7dG0r25mlDSjpm5--ZSwHLYXukGaFpeiWTPWMbFclu-IpMFmCs8h5PKCvRS-M08wtmFtYvqu7bDA5vJEj_91P80EwV6uvtbO9J-yjZzqX9bzlFGthXk?purpose=fullsize)

Ha például egy `Hello` gombot készítettél, annak megnyomásakor megjelenhet:

```text
┌─────────────────────────┐
│    Hello, WinForms!     │
│                         │
│         [ OK ]          │
└─────────────────────────┘
```

---

# 15. A teljes projektstruktúra

Egy egyszerű WinForms projekt:

```text
ElsoWinForms/
│
├── bin/
│
├── obj/
│
├── Form1.cs
├── Form1.Designer.cs
├── Form1.resx
├── Program.cs
│
└── ElsoWinForms.csproj
```

| Elem                | Feladata                                |
| ------------------- | --------------------------------------- |
| `Program.cs`        | Az alkalmazás indítása                  |
| `Form1.cs`          | Saját programlogika és eseménykezelők   |
| `Form1.Designer.cs` | A grafikus felület létrehozásának kódja |
| `Form1.resx`        | Erőforrások                             |
| `.csproj`           | Projektbeállítások                      |
| `bin`               | Fordítási kimenetek                     |
| `obj`               | Köztes fordítási fájlok                 |

---

# 16. A teljes folyamat egyben

```text
Visual Studio 2022
        │
        ▼
Create a new project
        │
        ▼
Windows Forms App
        │
        ▼
C#
        │
        ▼
Next
        │
        ▼
Projekt neve
        │
        ▼
Next
        │
        ▼
.NET verzió
        │
        ▼
Create
        │
        ▼
Form1 megjelenik
        │
        ▼
Vezérlők elhelyezése
        │
        ▼
Tulajdonságok beállítása
        │
        ▼
Eseménykezelők létrehozása
        │
        ▼
F5 / Start
        │
        ▼
Windows alkalmazás
```

### A legfontosabb különbség a konzolos alkalmazáshoz képest

Konzolos alkalmazásnál jellemzően:

```text
Program.cs
    │
    ▼
Console.WriteLine()
Console.ReadLine()
```

WinForms alkalmazásnál pedig:

```text
Program.cs
    │
    ▼
Form
    │
    ├── Button
    ├── TextBox
    ├── Label
    └── ...
          │
          ▼
      Események
          │
          ▼
    Eseménykezelők
```

Vagyis a WinForms alkalmazás alapvetően **grafikus és eseményvezérelt** program. A felhasználó műveletei – például kattintás, szövegbevitel vagy az ablak bezárása – eseményeket váltanak ki, amelyekhez a program megfelelő eseménykezelőket rendel.
