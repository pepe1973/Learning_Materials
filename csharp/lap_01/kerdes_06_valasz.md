# Mi az `IL (Intermediate Language)`?

Az **IL (Intermediate Language)** – korábbi nevén **MSIL (Microsoft Intermediate Language)** vagy **CIL (Common Intermediate Language)** – egy **platformfüggetlen köztes nyelv**, amelyre a .NET nyelveken (például C#, F# vagy Visual Basic) írt forráskód először lefordul.

Egyszerűen megfogalmazva:

> **Az IL egy köztes programkód, amely a forráskód és a natív gépi kód között helyezkedik el. A CLR ezt alakítja át futás közben a számítógép által végrehajtható gépi kóddá.**

---

# Miért van szükség az IL-re?

A különböző számítógépek különböző processzorokat használhatnak (például x64 vagy ARM). Ha a C# fordító közvetlenül gépi kódot készítene, minden platformra külön kellene fordítani a programot.

A .NET ehelyett először IL kódot készít.

```text
C# forráskód

       │

       ▼

C# fordító

       │

       ▼

IL (Intermediate Language)

       │

       ▼

CLR + JIT

       │

       ▼

Natív gépi kód
```

Ennek köszönhetően ugyanaz az IL kód többféle platformon is futtatható.

---

# A fordítás folyamata

## 1. Forráskód

Példa:

```csharp
Console.WriteLine("Hello World!");
```

---

## 2. Fordítás IL-re

A C# fordító (`csc`) nem közvetlenül gépi kódot készít, hanem IL kódot.

Az eredmény egy **assembly** (`.exe` vagy `.dll`).

---

## 3. CLR

Amikor elindítjuk a programot, a CLR betölti az assemblyt.

---

## 4. JIT fordítás

A CLR **Just-In-Time (JIT)** fordítója az IL kódot gépi kóddá alakítja.

---

## 5. Program futása

A CPU már ezt a natív gépi kódot hajtja végre.

---

# Az IL helye a .NET-ben

```text
C#

F#

Visual Basic

      │

      ▼

+-------------------+

        IL

+-------------------+

      │

      ▼

      CLR

      │

      ▼

     JIT

      │

      ▼

Natív gépi kód
```

Minden .NET nyelv ugyanarra az IL nyelvre fordul.

---

# Mit tartalmaz az IL?

Az IL nem emberi olvasásra készült, de szöveges formában is megjeleníthető.

Példa:

```il
ldstr "Hello World!"

call void [System.Console]System.Console::WriteLine(string)

ret
```

Ez nagyjából azt jelenti:

- töltsd be a `"Hello World!"` szöveget;
- hívd meg a `Console.WriteLine()` metódust;
- térj vissza.

---

# IL és Assembly

A fordítás eredménye egy **assembly**.

Például:

```text
Program.exe

Program.dll
```

Ezek nem közvetlenül gépi kódot tartalmaznak.

Egy assembly általában tartalmazza:

- IL kódot;
- metaadatokat;
- manifestet;
- erőforrásokat (Resources).

---

# Metaadatok

A .NET assembly nemcsak IL kódot tartalmaz.

Metaadatokat is tárol:

- osztályok;
- metódusok;
- property-k;
- interfészek;
- attribútumok.

Ez teszi lehetővé például a Reflection használatát.

---

# IL és JIT kapcsolata

```text
IL

 │

 ▼

JIT

 │

 ▼

Natív gépi kód
```

A JIT csak azokat a metódusokat fordítja le, amelyeket valóban meghívunk.

Ez gyorsabb indulást eredményez.

---

# IL és platformfüggetlenség

Az IL önmagában nem függ a processzortól.

Ezért ugyanaz az assembly futtatható:

- Windows rendszeren;
- Linux rendszeren;
- macOS rendszeren.

A különbség csupán az, hogy az adott platform CLR-je más natív gépi kódot készít.

---

# IL és natív gépi kód összehasonlítása

| IL                            | Natív gépi kód                  |
| ----------------------------- | ------------------------------- |
| Platformfüggetlen             | Platformfüggő                   |
| Ember által részben olvasható | Ember számára nehezen olvasható |
| CLR hajtja végre              | CPU hajtja végre                |
| JIT fordítja                  | Már lefordított állapot         |

---

# IL előnyei

- Platformfüggetlen.
- Több .NET nyelv ugyanarra a köztes nyelvre fordul.
- Lehetővé teszi a JIT optimalizációt.
- Gazdag metaadatokat tartalmaz.
- Egyszerűbbé teszi a különböző .NET nyelvek együttműködését.

---

# IL és más platformok

A .NET IL-je hasonló szerepet tölt be, mint más platformok köztes kódjai.

| Platform | Köztes kód        |
| -------- | ----------------- |
| .NET     | IL (CIL)          |
| Java     | Bytecode          |
| Python   | Bytecode (`.pyc`) |

Mindegyik esetben a köztes kódot egy futtatókörnyezet dolgozza fel.

---

# Összefoglalás

Az **IL (Intermediate Language)** egy platformfüggetlen köztes nyelv, amelyre a .NET nyelveken írt programok először lefordulnak. Az IL kódot a **CLR** tölti be, majd a **JIT fordító** futás közben natív gépi kóddá alakítja. Ez a megközelítés lehetővé teszi, hogy ugyanaz az alkalmazás különböző operációs rendszereken és processzor-architektúrákon is működjön, miközben a .NET egységes típusrendszert és futtatási környezetet biztosít. Az IL emellett metaadatokat is tartalmaz, amelyek támogatják például a Reflectiont és a különböző .NET nyelvek közötti együttműködést.
