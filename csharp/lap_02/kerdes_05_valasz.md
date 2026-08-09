# Mit értünk `névtér` (`namespace`) alatt?

A **névtér (namespace)** egy olyan C#-beli logikai névterület, amelyben az osztályokat, interfészeket, enumokat, struktúrákat stb. **név szerint csoportosítjuk és elkülönítjük egymástól**.

Egyszerűen fogalmazva: a namespace segít elkerülni a **névütközéseket**, és rendszerezi a program kódját.

## 1. Egyszerű példa

```csharp
namespace WebShop;

class Product
{
    public string Name { get; set; }
}
```

Ebben:

```csharp
namespace WebShop;
```

azt mondja meg, hogy a `Product` osztály a `WebShop` névtérhez tartozik.

A teljes neve tulajdonképpen:

```text
WebShop.Product
```

---

## 2. Miért van szükség névterekre?

Tegyük fel, hogy két különböző könyvtárban is van egy `Product` nevű osztály:

```csharp
namespace WebShop.Models
{
    class Product
    {
    }
}
```

és:

```csharp
namespace Warehouse.Models
{
    class Product
    {
    }
}
```

Mindkettő neve `Product`, mégsem ütköznek, mert különböző namespace-ben vannak.

A teljes nevük:

```text
WebShop.Models.Product
Warehouse.Models.Product
```

Ez hasonló ahhoz, mintha két külön mappában lenne egy-egy azonos nevű fájl:

```text
WebShop/
    Product.cs

Warehouse/
    Product.cs
```

---

## 3. Namespace hierarchia

A névterek hierarchikusan is felépíthetők:

```csharp
namespace MyShop
{
}
```

vagy:

```csharp
namespace MyShop.Models
{
}
```

vagy:

```csharp
namespace MyShop.Models.Products
{
}
```

Ez logikailag így néz ki:

```text
MyShop
│
├── Models
│   │
│   └── Products
│
└── Services
```

Egy nagyobb alkalmazásban például:

```text
MyShop.Models
MyShop.Services
MyShop.Controllers
MyShop.Data
```

névtereket használhatunk.

---

## 4. Hogyan használjuk a `using` utasítást?

Ha egy másik namespace-ben található osztályt szeretnénk használni, megadhatjuk a teljes nevét:

```csharp
MyShop.Models.Product product = new MyShop.Models.Product();
```

Ez azonban hosszú.

Ezért használhatjuk a:

```csharp
using MyShop.Models;
```

utasítást:

```csharp
using MyShop.Models;

Product product = new Product();
```

A `using` tehát lehetővé teszi, hogy ne kelljen minden alkalommal kiírnunk a teljes namespace-t.

---

## 5. A .NET is rengeteg namespace-t használ

Például:

```csharp
using System;
```

A `System` namespace számos alapvető .NET típust tartalmaz.

Például:

```csharp
Console.WriteLine("Hello!");
```

A `Console` osztály teljes neve:

```text
System.Console
```

Ezért írhatnánk akár így is:

```csharp
System.Console.WriteLine("Hello!");
```

A `using System;` segítségével elegendő:

```csharp
Console.WriteLine("Hello!");
```

---

## 6. WinForms esetén

A korábbi WinForms példánkban például:

```csharp
namespace ElsoWinForms;

public partial class Form1 : Form
{
    ...
}
```

Itt:

```csharp
namespace ElsoWinForms;
```

azt jelenti, hogy a `Form1` osztály az `ElsoWinForms` namespace része.

A `Form` pedig a `System.Windows.Forms` namespace-ből származik:

```csharp
using System.Windows.Forms;
```

Így írhatjuk:

```csharp
public partial class Form1 : Form
```

ahelyett, hogy:

```csharp
public partial class Form1 : System.Windows.Forms.Form
```

---

## 7. Namespace és mappa nem ugyanaz

Fontos különbség:

**A namespace nem fizikai mappa.**

Például:

```text
Models/
    Product.cs
```

fájl fizikailag lehet egy `Models` nevű mappában, és tartalmazhatja:

```csharp
namespace MyShop.Entities;
```

A mappa neve és a namespace neve **nem kötelezően azonos**.

A gyakorlatban azonban érdemes őket összhangban tartani, mert így könnyebb átlátni a projektet.

---

## 8. Röviden

A **namespace** tehát:

- logikailag csoportosítja a kód elemeit;
- segít elkerülni a névütközéseket;
- hierarchikusan felépíthető;
- lehetővé teszi a teljes típusnevek használatát;
- a `using` segítségével kényelmesebben érhetjük el a benne található típusokat.

A legfontosabb összefüggés:

```text
namespace
    │
    ├── class
    ├── interface
    ├── enum
    ├── struct
    └── ...
```

Például:

```csharp
namespace MyShop.Models;

class Product
{
}
```

ahol a `Product` teljes neve:

```text
MyShop.Models.Product
```

**Érdemes a namespace-t úgy elképzelni, mint egy logikai „névtartományt”, amelyben a program elemei egyedi névvel azonosíthatók.**
