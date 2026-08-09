# Mit értünk `metódusok` alatt `C#` esetén?

# Metódusok C#-ban

A **metódus** egy névvel ellátott, önállóan végrehajtható programkódrészlet, amely egy meghatározott feladat elvégzésére szolgál.

Egyszerűen:

> **A metódus egy olyan kódblokk, amelyet névvel látunk el, és amelyet később meghívhatunk.**

A metódusok segítségével a nagyobb programokat **kisebb, jól elkülöníthető feladatokra** bonthatjuk.

---

# 1. Miért használunk metódusokat?

Képzeljük el, hogy egy programnak több különböző feladatot kell elvégeznie:

1. adatot kér be a felhasználótól;
2. kiszámít egy értéket;
3. ellenőrzi az adatot;
4. kiírja az eredményt.

Mindezt egyetlen hosszú `Main()` metódusba is írhatnánk, de a program gyorsan nehezen áttekinthetővé válna.

Metódusokkal például:

```csharp
AdatBekerese();
Szamitas();
Ellenorzes();
EredmenyKiirasa();
```

Így minden metódus egy meghatározott feladatért felel.

---

# 2. Egy egyszerű metódus

```csharp
void Udvozles()
{
    Console.WriteLine("Hello!");
}
```

A metódus neve:

```text
Udvozles
```

A metódus törzsében pedig:

```csharp
Console.WriteLine("Hello!");
```

található.

A metódus önmagában még nem feltétlenül hajtódik végre.

Meg kell hívni:

```csharp
Udvozles();
```

Ekkor megjelenik:

```text
Hello!
```

---

# 3. A metódus általános felépítése

Egy hagyományos C# metódus felépítése:

```csharp
hozzáférési_módosító visszatérési_típus MetódusNeve(paraméterek)
{
    // metódus törzse
}
```

Például:

```csharp
public int Osszead(int a, int b)
{
    return a + b;
}
```

Részei:

```text
public       → hozzáférési módosító
int          → visszatérési típus
Osszead      → metódus neve
(int a, int b) → paraméterlista
{ ... }      → metódustörzs
```

---

# 4. A metódus neve

A metódusnak nevet kell adnunk.

Például:

```csharp
Szamol();
```

```csharp
AdatBekerese();
```

```csharp
EredmenyKiirasa();
```

```csharp
Osszead();
```

C#-ban a metódusnevek esetén általános konvenció a **PascalCase** használata:

```csharp
KonyvKeresese()
FelhasznaloLetrehozasa()
AdatokBetoltese()
```

---

# 5. A metódus meghívása

A metódust a nevével és zárójelekkel hívjuk meg:

```csharp
Udvozles();
```

Ha paraméterei vannak, akkor az argumentumokat is meg kell adnunk:

```csharp
Osszead(10, 20);
```

A metódus meghívása után a program végrehajtja a metódus törzsében található utasításokat.

---

# 6. Paraméter nélküli metódus

A legegyszerűbb metódusnak nincs paramétere:

```csharp
void Udvozles()
{
    Console.WriteLine("Üdvözöllek!");
}
```

Meghívás:

```csharp
Udvozles();
```

A `()` azt jelenti, hogy a metódusnak nincs paramétere.

---

# 7. Paraméterrel rendelkező metódus

A metódus adatokat is kaphat.

```csharp
void Udvozles(string nev)
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Meghívás:

```csharp
Udvozles("Péter");
```

Eredmény:

```text
Szia, Péter!
```

A `nev` a metódus **paramétere**.

A `"Péter"` pedig az adott hívásban átadott **argumentum**.

---

# 8. Paraméter és argumentum

A két fogalmat érdemes megkülönböztetni.

A metódus deklarációjában:

```csharp
void Udvozles(string nev)
```

a `nev` **paraméter**.

A meghívásnál:

```csharp
Udvozles("Péter");
```

a `"Péter"` **argumentum**.

Tehát:

```text
paraméter → amit a metódus definiál
argumentum → amit a metódushívás során átadunk
```

---

# 9. Több paraméter

Egy metódusnak több paramétere is lehet:

```csharp
void Adatok(string nev, int kor)
{
    Console.WriteLine($"Név: {nev}");
    Console.WriteLine($"Kor: {kor}");
}
```

Meghívás:

```csharp
Adatok("Péter", 30);
```

A paraméterek sorrendje számít:

```csharp
Adatok("Péter", 30);
```

nem ugyanaz, mint:

```csharp
Adatok(30, "Péter");
```

ha a metódus paraméterei `string`, majd `int` típusúak.

---

# 10. Visszatérési érték

Egy metódus nemcsak végrehajthat valamilyen műveletet, hanem **eredményt is visszaadhat**.

Például:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Meghívhatjuk:

```csharp
int eredmeny = Osszead(10, 20);
```

Az `eredmeny` értéke:

```text
30
```

---

# 11. A `return` utasítás

A `return` két fontos szerepet tölthet be.

### 1. Értéket ad vissza

```csharp
return a + b;
```

### 2. Befejezi a metódus végrehajtását

Például:

```csharp
void Ellenorzes(int szam)
{
    if (szam < 0)
    {
        return;
    }

    Console.WriteLine("A szám nem negatív.");
}
```

Ha `szam` negatív, a `return` miatt a metódus azonnal befejeződik.

---

# 12. `void` visszatérési típus

Ha a metódusnak **nincs visszatérési értéke**, akkor a visszatérési típusa általában:

```csharp
void
```

Például:

```csharp
void Kiiras()
{
    Console.WriteLine("Hello!");
}
```

Ez a metódus végrehajt valamit, de nem ad vissza értéket.

---

# 13. Különböző visszatérési típusok

A visszatérési típus lehet például:

```csharp
int
```

```csharp
double
```

```csharp
decimal
```

```csharp
bool
```

```csharp
string
```

vagy akár saját osztálytípus is.

Példák:

```csharp
int Negyzet(int szam)
{
    return szam * szam;
}
```

```csharp
double Atlag(double a, double b)
{
    return (a + b) / 2;
}
```

```csharp
bool Paros(int szam)
{
    return szam % 2 == 0;
}
```

```csharp
string Udvozlet(string nev)
{
    return $"Szia, {nev}!";
}
```

---

# 14. `bool` visszatérési érték

Nagyon gyakori, hogy egy metódus egy feltétel eredményét adja vissza.

```csharp
bool NagyobbMintTiz(int szam)
{
    return szam > 10;
}
```

Meghívás:

```csharp
bool eredmeny = NagyobbMintTiz(15);
```

Az `eredmeny` értéke:

```text
true
```

Ezután akár:

```csharp
if (NagyobbMintTiz(15))
{
    Console.WriteLine("A szám nagyobb mint 10.");
}
```

---

# 15. Metódus változóban

A metódus visszatérési értékét változóban is eltárolhatjuk:

```csharp
int eredmeny = Osszead(5, 8);
```

Ezután:

```csharp
Console.WriteLine(eredmeny);
```

Eredmény:

```text
13
```

---

# 16. Metódus használata másik metódusból

Egy metódus meghívhat egy másik metódust.

```csharp
void ProgramInditasa()
{
    Udvozles();
    Kiiras();
}

void Udvozles()
{
    Console.WriteLine("Üdvözöllek!");
}

void Kiiras()
{
    Console.WriteLine("A program elindult.");
}
```

Ez lehetővé teszi, hogy a program logikáját kisebb részekre bontsuk.

---

# 17. Metódusok és a `Main()`

Konzolos alkalmazásban a program belépési pontja lehet a `Main()` metódus.

Például:

```csharp
static void Main()
{
    Udvozles();

    int eredmeny = Osszead(10, 20);

    Console.WriteLine(eredmeny);
}

static void Udvozles()
{
    Console.WriteLine("Hello!");
}

static int Osszead(int a, int b)
{
    return a + b;
}
```

A `Main()` meghívja a többi metódust.

---

# 18. `static` metódusok

A konzolos programokban gyakran találkozunk `static` metódusokkal.

Például:

```csharp
static int Osszead(int a, int b)
{
    return a + b;
}
```

A `static` azt jelenti, hogy a metódus az **osztályhoz**, nem pedig egy konkrét példányhoz tartozik.

Ez különösen fontos az objektumorientált programozás tanulásakor.

---

# 19. Példa egy kisebb programra

```csharp
class Program
{
    static void Main()
    {
        int szam1 = BekerSzamot();
        int szam2 = BekerSzamot();

        int eredmeny = Osszead(szam1, szam2);

        EredmenyKiirasa(eredmeny);
    }

    static int BekerSzamot()
    {
        Console.Write("Adj meg egy számot: ");
        return int.Parse(Console.ReadLine()!);
    }

    static int Osszead(int a, int b)
    {
        return a + b;
    }

    static void EredmenyKiirasa(int eredmeny)
    {
        Console.WriteLine($"Eredmény: {eredmeny}");
    }
}
```

Itt minden metódusnak jól meghatározott feladata van:

```text
BekerSzamot()
      ↓
adatbekérés

Osszead()
      ↓
számítás

EredmenyKiirasa()
      ↓
eredmény megjelenítése
```

Ez a **felelősségek szétválasztásának** egyik egyszerű formája.

---

# 20. Miért előnyös a metódusok használata?

### 1. Újrahasználhatóság

Egy metódust többször is meghívhatunk:

```csharp
Udvozles();
Udvozles();
Udvozles();
```

### 2. Áttekinthetőség

Ahelyett, hogy egyetlen hosszú kódot írunk:

```csharp
AdatBekerese();
Szamitas();
EredmenyKiirasa();
```

### 3. Könnyebb hibakeresés

Ha a számítás hibás, elsősorban a `Szamitas()` metódust kell megvizsgálni.

### 4. Könnyebb karbantartás

Ha változik a számítás módja, elegendő lehet egyetlen metódust módosítani.

### 5. Újrahasznosítható kód

Egy jól megírt metódust a program több helyéről is használhatunk.

---

# 21. A metódusok fontosabb elemei

Egy C# metódusnál több fogalommal is találkozhatunk:

| Fogalom              | Példa           | Jelentés                      |
| -------------------- | --------------- | ----------------------------- |
| Hozzáférési módosító | `public`        | Ki férhet hozzá               |
| `static`             | `static`        | Példány nélkül használható    |
| Visszatérési típus   | `int`           | Milyen értéket ad vissza      |
| Metódusnév           | `Osszead`       | A metódus azonosítója         |
| Paraméter            | `int a`         | A metódus által fogadott adat |
| Metódustörzs         | `{ ... }`       | A végrehajtandó kód           |
| `return`             | `return a + b;` | Érték visszaadása / kilépés   |

Például:

```csharp
public static int Osszead(int a, int b)
{
    return a + b;
}
```

---

# 22. A metódusok és a program felépítése

Egy nagyobb programot érdemes kisebb feladatokra bontani:

```text
Program
│
├── Adatbekérés
│   ├── BekerNev()
│   └── BekerKor()
│
├── Feldolgozás
│   ├── Ellenorzes()
│   └── Szamitas()
│
└── Megjelenítés
    ├── EredmenyKiirasa()
    └── HibaKiirasa()
```

Ezáltal a program szerkezete könnyebben követhető.

---

# 23. Metódus és függvény

C# esetén gyakran találkozhatunk a **függvény** kifejezéssel is.

A két fogalmat sokszor egymás szinonimájaként használják, de C# objektumorientált környezetében a **metódus** a pontosabb kifejezés.

Például:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Ez egy C# **metódus**.

A "függvény" inkább általános programozási fogalom.

---

# 24. Metódusok és absztrakció

A metódusok egyik fontos szerepe az **absztrakció**.

Például:

```csharp
int eredmeny = Osszead(10, 20);
```

A programozónak nem kell minden alkalommal tudnia, hogy az összeadás pontosan hogyan történik.

Elég tudnia:

> Az `Osszead()` két számot kap, és visszaadja az összegüket.

A metódus elrejti a megvalósítás részleteit.

---

# 25. Összefoglalás

A **metódus** egy névvel ellátott, önállóan meghívható kódrészlet, amely egy meghatározott feladatot végez el.

Egy metódus:

- kaphat **paramétereket**;
- adhat vissza **eredményt**;
- lehet `void` visszatérési típusú;
- meghívhat más metódusokat;
- saját maga is meghívhatja önmagát – ez a **rekurzió**;
- segít a programot kisebb, kezelhető részekre bontani.

Egy egyszerű metódus:

```csharp
void Udvozles(string nev)
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Meghívása:

```csharp
Udvozles("Péter");
```

Egy visszatérési értékkel rendelkező metódus:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Meghívása:

```csharp
int eredmeny = Osszead(10, 20);
```

A metódusok megértése azért különösen fontos, mert **a C# programozás szinte minden területén alapvető szerepet töltenek be**, és az objektumorientált programozásban is központi fogalomnak számítanak.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű metódus

Írj egy `Udvozles()` nevű metódust, amely kiírja:

```text
Üdvözöllek a programban!
```

Hívd meg a `Main()` metódusból.

---

## 2. Név kiírása

Írj egy `NevKiirasa()` nevű metódust, amely egy `string` típusú paramétert kap, majd kiírja:

```text
Szia, Péter!
```

A nevet a metódus paramétereként kapja meg.

---

## 3. Két szám összeadása

Írj egy `Osszead()` nevű metódust, amely két `int` paramétert kap, és visszaadja a két szám összegét.

---

## 4. Két szám szorzása

Írj egy `Szoroz()` nevű metódust, amely két egész számot kap, és visszaadja a szorzatukat.

---

## 5. Páros szám vizsgálata

Írj egy `Paros()` nevű `bool` visszatérési értékű metódust.

A metódus döntse el egy egész számról, hogy páros-e.

---

## 6. Pozitív szám vizsgálata

Írj egy `Pozitiv()` nevű metódust, amely egy egész számot kap, és `true` értéket ad vissza, ha a szám pozitív, egyébként `false` értéket.

---

## 7. Négyzet kiszámítása

Írj egy `Negyzet()` nevű metódust, amely egy egész szám négyzetét adja vissza.

Például:

```text
5 → 25
```

---

## 8. Legnagyobb szám

Írj egy `Maximum()` nevű metódust, amely két egész számot kap, és visszaadja a nagyobbat.

---

## 9. Három szám átlaga

Írj egy `Atlag()` nevű metódust, amely három `double` értéket kap, és visszaadja az átlagukat.

---

## 10. Téglalap területe

Írj egy `TeglalapTerulet()` nevű metódust.

Paraméterei:

- szélesség;
- magasság.

A metódus adja vissza a téglalap területét.

---

## 11. Kör területe

Írj egy `KorTerulet()` nevű metódust, amely egy kör sugarát kapja paraméterként, és visszaadja a kör területét.

Használd a `Math.PI` értékét.

---

## 12. Szöveg hossza

Írj egy `SzovegHossza()` nevű metódust, amely egy `string` értéket kap, és visszaadja annak hosszát.

---

## 13. Nagybetűsítés

Írj egy `Nagybetus()` nevű metódust, amely egy szöveget kap, és nagybetűs formában adja vissza.

---

## 14. Számjegyek összege

Írj egy `SzamjegyekOsszege()` nevű metódust, amely egy egész szám számjegyeinek összegét adja vissza.

Például:

```text
12345 → 15
```

---

## 15. Faktoriális

Írj egy `Faktorialis()` nevű metódust, amely egy pozitív egész szám faktoriálisát számítja ki.

A feladatot először **ciklussal** oldd meg.

---

## 16. Tömb összegzése

Írj egy `TombOsszege()` nevű metódust, amely egy egész számokat tartalmazó tömböt kap, és visszaadja az elemek összegét.

---

## 17. Tömb maximuma

Írj egy `TombMaximum()` nevű metódust, amely egy egész számokat tartalmazó tömbből megkeresi a legnagyobb értéket.

---

## 18. Tömb páros elemei

Írj egy `ParosakKiirasa()` nevű metódust, amely egy egész számokat tartalmazó tömböt kap, és csak a páros elemeket írja ki.

---

## 19. Számok ellenőrzése

Készíts egy `Ellenorzes()` nevű metódust, amely egy egész számot kap.

A metódus:

- írja ki, ha a szám negatív;
- írja ki, ha nulla;
- írja ki, ha pozitív.

---

## 20. Komplex feladat – egyszerű számológép

Készíts egy konzolos programot, amely négy külön metódust tartalmaz:

```text
Osszead()
Kivon()
Szoroz()
Oszt()
```

Mindegyik metódus két számot kapjon paraméterként, és adja vissza a megfelelő művelet eredményét.

A `Main()` kérje be a két számot és a kívánt műveletet, majd a megfelelő metódus meghívásával jelenítse meg az eredményt.

Az osztásnál kezeld azt az esetet is, amikor a második szám `0`.
