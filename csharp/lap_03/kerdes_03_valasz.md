# `C#` esetén miben különbözik a `konstans` és a `readonly mező`?

A C#-ban a **`const` konstans** és a **`readonly` mező** hasonló abban, hogy az értékük a beállítás után nem módosítható tetszőlegesen, de **más célra és más módon működnek**.

## 1. `const` – valódi konstans

A `const` értékének **fordítási időben ismertnek kell lennie**, és az értéket már a deklarációkor meg kell adni.

```csharp
class Kor
{
    public const double PI = 3.14159;
}
```

Később nem módosítható:

```csharp
Kor.PI = 3.14;    // HIBA
```

A `const` tehát:

```text
const
  │
  ├── értéke fordításkor ismert
  ├── deklarációkor értéket kell kapnia
  └── később nem módosítható
```

---

# 2. `readonly` – csak olvasható mező

A `readonly` elsősorban **mezőkre (field)** használható.

```csharp
class Termek
{
    public readonly decimal Ar;

    public Termek(decimal ar)
    {
        Ar = ar;
    }
}
```

Itt az `Ar` értéke **nem feltétlenül ismert fordításkor**.

Az értéket a konstruktorban kapja meg:

```csharp
Termek termek = new Termek(2500);
```

Ezután:

```csharp
termek.Ar = 3000;    // HIBA
```

Tehát a `readonly` mező értéke **futásidőben, például a konstruktorban állítható be**, utána azonban már nem módosítható.

---

# 3. A legfontosabb különbség

Nézzük meg ugyanazt a példát:

### `const`

```csharp
class Termek
{
    public const decimal AFA = 0.27m;
}
```

Minden `Termek` objektum esetén ugyanaz:

```text
AFA = 0.27
```

### `readonly`

```csharp
class Termek
{
    public readonly decimal Ar;

    public Termek(decimal ar)
    {
        Ar = ar;
    }
}
```

Itt minden objektum **más értéket kaphat**:

```csharp
Termek t1 = new Termek(1000);
Termek t2 = new Termek(2500);
Termek t3 = new Termek(5000);
```

Így:

```text
t1.Ar → 1000
t2.Ar → 2500
t3.Ar → 5000
```

Az érték objektumonként eltérhet, de az adott objektum létrehozása után már nem módosítható.

---

# 4. `const` esetén fordításkor ismert az érték

Például:

```csharp
const int NAPOK_HETE = 7;
```

A `7` érték már **fordításkor ismert**.

Ezért használható például olyan helyeken is, ahol fordítási idejű konstans szükséges:

```csharp
const int MAX = 100;

int[] szamok = new int[MAX];
```

---

# 5. `readonly` esetén az érték futáskor is meghatározható

Például:

```csharp
class Felhasznalo
{
    public readonly string Nev;

    public Felhasznalo(string nev)
    {
        Nev = nev;
    }
}
```

A név csak akkor válik ismertté, amikor létrehozzuk az objektumot:

```csharp
Felhasznalo f = new Felhasznalo("Péter");
```

Ezért itt a `const` nem lenne megfelelő:

```csharp
const string Nev; // HIBA
```

---

# 6. `static` és `readonly`

A `readonly` mező kombinálható a `static` kulcsszóval:

```csharp
class Beallitasok
{
    public static readonly string ProgramNev = "Könyvesbolt";
}
```

Ekkor egyetlen közös mező tartozik az osztályhoz.

Használata:

```csharp
Console.WriteLine(Beallitasok.ProgramNev);
```

Ez hasonlóan használható, mint egy `const`, de fontos különbség, hogy a `static readonly` értéke **futásidőben is beállítható**.

Például:

```csharp
public static readonly string ProgramNev =
    Environment.MachineName;
```

Ez nem lehetne `const`, mert a számítógép neve csak futáskor ismert.

---

# 7. Táblázatos összehasonlítás

| Tulajdonság                    | `const`                     | `readonly`                        |
| ------------------------------ | --------------------------- | --------------------------------- |
| Érték módosítható?             | ❌ Nem                      | ❌ Nem, az inicializálás után     |
| Mikor kell értéket adni?       | Deklarációkor               | Deklarációkor vagy konstruktorban |
| Fordításkor ismert érték kell? | ✅ Igen                     | ❌ Nem                            |
| Futáskor meghatározható?       | ❌ Nem                      | ✅ Igen                           |
| Lehet objektumonként eltérő?   | ❌ Nem                      | ✅ Igen                           |
| `static` lehet?                | Automatikusan osztályszintű | Igen                              |
| Példa                          | `const int Max = 100;`      | `readonly int Max;`               |

---

# 8. Egy nagyon fontos különbség

Ezt érdemes megjegyezni:

```csharp
const int Max = 100;
```

jelentése:

> **A `Max` egy fordítási idejű konstans.**

Míg:

```csharp
readonly int Max;

public Osztaly(int max)
{
    Max = max;
}
```

jelentése:

> **A `Max` egy csak olvasható mező, amelynek értékét futásidőben, például a konstruktorban állítjuk be.**

---

## Mikor melyiket használjuk?

### `const`

Ha az érték **minden esetben ugyanaz**, és már fordításkor ismert:

```csharp
const int NapokHete = 7;
const double Pi = 3.14159;
const decimal Afa = 0.27m;
```

### `readonly`

Ha az érték **példányonként vagy futáskor határozható meg**, de utána már nem szeretnénk módosítani:

```csharp
class Termek
{
    public readonly decimal Ar;

    public Termek(decimal ar)
    {
        Ar = ar;
    }
}
```

### Röviden:

```text
const
  ↓
fordításkor ismert
  ↓
nem változhat

readonly
  ↓
futáskor is beállítható
  ↓
beállítás után nem változhat
```

**A legfontosabb különbség tehát nem egyszerűen az, hogy egyik „konstans”, a másik pedig „nem változtatható változó”, hanem az, hogy a `const` értéke fordítási idejű konstans, míg a `readonly` értéke futásidőben is meghatározható.**
