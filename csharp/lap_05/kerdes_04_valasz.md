# Mit értünk a `metódus túlteherlése` (`overloading`) alatt `C#` esetén?

# Metódus-túlterhelés (Overloading) C#-ban

A **metódus-túlterhelés (method overloading)** azt jelenti, hogy egy osztályon belül **ugyanazzal a névvel több metódust is létrehozunk**, amelyek azonban **eltérő paraméterlistával** rendelkeznek.

A cél az, hogy ugyanazt a műveletet különböző bemenetekkel is el lehessen végezni.

---

## 1. Egyszerű példa

Legyen egy `Osszead()` metódusunk:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}
```

Készíthetünk ugyanilyen nevű metódust `double` értékekhez is:

```csharp
double Osszead(double a, double b)
{
    return a + b;
}
```

Ezután mindkettőt használhatjuk:

```csharp
int eredmeny1 = Osszead(10, 20);

double eredmeny2 = Osszead(10.5, 20.7);
```

A C# a paraméterek alapján eldönti, hogy melyik `Osszead()` metódust kell meghívni.

---

# 2. Mi alapján különbözteti meg őket a C#?

A túlterhelt metódusoknak **eltérő szignatúrával** kell rendelkezniük.

A szignatúra szempontjából elsősorban a **paraméterek száma, típusa és sorrendje** számít.

Például ezek különbözőek:

```csharp
int Osszead(int a, int b)
```

és:

```csharp
int Osszead(int a, int b, int c)
```

Ezért mindkettő létrehozható:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}

int Osszead(int a, int b, int c)
{
    return a + b + c;
}
```

Használat:

```csharp
Osszead(10, 20);
Osszead(10, 20, 30);
```

---

# 3. Túlterhelés különböző paraméterszámmal

Ez az egyik legegyszerűbb túlterhelési forma.

```csharp
void Kiir(string szoveg)
{
    Console.WriteLine(szoveg);
}

void Kiir(string szoveg, int darab)
{
    for (int i = 0; i < darab; i++)
    {
        Console.WriteLine(szoveg);
    }
}
```

Meghívás:

```csharp
Kiir("Szia");
```

vagy:

```csharp
Kiir("Szia", 3);
```

A C# a paraméterek száma alapján választ.

---

# 4. Túlterhelés különböző paramétertípusokkal

A paraméterek típusa is különbözhet.

```csharp
void Kiir(int szam)
{
    Console.WriteLine($"Egész szám: {szam}");
}

void Kiir(double szam)
{
    Console.WriteLine($"Valós szám: {szam}");
}

void Kiir(string szoveg)
{
    Console.WriteLine($"Szöveg: {szoveg}");
}
```

Meghívások:

```csharp
Kiir(10);
Kiir(10.5);
Kiir("Péter");
```

A C# az argumentum típusa alapján választja ki a megfelelő metódust.

---

# 5. Túlterhelés a paraméterek sorrendjével

A paraméterek sorrendje is különbséget jelenthet.

Például:

```csharp
void Adatok(string nev, int kor)
{
    Console.WriteLine($"{nev}, {kor}");
}

void Adatok(int kor, string nev)
{
    Console.WriteLine($"{kor}, {nev}");
}
```

A két metódus paraméterlistája:

```text
string, int
```

illetve:

```text
int, string
```

Ezért különböző túlterhelésekről van szó.

---

# 6. A visszatérési típus önmagában nem elegendő

Nagyon fontos szabály:

> **Csak a visszatérési típus különbsége alapján nem lehet metódust túlterhelni.**

Ez például hibás:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}

double Osszead(int a, int b)
{
    return a + b;
}
```

A paraméterlista mindkettőnél:

```text
int, int
```

A C# nem tudná egyértelműen eldönteni, melyiket kell meghívni.

---

# 7. A paraméter neve sem elegendő

Ez sem jelent túlterhelést:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}

int Osszead(int x, int y)
{
    return x + y;
}
```

A paraméterek neve különbözik:

```text
a, b
```

illetve:

```text
x, y
```

de a típusuk és számuk megegyezik.

Ezért a C# ezt nem tekinti két különböző metódusnak.

---

# 8. A túlterhelés és az opcionális paraméterek kapcsolata

Az előző témában megismert **opcionális paraméterek** bizonyos esetekben kiválthatják a túlterhelést.

Például túlterheléssel:

```csharp
void Udvozles()
{
    Console.WriteLine("Szia!");
}

void Udvozles(string nev)
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Ezt megoldhatjuk opcionális paraméterrel is:

```csharp
void Udvozles(string nev = "Vendég")
{
    Console.WriteLine($"Szia, {nev}!");
}
```

Mindkét megközelítésnek lehet létjogosultsága.

---

# 9. Mikor hasznos a túlterhelés?

A túlterhelés akkor hasznos, ha **ugyanazt a logikai műveletet többféle bemenettel** szeretnénk végrehajtani.

Például:

```csharp
Osszead(10, 20);
```

és:

```csharp
Osszead(10.5, 20.7);
```

Mindkettőnek ugyanaz a célja:

> két szám összeadása.

Ezért természetes, hogy ugyanazt a nevet használjuk.

---

# 10. A C# beépített metódusai között is találkozunk vele

A .NET osztályaiban nagyon sok túlterhelt metódus található.

Például a `Console.WriteLine()` többféle adattípust és paraméterezést támogat.

Egyszerűen írhatunk:

```csharp
Console.WriteLine(10);
```

vagy:

```csharp
Console.WriteLine(10.5);
```

vagy:

```csharp
Console.WriteLine("Szia!");
```

vagy:

```csharp
Console.WriteLine("Név: {0}", "Péter");
```

A háttérben a `WriteLine()` többféle változata létezik.

---

# 11. Példa egy számológépre

Készíthetünk több `Osszead()` metódust:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}

double Osszead(double a, double b)
{
    return a + b;
}

int Osszead(int a, int b, int c)
{
    return a + b + c;
}
```

Használat:

```csharp
Console.WriteLine(Osszead(10, 20));
```

A `int, int` változatot választja.

```csharp
Console.WriteLine(Osszead(10.5, 20.5));
```

A `double, double` változatot választja.

```csharp
Console.WriteLine(Osszead(10, 20, 30));
```

A háromparaméteres változatot választja.

---

# 12. Hogyan választ a C#?

A metódus meghívásakor a C# megvizsgálja:

1. milyen nevű metódust keresünk;
2. hány argumentumot adtunk át;
3. milyen típusúak az argumentumok;
4. melyik túlterhelt változat illeszkedik legjobban.

Például:

```csharp
Osszead(10, 20);
```

A C# találhat ilyen lehetőségeket:

```text
Osszead(int, int)          ← illeszkedik
Osszead(double, double)    ← konverzióval illeszthető
Osszead(int, int, int)     ← nem megfelelő
```

A legjobb egyezést választja:

```text
Osszead(int, int)
```

---

# 13. Túlterhelés objektumokkal

A túlterhelés nem csak egyszerű adattípusokkal használható.

Például:

```csharp
void Ment(string adat)
{
    // ...
}

void Ment(string[] adatok)
{
    // ...
}
```

Az egyik egyetlen szöveget, a másik szövegeket tartalmazó tömböt vár.

---

# 14. Túlterhelés konstruktoroknál

A túlterhelés nemcsak metódusoknál, hanem **konstruktoroknál** is használható.

Például:

```csharp
class Ember
{
    public Ember()
    {
    }

    public Ember(string nev)
    {
    }

    public Ember(string nev, int kor)
    {
    }
}
```

Így többféleképpen hozhatunk létre objektumot:

```csharp
Ember ember1 = new Ember();

Ember ember2 = new Ember("Péter");

Ember ember3 = new Ember("Péter", 30);
```

---

# 15. Konstruktor-túlterhelés

A konstruktorok túlterhelése különösen hasznos lehet, amikor egy osztályt többféle módon szeretnénk inicializálni.

Például:

```csharp
class Konyv
{
    public string Cim;
    public string Szerzo;
    public int KiadasiEv;

    public Konyv()
    {
    }

    public Konyv(string cim)
    {
        Cim = cim;
    }

    public Konyv(string cim, string szerzo)
    {
        Cim = cim;
        Szerzo = szerzo;
    }
}
```

---

# 16. Túlterhelés és típuskonverzió

Néha több túlterhelés is szóba jöhet.

Például:

```csharp
void Kiir(int szam)
{
    Console.WriteLine("int");
}

void Kiir(double szam)
{
    Console.WriteLine("double");
}
```

Ha ezt írjuk:

```csharp
Kiir(10);
```

akkor az `int` változatot választja.

Ha ezt:

```csharp
Kiir(10.5);
```

akkor a `double` változatot.

A C# igyekszik a **legjobb illeszkedést** megtalálni.

---

# 17. Túlterhelés vs. felülírás

Nagyon fontos, hogy ne keverjük össze:

- **overloading** → túlterhelés;
- **overriding** → felülírás.

### Overloading

Ugyanazon osztályon belül:

```text
azonos metódusnév
+
eltérő paraméterlista
```

### Overriding

Öröklődés esetén egy leszármazott osztály módosítja egy ősosztály `virtual`/`abstract` metódusának megvalósítását.

Például:

```csharp
public override void Beszel()
{
    // ...
}
```

Tehát:

```text
Overloading → többféle paraméterezés

Overriding  → örökölt viselkedés felülírása
```

---

# 18. Túlterhelés és opcionális paraméter együtt

A kettő együtt is használható, de óvatosan.

Például:

```csharp
void Teszt(int a)
{
}

void Teszt(int a, int b = 10)
{
}
```

Ez problémás lehet bizonyos hívásoknál:

```csharp
Teszt(5);
```

Mert mindkét metódus illeszkedhet.

Ezért kerülni kell az olyan túlterheléseket, amelyek **ambiguitást (egyértelműtlenséget)** okozhatnak.

---

# 19. A túlterhelés előnyei

### Olvashatóbb kód

Nem kell külön neveket létrehozni:

```csharp
OsszeadEgesz()
OsszeadDouble()
OsszeadHaromSzam()
```

helyett:

```csharp
Osszead()
```

több változatban.

### Egységes API

A programozó ugyanazt a műveletet ugyanazzal a névvel éri el.

### Rugalmasság

Különböző típusú vagy számú bemeneteket is kezelhetünk.

---

# 20. Összefoglalás

A **metódus-túlterhelés** azt jelenti, hogy egy osztályban több, azonos nevű metódust definiálunk, amelyeknek **eltérő paraméterlistájuk van**.

Például:

```csharp
int Osszead(int a, int b)
{
    return a + b;
}

double Osszead(double a, double b)
{
    return a + b;
}

int Osszead(int a, int b, int c)
{
    return a + b + c;
}
```

A következők alapján lehet túlterhelni:

- paraméterek száma;
- paraméterek típusa;
- paraméterek sorrendje.

**Önmagában a visszatérési típus különbsége nem elegendő.**

```text
        METÓDUS-TÚLTERHELÉS
                 │
        azonos metódusnév
                 │
       eltérő paraméterlista
          ┌──────┼──────┐
          │      │      │
       típus   szám   sorrend
```

A legfontosabb szabály:

> **A túlterhelt metódusok ugyanazt a műveleti célt képviselik, de különböző paraméterezéssel használhatók.**

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Két szám összeadása

Készíts két `Osszead()` metódust:

- az egyik két `int` értéket fogadjon;
- a másik két `double` értéket.

Mindkettő adja vissza az összeget.

---

## 2. Három szám összeadása

Az előző feladatot egészítsd ki egy harmadik `Osszead()` metódussal, amely három `int` paramétert fogad.

---

## 3. Kiírás túlterheléssel

Készíts `Kiir()` metódusokat az alábbi típusokhoz:

- `int`;
- `double`;
- `string`;
- `bool`.

Mindegyik írja ki a kapott értéket.

---

## 4. Téglalap területe

Készíts `Terulet()` metódusokat:

- két `int` paraméterrel;
- két `double` paraméterrel.

Mindkettő számítsa ki a téglalap területét.

---

## 5. Kör területe

Készíts egy `Terulet()` metódust, amely egy `double` sugarat fogad.

Készíts mellé egy másik `Terulet()` túlterhelést, amely egy `int` sugarat fogad.

---

## 6. Név kiírása

Készíts két `Nev()` metódust:

- az egyik csak egy nevet kapjon;
- a másik nevet és életkort kapjon.

Mindkettő írja ki az adatokat.

---

## 7. Maximum két számból

Készíts két `Maximum()` metódust:

- az egyik két `int` értéket;
- a másik három `int` értéket

fogadjon.

Mindkettő adja vissza a legnagyobb értéket.

---

## 8. Maximum különböző típusokkal

Készíts két `Maximum()` metódust:

- két `int`;
- két `double`

paraméterrel.

---

## 9. Szorzás

Készíts túlterhelt `Szoroz()` metódusokat:

- két `int`;
- három `int`;
- két `double`

paraméterrel.

---

## 10. Üdvözlés

Készíts három `Udvozles()` metódust:

```text
Udvozles()
Udvozles(string nev)
Udvozles(string nev, string napszak)
```

Mindegyik írjon ki megfelelő üdvözlő üzenetet.

---

## 11. Téglalap vagy négyzet

Készíts túlterhelt `Terulet()` metódusokat:

- egy paraméter esetén négyzet területét számolja;
- két paraméter esetén téglalap területét számolja.

---

## 12. Hőmérséklet-átalakítás

Készíts túlterhelt `Atvalt()` metódusokat különböző hőmérséklet-típusokhoz.

Az egyik Celsiusból Fahrenheitbe, a másik Fahrenheitből Celsiusba végezzen átváltást.

---

## 13. Szöveg kiírása

Készíts két `Kiir()` metódust:

- az egyik egy `string` paramétert fogadjon;
- a másik egy `string` és egy `int` paramétert.

A második paraméter határozza meg, hányszor jelenjen meg a szöveg.

---

## 14. Konstruktor túlterhelése

Hozz létre egy `Konyv` osztályt, amelynek legyen:

- paraméter nélküli konstruktora;
- csak címet fogadó konstruktora;
- címet és szerzőt fogadó konstruktora;
- címet, szerzőt és kiadási évet fogadó konstruktora.

---

## 15. Hibás túlterhelés felismerése

Vizsgáld meg, miért hibás az alábbi kód:

```csharp
int Szamol(int a, int b)
{
    return a + b;
}

double Szamol(int a, int b)
{
    return a + b;
}
```

Fogalmazd meg, milyen szabályt sért.

---

## 16. Paraméternevek

Vizsgáld meg az alábbi kódot:

```csharp
int Osszeg(int a, int b)
{
    return a + b;
}

int Osszeg(int x, int y)
{
    return x + y;
}
```

Döntsd el, hogy ez túlterhelésnek számít-e, és indokold meg.

---

## 17. Paramétersorrend

Készíts két `Adatok()` metódust:

```text
string, int
```

illetve:

```text
int, string
```

paraméterezéssel.

Teszteld mindkét változatot.

---

## 18. Számológép

Készíts túlterhelt `Szamol()` metódusokat:

- két `int` paraméterrel;
- két `double` paraméterrel;
- három `int` paraméterrel.

Mindegyik adja vissza a paraméterek összegét.

---

## 19. Opcionális paraméter és túlterhelés

Készíts olyan metódusokat, amelyekben egy opcionális paraméter és egy túlterhelés is szerepel.

Vizsgáld meg, hogy mely metódushívások esetén alakulhat ki egyértelműtlenség.

A cél annak megértése, hogy az opcionális paraméterek és a túlterhelés hogyan befolyásolhatják egymást.

---

## 20. Komplex feladat – geometriai számológép

Készíts egy `Terulet()` nevű, túlterhelt metóduscsoportot.

Legyenek benne:

- négyzet területét számoló változat;
- téglalap területét számoló változat;
- kör területét számoló változat;
- háromszög területét számoló változat.

A metódusok megfelelő paraméterek alapján legyenek megkülönböztethetők.

A programban mindegyik túlterhelést hívd meg legalább egyszer.
