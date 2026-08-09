# Mi lehet tudni a `Stack<T> kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A **`Stack<T>`** egy generikus kollekció, amely az elemeket **LIFO** (_Last In, First Out_) elv alapján kezeli.

Ez azt jelenti:

> **Az utoljára bekerült elem kerül ki elsőként.**

Jó példa erre egy könyvkupac: ha egymásra helyezünk három könyvet, akkor a legfelső, vagyis utoljára elhelyezett könyvet tudjuk először levenni.

A `Stack<T>` a:

```csharp
System.Collections.Generic
```

névtérben található.

Használatához:

```csharp
using System.Collections.Generic;
```

---

# 1. A `Stack<T>` működési elve

Tegyük fel, hogy három elemet helyezünk a verembe:

```csharp
Stack<string> verem = new();

verem.Push("A");
verem.Push("B");
verem.Push("C");
```

A verem logikailag:

```text
┌─────┐
│  C  │ ← elsőként ezt vesszük ki
├─────┤
│  B  │
├─────┤
│  A  │
└─────┘
```

Ha végrehajtjuk:

```csharp
verem.Pop();
```

akkor `C` kerül ki.

A verem ezután:

```text
┌─────┐
│  B  │
├─────┤
│  A  │
└─────┘
```

Ez a **LIFO** működés:

```text
Last In → First Out
```

---

# 2. A `Stack<T>` létrehozása

Egész számokhoz:

```csharp
Stack<int> szamok = new();
```

Stringekhez:

```csharp
Stack<string> nevek = new();
```

Saját osztályhoz:

```csharp
Stack<Tanulo> tanulok = new();
```

A `<T>` azt jelenti, hogy a `Stack` **generikus**, tehát meghatározhatjuk, milyen típusú elemeket tároljon.

---

# 3. `Push()` – elem hozzáadása

Az elemeket a **`Push()`** metódussal helyezzük a verem tetejére.

```csharp
Stack<int> szamok = new();

szamok.Push(10);
szamok.Push(20);
szamok.Push(30);
```

A verem:

```text
┌─────┐
│ 30  │ ← teteje
├─────┤
│ 20  │
├─────┤
│ 10  │
└─────┘
```

Új elem hozzáadásakor mindig az kerül legfelülre:

```csharp
szamok.Push(40);
```

eredménye:

```text
┌─────┐
│ 40  │ ← teteje
├─────┤
│ 30  │
├─────┤
│ 20  │
├─────┤
│ 10  │
└─────┘
```

---

# 4. `Pop()` – elem eltávolítása

A **`Pop()`** eltávolítja és visszaadja a verem legfelső elemét.

```csharp
Stack<int> szamok = new();

szamok.Push(10);
szamok.Push(20);
szamok.Push(30);

int szam = szamok.Pop();

Console.WriteLine(szam);
```

Az eredmény:

```text
30
```

A verem ezután:

```text
┌─────┐
│ 20  │
├─────┤
│ 10  │
└─────┘
```

A `Pop()` tehát:

> **lekéri és eltávolítja a legfelső elemet.**

---

# 5. `Peek()` – a legfelső elem megtekintése

A **`Peek()`** megadja a verem legfelső elemét, de **nem távolítja el**.

```csharp
Stack<string> verem = new();

verem.Push("A");
verem.Push("B");
verem.Push("C");

string elem = verem.Peek();

Console.WriteLine(elem);
```

Eredmény:

```text
C
```

A verem továbbra is:

```text
┌─────┐
│  C  │
├─────┤
│  B  │
├─────┤
│  A  │
└─────┘
```

marad.

Ezért:

```text
Peek()
 ↓
megtekinti a tetejét
nem töröl

Pop()
 ↓
megtekinti a tetejét
és töröl
```

---

# 6. `Count` – az elemek száma

A `Count` tulajdonság megadja, hogy hány elem van a veremben.

```csharp
Stack<int> szamok = new();

szamok.Push(10);
szamok.Push(20);
szamok.Push(30);

Console.WriteLine(szamok.Count);
```

Eredmény:

```text
3
```

Ha eltávolítunk egy elemet:

```csharp
szamok.Pop();
```

akkor:

```csharp
Console.WriteLine(szamok.Count);
```

eredménye:

```text
2
```

---

# 7. `Contains()` – elem keresése

A `Contains()` megvizsgálja, hogy egy adott elem szerepel-e a veremben.

```csharp
Stack<int> szamok = new();

szamok.Push(10);
szamok.Push(20);
szamok.Push(30);

if (szamok.Contains(20))
{
    Console.WriteLine("A 20 szerepel a veremben.");
}
```

A `Contains()` eredménye `bool`:

```text
true
```

vagy:

```text
false
```

---

# 8. `Clear()` – a verem kiürítése

A `Clear()` az összes elemet eltávolítja.

```csharp
verem.Clear();
```

Ezután:

```csharp
Console.WriteLine(verem.Count);
```

eredménye:

```text
0
```

A `Clear()` után a verem üres lesz.

---

# 9. `TryPop()` – biztonságos eltávolítás

A modern C# egyik hasznos metódusa a:

```csharp
TryPop()
```

Ez megpróbálja eltávolítani a verem tetején található elemet.

```csharp
Stack<int> szamok = new();

szamok.Push(10);
szamok.Push(20);

if (szamok.TryPop(out int szam))
{
    Console.WriteLine($"Eltávolítva: {szam}");
}
```

Ha volt elem, a metódus `true` értéket ad vissza.

Az `out` változóban megkapjuk az eltávolított értéket.

Ha a verem üres:

```text
TryPop()
   ↓
false
```

---

# 10. `TryPeek()` – biztonságos megtekintés

A `TryPeek()` a verem tetején található elemet próbálja meg lekérni **eltávolítás nélkül**.

```csharp
if (szamok.TryPeek(out int szam))
{
    Console.WriteLine($"Tetején: {szam}");
}
```

Ha van elem:

```text
true
```

ha nincs:

```text
false
```

Ez biztonságosabb, mint a `Peek()`, ha nem tudjuk előre, hogy a verem üres-e.

---

# 11. Mi történik üres veremnél?

Ha a verem üres:

```csharp
Stack<int> szamok = new();

szamok.Pop();
```

akkor **`InvalidOperationException`** kivétel keletkezik.

Ugyanez történik:

```csharp
szamok.Peek();
```

esetén is.

Ezért használhatjuk például:

```csharp
if (szamok.Count > 0)
{
    int szam = szamok.Pop();
}
```

vagy a biztonságosabb:

```csharp
if (szamok.TryPop(out int szam))
{
    Console.WriteLine(szam);
}
```

megoldást.

---

# 12. `foreach` használata

A `Stack<T>` elemei `foreach` segítségével is bejárhatók:

```csharp
Stack<string> verem = new();

verem.Push("A");
verem.Push("B");
verem.Push("C");

foreach (string elem in verem)
{
    Console.WriteLine(elem);
}
```

A bejárás a verem tetejétől indul, tehát az eredmény:

```text
C
B
A
```

Fontos:

> A `foreach` **nem távolítja el** az elemeket a veremből.

---

# 13. A verem teljes feldolgozása

Ha azt szeretnénk, hogy az elemeket egymás után feldolgozzuk **és eltávolítsuk**, akkor használhatjuk a `Pop()` metódust:

```csharp
while (verem.Count > 0)
{
    string elem = verem.Pop();

    Console.WriteLine(elem);
}
```

Ha eredetileg:

```text
A
B
C
```

volt a verem, akkor:

```text
C
B
A
```

sorrendben dolgozzuk fel.

---

# 14. `ToArray()`

A `ToArray()` segítségével a verem elemeiből tömböt készíthetünk:

```csharp
Stack<int> szamok = new();

szamok.Push(10);
szamok.Push(20);
szamok.Push(30);

int[] tomb = szamok.ToArray();
```

A tömb elemei a verem bejárási sorrendjét követik.

---

# 15. `CopyTo()`

A `CopyTo()` segítségével a verem elemeit egy már létező tömbbe másolhatjuk.

```csharp
int[] tomb = new int[szamok.Count];

szamok.CopyTo(tomb, 0);
```

A második paraméter azt határozza meg, hogy a cél tömb melyik indexétől kezdődjön a másolás.

---

# 16. `TrimExcess()`

A `TrimExcess()` segítségével a verem belső kapacitását az aktuális elemszámhoz igazíthatjuk.

```csharp
szamok.TrimExcess();
```

Ez elsősorban akkor lehet érdekes, ha:

- a verem korábban nagyon sok elemet tartalmazott;
- sok elemet eltávolítottunk;
- a verem várhatóan hosszú ideig kisebb marad.

Általános használat során ritkán van rá szükség.

---

# 17. `Stack<T>` és `Queue<T>` összehasonlítása

A két kollekció közötti különbség nagyon fontos.

### `Queue<T>` – FIFO

```text
First In → First Out
```

```text
A → B → C

kivétel:

A
B
C
```

### `Stack<T>` – LIFO

```text
Last In → First Out
```

```text
A → B → C

kivétel:

C
B
A
```

| Kollekció  | Elv  |
| ---------- | ---- |
| `Queue<T>` | FIFO |
| `Stack<T>` | LIFO |

---

# 18. Mikor használjuk a `Stack<T>`-et?

A `Stack<T>` akkor különösen hasznos, amikor **a legutóbb feldolgozott vagy hozzáadott elemhez szeretnénk először hozzáférni**.

Például:

### Visszavonás (Undo)

```text
Művelet 1
Művelet 2
Művelet 3
     ↓
Undo
     ↓
Művelet 3 visszavonása
```

### Böngésző előzményei

A korábban meglátogatott oldalak kezelésénél a visszalépés logikája jól modellezhető veremmel.

### Zárójelek ellenőrzése

Például:

```text
((a + b) * c)
```

A nyitó zárójeleket verembe helyezhetjük, majd a záró zárójeleknél eltávolíthatjuk őket.

### Rekurzió

A program futása során a metódushívásokhoz kapcsolódó **call stack** is veremelven működik.

### Útvonalak, visszalépés

Bizonyos algoritmusoknál az előző állapotok veremben tárolhatók.

---

# 19. `Stack<T>` és tömb

A tömbnél:

```csharp
int[] tomb = { 10, 20, 30 };
```

közvetlen indexelés lehetséges:

```csharp
Console.WriteLine(tomb[0]);
```

A `Stack<T>` esetében nincs ilyen általános indexelés:

```csharp
stack[0] // nem használható
```

A `Stack<T>` célja nem a tetszőleges indexű elem elérése, hanem a **verem tetejének kezelése**.

---

# 20. A legfontosabb metódusok

| Metódus / tulajdonság | Feladata                                  |
| --------------------- | ----------------------------------------- |
| `Push()`              | Elem hozzáadása a verem tetejére          |
| `Pop()`               | Legfelső elem eltávolítása és visszaadása |
| `Peek()`              | Legfelső elem megtekintése törlés nélkül  |
| `TryPop()`            | Legfelső elem biztonságos eltávolítása    |
| `TryPeek()`           | Legfelső elem biztonságos megtekintése    |
| `Contains()`          | Elem keresése                             |
| `Clear()`             | Összes elem törlése                       |
| `Count`               | Elemek száma                              |
| `ToArray()`           | Tömb készítése                            |
| `CopyTo()`            | Elemek tömbbe másolása                    |
| `TrimExcess()`        | Felesleges kapacitás csökkentése          |

---

# 21. Egyszerű teljes példa

```csharp
using System;
using System.Collections.Generic;

class Program
{
    static void Main()
    {
        Stack<string> verem = new();

        verem.Push("Péter");
        verem.Push("Anna");
        verem.Push("János");

        Console.WriteLine($"Elemek száma: {verem.Count}");

        Console.WriteLine($"A verem teteje: {verem.Peek()}");

        Console.WriteLine($"Kivett elem: {verem.Pop()}");

        Console.WriteLine("Megmaradt elemek:");

        foreach (string nev in verem)
        {
            Console.WriteLine(nev);
        }
    }
}
```

A működés:

```text
Push("Péter")

Péter


Push("Anna")

Anna
Péter


Push("János")

János
Anna
Péter


Pop()

Anna
Péter
```

Tehát mindig a **legutóbb hozzáadott elem** kerül ki elsőként.

---

# 22. Rövid összefoglalás

A `Stack<T>` egy **generikus, LIFO-elvű kollekció**.

```text
Stack<T>
   ↓
System.Collections.Generic
   ↓
LIFO
   ↓
Last In, First Out
```

A legfontosabb műveletei:

```text
Push()
  ↓
elem hozzáadása a tetejére

Peek()
  ↓
tetején lévő elem megtekintése

Pop()
  ↓
tetején lévő elem kivétele
```

Biztonságos változatok:

```text
TryPeek()
   ↓
tetején lévő elem megtekintése

TryPop()
   ↓
tetején lévő elem kivétele
```

A legfontosabb megjegyzés:

> **`Stack<T>` → LIFO → az utoljára bekerült elem kerül ki először.**

---

# Feladatok – megoldás nélkül

### 1. Egyszerű verem

Hozz létre egy `Stack<int>` kollekciót! Helyezz bele öt egész számot a `Push()` segítségével, majd `Pop()` segítségével távolítsd el és írd ki az összes elemet! Figyeld meg az elemek sorrendjét!

### 2. Nevek veremben

Hozz létre egy `Stack<string>` kollekciót! Tegyél bele öt személynevet, majd `Peek()` segítségével jelenítsd meg a verem tetején található nevet! Ezután ellenőrizd, hogy a `Peek()` használata megváltoztatta-e a verem elemszámát!

### 3. `Contains()` használata

Hozz létre egy `Stack<int>` kollekciót tíz egész számmal! Kérj be a felhasználótól egy számot, majd a `Contains()` segítségével döntsd el, hogy szerepel-e a veremben!

### 4. Verem kiürítése

Hozz létre egy `Stack<string>` kollekciót legalább hat elemmel! Egy `while` ciklus segítségével a `Pop()` metódussal távolítsd el az elemeket egészen addig, amíg a verem üres nem lesz! Minden eltávolított elemet jeleníts meg!

### 5. `TryPop()` használata

Hozz létre egy `Stack<int>` kollekciót! A `TryPop()` segítségével próbáld meg eltávolítani az elemeket! A program megfelelően kezelje azt az esetet is, amikor a verem már üres!

### 6. Zárójelek ellenőrzése

Készíts programot, amely egy karakterláncban található `(` és `)` zárójeleket egy `Stack<char>` segítségével ellenőrzi! A program állapítsa meg, hogy a zárójelek megfelelően párosítva vannak-e!

### 7. Visszavonás szimulálása

Készíts egy egyszerű programot, amely egy `Stack<string>` segítségével tárolja a felhasználó által végrehajtott műveleteket! Minden új művelet kerüljön a verem tetejére. Az „Undo” művelet mindig az utoljára végrehajtott műveletet távolítsa el!

### 8. Számok megfordítása

Kérj be a felhasználótól öt egész számot, helyezd őket egy `Stack<int>` kollekcióba, majd a `Pop()` segítségével írd ki őket fordított sorrendben!

### 9. Szöveg megfordítása

Kérj be egy szöveget a felhasználótól! A karaktereket helyezd egy `Stack<char>` kollekcióba, majd a verem segítségével állítsd elő a szöveg fordítottját!

### 10. Böngésző előzményeinek szimulációja

Készíts egy egyszerű böngésző-előzmény szimulációt két `Stack<string>` segítségével! Az egyik verem a korábban meglátogatott oldalakat, a másik pedig az előre navigálás lehetőségét tárolja. Valósítsd meg a következő műveleteket:

- új oldal meglátogatása;
- visszalépés;
- előrelépés;
- aktuális oldal megjelenítése;
- előzmények megjelenítése.

A program kezelje azt is, amikor nincs hová visszalépni vagy előrelépni.
