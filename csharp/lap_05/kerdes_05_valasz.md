# Mit a különbség a `ref` és az `out paraméterek` között `C# metódusok` esetén?

A `ref` és az `out` egyaránt arra szolgál C#-ban, hogy egy metódus **ne csak egy értéket adjon vissza**, hanem a hívó fél változóját is közvetlenül módosíthassa. A legfontosabb különbség az, hogy **`ref` esetén a változónak már a metódushívás előtt értéket kell tartalmaznia, `out` esetén viszont nem kell inicializálni.**

# `ref` és `out` C#-ban

## 1. A `ref` paraméter

A `ref` segítségével egy változót **referenciaszerűen adunk át** a metódusnak.

Például:

```csharp
void Novel(int szam)
{
    szam = szam + 10;
}
```

Ez normál paraméter esetén nem módosítja a hívó változóját.

`ref` használatával viszont:

```csharp
void Novel(ref int szam)
{
    szam = szam + 10;
}
```

A hívásnál is kötelező kiírni a `ref` kulcsszót:

```csharp
int szam = 20;

Novel(ref szam);

Console.WriteLine(szam);
```

Az eredmény:

```text
30
```

A metódus tehát közvetlenül a `szam` változót módosította.

---

# 2. A `ref` esetén a változót előzetesen inicializálni kell

Ez nagyon fontos.

Helyes:

```csharp
int szam = 20;

Novel(ref szam);
```

Helytelen:

```csharp
int szam;

Novel(ref szam);
```

A `ref` esetében a C# megköveteli, hogy a változó **már rendelkezzen értékkel**, mielőtt átadjuk.

Ennek oka, hogy a `ref` paraméter **be- és kimeneti paraméterként** is működik:

```text
hívó → metódus
  ↑       ↓
  └───────┘
```

A metódus megkapja a meglévő értéket, és módosíthatja azt.

---

# 3. Az `out` paraméter

Az `out` szintén lehetővé teszi, hogy a metódus módosítsa a hívó változóját.

Például:

```csharp
void Novel(out int szam)
{
    szam = 30;
}
```

A hívó oldalon:

```csharp
int szam;

Novel(out szam);

Console.WriteLine(szam);
```

Ez teljesen szabályos.

Az eredmény:

```text
30
```

Itt a `szam` változót **nem kellett előzetesen inicializálni**.

---

# 4. Az `out` paramétert a metódusnak értékkel kell ellátnia

Ha egy paraméter `out`, akkor a metódusnak **minden lehetséges végrehajtási útvonalon értéket kell adnia neki**, mielőtt visszatér.

Például:

```csharp
void GetSzam(out int szam)
{
    szam = 100;
}
```

Helyes.

Viszont ez hibás:

```csharp
void GetSzam(out int szam)
{
}
```

Mert a metódus nem adott értéket az `out` paraméternek.

---

# 5. A legfontosabb különbség

| Tulajdonság                         | `ref`                      | `out`                |
| ----------------------------------- | -------------------------- | -------------------- |
| Kell előzetesen inicializálni?      | **Igen**                   | **Nem**              |
| A metódusnak értéket kell adnia?    | Nem kötelező               | **Igen**             |
| A hívásnál kell a kulcsszó?         | `ref`                      | `out`                |
| Bejövő érték elérhető a metódusban? | **Igen**                   | Nem erre használjuk  |
| Kimeneti érték módosítható?         | **Igen**                   | **Igen**             |
| Tipikus cél                         | meglévő változó módosítása | eredmény visszaadása |

A legegyszerűbben:

> **`ref`: "Itt van egy már létező értékem, módosíthatod."**

> **`out`: "Adj nekem egy értéket ebbe a változóba."**

---

# 6. `ref` működése

Nézzük részletesebben:

```csharp
void Novel(ref int szam)
{
    szam = szam + 10;
}

int szam = 20;

Novel(ref szam);
```

A folyamat:

```text
szam = 20
   ↓
ref szam
   ↓
metódus
   ↓
szam = 20 + 10
   ↓
szam = 30
```

A metódus tehát felhasználhatja a **már meglévő értéket**, majd módosíthatja azt.

---

# 7. `out` működése

Nézzük ugyanezt `out` használatával:

```csharp
void GetSzam(out int szam)
{
    szam = 30;
}

int szam;

GetSzam(out szam);
```

Itt:

```text
szam
 ↓
még nincs értéke
 ↓
out
 ↓
metódus
 ↓
szam = 30
```

Az `out` tehát elsősorban **eredmény visszaadására** használható.

---

# 8. Miért van szükség `out` paraméterre?

A C#-ban egy metódusnak egyetlen normál visszatérési értéke lehet:

```csharp
int Osszeg(int a, int b)
{
    return a + b;
}
```

De mi van akkor, ha több eredményt szeretnénk visszaadni?

Például egy osztásnál szeretnénk megkapni:

- a hányadost;
- a maradékot.

Erre használható az `out`:

```csharp
void Osztas(
    int a,
    int b,
    out int hanyados,
    out int maradek)
{
    hanyados = a / b;
    maradek = a % b;
}
```

Használata:

```csharp
int hanyados;
int maradek;

Osztas(17, 5, out hanyados, out maradek);

Console.WriteLine(hanyados);
Console.WriteLine(maradek);
```

Eredmény:

```text
3
2
```

---

# 9. `out` és a `TryParse`

Az `out` egyik legismertebb használata a `TryParse` metódusoknál található.

Például:

```csharp
string szoveg = "123";

bool siker = int.TryParse(szoveg, out int szam);
```

Ha az átalakítás sikeres:

```text
siker = true
szam = 123
```

Ha például:

```csharp
string szoveg = "abc";

bool siker = int.TryParse(szoveg, out int szam);
```

akkor:

```text
siker = false
```

Az `out` paraméteren keresztül kapjuk meg az átalakított számot.

Ezért néztük meg korábban a `TryParse()` működését: az `out` paraméterek egyik legfontosabb gyakorlati alkalmazása.

---

# 10. `out` deklarációja közvetlenül a hívásnál

A változót nem feltétlenül kell külön deklarálni.

Írhatjuk:

```csharp
int.TryParse("123", out int szam);
```

Itt a:

```csharp
out int szam
```

egyszerre:

1. deklarálja a `szam` változót;
2. `out` paraméterként átadja;
3. a `TryParse()` értéket helyez bele.

Ezután:

```csharp
Console.WriteLine(szam);
```

használható.

---

# 11. `ref` és `out` a hívásnál

Mindkét esetben kötelező kiírni a kulcsszót.

`ref`:

```csharp
Novel(ref szam);
```

`out`:

```csharp
GetSzam(out szam);
```

Nem írható egyszerűen:

```csharp
Novel(szam);
```

ha a metódus paramétere `ref`.

Ugyanígy:

```csharp
GetSzam(szam);
```

sem megfelelő, ha a metódus `out` paramétert vár.

---

# 12. `ref` esetén a metódusnak nem kötelező módosítania az értéket

Ez fontos különbség.

Például:

```csharp
void NemModosit(ref int szam)
{
    Console.WriteLine(szam);
}
```

Ez teljesen szabályos.

A metódus megkapta a változó meglévő értékét, de nem változtatta meg.

Ezzel szemben:

```csharp
void Hibas(out int szam)
{
    Console.WriteLine(szam);
}
```

nem megfelelő, mert az `out` változót a metódusnak előbb értékkel kell ellátnia.

---

# 13. `out` esetén nem használhatjuk előzetesen az értéket

Ez például hibás:

```csharp
void Pelda(out int szam)
{
    Console.WriteLine(szam);
    szam = 10;
}
```

Először értéket kell adni:

```csharp
void Pelda(out int szam)
{
    szam = 10;
    Console.WriteLine(szam);
}
```

---

# 14. `ref` és `out` együtt

Egy metódusban akár mindkettőt használhatjuk:

```csharp
void Szamol(
    ref int szam,
    out int negyzet)
{
    szam = szam + 1;
    negyzet = szam * szam;
}
```

Használata:

```csharp
int szam = 4;
int negyzet;

Szamol(ref szam, out negyzet);
```

Eredmény:

```text
szam = 5
negyzet = 25
```

Itt:

- `ref szam` → egy meglévő értéket módosít;
- `out negyzet` → egy új eredményt ad vissza.

---

# 15. `ref` használata több változó módosítására

Például egy metódus megcserélhet két változót:

```csharp
void Csere(ref int a, ref int b)
{
    int temp = a;
    a = b;
    b = temp;
}
```

Használat:

```csharp
int x = 10;
int y = 20;

Csere(ref x, ref y);
```

Eredmény:

```text
x = 20
y = 10
```

A metódus közvetlenül módosította a hívó változóit.

---

# 16. Miért nem kell `return` az `out` miatt?

Egy `out` paraméter önmagában is lehetőséget ad eredmény visszaadására:

```csharp
void Szamol(out int eredmeny)
{
    eredmeny = 100;
}
```

Nincs szükség:

```csharp
return eredmeny;
```

utasításra.

Természetesen egy `out` paraméteres metódusnak lehet normál visszatérési értéke is:

```csharp
bool Szamol(out int eredmeny)
{
    eredmeny = 100;
    return true;
}
```

Ez pontosan a `TryParse()` mintája.

---

# 17. `ref` és visszatérési érték együtt

A `ref` mellett is lehet normál visszatérési érték:

```csharp
int Novel(ref int szam)
{
    szam++;
    return szam;
}
```

Használat:

```csharp
int szam = 10;

int eredmeny = Novel(ref szam);
```

Ekkor:

```text
szam     = 11
eredmeny = 11
```

---

# 18. Mikor használjunk `ref`-et?

A `ref` akkor lehet indokolt, ha:

- egy meglévő változót szeretnénk módosítani;
- a metódusnak szüksége van a változó eredeti értékére;
- a módosított értéknek a hívó számára is láthatónak kell lennie.

Például:

```csharp
void Novel(ref int szam)
{
    szam++;
}
```

---

# 19. Mikor használjunk `out`-ot?

Az `out` akkor különösen hasznos, amikor:

- a metódusnak több eredményt kell visszaadnia;
- egy számítás sikerességét és eredményét is vissza akarjuk adni;
- egy változót a metódusnak kell létrehoznia/értékkel ellátnia.

Tipikus példa:

```csharp
bool siker = int.TryParse("123", out int szam);
```

Itt:

```text
siker → sikerült-e az átalakítás?
szam  → az átalakított érték
```

---

# 20. Összefoglalás

A `ref` és az `out` hasonló mechanizmust használ, de más a céljuk.

### `ref`

```csharp
void Novel(ref int szam)
{
    szam++;
}
```

A hívó félnek:

```csharp
int szam = 10;
Novel(ref szam);
```

**már inicializálnia kell a változót.**

A metódus megkapja a meglévő értéket, és módosíthatja.

### `out`

```csharp
void GetSzam(out int szam)
{
    szam = 100;
}
```

A hívó félnek:

```csharp
int szam;
GetSzam(out szam);
```

**nem kell előzetesen inicializálnia.**

A metódusnak viszont kötelező értéket adnia neki.

### A legfontosabb különbség

```text
             ref                    out
              │                      │
              ↓                      ↓
      meglévő érték            nincs szükség
         átadása               meglévő értékre
              │                      │
              ↓                      ↓
       metódus módosítja       metódus értéket ad
              │                      │
              ↓                      ↓
       eredmény visszakerül     eredmény visszakerül
        a hívóhoz                a hívóhoz
```

**Egymondatos szabály:**

> **`ref` esetén a változónak már van értéke, `out` esetén a metódusnak kell előállítania az értékét.**

---

# Gyakorlófeladatok – megoldás nélkül

## 1. `ref` alapok

Írj egy `Novel()` metódust, amely `ref` paraméterként kap egy egész számot, és 10-zel megnöveli az értékét.

---

## 2. `ref` csökkentés

Írj egy `Csokkent()` metódust, amely `ref` segítségével 1-gyel csökkenti egy egész szám értékét.

---

## 3. `ref` négyzet

Írj egy metódust, amely `ref int` paramétert kap, és a változó értékét annak négyzetére módosítja.

---

## 4. `ref` két változóval

Írj egy `Csere()` metódust, amely két `int` változót `ref` segítségével felcserél.

---

## 5. `ref` minimum

Írj egy metódust, amely két `ref int` paramétert kap, és mindkettő értékét a két szám közül a kisebbikre állítja.

---

## 6. `ref` maximum

Írj egy metódust, amely két `ref int` paramétert kap, és mindkét változó értékét a nagyobbik értékre állítja.

---

## 7. `out` alapok

Írj egy `GetSzam()` metódust, amely `out int` segítségével visszaadja a `100` értéket.

---

## 8. `out` négyzet

Írj egy metódust, amely egy egész számot normál paraméterként kap, majd `out` paraméteren keresztül visszaadja annak négyzetét.

---

## 9. `out` köb

Írj egy metódust, amely egy számot kap, és `out` paraméter segítségével visszaadja a szám köbét.

---

## 10. Több `out` érték

Írj egy metódust, amely két számot kap, és `out` paraméterek segítségével adja vissza:

- az összeget;
- a különbséget;
- a szorzatot.

---

## 11. Osztás `out` paraméterekkel

Írj egy `Osztas()` metódust, amely két egész számot kap, és két `out` paraméteren keresztül adja vissza:

- a hányadost;
- a maradékot.

---

## 12. Páros vagy páratlan

Írj egy metódust, amely egy egész számot kap, és `out bool` paraméteren keresztül adja vissza, hogy a szám páros-e.

---

## 13. Minimum és maximum

Írj egy metódust, amely három egész számot kap, és két `out` paraméteren keresztül adja vissza:

- a legkisebb értéket;
- a legnagyobb értéket.

---

## 14. `TryParse` használata

Kérj be egy szöveget a felhasználótól, majd `int.TryParse()` segítségével próbáld egész számmá alakítani.

Az `out` paraméter segítségével kapd meg az eredményt.

---

## 15. Saját `Try` metódus

Írj egy saját `TryNegyzet()` metódust, amely:

- egy `string` értéket kap;
- megpróbálja számmá alakítani;
- ha sikerült, kiszámítja a négyzetét;
- az eredményt `out` paraméteren keresztül adja vissza;
- `bool` értékkel jelzi a művelet sikerességét.

---

## 16. `ref` és `out` együtt

Írj egy metódust, amely:

- `ref` segítségével növeli egy szám értékét;
- `out` segítségével visszaadja a módosított szám négyzetét.

---

## 17. Több változó módosítása

Írj egy metódust, amely három `ref int` paramétert kap, és mindhárom értékét megduplázza.

---

## 18. `out` szöveggel

Írj egy metódust, amely egy nevet kap, és `out string` paraméteren keresztül adja vissza az alábbi formátumú szöveget:

```text
Szia, Péter!
```

---

## 19. `ref` és `out` összehasonlítása

Készíts két metódust:

```text
NovelRef()
NovelOut()
```

Az első `ref`, a második `out` paramétert használjon.

Próbáld megmagyarázni, miért kell a `ref` esetén előzetesen inicializálni a változót, az `out` esetén pedig miért nem.

---

## 20. Komplex feladat – számítás több eredménnyel

Készíts egy `Szamol()` metódust, amely két egész számot kap.

A metódus:

- `ref` segítségével módosítsa az első számot;
- `out` segítségével adja vissza a két szám összegét;
- `out` segítségével adja vissza a két szám különbségét;
- `out` segítségével adja vissza a két szám szorzatát.

A `Main()` metódusban jelenítsd meg az összes eredményt, és figyeld meg, hogy a `ref` paraméter hogyan módosítja az eredeti változót.
