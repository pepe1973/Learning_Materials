# Mi lehet tudni a `Queue<T> kollekcióról` `C#` esetén? Milyen fontos metódusai vannak?

A **`Queue<T>`** egy generikus kollekció, amely **sorba rendezett elemek tárolására** szolgál.

A működésének alapelve:

> **FIFO – First In, First Out**, vagyis **„aki először érkezik, az távozik először”**.

Ez ugyanaz az elv, mint egy valódi sorban: aki előbb áll be a sorba, azt szolgálják ki először.

A `Queue<T>` a:

```csharp
System.Collections.Generic
```

névtérben található.

Használatához:

```csharp
using System.Collections.Generic;
```

---

# 1. A `Queue<T>` működési elve

Tegyük fel, hogy egymás után három elemet helyezünk a sorba:

```csharp
Queue<string> sor = new();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");
```

A sor:

```text
Péter → Anna → János
  ↑
első
```

Ha eltávolítjuk az első elemet:

```csharp
sor.Dequeue();
```

akkor:

```text
Anna → János
  ↑
első
```

Tehát mindig a **legrégebben bekerült elem** kerül ki először.

---

# 2. A `Queue<T>` létrehozása

Egyszerűen:

```csharp
Queue<int> szamok = new();
```

Ebben egész számokat tárolhatunk.

Stringekhez:

```csharp
Queue<string> nevek = new();
```

Saját osztályokhoz is használható:

```csharp
Queue<Tanulo> tanulok = new();
```

A `<T>` azt jelenti, hogy a `Queue` **generikus**, tehát meghatározhatjuk, milyen típusú elemeket tároljon.

---

# 3. Elemenkénti feltöltés

Az elemeket az **`Enqueue()`** metódussal helyezzük a sor végére:

```csharp
Queue<string> sor = new();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");
sor.Enqueue("Katalin");
```

A sor logikailag:

```text
eleje                         vége
 ↓                             ↓
Péter → Anna → János → Katalin
```

---

# 4. `Enqueue()`

Az `Enqueue()` feladata:

> **Új elemet helyez a sor végére.**

Például:

```csharp
Queue<int> szamok = new();

szamok.Enqueue(10);
szamok.Enqueue(20);
szamok.Enqueue(30);
```

A sor:

```text
10 → 20 → 30
```

Új elem hozzáadásakor:

```csharp
szamok.Enqueue(40);
```

eredménye:

```text
10 → 20 → 30 → 40
```

---

# 5. `Dequeue()`

A `Dequeue()` eltávolítja és **vissza is adja a sor első elemét**.

```csharp
Queue<string> sor = new();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");

string nev = sor.Dequeue();

Console.WriteLine(nev);
```

Az eredmény:

```text
Péter
```

A sorban ezután:

```text
Anna → János
```

marad.

Ez a `Queue<T>` egyik legfontosabb metódusa.

---

# 6. `Peek()`

A `Peek()` segítségével megnézhetjük a sor első elemét **anélkül, hogy eltávolítanánk**.

```csharp
string nev = sor.Peek();
```

Ha a sor:

```text
Péter → Anna → János
```

akkor:

```csharp
sor.Peek();
```

eredménye:

```text
Péter
```

de a sor továbbra is:

```text
Péter → Anna → János
```

marad.

Ez a legfontosabb különbség:

```text
Peek()
 ↓
megnézi az első elemet
nem törli

Dequeue()
 ↓
megnézi az első elemet
és törli
```

---

# 7. `Count`

A `Count` tulajdonság megadja, hogy hány elem található a sorban.

```csharp
Queue<string> sor = new();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");

Console.WriteLine(sor.Count);
```

Eredmény:

```text
3
```

Ha egy elemet eltávolítunk:

```csharp
sor.Dequeue();
```

akkor:

```csharp
Console.WriteLine(sor.Count);
```

eredménye:

```text
2
```

---

# 8. `Contains()`

A `Contains()` megvizsgálja, hogy egy adott elem szerepel-e a sorban.

```csharp
if (sor.Contains("Anna"))
{
    Console.WriteLine("Anna a sorban van.");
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

# 9. `Clear()`

A `Clear()` az összes elemet eltávolítja a sorból:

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

# 10. `TryDequeue()`

A modern C# egyik hasznosabb megoldása a:

```csharp
TryDequeue()
```

Ez megpróbálja eltávolítani az első elemet.

Például:

```csharp
if (sor.TryDequeue(out string nev))
{
    Console.WriteLine($"Eltávolítva: {nev}");
}
```

Ha volt elem a sorban, a metódus:

```text
true
```

értéket ad vissza, és az `out` változóban megkapjuk az eltávolított elemet.

Ha a sor üres:

```text
false
```

értéket kapunk.

---

# 11. `TryPeek()`

A `TryPeek()` segítségével megpróbálhatjuk lekérni az első elemet **eltávolítás nélkül**.

```csharp
if (sor.TryPeek(out string nev))
{
    Console.WriteLine($"Első: {nev}");
}
```

Ha a sor nem üres, `true` az eredmény.

Üres sor esetén `false`.

Ez biztonságosabb lehet, mint közvetlenül a `Peek()` használata.

---

# 12. Mi történik üres sor esetén?

Fontos különbség van a következő metódusok között.

Ha a sor üres:

```csharp
sor.Dequeue();
```

akkor kivétel keletkezik.

Ugyanez igaz:

```csharp
sor.Peek();
```

esetén is.

Biztonságosabb:

```csharp
sor.TryDequeue(out int szam);
```

vagy:

```csharp
sor.TryPeek(out int szam);
```

mert ezek `false` értékkel jelzik, ha nincs elem.

---

# 13. `foreach` használata

A `Queue<T>` elemei `foreach` segítségével is bejárhatók:

```csharp
foreach (string nev in sor)
{
    Console.WriteLine(nev);
}
```

Ha:

```text
Péter → Anna → János
```

a sor tartalma, akkor ezeket az elemeket a sor sorrendjében kapjuk meg.

Fontos:

> A `foreach` önmagában nem távolítja el az elemeket a sorból.

---

# 14. A `Queue<T>` nem indexelhető

A `List<T>`-tel ellentétben a `Queue<T>` nem támogatja az indexelést.

Ez például nem használható:

```csharp
sor[0]
```

A `Queue<T>` esetében nem az a cél, hogy tetszőleges elemet közvetlenül elérjünk.

A használatának lényege:

```text
Enqueue()
    ↓
sor végére tesz

Peek()
    ↓
első elemet megnéz

Dequeue()
    ↓
első elemet kivesz
```

---

# 15. `Queue<T>` és FIFO

A FIFO működést egy egyszerű példával lehet megérteni.

```csharp
Queue<string> sor = new();

sor.Enqueue("A");
sor.Enqueue("B");
sor.Enqueue("C");
```

A sor:

```text
A → B → C
```

Ezután:

```csharp
Console.WriteLine(sor.Dequeue());
Console.WriteLine(sor.Dequeue());
Console.WriteLine(sor.Dequeue());
```

eredménye:

```text
A
B
C
```

Vagyis:

```text
elsőként be → elsőként ki
```

---

# 16. Mire használható a `Queue<T>`?

A `Queue<T>` nagyon sok olyan problémánál használható, ahol az elemeket **érkezési sorrendben** kell feldolgozni.

Például:

### Nyomtatási feladatok

```text
Dokumentum A
      ↓
Dokumentum B
      ↓
Dokumentum C
```

A nyomtató először A-t, majd B-t, majd C-t dolgozza fel.

### Ügyfelek kiszolgálása

```text
Ügyfél 1 → Ügyfél 2 → Ügyfél 3
```

### Feladatok feldolgozása

```text
Task A → Task B → Task C
```

### Üzenetek feldolgozása

```text
Message 1 → Message 2 → Message 3
```

### Sorban állási rendszerek

```text
érkezés → várakozás → kiszolgálás
```

---

# 17. `Queue<T>` és `Stack<T>` összehasonlítása

Nagyon fontos megérteni a különbséget.

A `Queue<T>`:

```text
FIFO
First In
First Out
```

A `Stack<T>`:

```text
LIFO
Last In
First Out
```

Például három elem esetén:

```text
Queue:

A → B → C

kivétel:
A
B
C
```

Míg:

```text
Stack:

A
B
C

kivétel:
C
B
A
```

Egyszerűen:

| Kollekció  | Működés |
| ---------- | ------- |
| `Queue<T>` | FIFO    |
| `Stack<T>` | LIFO    |

---

# 18. `Queue<T>` és `List<T>`

A két kollekció célja eltérő.

| `List<T>`                 | `Queue<T>`                       |
| ------------------------- | -------------------------------- |
| Indexelhető               | Nem indexelhető                  |
| Tetszőleges elem elérhető | Elsősorban az első elem kezelése |
| `list[0]`                 | `Peek()`                         |
| `RemoveAt()`              | `Dequeue()`                      |
| `Add()`                   | `Enqueue()`                      |
| Általános lista           | FIFO sor                         |

Ha azt akarjuk, hogy:

> „az elsőként érkező elemet dolgozzuk fel először”

akkor a `Queue<T>` természetes választás.

---

# 19. Tömbből vagy más kollekcióból `Queue<T>`

A konstruktor segítségével egy másik kollekcióból is létrehozhatunk sort:

```csharp
int[] szamok = { 10, 20, 30, 40 };

Queue<int> sor = new(szamok);
```

Ezután:

```csharp
Console.WriteLine(sor.Dequeue());
```

eredménye:

```text
10
```

---

# 20. A `Queue<T>` kapacitása

A `Queue<T>` dinamikusan növekvő kollekció.

A létrehozáskor megadhatunk kezdeti kapacitást:

```csharp
Queue<int> sor = new(100);
```

Ez azt jelenti, hogy kezdetben körülbelül 100 elem számára biztosít helyet.

Ez **nem azt jelenti**, hogy csak 100 elemet tárolhat.

Ha szükséges, a kollekció automatikusan növelheti a kapacitását.

---

# 21. `TrimExcess()`

A `TrimExcess()` segítségével csökkenthetjük a felhasznált kapacitást, ha a sorban jelentősen kevesebb elem maradt.

```csharp
sor.TrimExcess();
```

Ez elsősorban akkor lehet hasznos, ha:

1. a sor korábban nagyon sok elemet tartalmazott;
2. sok elemet eltávolítottunk;
3. a megmaradt sor hosszú ideig kicsi marad.

Normál használat során általában nincs rá szükség.

---

# 22. A legfontosabb metódusok

| Metódus / tulajdonság | Feladata                              |
| --------------------- | ------------------------------------- |
| `Enqueue()`           | Elem hozzáadása a sor végéhez         |
| `Dequeue()`           | Első elem eltávolítása és visszaadása |
| `Peek()`              | Első elem megtekintése törlés nélkül  |
| `TryDequeue()`        | Első elem biztonságos eltávolítása    |
| `TryPeek()`           | Első elem biztonságos megtekintése    |
| `Contains()`          | Elem keresése                         |
| `Clear()`             | Összes elem törlése                   |
| `Count`               | Elemek száma                          |
| `TrimExcess()`        | Felesleges kapacitás csökkentése      |

---

# 23. Egyszerű teljes példa

```csharp
using System;
using System.Collections.Generic;

class Program
{
    static void Main()
    {
        Queue<string> sor = new();

        sor.Enqueue("Péter");
        sor.Enqueue("Anna");
        sor.Enqueue("János");

        Console.WriteLine($"Elemszám: {sor.Count}");

        Console.WriteLine($"Első elem: {sor.Peek()}");

        Console.WriteLine($"Kivett elem: {sor.Dequeue()}");

        Console.WriteLine("Megmaradt elemek:");

        foreach (string nev in sor)
        {
            Console.WriteLine(nev);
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

# 24. Rövid összefoglalás

A `Queue<T>` egy **FIFO-elvű generikus kollekció**.

A legfontosabb műveletei:

```text
Enqueue()
   ↓
elem hozzáadása a sor végére

Peek()
   ↓
első elem megtekintése

Dequeue()
   ↓
első elem kivétele

TryPeek()
   ↓
első elem biztonságos megtekintése

TryDequeue()
   ↓
első elem biztonságos kivétele
```

A legfontosabb fogalom:

> **`Queue<T>` → FIFO → First In, First Out**

Tehát ha az adatok feldolgozását **érkezési sorrendben** szeretnénk elvégezni, akkor a `Queue<T>` kiváló választás.

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `Queue<int>` kollekciót! Adj hozzá tíz egész számot az `Enqueue()` metódussal, majd `foreach` segítségével írd ki a sor teljes tartalmát!

**2.** Hozz létre egy `Queue<string>` kollekciót, amely személyneveket tartalmaz! Adj hozzá legalább öt nevet, majd a `Dequeue()` segítségével egyenként távolítsd el és írd ki őket! Figyeld meg a FIFO működést!

**3.** Hozz létre egy `Queue<string>` kollekciót! Használd a `Peek()` metódust annak megállapítására, hogy ki áll jelenleg a sor elején! Ezután ellenőrizd, hogy a `Peek()` használata után az elem továbbra is a sorban van-e!

---

## Keresés és kezelés

**4.** Hozz létre egy `Queue<int>` kollekciót! Kérj be egy számot a felhasználótól, majd a `Contains()` segítségével vizsgáld meg, hogy szerepel-e a sorban!

**5.** Hozz létre egy `Queue<string>` kollekciót! A `TryPeek()` segítségével jelenítsd meg a sor első elemét! A program kezelje azt az esetet is, amikor a sor üres!

**6.** Hozz létre egy `Queue<int>` kollekciót! A `TryDequeue()` segítségével távolítsd el az elemeket egyenként, és minden eltávolításkor írd ki az eltávolított értéket! A program akkor álljon le, amikor a sor kiürült!

---

## Összetett feladatok

**7.** Készíts egy egyszerű **ügyfélváró rendszert** `Queue<string>` segítségével! A program tegye lehetővé:

- új ügyfél felvételét a sor végére;
- a következő ügyfél megtekintését;
- a következő ügyfél kiszolgálását;
- az aktuális várakozók számának megjelenítését;
- az összes várakozó megjelenítését.

**8.** Készíts egy **nyomtatási várólistát** `Queue<string>` segítségével! A felhasználó dokumentumneveket adhat hozzá a nyomtatási sorhoz. A program tudja:

- új dokumentum hozzáadását;
- következő dokumentum megtekintését;
- dokumentum nyomtatásának szimulálását `Dequeue()` segítségével;
- a várakozó dokumentumok számának megjelenítését;
- a teljes nyomtatási sor kilistázását.

**9.** Készíts egy programot, amely egy `Queue<int>` segítségével **számokat dolgoz fel érkezési sorrendben**! A program kérjen be egész számokat, amíg a felhasználó egy meghatározott kilépési értéket nem ad meg. Ezután dolgozza fel a számokat FIFO sorrendben, és minden számról döntse el, hogy páros vagy páratlan!

**10.** Készíts egy egyszerű **feladatkezelő rendszert** `Queue<string>` segítségével! A felhasználó új feladatokat vehet fel a sorba. A program tudjon:

- új feladatot hozzáadni;
- következő feladatot megtekinteni;
- következő feladatot végrehajtani és eltávolítani;
- megjeleníteni a várakozó feladatok számát;
- kilistázni a még végrehajtásra váró feladatokat;
- jelezni, ha nincs több feldolgozandó feladat.
