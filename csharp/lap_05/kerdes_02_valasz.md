# Mit értünk `paraméterek`, `argumentumok` és `visszatérési érték` alatt `C#` esetén?

# Paraméterek, argumentumok és visszatérési értékek C#-ban

A **paraméter**, az **argumentum** és a **visszatérési érték** a metódusok használatának három alapvető fogalma.

Ezek segítségével egy metódus:

- adatokat **kaphat**;
- feldolgozhatja ezeket;
- majd egy eredményt **visszaadhat**.

Egyszerűen:

```text
                 adat
                  ↓
            ┌───────────┐
argumentum →│  metódus  │→ visszatérési érték
            └───────────┘
                  ↑
              paraméter
```

---

# 1. Paraméter

A **paraméter** egy olyan változó, amelyet a metódus fejlécében definiálunk, és amelyen keresztül a metódus adatot kaphat.

Például:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Ebben:

```csharp
int a
int b
```

a metódus **paraméterei**.

A metódus azt mondja:

> Két `int` típusú adatot várok.

---

# 2. Argumentum

Az **argumentum** az a konkrét érték, amelyet a metódus meghívásakor átadunk a paraméternek.

Például:

```csharp
int eredmeny = Osszead(10, 20);
```

Itt:

```text
10 → argumentum
20 → argumentum
```

A metódus paraméterei pedig:

```text
a → 10
b → 20
```

Tehát:

```text
Paraméter       Argumentum

a        ←      10
b        ←      20
```

---

# 3. A kettő közötti különbség

Nagyon fontos megkülönböztetni a két fogalmat.

### Metódus deklarációja:

```csharp
int Osszead(int a, int b)
```

`a` és `b` → **paraméterek**

### Metódus meghívása:

```csharp
Osszead(10, 20);
```

`10` és `20` → **argumentumok**

Röviden:

> **A paraméter a metódus definíciójában szerepel, az argumentum pedig a metódus meghívásakor átadott konkrét érték.**

---

# 4. Egyszerű példa

```csharp
void Udvozles(string nev)
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Itt:

```csharp
string nev
```

a **paraméter**.

Meghívás:

```csharp
Udvozles("Péter");
```

Itt:

```csharp
"Péter"
```

az **argumentum**.

A működés:

```text
Udvozles("Péter")
       ↓
    nev = "Péter"
       ↓
Szia, Péter!
```

---

# 5. Több paraméter

Egy metódusnak több paramétere is lehet.

```csharp
double Atlag(double a, double b, double c)
{
    return (a + b + c) / 3;
}
```

Paraméterek:

```text
a
b
c
```

Meghívás:

```csharp
double eredmeny = Atlag(10, 20, 30);
```

Argumentumok:

```text
10
20
30
```

A megfeleltetés:

```text
a ← 10
b ← 20
c ← 30
```

Az eredmény:

```text
20
```

---

# 6. A paraméterek sorrendje

A paraméterek sorrendje alapértelmezés szerint fontos.

Például:

```csharp
void Adatok(string nev, int kor)
{
    Console.WriteLine($"Név: {nev}");
    Console.WriteLine($"Kor: {kor}");
}
```

Helyes:

```csharp
Adatok("Péter", 30);
```

Itt:

```text
nev → "Péter"
kor  → 30
```

A következő viszont nem megfelelő:

```csharp
Adatok(30, "Péter");
```

mert az első paraméter `string`, miközben `int` értéket próbálunk átadni.

---

# 7. Visszatérési érték

A **visszatérési érték** az az eredmény, amelyet egy metódus a hívó programrésznek visszaad.

Például:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Ha meghívjuk:

```csharp
int eredmeny = Osszead(10, 20);
```

akkor:

```text
10 + 20
  ↓
 30
  ↓
eredmeny
```

A `30` a metódus **visszatérési értéke**.

---

# 8. A `return` szerepe

A `return` utasítással adunk vissza értéket:

```csharp
int Negyzet(int szam)
{
    return szam * szam;
}
```

Meghívás:

```csharp
int eredmeny = Negyzet(5);
```

A metódus:

```text
5 × 5
 ↓
25
```

értéket ad vissza.

Ezért:

```text
eredmeny = 25
```

---

# 9. A visszatérési típus

A metódus fejlécében meg kell határozni, milyen típusú értéket ad vissza.

Például:

```csharp
int Osszead(int a, int b)
```

A visszatérési típus:

```text
int
```

Más példák:

```csharp
double Atlag(...)
```

```csharp
bool Paros(...)
```

```csharp
string Udvozlet(...)
```

A visszaadott értéknek kompatibilisnek kell lennie a visszatérési típussal.

Például:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

helyes.

---

# 10. `void` és a visszatérési érték

Ha egy metódusnak nincs visszatérési értéke, akkor `void` a visszatérési típusa.

Például:

```csharp
void Udvozles()
{
    Console.WriteLine("Szia!");
}
```

Ez nem ad vissza értéket.

Ezzel szemben:

```csharp
string Udvozles()
{
    return "Szia!";
}
```

már `string` értéket ad vissza.

---

# 11. A három fogalom együtt

Nézzük egyben:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Meghívás:

```csharp
int eredmeny = Osszead(10, 20);
```

| Fogalom            | Példa      | Jelentés                             |
| ------------------ | ---------- | ------------------------------------ |
| Paraméter          | `a`, `b`   | A metódus által fogadott változók    |
| Argumentum         | `10`, `20` | A híváskor átadott konkrét értékek   |
| Visszatérési érték | `30`       | A metódus által visszaadott eredmény |

A folyamat:

```text
argumentumok
     ↓
10 ─────→ a
20 ─────→ b
           ↓
       Osszead()
           ↓
          30
           ↓
   visszatérési érték
```

---

# 12. Paraméter lehet változó is

Az argumentumnak nem kell feltétlenül konkrét értéknek lennie.

Lehet változó:

```csharp
int x = 10;
int y = 20;

int eredmeny = Osszead(x, y);
```

Ebben az esetben:

```text
x → argumentum
y → argumentum
```

A paraméterek továbbra is:

```text
a
b
```

A megfeleltetés:

```text
a ← x értéke
b ← y értéke
```

---

# 13. Kifejezés is lehet argumentum

Argumentumként akár kifejezést is átadhatunk:

```csharp
int eredmeny = Osszead(10 + 5, 20 * 2);
```

A metódus meghívása előtt a kifejezések értékelődnek ki:

```text
10 + 5  → 15
20 × 2  → 40
```

Így a metódus lényegében ezt kapja:

```text
Osszead(15, 40)
```

---

# 14. Több visszatérési érték

Egy hagyományos C# metódusnak egy visszatérési értéke van, de ez az érték lehet összetett típus is.

Például egy tuple:

```csharp
(int osszeg, int kulonbseg) Szamol(int a, int b)
{
    return (a + b, a - b);
}
```

Használata:

```csharp
var eredmeny = Szamol(10, 3);
```

Ekkor:

```text
eredmeny.osszeg     → 13
eredmeny.kulonbseg  → 7
```

Tehát egyetlen visszatérési értékben több adatot is visszaadhatunk.

---

# 15. Paraméterek és típusok

A paramétereknek meghatározott típusuk van.

```csharp
void Adatok(string nev, int kor, double magassag)
{
    // ...
}
```

Itt:

```text
nev       → string
kor       → int
magassag  → double
```

Meghívás:

```csharp
Adatok("Péter", 30, 1.82);
```

A típusoknak megfelelő argumentumokat kell átadnunk.

---

# 16. Többféle metódus

Paraméterek és visszatérési értékek alapján négy gyakori esetet különböztethetünk meg.

### 1. Nincs paraméter, nincs visszatérési érték

```csharp
void Udvozles()
{
    Console.WriteLine("Szia!");
}
```

### 2. Van paraméter, nincs visszatérési érték

```csharp
void Kiir(string nev)
{
    Console.WriteLine(nev);
}
```

### 3. Nincs paraméter, van visszatérési érték

```csharp
int VeletlenSzam()
{
    return 42;
}
```

### 4. Van paraméter és van visszatérési érték

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Ez a négy forma nagyon fontos a metódusok megértéséhez.

---

# 17. Példa a négy esetre

```csharp
// 1. Nincs paraméter, nincs visszatérési érték
void Udvozles()
{
    Console.WriteLine("Szia!");
}

// 2. Van paraméter, nincs visszatérési érték
void NevKiirasa(string nev)
{
    Console.WriteLine(nev);
}

// 3. Nincs paraméter, van visszatérési érték
int GetSzam()
{
    return 100;
}

// 4. Van paraméter és van visszatérési érték
int Osszead(int a, int b)
{
    return a + b;
}
```

---

# 18. Paraméter alapértelmezett értékkel

C#-ban lehetőség van **alapértelmezett paraméter** megadására.

```csharp
void Udvozles(string nev = "Vendég")
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Meghívhatjuk argumentummal:

```csharp
Udvozles("Péter");
```

vagy argumentum nélkül:

```csharp
Udvozles();
```

A második esetben a `nev` értéke:

```text
Vendég
```

lesz.

---

# 19. Névre szóló argumentumok

C#-ban az argumentumokat név szerint is megadhatjuk.

Például:

```csharp
void Adatok(string nev, int kor)
{
    Console.WriteLine($"{nev}, {kor}");
}
```

Meghívás:

```csharp
Adatok(kor: 30, nev: "Péter");
```

Ebben az esetben nem kell követnünk a paraméterek eredeti sorrendjét, mert megneveztük őket.

Ez a megoldás különösen akkor lehet hasznos, ha egy metódusnak sok paramétere van.

---

# 20. Összefoglaló példa

Nézzük ezt a metódust:

```csharp
double Atlag(double szam1, double szam2)
{
    return (szam1 + szam2) / 2;
}
```

Meghívás:

```csharp
double eredmeny = Atlag(10, 20);
```

Itt:

```text
szam1 → paraméter
szam2 → paraméter

10 → argumentum
20 → argumentum

15 → visszatérési érték
```

A teljes folyamat:

```text
       ARGUMENTUMOK
       10       20
        ↓        ↓
      szam1    szam2
         \      /
          \    /
        Atlag()
           ↓
          15
           ↓
   VISSZATÉRÉSI ÉRTÉK
```

---

# Összefoglalás

A három fogalom közötti különbség röviden:

### Paraméter

A metódus definíciójában szereplő változó:

```csharp
int Osszead(int a, int b)
```

`a` és `b` → **paraméterek**

### Argumentum

A metódus meghívásakor átadott konkrét érték:

```csharp
Osszead(10, 20);
```

`10` és `20` → **argumentumok**

### Visszatérési érték

A metódus által visszaadott eredmény:

```csharp
return a + b;
```

`10 + 20` → `30`

A három fogalom együtt:

```text
      argumentumok
       ↓       ↓
      10       20
       ↓       ↓
       a       b
        \     /
         \   /
       metódus
          ↓
         30
          ↓
 visszatérési érték
```

A legfontosabb megjegyezni:

> **A paraméter a metódus által elvárt adat helye, az argumentum a ténylegesen átadott adat, a visszatérési érték pedig a metódus által előállított eredmény.**

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Köszönés

Írj egy `Koszones()` metódust, amely egy nevet kap paraméterként, majd kiírja:

```text
Szia, Péter!
```

A `"Péter"` értéket a metódus meghívásakor argumentumként add át.

---

## 2. Összeadás

Írj egy `Osszead()` metódust, amely két `int` paramétert fogad, és visszaadja az összegüket.

A `Main()` metódusban adj át két konkrét értéket argumentumként.

---

## 3. Kivonás

Írj egy `Kivon()` metódust, amely két egész számot kap, és visszaadja a különbségüket.

Az eredményt tárold egy változóban.

---

## 4. Szorzás

Írj egy `Szoroz()` metódust két `double` paraméterrel.

A metódus adja vissza a két szám szorzatát.

---

## 5. Osztás

Írj egy `Oszt()` metódust, amely két `double` értéket kap, és visszaadja a hányadosukat.

A `Main()` metódusban kezeld azt az esetet, amikor a második argumentum nulla.

---

## 6. Páros szám

Írj egy `Paros()` nevű metódust, amely egy `int` paramétert kap, és `bool` értékkel tér vissza.

A visszatérési érték jelezze, hogy a szám páros-e.

---

## 7. Pozitív szám

Írj egy `Pozitiv()` metódust, amely egy egész számot kap paraméterként, és `true` értéket ad vissza, ha pozitív.

---

## 8. Maximum

Írj egy `Maximum()` metódust, amely két egész számot kap paraméterként, és a nagyobb számot adja vissza.

---

## 9. Minimum

Írj egy `Minimum()` metódust, amely három egész szám közül adja vissza a legkisebbet.

---

## 10. Téglalap területe

Írj egy `TeglalapTerulet()` metódust, amely két `double` paramétert kap:

- szélesség;
- magasság.

A metódus adja vissza a területet.

---

## 11. Kör területe

Írj egy `KorTerulet()` metódust, amely a kör sugarát kapja paraméterként, és visszaadja a területét.

Használd a `Math.PI` értékét.

---

## 12. Szöveg visszaadása

Írj egy `Udvozlet()` metódust, amely egy nevet kap paraméterként, és `string` értékkel tér vissza.

Például:

```text
Udvozlet("Péter")
```

eredménye legyen:

```text
Szia, Péter!
```

---

## 13. Három szám átlaga

Írj egy `Atlag()` metódust, amely három `double` paramétert kap, és visszaadja az átlagukat.

A visszatérési értéket tárold egy `double` változóban.

---

## 14. Szám négyzete

Írj egy `Negyzet()` metódust, amely egy egész számot kap paraméterként, és visszaadja a négyzetét.

---

## 15. Alapértelmezett paraméter

Írj egy `Udvozles()` metódust, amelynek `nev` paramétere alapértelmezett értékként `"Vendég"`.

Teszteld:

```csharp
Udvozles();
```

és:

```csharp
Udvozles("Péter");
```

hívással is.

---

## 16. Névre szóló argumentum

Írj egy metódust, amely három paramétert fogad:

```text
nev
kor
varos
```

A metódust hívd meg úgy, hogy az argumentumokat **név szerint** add át, ne a deklaráció sorrendjében.

---

## 17. Több visszatérési adat

Írj egy metódust, amely két egész számot kap, és tuple segítségével adja vissza:

- az összegüket;
- a különbségüket;
- a szorzatukat.

---

## 18. Tömb feldolgozása

Írj egy `TombOsszeg()` metódust, amely egy `int[]` paramétert kap, és visszaadja a tömb elemeinek összegét.

A `Main()` metódusban hozz létre egy tömböt, és add át argumentumként.

---

## 19. Metódusok egymásból történő meghívása

Készíts három metódust:

```text
Bekeres()
Szamitas()
Kiiras()
```

A `Main()` hívja meg a `Bekeres()` metódust, amely adjon vissza egy számot.

A kapott értéket add át a `Szamitas()` metódusnak argumentumként.

A `Szamitas()` eredményét add át a `Kiiras()` metódusnak.

---

## 20. Komplex feladat – egyszerű számológép

Készíts négy metódust:

```text
Osszead()
Kivon()
Szoroz()
Oszt()
```

Mindegyik két számot kapjon paraméterként, és adja vissza az eredményt.

A `Main()`:

1. kérjen be két számot;
2. tárolja őket változókban;
3. ezeket a változókat argumentumként adja át a megfelelő metódusnak;
4. a metódus visszatérési értékét tárolja;
5. írja ki az eredményt.

A feladat során figyelj arra, hogy világosan meg tudd különböztetni:

```text
paraméter
   ↓
argumentum
   ↓
metódus
   ↓
visszatérési érték
```
