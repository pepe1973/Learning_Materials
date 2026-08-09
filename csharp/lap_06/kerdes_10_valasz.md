# Milyen `kollekciók` léteznek `C#` esetén?

# Kollekciók C# esetén

A **kollekció (collection)** olyan objektum, amely **több adatot, több elemet képes tárolni és kezelni**. A C# és a .NET számos kollekciót biztosít, amelyek különböző feladatokra optimalizáltak.

A kollekciók nagy része a `System.Collections` vagy a **`System.Collections.Generic`** névtérben található.

A modern C# programozásban általában a **generikus kollekciókat** érdemes előnyben részesíteni.

---

# 1. A kollekciók főbb csoportjai

A legfontosabb kollekciók:

```text
Kollekciók
│
├── Tömb (Array)
│
├── Generikus kollekciók
│   ├── List<T>
│   ├── Dictionary<TKey,TValue>
│   ├── HashSet<T>
│   ├── Queue<T>
│   └── Stack<T>
│
├── Nem generikus kollekciók
│   ├── ArrayList
│   ├── Hashtable
│   ├── Queue
│   └── Stack
│
└── Speciális kollekciók
    ├── LinkedList<T>
    ├── SortedSet<T>
    ├── SortedDictionary<TKey,TValue>
    ├── SortedList<TKey,TValue>
    └── Concurrent kollekciók
```

Nézzük meg ezeket részletesebben.

---

# 2. Tömb – `Array`

A tömböt már korábban megismertük.

```csharp
int[] szamok =
{
    10, 20, 30, 40, 50
};
```

A tömb:

- azonos típusú elemeket tárol;
- index alapján érhetjük el az elemeket;
- létrehozás után alapvetően fix méretű.

Például:

```csharp
Console.WriteLine(szamok[0]);
```

eredménye:

```text
10
```

A tömb tehát szintén kollekcióként fogható fel, bár a .NET-ben különleges szerepe van.

---

# 3. `List<T>`

A **`List<T>` az egyik legfontosabb és leggyakrabban használt kollekció** C# esetén.

```csharp
List<int> szamok = new List<int>();

szamok.Add(10);
szamok.Add(20);
szamok.Add(30);
```

A `List<T>` dinamikus méretű.

Ez azt jelenti, hogy nem kell előre megadnunk, hány elemet szeretnénk tárolni.

```csharp
szamok.Add(40);
szamok.Add(50);
```

Az elemek index alapján érhetők el:

```csharp
Console.WriteLine(szamok[2]);
```

Eredmény:

```text
30
```

### Mikor használjuk?

Ha egyszerűen **egy sorozatot szeretnénk tárolni**, amelynek mérete változhat.

Például:

```csharp
List<string> nevek = new List<string>
{
    "Péter",
    "Anna",
    "János"
};
```

---

# 4. `Dictionary<TKey, TValue>`

A `Dictionary` **kulcs–érték párokat** tárol.

```csharp
Dictionary<int, string> emberek =
    new Dictionary<int, string>();

emberek.Add(1, "Péter");
emberek.Add(2, "Anna");
emberek.Add(3, "János");
```

Itt:

```text
kulcs → érték
  1   → Péter
  2   → Anna
  3   → János
```

Egy elem lekérése:

```csharp
Console.WriteLine(emberek[2]);
```

Eredmény:

```text
Anna
```

### Mikor használjuk?

Amikor egy értéket egy **egyedi kulcs segítségével** szeretnénk gyorsan megtalálni.

Például:

```text
azonosító → név
felhasználónév → felhasználó
országkód → ország
termékazonosító → termék
```

---

# 5. `HashSet<T>`

A `HashSet<T>` olyan kollekció, amelyben **egy érték csak egyszer szerepelhet**.

```csharp
HashSet<int> szamok = new HashSet<int>();

szamok.Add(10);
szamok.Add(20);
szamok.Add(10);
```

A `10` csak egyszer lesz benne.

```text
10
20
```

Ezért a `HashSet<T>` különösen alkalmas **egyedi elemek** tárolására.

Például:

```csharp
HashSet<string> nevek = new HashSet<string>();

nevek.Add("Péter");
nevek.Add("Anna");
nevek.Add("Péter");
```

A `Péter` csak egyszer szerepel.

### Mikor használjuk?

Például amikor egy adathalmazból szeretnénk kiszűrni a duplikátumokat.

---

# 6. `Queue<T>`

A `Queue<T>` egy **sor**.

A működési elve:

> **FIFO – First In, First Out**

Vagyis:

> aki először érkezik, az távozik először.

```csharp
Queue<string> sor =
    new Queue<string>();

sor.Enqueue("Péter");
sor.Enqueue("Anna");
sor.Enqueue("János");
```

A sor:

```text
Péter → Anna → János
```

Az első elem eltávolítása:

```csharp
string nev = sor.Dequeue();
```

Ekkor:

```text
Anna → János
```

A `Péter` került ki először.

### Tipikus felhasználás

- várakozási sor;
- nyomtatási feladatok;
- üzenetsor;
- feldolgozandó feladatok.

---

# 7. `Stack<T>`

A `Stack<T>` egy **verem**.

Működési elve:

> **LIFO – Last In, First Out**

Vagyis:

> amit utoljára tettünk bele, azt vesszük ki először.

```csharp
Stack<string> verem =
    new Stack<string>();

verem.Push("Péter");
verem.Push("Anna");
verem.Push("János");
```

A legfelső elem:

```text
János
```

Kivétel:

```csharp
string nev = verem.Pop();
```

Ekkor `János` kerül ki.

### Tipikus felhasználás

- visszavonás (`Undo`);
- böngésző előzmények;
- zárójelek vizsgálata;
- algoritmusok;
- rekurzió megvalósítása.

---

# 8. `LinkedList<T>`

A `LinkedList<T>` egy **láncolt lista**.

Például:

```csharp
LinkedList<int> szamok =
    new LinkedList<int>();

szamok.AddLast(10);
szamok.AddLast(20);
szamok.AddLast(30);
```

Az elemek csomópontokként kapcsolódnak egymáshoz.

Egyszerűsített ábrázolása:

```text
10 → 20 → 30
```

A `LinkedList<T>` előnye, hogy bizonyos esetekben hatékonyan lehet elemeket beszúrni vagy törölni, ha már rendelkezünk a megfelelő csomóponttal.

Hátránya, hogy az index szerinti hozzáférés nem olyan hatékony, mint egy `List<T>` esetén.

---

# 9. `SortedSet<T>`

A `SortedSet<T>` hasonló a `HashSet<T>`-hez, de az elemeket **rendezett sorrendben** tartja.

```csharp
SortedSet<int> szamok =
    new SortedSet<int>();

szamok.Add(50);
szamok.Add(10);
szamok.Add(30);
szamok.Add(10);
```

Az eredmény:

```text
10
30
50
```

Tehát:

- nincs duplikáció;
- az elemek rendezve vannak.

---

# 10. `SortedDictionary<TKey,TValue>`

A `SortedDictionary` kulcs–érték párokat tárol, de a kulcsok **rendezett sorrendben** vannak.

```csharp
SortedDictionary<int, string> emberek =
    new SortedDictionary<int, string>();

emberek.Add(3, "János");
emberek.Add(1, "Péter");
emberek.Add(2, "Anna");
```

A kulcsok sorrendje:

```text
1 → Péter
2 → Anna
3 → János
```

---

# 11. `SortedList<TKey,TValue>`

A `SortedList<TKey,TValue>` szintén kulcs–érték párokat tárol, és a kulcsok szerint rendezett.

```csharp
SortedList<int, string> emberek =
    new SortedList<int, string>();

emberek.Add(3, "János");
emberek.Add(1, "Péter");
emberek.Add(2, "Anna");
```

A kulcsok szerint rendezve tárolja az adatokat.

A `SortedList` és a `SortedDictionary` hasonló célra használható, de a belső megvalósításuk és bizonyos műveleteik teljesítménye eltér.

---

# 12. `ArrayList`

Az `ArrayList` egy **régebbi, nem generikus kollekció**.

```csharp
ArrayList lista = new ArrayList();

lista.Add(10);
lista.Add("Hello");
lista.Add(12.5);
```

Akár különböző típusokat is tárolhat:

```text
10
"Hello"
12.5
```

Ez azonban modern C# esetén általában **nem ajánlott**.

Inkább:

```csharp
List<int>
```

vagy:

```csharp
List<string>
```

használata javasolt.

---

# 13. `Hashtable`

A `Hashtable` a `Dictionary<TKey,TValue>` régebbi, nem generikus megfelelője.

```csharp
Hashtable tabla = new Hashtable();

tabla.Add(1, "Péter");
tabla.Add(2, "Anna");
```

Modern C# programokban általában:

```csharp
Dictionary<int, string>
```

használata javasolt.

---

# 14. Régi `Queue` és `Stack`

A .NET-ben léteznek nem generikus változatok is:

```csharp
Queue sor = new Queue();

Stack verem = new Stack();
```

Modern alkalmazásokban általában jobb:

```csharp
Queue<int>
```

és:

```csharp
Stack<int>
```

használata.

---

# 15. Generikus és nem generikus kollekciók

Érdemes megjegyezni a különbséget.

### Régi, nem generikus:

```csharp
ArrayList lista = new ArrayList();

lista.Add(10);
lista.Add("alma");
```

### Modern, generikus:

```csharp
List<int> lista = new List<int>();

lista.Add(10);
lista.Add(20);
```

A generikus változat:

- típusbiztosabb;
- kevesebb castingot igényel;
- értéktípusoknál elkerülhet bizonyos boxing/unboxing műveleteket;
- általában jobb választás modern C# programokban.

---

# 16. Concurrent kollekciók

A .NET külön kollekciókat biztosít **többszálú programozáshoz** is.

Ezek a `System.Collections.Concurrent` névtérben találhatók.

Néhány fontosabb:

```text
ConcurrentDictionary<TKey,TValue>
ConcurrentQueue<T>
ConcurrentStack<T>
ConcurrentBag<T>
BlockingCollection<T>
```

Például:

```csharp
ConcurrentDictionary<int, string> adatok =
    new ConcurrentDictionary<int, string>();
```

Ezeket akkor használjuk, amikor több szál egyidejűleg dolgozhat ugyanazon adatszerkezeten.

Egyelőre, ha a C# alapjait tanulod, ezekkel még nem feltétlenül szükséges részletesen foglalkozni.

---

# 17. Melyiket mikor használjuk?

Ez az egyik legfontosabb kérdés.

| Kollekció                           | Mikor használjuk?             |
| ----------------------------------- | ----------------------------- |
| `T[]`                               | Fix méretű adatsor            |
| `List<T>`                           | Általános, dinamikus lista    |
| `Dictionary<TKey,TValue>`           | Kulcs alapján keresés         |
| `HashSet<T>`                        | Egyedi elemek                 |
| `Queue<T>`                          | FIFO – sor                    |
| `Stack<T>`                          | LIFO – verem                  |
| `LinkedList<T>`                     | Láncolt lista                 |
| `SortedSet<T>`                      | Egyedi + rendezett elemek     |
| `SortedDictionary<TKey,TValue>`     | Rendezett kulcs–érték párok   |
| `SortedList<TKey,TValue>`           | Rendezett kulcs–érték párok   |
| `ConcurrentDictionary<TKey,TValue>` | Többszálú kulcs–érték kezelés |

---

# 18. A legfontosabb öt kollekció

Ha most tanulod a C#-ot, szerintem első körben ezt az ötöt érdemes alaposan megtanulni:

### `List<T>`

```csharp
List<int> szamok = new List<int>();
```

**Dinamikus lista.**

### `Dictionary<TKey,TValue>`

```csharp
Dictionary<int, string> emberek =
    new Dictionary<int, string>();
```

**Kulcs–érték tárolás.**

### `HashSet<T>`

```csharp
HashSet<int> szamok =
    new HashSet<int>();
```

**Egyedi elemek.**

### `Queue<T>`

```csharp
Queue<string> sor =
    new Queue<string>();
```

**FIFO.**

### `Stack<T>`

```csharp
Stack<string> verem =
    new Stack<string>();
```

**LIFO.**

Ezek után érdemes továbbmenni a `LinkedList<T>`, `SortedSet<T>`, `SortedDictionary<TKey,TValue>` és a konkurens kollekciók felé.

---

## Egy fontos különbség: `List<T>` vs. `Dictionary<TKey,TValue>`

Ez kezdőként különösen fontos.

Ha ilyen adataink vannak:

```text
Péter
Anna
János
```

akkor megfelelő lehet:

```csharp
List<string> nevek = new List<string>();
```

Ha viszont az adatokat azonosítóval akarjuk elérni:

```text
1 → Péter
2 → Anna
3 → János
```

akkor:

```csharp
Dictionary<int, string> nevek =
    new Dictionary<int, string>();
```

A `List<T>` esetében jellemzően **index**, a `Dictionary` esetében pedig **kulcs** alapján keresünk.

---

# Összefoglalás

A C# kollekciói közül a legfontosabbak:

```text
T[]
    ↓
fix méretű tömb

List<T>
    ↓
dinamikus lista

Dictionary<TKey,TValue>
    ↓
kulcs → érték

HashSet<T>
    ↓
egyedi elemek

Queue<T>
    ↓
FIFO

Stack<T>
    ↓
LIFO

LinkedList<T>
    ↓
láncolt lista

SortedSet<T>
    ↓
rendezett, egyedi elemek

SortedDictionary<TKey,TValue>
    ↓
rendezett kulcs → érték párok
```

A **generikus kollekciók** (`List<T>`, `Dictionary<TKey,TValue>` stb.) szorosan kapcsolódnak az előző témához, a **generikusokhoz**, ezért ezeket érdemes együtt megtanulni.
