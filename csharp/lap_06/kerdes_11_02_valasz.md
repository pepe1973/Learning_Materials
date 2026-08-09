# Mi lehet tudni a `LinkedList<T>`, kollekcióról `C#` esetén? Milyen fontos metódusai vannak?

# `LinkedList<T>` kollekció C# esetén

A **`LinkedList<T>`** a C# egyik beépített generikus kollekciója, amely az elemeket **láncolt lista (linked list)** formájában tárolja.

A `List<T>`-hez hasonlóan dinamikus méretű, de a belső működése jelentősen eltér.

A `LinkedList<T>` a következő névtérben található:

```csharp
System.Collections.Generic
```

Ezért használatához:

```csharp
using System.Collections.Generic;
```

szükséges, ha a projektben nincs megfelelő global using.

---

# 1. Mit jelent a láncolt lista?

A `List<T>` alapvetően egy dinamikusan méretezhető tömböt használ. A `LinkedList<T>` ezzel szemben **csomópontokból (node)** épül fel.

Egy egyszeresen leegyszerűsített ábrázolás:

```text
[10] → [20] → [30] → [40]
```

A `LinkedList<T>` esetén egy elemhez tartozik egy **`LinkedListNode<T>`** objektum.

A csomópont ismeri a szomszédos csomópontokat:

```text
       Previous              Next
          ↓                    ↓
       [10]  ←→  [20]  ←→  [30]
```

A `LinkedList<T>` tehát nem egyszerűen értékeket tárol, hanem a lista elemeihez tartozó csomópontokat kapcsolja össze.

---

# 2. A `LinkedList<T>` létrehozása

Üres lista:

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();
```

Ezután elemeket adhatunk hozzá.

```csharp
szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);
```

A lista:

```text
10 → 20 → 30
```

---

# 3. A `T` jelentése

A `T` a generikus típusparaméter.

Például:

```csharp
LinkedList<int>
```

esetén:

```text
T = int
```

Míg:

```csharp
LinkedList<string>
```

esetén:

```text
T = string
```

Ezért:

```csharp
LinkedList<string> nevek =
    new LinkedList<string>();
```

csak `string` típusú értékekből állhat.

---

# 4. A `LinkedListNode<T>`

A `LinkedList<T>` egyik legfontosabb sajátossága, hogy közvetlenül dolgozhatunk az egyes **csomópontokkal**.

Például:

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);
```

Megkaphatjuk az első csomópontot:

```csharp
LinkedListNode<int> node =
    szamok.First;
```

A csomópont értéke:

```csharp
Console.WriteLine(node.Value);
```

Eredmény:

```text
10
```

---

# 5. `First` és `Last`

A `LinkedList<T>` két nagyon fontos tulajdonsága:

```csharp
szamok.First
szamok.Last
```

A `First` az első csomópontot, a `Last` pedig az utolsó csomópontot adja vissza.

Például:

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);
```

Ekkor:

```csharp
szamok.First.Value
```

eredménye:

```text
10
```

és:

```csharp
szamok.Last.Value
```

eredménye:

```text
30
```

---

# 6. `AddFirst()`

Az `AddFirst()` egy új elemet helyez a lista elejére.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddFirst(20);
szamok.AddFirst(10);
```

A lista:

```text
10 → 20
```

Újabb elem:

```csharp
szamok.AddFirst(5);
```

eredménye:

```text
5 → 10 → 20
```

---

# 7. `AddLast()`

Az `AddLast()` egy új elemet helyez a lista végére.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);
```

A lista:

```text
10 → 20 → 30
```

Ez az egyik leggyakrabban használt `LinkedList<T>` metódus.

---

# 8. `AddBefore()`

Az `AddBefore()` egy meglévő csomópont **elé** szúr be egy új elemet.

Például:

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(30);

LinkedListNode<int> node =
    szamok.Last;

szamok.AddBefore(node, 20);
```

A lista:

```text
10 → 20 → 30
```

Itt:

```csharp
node
```

a `30`-at tartalmazó csomópont.

---

# 9. `AddAfter()`

Az `AddAfter()` egy meglévő csomópont **után** szúr be egy új elemet.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);

LinkedListNode<int> node =
    szamok.First;

szamok.AddAfter(node, 15);
```

Eredmény:

```text
10 → 15 → 20
```

---

# 10. Miért érdekes az `AddBefore()` és `AddAfter()`?

A `LinkedList<T>` egyik legfontosabb előnye, hogy ha **már rendelkezünk a megfelelő csomóponttal**, akkor nagyon hatékonyan tudunk az adott helyre beszúrni.

Például:

```text
10 → 20 → 30
          ↑
        node
```

Ha a `30` csomópontja rendelkezésünkre áll, akkor:

```csharp
lista.AddBefore(node, 25);
```

eredménye:

```text
10 → 20 → 25 → 30
```

Nem kell a lista összes következő elemét eltolni, mint egy tömbszerű adatszerkezetnél.

---

# 11. `Remove()`

A `Remove()` segítségével eltávolíthatunk egy értéket.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);

szamok.Remove(20);
```

A lista:

```text
10 → 30
```

Ha az adott érték nem szerepel a listában, a metódus nem töröl semmit.

---

# 12. `Remove(LinkedListNode<T>)`

A `Remove()` nemcsak értéket, hanem konkrét csomópontot is kaphat.

```csharp
LinkedListNode<int> node =
    szamok.First;

szamok.Remove(node);
```

Ebben az esetben pontosan azt a csomópontot távolítjuk el, amelyre a `node` hivatkozik.

---

# 13. `RemoveFirst()`

Az első elemet távolítja el.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);

szamok.RemoveFirst();
```

Eredmény:

```text
20 → 30
```

---

# 14. `RemoveLast()`

Az utolsó elemet távolítja el.

```csharp
szamok.RemoveLast();
```

Ha a lista:

```text
10 → 20 → 30
```

akkor:

```text
10 → 20
```

marad.

---

# 15. `Find()`

A `Find()` megkeres egy adott értéket tartalmazó csomópontot.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);

LinkedListNode<int> node =
    szamok.Find(20);
```

Ha megtalálta, a `node` a `20`-at tartalmazó csomópontra mutat.

```csharp
Console.WriteLine(node.Value);
```

Eredmény:

```text
20
```

Ha nincs ilyen elem:

```csharp
szamok.Find(100);
```

eredménye:

```text
null
```

Ezért gyakran érdemes ellenőrizni:

```csharp
if (node != null)
{
    Console.WriteLine(node.Value);
}
```

---

# 16. `FindLast()`

A `FindLast()` az érték **utolsó előfordulását** keresi meg.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);
szamok.AddLast(20);

LinkedListNode<int> node =
    szamok.FindLast(20);
```

A `node` a második `20`-ra mutat.

---

# 17. `Contains()`

Megvizsgálja, hogy a lista tartalmazza-e az adott értéket.

```csharp
bool van =
    szamok.Contains(20);
```

Ha van ilyen elem:

```text
True
```

Ha nincs:

```text
False
```

---

# 18. `Clear()`

A `Clear()` törli a lista összes elemét.

```csharp
szamok.Clear();
```

Ezután:

```csharp
szamok.Count
```

értéke:

```text
0
```

---

# 19. `Count`

A `Count` megadja a lista elemeinek számát.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);

Console.WriteLine(szamok.Count);
```

Eredmény:

```text
3
```

---

# 20. `foreach` használata

A `LinkedList<T>` elemein egyszerűen végigmehetünk `foreach` ciklussal.

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);

foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

Eredmény:

```text
10
20
30
```

---

# 21. `LinkedListNode<T>.Next`

A csomópontok között a `Next` segítségével haladhatunk előre.

```csharp
LinkedListNode<int> node =
    szamok.First;

Console.WriteLine(node.Value);

node = node.Next;

Console.WriteLine(node.Value);
```

Ha a lista:

```text
10 → 20 → 30
```

akkor az első `Next` után:

```text
20
```

értékhez jutunk.

---

# 22. `LinkedListNode<T>.Previous`

A `Previous` segítségével visszafelé haladhatunk.

```csharp
LinkedListNode<int> node =
    szamok.Last;

Console.WriteLine(node.Value);

node = node.Previous;

Console.WriteLine(node.Value);
```

Ha:

```text
10 ↔ 20 ↔ 30
```

akkor a `30`-ból a `Previous` segítségével a `20`-hoz jutunk.

Ez a `LinkedList<T>` egyik fontos tulajdonsága.

---

# 23. A lista bejárása `LinkedListNode<T>` segítségével

Nem kötelező `foreach`-t használni.

```csharp
LinkedListNode<int> node =
    szamok.First;

while (node != null)
{
    Console.WriteLine(node.Value);

    node = node.Next;
}
```

A folyamat:

```text
First
  ↓
[10] → [20] → [30] → null
          ↓
        Next
```

Ez jól szemlélteti, hogyan működik a láncolt lista.

---

# 24. Fontos különbség a `List<T>`-hez képest

A `List<T>` esetében ezt megtehetjük:

```csharp
List<int> lista =
[
    10, 20, 30
];

Console.WriteLine(lista[1]);
```

A `LinkedList<T>` esetében viszont:

```csharp
LinkedList<int> lista =
    new LinkedList<int>();

lista.AddLast(10);
lista.AddLast(20);
lista.AddLast(30);

// lista[1] ❌
```

**Nincs indexelő.**

Ez nagyon fontos különbség.

---

# 25. Miért nincs indexelés?

A `List<T>` belsőleg tömbszerűen tárolja az elemeket:

```text
index:
  0     1     2     3
  ↓     ↓     ↓     ↓
[10]  [20]  [30]  [40]
```

Ezért könnyű elérni:

```csharp
lista[2]
```

A `LinkedList<T>` viszont:

```text
[10] → [20] → [30] → [40]
```

A `30` eléréséhez a láncon végig kell haladni.

Ezért nincs:

```csharp
lista[2]
```

---

# 26. Mikor előnyös a `LinkedList<T>`?

A `LinkedList<T>` akkor lehet előnyös, ha:

- gyakran szúrunk be elemeket;
- gyakran törlünk elemeket;
- a beszúrás/törlés helyét jelentő `LinkedListNode<T>` már rendelkezésünkre áll;
- szükségünk van előre és hátrafelé történő bejárásra.

Például:

```text
10 ↔ 20 ↔ 30 ↔ 40
```

Ha rendelkezünk a `30` csomópontjával, akkor könnyen beszúrhatunk elé vagy mögé egy elemet.

---

# 27. Mikor nem célszerű?

Ha gyakran szeretnénk index alapján hozzáférni:

```csharp
lista[500];
```

akkor a `LinkedList<T>` nem megfelelő.

Ilyenkor általában jobb:

```csharp
List<T>
```

vagy bizonyos esetekben más kollekció használata.

Általános célú listaként a `List<T>` sokkal gyakoribb választás.

---

# 28. Teljesítmény szempontjából

Nagyon leegyszerűsítve:

| Művelet                    |        `List<T>` | `LinkedList<T>` |
| -------------------------- | ---------------: | --------------: |
| Index szerinti elérés      |            gyors |           nincs |
| Keresés                    |             O(n) |            O(n) |
| Első elemhez hozzáadás     |             O(n) |            O(1) |
| Utolsó elemhez hozzáadás   | általában O(1)\* |            O(1) |
| Ismert node utáni beszúrás |             O(n) |            O(1) |
| Ismert node törlése        |             O(n) |            O(1) |

- A `List<T>` kapacitásbővítése miatt egy-egy `Add()` művelet időnként költségesebb lehet.

A lényeg:

> A `LinkedList<T>` előnye elsősorban akkor jelentkezik, amikor **már ismerjük a beszúrás vagy törlés helyét jelentő csomópontot**.

Nem igaz tehát az az egyszerű állítás, hogy:

> „A LinkedList mindig gyorsabb, mint a List.”

---

# 29. A legfontosabb metódusok és tulajdonságok

| Metódus / tulajdonság | Feladata                       |
| --------------------- | ------------------------------ |
| `AddFirst()`          | Elem hozzáadása az elejére     |
| `AddLast()`           | Elem hozzáadása a végére       |
| `AddBefore()`         | Beszúrás egy node elé          |
| `AddAfter()`          | Beszúrás egy node után         |
| `Remove()`            | Elem vagy node törlése         |
| `RemoveFirst()`       | Első elem törlése              |
| `RemoveLast()`        | Utolsó elem törlése            |
| `Find()`              | Első megfelelő node keresése   |
| `FindLast()`          | Utolsó megfelelő node keresése |
| `Contains()`          | Érték meglétének vizsgálata    |
| `Clear()`             | Összes elem törlése            |
| `First`               | Első node                      |
| `Last`                | Utolsó node                    |
| `Count`               | Elemszám                       |

A `LinkedListNode<T>` legfontosabb tagjai:

| Tag        | Feladata                                       |
| ---------- | ---------------------------------------------- |
| `Value`    | A node-ban tárolt érték                        |
| `Next`     | Következő node                                 |
| `Previous` | Előző node                                     |
| `List`     | Az a `LinkedList<T>`, amelyhez a node tartozik |

---

# 30. Egy komplett példa

```csharp
LinkedList<string> nevek =
    new LinkedList<string>();

nevek.AddLast("Péter");
nevek.AddLast("János");
nevek.AddLast("Katalin");

LinkedListNode<string> node =
    nevek.Find("János");

if (node != null)
{
    nevek.AddBefore(node, "Anna");
    nevek.AddAfter(node, "Tamás");
}

foreach (string nev in nevek)
{
    Console.WriteLine(nev);
}
```

A lista:

```text
Péter
Anna
János
Tamás
Katalin
```

Ebben a példában jól látható a `LinkedList<T>` egyik legfontosabb sajátossága:

```text
             node
              ↓
Péter → Anna → János → Tamás → Katalin
```

A `János` csomópontját megtaláltuk, és ehhez képest tudtunk elemeket beszúrni.

---

# Feladatok – megoldás nélkül

## Alapfeladatok

**1.** Hozz létre egy `LinkedList<int>` kollekciót, majd az `AddLast()` segítségével adj hozzá öt egész számot! Írd ki az elemeket `foreach` segítségével!

**2.** Hozz létre egy `LinkedList<string>` kollekciót öt névvel! Az `AddFirst()` segítségével szúrj be egy új nevet a lista elejére!

**3.** Hozz létre egy `LinkedList<int>` listát! Az `AddLast()` segítségével adj hozzá tíz számot, majd írd ki a `Count` segítségével az elemek számát!

**4.** Hozz létre egy `LinkedList<string>` listát! A `First` és `Last` tulajdonság segítségével írd ki az első és az utolsó elem értékét!

**5.** Hozz létre egy `LinkedList<int>` listát! Az `Contains()` segítségével vizsgáld meg, hogy szerepel-e benne egy felhasználó által megadott szám!

---

## Beszúrások

**6.** Hozz létre egy `LinkedList<int>` listát az `10, 20, 30, 40` értékekkel! Keresd meg a `30` értéket a `Find()` segítségével, majd az `AddBefore()` segítségével szúrj be elé egy `25` értéket!

**7.** Hozz létre egy `LinkedList<int>` listát az `10, 20, 30, 40` értékekkel! Keresd meg a `20` értéket, majd az `AddAfter()` segítségével szúrj be mögé egy `25` értéket!

**8.** Hozz létre egy `LinkedList<string>` listát öt névvel! Keresd meg egy megadott név csomópontját, majd szúrj be egy új nevet közvetlenül elé!

**9.** Hozz létre egy `LinkedList<string>` listát öt névvel! Keresd meg egy megadott név csomópontját, majd szúrj be egy új nevet közvetlenül mögé!

**10.** Hozz létre egy `LinkedList<int>` listát! Keresd meg a `Find()` segítségével a `100` értéket! Ha nincs ilyen elem, írj ki megfelelő üzenetet, ellenkező esetben szúrj be egy új értéket elé!

---

## Törlés

**11.** Hozz létre egy `LinkedList<int>` listát! A `Remove()` segítségével törölj belőle egy konkrét értéket!

**12.** Hozz létre egy `LinkedList<string>` listát! A `RemoveFirst()` segítségével töröld az első elemet, majd a `RemoveLast()` segítségével az utolsót!

**13.** Hozz létre egy `LinkedList<int>` listát! A `Find()` segítségével keresd meg egy adott érték csomópontját, majd a `Remove()` segítségével töröld ezt a csomópontot!

**14.** Hozz létre egy `LinkedList<int>` listát pozitív és negatív számokkal! Járd végig a listát, és távolítsd el a negatív értékeket! Ügyelj arra, hogy a bejárás közben helyesen kezeld a `Next` hivatkozást!

**15.** Hozz létre egy `LinkedList<string>` listát legalább öt névvel! Töröld belőle az összes olyan elemet, amely megegyezik egy felhasználó által megadott névvel!

---

## `LinkedListNode<T>` használata

**16.** Hozz létre egy `LinkedList<int>` listát az `10, 20, 30, 40, 50` értékekkel! A `First` segítségével indulj az első csomóponttól, majd a `Next` segítségével járd végig a listát!

**17.** Hozz létre egy `LinkedList<int>` listát! A `Last` segítségével indulj az utolsó csomóponttól, majd a `Previous` segítségével járd be a listát visszafelé!

**18.** Hozz létre egy `LinkedList<string>` listát nevekkel! Keresd meg egy adott név csomópontját, majd írd ki a csomópont `Value`, `Previous` és `Next` értékeit! Kezeld azt az esetet is, amikor a csomópontnak nincs előző vagy következő eleme!

---

## Összetettebb feladatok

**19.** Készíts programot, amely egy várólistát valósít meg `LinkedList<string>` segítségével! Az új személyek a lista végére kerüljenek, a kiszolgált személy pedig mindig a lista elejéről kerüljön eltávolításra!

**20.** Készíts egy egyszerű lejátszási listát `LinkedList<string>` segítségével! A program tudjon új számot hozzáadni az elejére vagy a végére, egy megadott szám elé vagy mögé új számot beszúrni, valamint egy számot törölni! A műveletek után mindig írd ki a teljes lejátszási listát!
