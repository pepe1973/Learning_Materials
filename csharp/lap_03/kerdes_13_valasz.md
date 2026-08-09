# Mit értünk `komment` alatt, és mire használható?

# Kommentek (megjegyzések) C#-ban

A **komment** olyan szöveg a program forráskódjában, amelyet a C# fordító **figyelmen kívül hagy**. A program futását közvetlenül nem befolyásolja.

A kommentek elsősorban arra szolgálnak, hogy a forráskódot **érthetőbbé és könnyebben karbantarthatóvá** tegyük.

---

## 1. Egysoros komment

Az egysoros komment `//` jellel kezdődik:

```csharp
// Ez egy komment
int szam = 10;
```

A `//` utáni rész az adott sor végéig kommentnek számít.

A sor végén is elhelyezhető:

```csharp
int szam = 10; // A változó értéke 10
```

---

## 2. Többsoros komment

Ha több sort szeretnénk megjegyzésként megadni, használhatjuk a:

```text
/*
   ...
*/
```

szintaxist.

Például:

```csharp
/*
   Ez egy többsoros komment.
   Több sort is tartalmazhat.
   A fordító figyelmen kívül hagyja.
*/
int szam = 10;
```

---

## 3. Kommentek használata magyarázatra

A kommentek egyik legfontosabb feladata a kód működésének magyarázata.

```csharp
// A felhasználó életkorának bekérése
Console.Write("Add meg az életkorodat: ");

int eletkor = int.Parse(Console.ReadLine());
```

Így egy későbbi kódolvasó könnyebben megérti, hogy mi történik.

---

## 4. Kommentekkel elválaszthatjuk a program részeit

Nagyobb programoknál a kommentekkel logikai egységeket is elkülöníthetünk:

```csharp
// -------------------------
// Adatok bekérése
// -------------------------

string nev = Console.ReadLine();
int eletkor = int.Parse(Console.ReadLine());


// -------------------------
// Adatok feldolgozása
// -------------------------

int kovetkezoEletkor = eletkor + 1;


// -------------------------
// Eredmény megjelenítése
// -------------------------

Console.WriteLine(kovetkezoEletkor);
```

Ez főleg tanuláskor lehet hasznos.

---

## 5. Kódrészlet ideiglenes kikapcsolása

Komment segítségével egy kódrészletet ideiglenesen kikapcsolhatunk.

Például:

```csharp
int a = 10;

// int b = 20;

Console.WriteLine(a);
```

A `b` változó deklarációja nem hajtódik végre, mert kommentté tettük.

Több sor esetén:

```csharp
/*
int a = 10;
int b = 20;
int c = a + b;
*/
```

Ez egy gyakori hibakeresési technika, bár nagyobb projektben érdemesebb a verziókezelést használni az ilyen ideiglenes változtatások követésére.

---

# 6. Dokumentációs komment

A C# támogatja a **XML dokumentációs kommenteket** is.

Ezek általában három perjellel kezdődnek:

```csharp
/// <summary>
/// Kiszámítja két szám összegét.
/// </summary>
int Osszead(int a, int b)
{
    return a + b;
}
```

A Visual Studio ezekből dokumentációs információkat is képes megjeleníteni, például amikor egy metódus fölé visszük az egeret.

Paramétereket is dokumentálhatunk:

```csharp
/// <summary>
/// Kiszámítja két szám összegét.
/// </summary>
/// <param name="a">Az első szám.</param>
/// <param name="b">A második szám.</param>
/// <returns>A két szám összege.</returns>
int Osszead(int a, int b)
{
    return a + b;
}
```

Ez különösen **könyvtárak, API-k és nagyobb projektek** készítésénél hasznos.

---

# 7. Kommentek és a fordító

A kommentet a C# fordító nem tekinti végrehajtandó programkódnak.

Például:

```csharp
// Ez nem kerül végrehajtásra.
Console.WriteLine("Hello!");
```

A program működése szempontjából csak ez számít:

```csharp
Console.WriteLine("Hello!");
```

A komment tehát elsősorban **a programozónak szól**, nem a számítógépnek.

---

# 8. Mire érdemes kommentet használni?

Jó komment lehet például:

```csharp
// A maximális próbálkozások száma
const int MaxProbalas = 3;
```

Vagy:

```csharp
// Az adatbázisból származó dátum UTC formátumban érkezik.
```

Különösen akkor hasznos, ha valamilyen **nem egyértelmű döntést vagy üzleti szabályt** magyaráz.

---

# 9. Mire nem érdemes használni?

Nem szükséges minden egyes kódsort kommentelni.

Például ez felesleges:

```csharp
// Létrehozunk egy int változót
int szam = 10;

// Kiírjuk a számot
Console.WriteLine(szam);
```

A kód önmagában is egyértelmű.

Jobb:

```csharp
int szam = 10;
Console.WriteLine(szam);
```

A jó komment inkább azt magyarázza el, **miért** történik valami, nem egyszerűen azt, hogy **mit** csinál a kód.

---

# Összefoglalás

C#-ban három gyakori kommentelési forma van:

| Típus            | Szintaxis   | Feladat                |
| ---------------- | ----------- | ---------------------- |
| Egysoros         | `//`        | Egy sor kommentelése   |
| Többsoros        | `/* ... */` | Több sor kommentelése  |
| XML dokumentáció | `///`       | Dokumentáció készítése |

A legfontosabb:

```csharp
// Egysoros komment

/*
   Többsoros
   komment
*/

/// <summary>
/// Dokumentációs komment
/// </summary>
```

**A kommentek célja, hogy a program forráskódja érthetőbb, dokumentáltabb és könnyebben karbantartható legyen.**
