# Mi lehet tudni a `Stack kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A **`Stack`** a C# egyik régebbi, **nem generikus** kollekciója. Működési elve megegyezik a `Stack<T>` működésével: **LIFO** (_Last In, First Out_), vagyis:

> **Az utoljára bekerült elem kerül ki elsőként.**

A `Stack` a `System.Collections` névtérben található:

```csharp
using System.Collections;
```

Modern C# programokban általában a generikus `Stack<T>` használata ajánlott, de a `Stack` ismerete fontos, mert régebbi .NET-kódokban gyakran találkozhatunk vele.

---

# 1. A `Stack` működési elve

Tegyük fel, hogy három elemet helyezünk a verembe:

```csharp
Stack verem = new Stack();

verem.Push("A");
verem.Push("B");
verem.Push("C");
```

A verem:

```text
┌─────┐
│  C  │ ← teteje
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

akkor `C` kerül ki először.

Ezután:

```text
┌─────┐
│  B  │
├─────┤
│  A  │
└─────┘
```

Tehát:

```text
A → bekerül
B → bekerül
C → bekerül

C → kikerül
B → kikerül
A → kikerül
```

Ez a **LIFO** működés.

---

# 2. A `Stack` nem generikus

A `Stack` és a `Stack<T>` között a legfontosabb különbség, hogy a `Stack` **nem generikus**.

```csharp
Stack verem = new Stack();
```

A generikus változat:

```csharp
Stack<int> verem = new Stack<int>();
```

A `Stack` esetében az elemeket lényegében `object` típusúként kezeljük.

Ezért akár különböző típusú értékeket is tárolhatunk:

```csharp
Stack verem = new Stack();

verem.Push("Péter");
verem.Push(25);
verem.Push(12.5);
verem.Push(true);
```

Ez működik, de új programokban általában **nem ajánlott**.

---

# 3. Miért előnyösebb a `Stack<T>`?

Ha például csak egész számokat akarunk tárolni:

```csharp
Stack<int> verem = new Stack<int>();
```

akkor:

```csharp
verem.Push(10);
verem.Push(20);
verem.Push(30);
```

helyes.

Viszont:

```csharp
verem.Push("Péter");
```

már fordítási hibát okoz.

A nem generikus `Stack` esetében viszont:

```csharp
Stack verem = new Stack();

verem.Push(10);
verem.Push("Péter");
```

mindkettő megengedett.

A generikus változat tehát:

- típusbiztosabb;
- kevesebb típuskonverziót igényel;
- elkerülheti a boxing/unboxing szükségességét;
- általában hatékonyabb;
- modern C# kódban előnyösebb.

---

# 4. `Push()` – elem hozzáadása

A `Push()` egy elemet helyez a verem tetejére.

```csharp
Stack verem = new Stack();

verem.Push("Péter");
verem.Push("Anna");
verem.Push("János");
```

A verem:

```text
János
Anna
Péter
```

A `János` került be utoljára, ezért ő van a tetején.

---

# 5. `Pop()` – elem eltávolítása

A `Pop()` eltávolítja és visszaadja a verem tetején található elemet.

```csharp
object elem = verem.Pop();

Console.WriteLine(elem);
```

Ha a verem:

```text
János
Anna
Péter
```

akkor az eredmény:

```text
János
```

A verem ezután:

```text
Anna
Péter
```

lesz.

Mivel a `Stack` nem generikus, a `Pop()` visszatérési értéke `object`.

Ezért például:

```csharp
int szam = (int)verem.Pop();
```

esetén szükség lehet explicit típuskonverzióra.

---

# 6. `Peek()` – a legfelső elem megtekintése

A `Peek()` megadja a verem tetején található elemet, **de nem távolítja el**.

```csharp
object elem = verem.Peek();

Console.WriteLine(elem);
```

Ha:

```text
János
Anna
Péter
```

van a veremben, akkor a `Peek()` eredménye:

```text
János
```

de a verem továbbra is:

```text
János
Anna
Péter
```

marad.

Tehát:

```text
Peek()
 ↓
megtekintés
 ↓
nem töröl
```

míg:

```text
Pop()
 ↓
megtekintés
 ↓
eltávolítás
```

---

# 7. `Count` – elemek száma

A `Count` tulajdonság megadja a veremben található elemek számát.

```csharp
Console.WriteLine(verem.Count);
```

Ha három elem van benne:

```text
3
```

az eredmény.

Egy `Pop()` után:

```csharp
verem.Pop();

Console.WriteLine(verem.Count);
```

már kettőt kapunk.

---

# 8. `Contains()` – elem keresése

A `Contains()` megvizsgálja, hogy egy adott elem megtalálható-e a veremben.

```csharp
if (verem.Contains("Anna"))
{
    Console.WriteLine("Anna megtalálható.");
}
```

A metódus `bool` értéket ad vissza:

```text
true
```

vagy:

```text
false
```

---

# 9. `Clear()` – a verem kiürítése

A `Clear()` eltávolítja a verem összes elemét.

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

---

# 10. `ToArray()` – tömb készítése

A `ToArray()` a verem elemeiből tömböt készít.

```csharp
object[] tomb = verem.ToArray();
```

Mivel a `Stack` nem generikus, a kapott tömb `object[]`.

Például:

```csharp
Stack verem = new Stack();

verem.Push("A");
verem.Push("B");
verem.Push("C");

object[] tomb = verem.ToArray();
```

A tömb a verem bejárási sorrendjét követi.

---

# 11. `CopyTo()` – másolás tömbbe

A `CopyTo()` segítségével a verem elemeit egy meglévő tömbbe másolhatjuk.

```csharp
object[] tomb = new object[verem.Count];

verem.CopyTo(tomb, 0);
```

A `0` azt jelenti, hogy a cél tömb első indexétől kezdjük a másolást.

---

# 12. `Clone()` – a verem másolása

A `Clone()` segítségével létrehozhatunk egy másolatot a veremről.

```csharp
Stack masolat = (Stack)verem.Clone();
```

Fontos, hogy ez **sekély másolat** (_shallow copy_).

Ez azt jelenti, hogy maga a kollekció új lesz, de ha összetett referencia típusú objektumokat tartalmaz, akkor az objektumok másolása nem történik meg automatikusan.

---

# 13. `TrimToSize()`

A `TrimToSize()` a verem belső kapacitását az aktuális elemszámhoz igazítja:

```csharp
verem.TrimToSize();
```

Ez memóriahasználati szempontból lehet érdekes, ha a verem korábban sok elemet tartalmazott, de jelentősen lecsökkent az elemszám.

A mindennapi programozásban általában nincs szükség gyakori használatára.

---

# 14. `GetEnumerator()`

A `Stack` bejárható `foreach` ciklussal:

```csharp
foreach (object elem in verem)
{
    Console.WriteLine(elem);
}
```

A bejárás a verem tetejétől indul.

Ha:

```text
A
B
C
```

a verem, ahol `C` van felül, akkor:

```text
C
B
A
```

sorrendben járjuk be.

---

# 15. A verem teljes feldolgozása

Ha azt szeretnénk, hogy az elemeket feldolgozzuk **és közben eltávolítsuk**, akkor a `Pop()` használható:

```csharp
while (verem.Count > 0)
{
    object elem = verem.Pop();

    Console.WriteLine(elem);
}
```

A ciklus végére a verem üres lesz.

Ez különbözik a `foreach` használatától, mert:

```csharp
foreach
```

nem távolítja el az elemeket.

---

# 16. Mi történik üres `Stack` esetén?

Ha egy üres veremből próbálunk `Pop()` műveletet végrehajtani:

```csharp
Stack verem = new Stack();

verem.Pop();
```

akkor `InvalidOperationException` keletkezik.

Ugyanez igaz a:

```csharp
verem.Peek();
```

esetén is.

Ezért célszerű ellenőrizni:

```csharp
if (verem.Count > 0)
{
    object elem = verem.Pop();
}
```

A generikus `Stack<T>` esetén rendelkezésre áll a `TryPop()` és `TryPeek()`, amelyek ilyen esetekben kényelmesebb megoldást jelentenek.

---

# 17. Boxing és unboxing

A nem generikus `Stack` használatakor különösen fontos a **boxing és unboxing** fogalma.

Például:

```csharp
Stack verem = new Stack();

int szam = 100;

verem.Push(szam);
```

Az `int` értéket a rendszer `object` környezetbe helyezi. Ez **boxing**.

Amikor visszakapjuk:

```csharp
int eredmeny = (int)verem.Pop();
```

akkor **unboxing** történik.

Ez a generikus változatnál:

```csharp
Stack<int> verem = new Stack<int>();
```

nem szükséges ilyen módon.

---

# 18. `Stack` vagy `Stack<T>`?

| Tulajdonság                     | `Stack`              | `Stack<T>`                   |
| ------------------------------- | -------------------- | ---------------------------- |
| Generikus                       | ❌                   | ✅                           |
| Namespace                       | `System.Collections` | `System.Collections.Generic` |
| Típusbiztos                     | ❌                   | ✅                           |
| `Push()`                        | ✅                   | ✅                           |
| `Pop()`                         | ✅                   | ✅                           |
| `Peek()`                        | ✅                   | ✅                           |
| `Contains()`                    | ✅                   | ✅                           |
| `Clear()`                       | ✅                   | ✅                           |
| `Count`                         | ✅                   | ✅                           |
| `ToArray()`                     | ✅                   | ✅                           |
| `CopyTo()`                      | ✅                   | ✅                           |
| `TryPop()`                      | ❌                   | ✅                           |
| `TryPeek()`                     | ❌                   | ✅                           |
| Boxing/unboxing szükséges lehet | ✅                   | Általában nem                |
| Modern C#-ban ajánlott          | Általában ❌         | ✅                           |

---

# 19. Mikor találkozhatunk a `Stack` típussal?

A nem generikus `Stack` elsősorban:

- régebbi .NET alkalmazásokban;
- régebbi oktatási anyagokban;
- örökölt programkódokban;
- régebbi API-kban

fordulhat elő.

Új C# program esetén célszerűbb:

```csharp
Stack<T>
```

formát használni.

Például:

```csharp
Stack<int> szamok = new Stack<int>();
```

ahelyett, hogy:

```csharp
Stack szamok = new Stack();
```

---

# 20. A legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság | Feladata                                      |
| --------------------- | --------------------------------------------- |
| `Push()`              | Elem hozzáadása a verem tetejére              |
| `Pop()`               | Legfelső elem eltávolítása és visszaadása     |
| `Peek()`              | Legfelső elem megtekintése eltávolítás nélkül |
| `Contains()`          | Elem keresése                                 |
| `Clear()`             | Összes elem törlése                           |
| `Count`               | Elemek számának lekérdezése                   |
| `ToArray()`           | Tömb készítése                                |
| `CopyTo()`            | Elemek tömbbe másolása                        |
| `Clone()`             | A verem sekély másolatának létrehozása        |
| `TrimToSize()`        | Belső kapacitás csökkentése                   |

---

# 21. Egyszerű teljes példa

```csharp
using System;
using System.Collections;

class Program
{
    static void Main()
    {
        Stack verem = new Stack();

        verem.Push("Péter");
        verem.Push("Anna");
        verem.Push("János");

        Console.WriteLine($"Elemek száma: {verem.Count}");

        Console.WriteLine($"A verem teteje: {verem.Peek()}");

        object elem = verem.Pop();

        Console.WriteLine($"Kivett elem: {elem}");

        Console.WriteLine("Megmaradt elemek:");

        foreach (object item in verem)
        {
            Console.WriteLine(item);
        }
    }
}
```

A program eredménye lényegében:

```text
Elemek száma: 3
A verem teteje: János
Kivett elem: János
Megmaradt elemek:
Anna
Péter
```

---

# 22. Rövid összefoglalás

A **`Stack`** egy nem generikus, **LIFO-elvű** kollekció:

```text
Stack
  ↓
System.Collections
  ↓
nem generikus
  ↓
object elemek
```

A három legfontosabb művelete:

```text
Push()
  ↓
elem hozzáadása

Peek()
  ↓
tetején lévő elem megtekintése

Pop()
  ↓
tetején lévő elem kivétele
```

A legfontosabb szabály:

> **`Stack` → LIFO → Last In, First Out → az utoljára bekerült elem kerül ki elsőként.**

Új C# programokban azonban általában a **`Stack<T>`** használata javasolt a típusbiztosság és a jobb teljesítmény miatt.

---

# Feladatok – megoldás nélkül

### 1. Egyszerű verem

Hozz létre egy `Stack` kollekciót! Helyezz bele öt egész számot a `Push()` segítségével, majd `Pop()` segítségével távolítsd el és írd ki az összes elemet! Figyeld meg az elemek sorrendjét!

### 2. Nevek kezelése

Hozz létre egy `Stack` kollekciót, és helyezz bele öt személynevet! A `Peek()` segítségével jelenítsd meg a verem tetején található nevet, majd írd ki a verem elemszámát!

### 3. Elem keresése

Hozz létre egy `Stack` kollekciót tíz egész számmal! Kérj be a felhasználótól egy számot, majd a `Contains()` segítségével állapítsd meg, hogy szerepel-e a veremben!

### 4. Verem kiürítése

Hozz létre egy `Stack` kollekciót legalább hat string értékkel! Egy `while` ciklus segítségével a `Pop()` metódussal távolítsd el az összes elemet! Minden eltávolított elemet jeleníts meg!

### 5. `foreach` és `Pop()` összehasonlítása

Hozz létre egy `Stack` kollekciót! Először `foreach` segítségével járd be az elemeket, majd egy második ciklusban `Pop()` segítségével dolgozd fel őket! Hasonlítsd össze a két megoldás eredményét és figyeld meg, hogy melyik változtatja meg a verem tartalmát!

### 6. Zárójelek ellenőrzése

Készíts programot, amely egy karakterláncban található nyitó és záró zárójeleket `Stack` segítségével ellenőrzi! A program állapítsa meg, hogy a zárójelek megfelelően párosítva vannak-e!

### 7. Szöveg megfordítása

Kérj be a felhasználótól egy szöveget! A szöveg karaktereit helyezd egy `Stack` kollekcióba, majd `Pop()` segítségével állítsd elő a szöveg fordítottját!

### 8. Műveletek visszavonása

Készíts egy egyszerű programot, amely egy `Stack` segítségével tárolja a felhasználó által végrehajtott műveleteket! Minden új művelet kerüljön a verem tetejére. Egy „Undo” művelet mindig az utoljára végrehajtott műveletet távolítsa el!

### 9. Többféle típus tárolása

Hozz létre egy `Stack` kollekciót, amelyben tárolj:

- egy stringet;
- egy egész számot;
- egy `double` értéket;
- egy `bool` értéket.

`Pop()` segítségével vedd ki az elemeket, és jelenítsd meg az értéküket és a típusukat is!

### 10. `Stack` → `Stack<T>`

Készíts egy programot, amely először nem generikus `Stack` segítségével tárol egész számokat, majd készítsd el ugyanennek a programnak a generikus `Stack<int>` változatát! Hasonlítsd össze a két megoldást különösen a típusbiztosság, a típuskonverzió és a boxing/unboxing szempontjából.
