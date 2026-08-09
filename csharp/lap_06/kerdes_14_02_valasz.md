# Mi lehet tudni a `Queue kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

Természetesen. A `Queue<T>` után most magát a **nem generikus `Queue` kollekciót** nézzük meg, külön kiemelve a különbségeket is.

# `Queue` kollekció C# esetén

A **`Queue`** egy olyan kollekció, amely az elemeket **FIFO** (_First In, First Out_) elv alapján kezeli.

Ez azt jelenti:

> **Az elsőként bekerülő elem kerül ki elsőként.**

Például:

```text
A → B → C → D
↑           ↑
első        utolsó
```

Ha eltávolítunk egy elemet, akkor:

```text
A → B → C → D
↓
A távozik
```

és a sor:

```text
B → C → D
```

lesz.

A `Queue` a **`System.Collections`** névtérben található:

```csharp
using System.Collections;
```

---

# 1. A `Queue` nem generikus

A `Queue` a .NET régebbi, **nem generikus** kollekciói közé tartozik.

Létrehozása:

```csharp
Queue sor = new Queue();
```

Ezzel szemben a korábban megismert:

```csharp
Queue<string> sor = new Queue<string>();
```

egy **generikus `Queue<T>`**.

A legfontosabb különbség:

```text
Queue
  ↓
nem generikus
object típusú elemek

Queue<T>
  ↓
generikus
meghatározott típusú elemek
```

---

# 2. Többféle típus tárolása

Mivel a `Queue` elemei `object` típusúak, akár különböző típusú értékeket is tárolhatunk benne:

```csharp
Queue sor = new Queue();

sor.Enqueue("Péter");
sor.Enqueue(25);
sor.Enqueue(12.5);
sor.Enqueue(true);
```

Ez technikailag megengedett.

A sor tehát:

```text
"Péter"
25
12.5
true
```

értékeket is tartalmazhatja.

**Ez azonban a modern C# programozásban általában nem előny.**

Ha tudjuk, hogy csak stringeket szeretnénk tárolni, célszerűbb:

```csharp
Queue<string> sor = new Queue<string>();
```

megoldást használni.

---

# 3. `Enqueue()` – elem hozzáadása

Az `Enqueue()` egy új elemet tesz a sor **végére**:

```csharp
Queue sor = new Queue();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");
```

A sor:

```text
Péter → Anna → János
```

Új elem hozzáadásakor:

```csharp
sor.Enqueue("Katalin");
```

eredménye:

```text
Péter → Anna → János → Katalin
```

---

# 4. `Dequeue()` – első elem eltávolítása

A `Dequeue()` eltávolítja és visszaadja a sor **első elemét**.

```csharp
Queue sor = new Queue();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");

object elem = sor.Dequeue();

Console.WriteLine(elem);
```

A kiírás:

```text
Péter
```

A sor ezután:

```text
Anna → János
```

lesz.

A `Dequeue()` tehát:

```text
első elem
    ↓
lekérdezés + eltávolítás
```

---

# 5. `Peek()` – első elem megtekintése

A `Peek()` segítségével megtekinthetjük a sor első elemét **anélkül, hogy eltávolítanánk**.

```csharp
object elem = sor.Peek();

Console.WriteLine(elem);
```

Ha a sor:

```text
Péter → Anna → János
```

akkor a `Peek()` eredménye:

```text
Péter
```

de a sor továbbra is:

```text
Péter → Anna → János
```

marad.

Ezért:

```text
Peek()
   ↓
megtekintés

Dequeue()
   ↓
megtekintés + eltávolítás
```

---

# 6. `Count` – elemek száma

A `Count` tulajdonság megadja a sorban található elemek számát.

```csharp
Console.WriteLine(sor.Count);
```

Ha:

```text
Péter → Anna → János
```

van a sorban, akkor:

```text
3
```

az eredmény.

---

# 7. `Contains()` – elem keresése

A `Contains()` segítségével megvizsgálhatjuk, hogy egy adott elem megtalálható-e a sorban.

```csharp
if (sor.Contains("Anna"))
{
    Console.WriteLine("Anna megtalálható a sorban.");
}
```

A visszatérési érték:

```text
true
```

vagy:

```text
false
```

---

# 8. `Clear()` – teljes törlés

A `Clear()` minden elemet eltávolít:

```csharp
sor.Clear();
```

Ezután:

```csharp
Console.WriteLine(sor.Count);
```

eredménye:

```text
0
```

---

# 9. `CopyTo()` – elemek másolása tömbbe

A `CopyTo()` segítségével a `Queue` elemeit egy tömbbe másolhatjuk.

Például:

```csharp
Queue sor = new Queue();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");

object[] tomb = new object[sor.Count];

sor.CopyTo(tomb, 0);
```

A `tomb` tömb ezután tartalmazza a sor elemeit.

---

# 10. `ToArray()` – tömb készítése

A `ToArray()` egy új `object[]` tömböt készít a sor elemeiből:

```csharp
object[] tomb = sor.ToArray();
```

Ezután például:

```csharp
foreach (object elem in tomb)
{
    Console.WriteLine(elem);
}
```

segítségével feldolgozhatjuk.

---

# 11. `TrimToSize()`

A `TrimToSize()` a `Queue` belső kapacitását az aktuális elemszámhoz igazítja:

```csharp
sor.TrimToSize();
```

Ez elsősorban memóriahasználati szempontból lehet érdekes.

Normál programokban általában nincs szükség arra, hogy ezt gyakran használjuk.

---

# 12. `foreach` használata

A `Queue` elemei `foreach` ciklussal is bejárhatók:

```csharp
foreach (object elem in sor)
{
    Console.WriteLine(elem);
}
```

Fontos:

> A `foreach` bejárás közben **nem távolítja el** az elemeket a sorból.

Ha ténylegesen feldolgozni és eltávolítani szeretnénk az elemeket, akkor például:

```csharp
while (sor.Count > 0)
{
    object elem = sor.Dequeue();

    Console.WriteLine(elem);
}
```

használható.

---

# 13. A `Queue` kiürítése `Dequeue()` segítségével

Egy nagyon gyakori minta:

```csharp
while (sor.Count > 0)
{
    object elem = sor.Dequeue();

    Console.WriteLine(elem);
}
```

Ha a sor:

```text
A → B → C
```

akkor a program:

```text
A
B
C
```

sorrendben dolgozza fel az elemeket.

A ciklus végére a `Queue` üres lesz.

---

# 14. Mi történik üres `Queue` esetén?

Ha üres sorból próbálunk elemet eltávolítani:

```csharp
sor.Dequeue();
```

akkor **`InvalidOperationException`** kivétel keletkezik.

Ugyanez igaz:

```csharp
sor.Peek();
```

esetén is.

Ezért célszerű előtte ellenőrizni:

```csharp
if (sor.Count > 0)
{
    object elem = sor.Dequeue();
}
```

vagy:

```csharp
if (sor.Count > 0)
{
    object elem = sor.Peek();
}
```

A modern `Queue<T>` rendelkezik `TryDequeue()` és `TryPeek()` metódusokkal is, a régebbi nem generikus `Queue` azonban ezeket nem biztosítja.

---

# 15. Boxing és unboxing

A nem generikus `Queue` használatakor előfordulhat **boxing és unboxing**.

Például:

```csharp
Queue sor = new Queue();

int szam = 25;

sor.Enqueue(szam);
```

A `25` érték bekerül az `object` típusú környezetbe, vagyis boxing történik.

Amikor visszakapjuk:

```csharp
int eredmeny = (int)sor.Dequeue();
```

akkor unboxing történik.

Ez a generikus változatnál:

```csharp
Queue<int> sor = new Queue<int>();
```

nem szükséges ilyen módon.

---

# 16. Típuskonverzió a `Queue` használatakor

Mivel a `Dequeue()` eredménye `object`, gyakran szükség van explicit konverzióra.

Például:

```csharp
Queue sor = new Queue();

sor.Enqueue(100);

int szam = (int)sor.Dequeue();
```

String esetén:

```csharp
Queue sor = new Queue();

sor.Enqueue("Péter");

string nev = (string)sor.Dequeue();
```

Ha rossz típusra próbáljuk konvertálni:

```csharp
int szam = (int)sor.Dequeue();
```

miközben valójában string volt benne, futásidejű kivétel keletkezhet.

Ez a generikus `Queue<T>` egyik fontos előnye.

---

# 17. `Queue` vagy `Queue<T>`?

A két kollekció közül új C# program esetén általában a generikus változatot érdemes használni.

### Nem generikus:

```csharp
Queue sor = new Queue();

sor.Enqueue(10);
sor.Enqueue("Péter");
```

### Generikus:

```csharp
Queue<int> sor = new Queue<int>();

sor.Enqueue(10);
sor.Enqueue(20);
```

A generikus változatnál a fordító tudja:

```text
Queue<int>
     ↓
csak int
```

Ezért például:

```csharp
sor.Enqueue("Péter");
```

már fordítási hibát okoz.

---

# 18. `Queue` és `Queue<T>` összehasonlítása

| Tulajdonság                     | `Queue`              | `Queue<T>`                   |
| ------------------------------- | -------------------- | ---------------------------- |
| Generikus                       | ❌                   | ✅                           |
| Namespace                       | `System.Collections` | `System.Collections.Generic` |
| Típusbiztos                     | ❌                   | ✅                           |
| `Enqueue()`                     | ✅                   | ✅                           |
| `Dequeue()`                     | ✅                   | ✅                           |
| `Peek()`                        | ✅                   | ✅                           |
| `Contains()`                    | ✅                   | ✅                           |
| `Clear()`                       | ✅                   | ✅                           |
| `Count`                         | ✅                   | ✅                           |
| `TryDequeue()`                  | ❌                   | ✅                           |
| `TryPeek()`                     | ❌                   | ✅                           |
| Boxing/unboxing szükséges lehet | ✅                   | Általában nem                |
| Modern C#-ban ajánlott          | általában ❌         | ✅                           |

---

# 19. Mikor találkozhatunk `Queue`-val?

A `Queue` elsősorban régebbi .NET kódokban fordulhat elő.

Például:

- régi alkalmazásokban;
- régebbi oktatási anyagokban;
- örökölt programkódokban;
- olyan API-k használatakor, amelyek nem generikus kollekciókkal dolgoznak.

Új alkalmazás készítésekor általában:

```csharp
Queue<T>
```

használata célszerű.

---

# 20. A legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság | Feladata                                  |
| --------------------- | ----------------------------------------- |
| `Enqueue()`           | Elem hozzáadása a sor végéhez             |
| `Dequeue()`           | Első elem eltávolítása és visszaadása     |
| `Peek()`              | Első elem megtekintése eltávolítás nélkül |
| `Contains()`          | Elem keresése                             |
| `Clear()`             | Összes elem törlése                       |
| `Count`               | Elemek számának lekérdezése               |
| `CopyTo()`            | Elek másolása tömbbe                      |
| `ToArray()`           | Tömb készítése a sorból                   |
| `TrimToSize()`        | Belső kapacitás csökkentése               |

---

# 21. Egyszerű teljes példa

```csharp
using System;
using System.Collections;

class Program
{
    static void Main()
    {
        Queue sor = new Queue();

        sor.Enqueue("Péter");
        sor.Enqueue("Anna");
        sor.Enqueue("János");

        Console.WriteLine($"Elemszám: {sor.Count}");

        Console.WriteLine($"Első elem: {sor.Peek()}");

        object elem = sor.Dequeue();

        Console.WriteLine($"Eltávolított elem: {elem}");

        Console.WriteLine("Megmaradt elemek:");

        foreach (object item in sor)
        {
            Console.WriteLine(item);
        }
    }
}
```

A program működése:

```text
Péter → Anna → János
   ↓
 Dequeue()
   ↓
Péter távozik

Anna → János
```

---

# 22. Rövid összefoglalás

A **`Queue`** egy nem generikus, FIFO-elvű kollekció.

```text
Queue
  ↓
System.Collections
  ↓
nem generikus
  ↓
object elemek
```

A működésének legfontosabb elemei:

```text
Enqueue()
    ↓
elem bekerül a sor végére

Peek()
    ↓
első elem megtekintése

Dequeue()
    ↓
első elem eltávolítása
```

A legfontosabb fogalom:

> **`Queue` → FIFO → First In, First Out**

A modern C# programozásban azonban általában a:

```csharp
Queue<T>
```

használata ajánlott, mert **típusbiztosabb, kényelmesebb és elkerülhető a nem generikus kollekcióknál gyakori boxing/unboxing és explicit típuskonverzió**.

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `Queue` kollekciót! Adj hozzá öt személynevet az `Enqueue()` segítségével, majd `foreach` ciklussal írd ki a sor elemeit!

**2.** Hozz létre egy `Queue` kollekciót, amely egész számokat tartalmaz! Adj hozzá tíz számot, majd a `Dequeue()` segítségével távolítsd el és írd ki őket! Figyeld meg a FIFO működést!

**3.** Hozz létre egy `Queue` kollekciót nevekkel! A `Peek()` segítségével jelenítsd meg a sor első elemét, majd ellenőrizd, hogy a `Peek()` használata után az elem továbbra is a sorban maradt-e!

---

## Keresés és törlés

**4.** Hozz létre egy `Queue` kollekciót, amely termékneveket tartalmaz! A `Contains()` segítségével vizsgáld meg, hogy egy felhasználó által megadott termék szerepel-e a sorban!

**5.** Hozz létre egy `Queue` kollekciót! Használd a `Count` tulajdonságot annak megjelenítésére, hogy hány elem található a sorban! Ezután távolíts el három elemet, és ismét jelenítsd meg az elemszámot!

**6.** Hozz létre egy `Queue` kollekciót legalább tíz egész számmal! A `while` ciklus és a `Dequeue()` segítségével dolgozd fel az összes elemet! A program minden eltávolított értéket írjon ki!

---

## Tömb és `Queue`

**7.** Hozz létre egy `Queue` kollekciót legalább öt string értékkel! A `ToArray()` segítségével alakítsd át a sort `object[]` tömbbé, majd `foreach` segítségével írd ki a tömb tartalmát!

**8.** Hozz létre egy `Queue` kollekciót, amely különböző típusú adatokat tartalmaz: például stringet, egész számot, valós számot és logikai értéket! `foreach` segítségével írd ki az elemek értékét és tényleges típusát!

---

## Összetett feladatok

**9.** Készíts egy egyszerű **ügyfélváró rendszert** `Queue` segítségével! A program tudja:

- új ügyfél felvételét;
- az első ügyfél megtekintését `Peek()` segítségével;
- az első ügyfél kiszolgálását `Dequeue()` segítségével;
- a várakozók számának megjelenítését;
- az összes várakozó megjelenítését.

A program kezelje azt az esetet is, amikor a sor üres.

**10.** Készíts egy **nyomtatási várólistát** `Queue` segítségével! A program dokumentumneveket tároljon a sorban, és biztosítsa a következő műveleteket:

- dokumentum hozzáadása;
- következő dokumentum megtekintése;
- dokumentum „kinyomtatása” és eltávolítása;
- várakozó dokumentumok számának megjelenítése;
- teljes várólista megjelenítése;
- a várólista teljes kiürítése.

A program végén készíts egy második változatot is **`Queue<string>` használatával**, és figyeld meg, milyen különbséget jelent a generikus típus használata.
