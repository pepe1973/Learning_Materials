# Mire használjuk a `using` utasítást?

A C# **`using` utasítás** leggyakoribb feladata, hogy egy namespace típusait **rövidebb névvel elérhetővé tegye**, így nem kell minden alkalommal kiírni a teljes namespace-nevet.

## 1. Egyszerű példa

Tegyük fel, hogy a `Console` osztályt szeretnénk használni.

Teljes névvel:

```csharp
System.Console.WriteLine("Hello!");
```

A `using` segítségével:

```csharp
using System;

Console.WriteLine("Hello!");
```

A:

```csharp
using System;
```

tehát lehetővé teszi, hogy a `System` namespace-ben található típusokra rövidebb néven hivatkozzunk.

---

## 2. Saját namespace használata

Tegyük fel, hogy van egy osztályunk:

```csharp
namespace MyShop.Models;

public class Product
{
    public string Name { get; set; }
}
```

Egy másik fájlban használhatjuk így:

```csharp
using MyShop.Models;

Product product = new Product();
```

`using` nélkül:

```csharp
MyShop.Models.Product product = new MyShop.Models.Product();
```

A `using` tehát elsősorban **kényelmesebbé és olvashatóbbá teszi a kódot**.

---

# 3. Fontos: a `using` nem importálja a kódot

A `using` nem azt jelenti, hogy az adott namespace tartalma fizikailag bekerül a fájlba.

Csak azt mondjuk a fordítónak, hogy egy adott namespace-ben található típusokat **rövidebb névvel is szeretnénk elérni**.

Például:

```csharp
using System;

Console.WriteLine("Hello");
```

ugyanazt a `Console` osztályt használja, mint:

```csharp
System.Console.WriteLine("Hello");
```

---

# 4. Több `using` is lehet

Egy C# fájl elején több namespace-t is megadhatunk:

```csharp
using System;
using System.IO;
using System.Collections.Generic;
```

Ezután használhatjuk például:

```csharp
Console.WriteLine("Hello");

File.WriteAllText("adat.txt", "Hello");

List<string> nevek = new List<string>();
```

---

# 5. Namespace-ütközés kezelése

Előfordulhat, hogy két namespace-ben ugyanolyan nevű osztály található.

Például:

```text
MyShop.Models.Product
Warehouse.Models.Product
```

Mindkettőt használni szeretnénk.

Ilyenkor használhatunk alias-t:

```csharp
using ShopProduct = MyShop.Models.Product;
using WarehouseProduct = Warehouse.Models.Product;
```

Ezután:

```csharp
ShopProduct product1 = new ShopProduct();

WarehouseProduct product2 = new WarehouseProduct();
```

Az alias segítségével egyértelművé tettük, hogy melyik `Product` osztályt használjuk.

---

# 6. A `using` másik fontos szerepe

A `using` kulcsszónak van egy **másik, teljesen eltérő használata is**: erőforrások automatikus felszabadítására szolgál.

Például egy fájl megnyitásakor:

```csharp
using (StreamReader reader = new StreamReader("adat.txt"))
{
    string tartalom = reader.ReadToEnd();
}
```

A `using` blokk végén a `StreamReader` automatikusan felszabadul.

Modern C#-ban ezt rövidebben is írhatjuk:

```csharp
using StreamReader reader = new StreamReader("adat.txt");

string tartalom = reader.ReadToEnd();
```

Ez **nem ugyanaz a `using` használat**, mint:

```csharp
using System;
```

Az első a **namespace-ek/type-ok elérését**, a második az **erőforrások automatikus felszabadítását** szolgálja.

---

## Összefoglalva

A `using` két fontos szerepben jelenik meg:

| Használat            | Példa                      | Feladat                              |
| -------------------- | -------------------------- | ------------------------------------ |
| Namespace használata | `using System;`            | Rövidebb típusnevek használata       |
| Erőforrás kezelése   | `using (StreamReader ...)` | Erőforrás automatikus felszabadítása |

A mostani **namespace** témakörben tehát elsősorban ezt érdemes megjegyezni:

```csharp
using System;
```

→ **Lehetővé teszi, hogy a `System` namespace típusait a teljes név kiírása nélkül használjuk.**
