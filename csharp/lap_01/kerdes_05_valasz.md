# Mi a `CLS (Common Language Specification)`?

A **CLS (Common Language Specification)** a **.NET platform szabálygyűjteménye**, amely meghatározza azt a **minimális közös nyelvi szolgáltatáskészletet**, amelyet minden .NET nyelvnek támogatnia kell ahhoz, hogy a különböző nyelveken írt kódok együtt tudjanak működni.

Egyszerűen megfogalmazva:

> **A CLS olyan közös szabályokat ír elő, amelyek biztosítják, hogy a C#, F#, Visual Basic és más .NET nyelveken írt könyvtárak kompatibilisek legyenek egymással.**

---

# Miért van szükség a CLS-re?

A .NET több programozási nyelvet támogat.

Például:

- C#
- F#
- Visual Basic

Mindegyik nyelv rendelkezik saját nyelvi sajátosságokkal. Ha egy könyvtár olyan funkciókat használna, amelyeket a többi nyelv nem ismer, akkor ezek a nyelvek nem tudnák használni azt.

A CLS ezt a problémát oldja meg: meghatározza azt a közös szabálykészletet, amelyet minden .NET nyelvnek támogatnia kell.

---

# A CLS szerepe

```text
             .NET

               │

       Common Type System
              (CTS)

               │

      Common Language
       Specification
           (CLS)

               │

     ┌─────────┼─────────┐

     ▼         ▼         ▼

    C#        F#    Visual Basic
```

- A **CTS** meghatározza az összes típust.
- A **CLS** ezek közül kijelöli azt a közös részt, amelyet minden nyelvnek ismernie kell.

---

# CTS és CLS kapcsolata

A CTS és a CLS nem ugyanaz.

## CTS

A teljes típusrendszer.

## CLS

A CTS egy részhalmaza.

```text
+--------------------------------------+
|               CTS                    |
|                                      |
|      +------------------------+      |
|      |         CLS            |      |
|      +------------------------+      |
+--------------------------------------+
```

A CLS tehát nem bővíti a CTS-t, hanem korlátozza azt egy olyan közös metszetre, amelyet minden .NET nyelv támogat.

---

# Példa

A C# támogatja az **unsigned** (`uint`) egész számokat.

```csharp
public uint Darab;
```

A Visual Basic azonban nem támogat minden unsigned típust ugyanúgy.

Ha egy nyilvános API `uint` típust használ, előfordulhat, hogy más .NET nyelvek nem tudják megfelelően használni.

CLS-kompatibilis változat:

```csharp
public int Darab;
```

Az `int` minden CLS-kompatibilis nyelvben elérhető.

---

# CLS-kompatibilis könyvtár

Ha könyvtárat fejlesztünk, amelyet más nyelvekből is használni szeretnénk, célszerű CLS-kompatibilis API-t készíteni.

Példa:

```csharp
public class Calculator
{
    public int Add(int a, int b)
    {
        return a + b;
    }
}
```

Ezt a könyvtárat C#, F# és Visual Basic programok is könnyen használhatják.

---

# CLS-kompatibilitás jelölése

A C# lehetőséget ad arra, hogy jelezzük: egy assembly CLS-kompatibilis.

```csharp
[assembly: CLSCompliant(true)]
```

Ha ezt beállítjuk, a fordító figyelmeztet, ha a nyilvános API nem CLS-kompatibilis.

Példa:

```csharp
[assembly: CLSCompliant(true)]

public uint Count;
```

A fordító figyelmeztetést adhat, mert a `uint` nem CLS-kompatibilis nyilvános felületen.

---

# Mit ír elő a CLS?

A CLS többek között meghatározza:

- mely adattípusok használhatók nyilvános API-kban;
- hogyan működjenek a metódusok;
- hogyan történjen az öröklődés;
- hogyan legyenek elnevezve a tagok;
- milyen láthatósági szabályok érvényesek.

---

# Mikor fontos a CLS?

A CLS különösen akkor fontos, ha:

- újrafelhasználható könyvtárat készítünk;
- NuGet csomagot fejlesztünk;
- több .NET nyelvet használó projekten dolgozunk;
- publikus API-t tervezünk.

Ha kizárólag C#-ban fejlesztünk belső alkalmazást, ritkán kell tudatosan foglalkoznunk vele.

---

# CTS, CLS és CLR kapcsolata

```text
           Programozási nyelv

                  │

                  ▼

      Common Language Specification
                 (CLS)

                  │

                  ▼

        Common Type System
               (CTS)

                  │

                  ▼

     Common Language Runtime
               (CLR)

                  │

                  ▼

           Futó alkalmazás
```

- **CLS** → a nyelvek közötti kompatibilitás szabályai.
- **CTS** → a közös típusrendszer.
- **CLR** → a programok futtatásáért felelős környezet.

---

# A CLS előnyei

- Lehetővé teszi a különböző .NET nyelvek együttműködését.
- Egységes nyilvános API-k kialakítását segíti.
- Megkönnyíti a könyvtárak újrafelhasználását.
- Növeli a kód hordozhatóságát a .NET ökoszisztémán belül.

---

# Összefoglalás

A **CLS (Common Language Specification)** a .NET platform szabálygyűjteménye, amely meghatározza azt a közös nyelvi szolgáltatáskészletet, amelyet minden .NET nyelvnek támogatnia kell. Míg a **CTS** az összes .NET típust és azok működését írja le, addig a **CLS** ezeknek egy olyan részhalmaza, amely biztosítja a különböző nyelveken írt komponensek együttműködését. A CLS elsősorban akkor fontos, amikor mások által is használható könyvtárakat vagy nyilvános API-kat fejlesztünk.
