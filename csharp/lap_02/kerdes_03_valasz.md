# Hogyan épül fel `C# winformos projekt`?

A **C# Windows Forms (WinForms) projekt** felépítése hasonlít a konzolos C# projekthez, de kiegészül a **grafikus felhasználói felület (GUI)** kezeléséhez szükséges fájlokkal.

A WinForms alkalmazásban az ablakokat, gombokat, szövegmezőket stb. **vezérlőknek (controls)** nevezzük.

## 1. WinForms projekt létrehozása

A .NET CLI segítségével például:

```bash
dotnet new winforms -n ElsoWinForms
```

Egy egyszerű projekt kezdetben körülbelül így néz ki:

```text
ElsoWinForms/
│
├── Form1.cs
├── Form1.Designer.cs
├── Form1.resx
├── Program.cs
└── ElsoWinForms.csproj
```

A projekt később természetesen sokkal több fájlt tartalmazhat.

---

# 2. `Program.cs`

Ez az alkalmazás **belépési pontja**.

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

A legfontosabb rész:

```csharp
Application.Run(new Form1());
```

Ez létrehozza a `Form1` ablakot, és elindítja a WinForms alkalmazás **üzenetkezelő ciklusát**.

---

# 3. `Form1.cs`

Ez az ablakhoz tartozó **saját programkód**.

Például:

```csharp
namespace ElsoWinForms;

public partial class Form1 : Form
{
    public Form1()
    {
        InitializeComponent();
    }

    private void btnHello_Click(object sender, EventArgs e)
    {
        MessageBox.Show("Hello!");
    }
}
```

Itt írjuk meg például:

- a gombok eseménykezelőit;
- az üzleti logikát;
- az adatok feldolgozását;
- a felhasználói műveletekre adott válaszokat.

---

# 4. `Form1.Designer.cs`

Ez a fájl tartalmazza az ablak **felületének létrehozásához szükséges C# kódot**.

Például egy gomb létrehozása:

```csharp
this.btnHello = new Button();
```

majd tulajdonságainak beállítása:

```csharp
this.btnHello.Location = new Point(100, 100);
this.btnHello.Name = "btnHello";
this.btnHello.Size = new Size(100, 30);
this.btnHello.Text = "Hello";
```

Az eseménykezelő hozzárendelése is itt történhet:

```csharp
this.btnHello.Click += btnHello_Click;
```

### Fontos!

Ezt a fájlt általában **nem kézzel szerkesztjük**.

A Visual Studio Windows Forms Designer automatikusan módosítja, amikor például:

- gombot helyezünk az ablakra;
- átméretezzük;
- megváltoztatjuk a szövegét;
- beállítjuk egy vezérlő tulajdonságait.

---

# 5. `Form1.resx`

Ez egy **erőforrásfájl**.

A `.resx` fájlban különböző erőforrások tárolhatók, például:

- képek;
- ikonok;
- szöveges erőforrások;
- lokalizációs adatok.

Nem minden egyszerű WinForms projekt használja jelentős mértékben, de a Designer számára fontos lehet.

---

# 6. `.csproj`

A projekt konfigurációját tartalmazza.

Egy WinForms projektben például:

```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>WinExe</OutputType>
    <TargetFramework>net10.0-windows</TargetFramework>
    <Nullable>enable</Nullable>
    <UseWindowsForms>true</UseWindowsForms>
    <ImplicitUsings>enable</ImplicitUsings>
  </PropertyGroup>

</Project>
```

A fontosabb beállítások:

### `OutputType`

```xml
<OutputType>WinExe</OutputType>
```

Azt jelzi, hogy Windows grafikus alkalmazásról van szó.

### `TargetFramework`

```xml
<TargetFramework>net10.0-windows</TargetFramework>
```

A `-windows` jelzi, hogy a projekt Windows-specifikus API-kat használ.

### `UseWindowsForms`

```xml
<UseWindowsForms>true</UseWindowsForms>
```

Engedélyezi a Windows Forms használatát.

---

# 7. A `Form` és a vezérlők

A WinForms alkalmazás központi eleme a **Form**.

```text
Application
     │
     ▼
   Form1
     │
     ├── Button
     ├── TextBox
     ├── Label
     ├── CheckBox
     └── ComboBox
```

A `Form` maga is egy vezérlőhierarchia része.

Például:

```csharp
Button button = new Button();
TextBox textBox = new TextBox();
Label label = new Label();
```

Ezeket a formhoz lehet hozzáadni:

```csharp
Controls.Add(button);
Controls.Add(textBox);
Controls.Add(label);
```

A Visual Studio Designer ezt a munkát automatikusan elvégzi.

---

# 8. Eseményvezérelt működés

A WinForms egyik legfontosabb jellemzője az **eseményvezérelt programozás**.

Például a felhasználó rákattint egy gombra:

```text
Felhasználó
     │
     ▼
Gomb megnyomása
     │
     ▼
Click esemény
     │
     ▼
Eseménykezelő
     │
     ▼
btnHello_Click()
```

Az eseménykezelő:

```csharp
private void btnHello_Click(object sender, EventArgs e)
{
    MessageBox.Show("Hello!");
}
```

---

# 9. `partial` osztály

A `Form1` két fájlban van megosztva:

```text
Form1.cs
Form1.Designer.cs
```

Mindkettő ugyanahhoz az osztályhoz tartozik:

```csharp
public partial class Form1 : Form
```

A `partial` kulcsszó teszi lehetővé, hogy egy osztály definícióját több fájlban írjuk le.

```text
          Form1 osztály
                │
        ┌───────┴───────┐
        │               │
   Form1.cs       Form1.Designer.cs
        │               │
  saját logika      GUI létrehozása
```

Ez nagyon fontos WinForms fogalom.

---

# 10. Egy tipikus nagyobb WinForms projekt

Ahogy nő az alkalmazás, érdemes külön mappákba szervezni a kódot:

```text
ElsoWinForms/
│
├── Forms/
│   ├── MainForm.cs
│   ├── MainForm.Designer.cs
│   ├── MainForm.resx
│   │
│   ├── LoginForm.cs
│   ├── LoginForm.Designer.cs
│   └── LoginForm.resx
│
├── Models/
│   ├── User.cs
│   └── Product.cs
│
├── Services/
│   ├── UserService.cs
│   └── ProductService.cs
│
├── Data/
│   └── DatabaseContext.cs
│
├── Program.cs
├── ElsoWinForms.csproj
│
├── bin/
└── obj/
```

Ez már egy komolyabb alkalmazás struktúrája.

---

# 11. A WinForms projekt működése

A teljes folyamat leegyszerűsítve:

```text
                 Program.cs
                     │
                     ▼
             Application.Run()
                     │
                     ▼
                  Form1
                     │
          ┌──────────┴──────────┐
          │                     │
          ▼                     ▼
 Form1.Designer.cs          Form1.cs
          │                     │
     GUI létrehozása       Programlogika
          │                     │
          └──────────┬──────────┘
                     │
                     ▼
             Windows Forms
                     │
                     ▼
                Windows
```

---

# 12. Konzolos és WinForms projekt összehasonlítása

| Konzolos                      | WinForms                   |
| ----------------------------- | -------------------------- |
| `Program.cs`                  | `Program.cs`               |
| `.csproj`                     | `.csproj`                  |
| Konzol a felhasználói felület | Form + Controls            |
| Szöveges interakció           | Grafikus interakció        |
| `Console.ReadLine()`          | `TextBox`, `Button` stb.   |
| `Console.WriteLine()`         | `Label`, `MessageBox` stb. |
| Hagyományosan lineárisabb     | Eseményvezérelt            |

---

## A legfontosabb fájlok röviden

```text
Form1.cs
    → Saját programlogika, eseménykezelők

Form1.Designer.cs
    → A grafikus felület létrehozásának kódja

Form1.resx
    → Formhoz kapcsolódó erőforrások

Program.cs
    → Az alkalmazás indítása

*.csproj
    → Projektbeállítások
```

### A legfontosabb gondolat

A **WinForms projekt lényegében egy .NET projekt, amelyben a konzolos felület helyett grafikus felhasználói felületet használunk**. A `Program.cs` elindítja az alkalmazást, a `Form1` jelenti az ablakot, a `Form1.Designer.cs` létrehozza az ablak vezérlőit, a `Form1.cs` pedig elsősorban az alkalmazás saját logikáját és az eseménykezelőket tartalmazza.
