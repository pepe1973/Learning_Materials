# Mi a `CTS (Common Type System)`?

A **CTS (Common Type System)** a .NET platform egyik alapvető eleme. Meghatározza, hogy **milyen adattípusok léteznek a .NET-ben, hogyan viselkednek, és hogyan használhatók egymással**.

Egyszerűen megfogalmazva:

> **A CTS egy közös típusrendszer, amely biztosítja, hogy a különböző .NET nyelvek (például C#, F# vagy Visual Basic) ugyanazokat az adattípusokat használják, és képesek legyenek együttműködni.**

---

# Miért van szükség a CTS-re?

A .NET több programozási nyelvet támogat.

Például:

- C#
- F#
- Visual Basic

Ha mindegyik nyelv másképp kezelné az adattípusokat, akkor a különböző nyelveken írt programok nehezen tudnának együttműködni.

A CTS ezt a problémát oldja meg egy közös típusrendszer bevezetésével.

---

# A CTS szerepe

```text
             .NET

               │

      Common Type System

               │

    ┌──────────┼──────────┐

    ▼          ▼          ▼

   C#         F#      Visual Basic

    │          │          │

    └──────────┼──────────┘

               ▼

      Ugyanazokat a típusokat
          használják
```

Ennek köszönhetően egy C#-ban írt osztály könnyedén használható például F# vagy Visual Basic nyelvből is.

---

# Mit határoz meg a CTS?

A CTS meghatározza többek között:

- milyen adattípusok léteznek;
- hogyan öröklődnek a típusok;
- hogyan működnek a metódusok;
- hogyan működnek a mezők és property-k;
- hogyan történik a paraméterátadás;
- hogyan működik a láthatóság (public, private stb.);
- hogyan néz ki egy osztály vagy interfész.

---

# A CTS két fő típuscsoportja

## 1. Értéktípusok (Value Types)

Az értéktípusok közvetlenül az értéket tárolják.

Példák:

```csharp
int
double
bool
char
decimal
DateTime
struct
enum
```

Példa:

```csharp
int a = 10;
int b = a;

b = 20;

Console.WriteLine(a); // 10
Console.WriteLine(b); // 20
```

Az `a` és a `b` egymástól független másolatok.

---

## 2. Referenciatípusok (Reference Types)

A referenciatípusok egy objektumra mutató hivatkozást tárolnak.

Példák:

```csharp
class
string
array
interface
delegate
record class
```

Példa:

```csharp
Person p1 = new Person();
Person p2 = p1;

p2.Name = "Péter";
```

Mindkét változó ugyanarra az objektumra hivatkozik.

---

# A CTS hierarchiája

A .NET-ben **minden típus** a `System.Object` típusból származik.

```text
System.Object

      │

 ┌────┴──────────────┐

 ▼                   ▼

ValueType         Reference Type

 │                    │

 ├── int             ├── string

 ├── bool            ├── array

 ├── double          ├── class

 └── struct          └── interface
```

Ezért minden típus rendelkezik például ezekkel a metódusokkal:

- `ToString()`
- `Equals()`
- `GetHashCode()`
- `GetType()`

---

# Példa

```csharp
int szam = 10;

Console.WriteLine(szam.ToString());
Console.WriteLine(szam.GetType());
```

Bár az `int` egyszerű típusnak tűnik, valójában objektumként is viselkedhet.

---

# CTS és nyelvek közötti együttműködés

Tegyük fel, hogy C# nyelven írunk egy osztályt.

```csharp
public class Person
{
    public string Name { get; set; }
}
```

Ezt az osztályt ugyanúgy használhatja egy másik .NET nyelven írt program is.

Ez azért működik, mert minden nyelv ugyanazt a CTS-t követi.

---

# CTS és a CLR kapcsolata

```text
          Programozási nyelv

                 │

                 ▼

      Common Type System (CTS)

                 │

                 ▼

 Common Language Runtime (CLR)

                 │

                 ▼

           Futó alkalmazás
```

- A **CTS** meghatározza a típusok szabályait.
- A **CLR** gondoskodik arról, hogy ezek a szabályok futás közben is érvényesüljenek.

---

# CTS és CLS kapcsolata

A CTS és a CLS nem ugyanaz.

### CTS

A teljes típusrendszert definiálja.

### CLS (Common Language Specification)

A CTS egy **szűkebb részhalmaza**, amely meghatározza azokat a szabályokat, amelyeket minden .NET nyelvnek támogatnia kell az együttműködés érdekében.

```text
+-----------------------------------+
|               CTS                 |
|                                   |
|   +---------------------------+   |
|   |           CLS             |   |
|   +---------------------------+   |
+-----------------------------------+
```

Minden CLS-kompatibilis típus CTS-kompatibilis is, de nem minden CTS-szabály része a CLS-nek.

---

# A CTS előnyei

- Egységes adattípusok minden .NET nyelven.
- Könnyű együttműködés különböző nyelvek között.
- Erős típusbiztonság.
- Egységes objektummodell.
- Egyszerűbb könyvtárfejlesztés.
- Egységes memóriakezelés.

---

# Összefoglalás

A **CTS (Common Type System)** a .NET közös típusrendszere. Meghatározza, milyen adattípusok léteznek, hogyan viselkednek, hogyan öröklődnek, és hogyan működnek együtt a különböző .NET nyelvek között. A CTS biztosítja, hogy egy C#, F# vagy Visual Basic nyelven írt komponens ugyanazokat a típusokat használja, így zökkenőmentesen együtt tudnak működni. A CLR ezt a típusrendszert használja a programok futtatása során, míg a CLS a CTS azon részhalmaza, amely a nyelvek közötti kompatibilitást garantálja.
