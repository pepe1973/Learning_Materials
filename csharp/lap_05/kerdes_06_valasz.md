# Mi az `in paraméter` szerepe `C# metódusok` esetén?

# Az `in` szerepe C# metódusok esetén

Az `in` egy **paraméterátadási mód** C#-ban. Azt jelzi, hogy a metódus egy változót **referencián keresztül, csak olvasási célból** kap meg.

Egyszerűen:

> **Az `in` paraméterrel a metódus hozzáférhet a hívó változójához, de annak értékét nem módosíthatja.**

Az `in` a korábban megismert `ref` és `out` mellett a referencia-alapú paraméterátadás egyik formája.

---

## 1. Egyszerű példa

```csharp
void Kiir(in int szam)
{
    Console.WriteLine(szam);
}
```

Meghívás:

```csharp
int szam = 100;

Kiir(in szam);
```

A metódus el tudja olvasni a `szam` értékét:

```text
100
```

Viszont nem módosíthatja:

```csharp
void Kiir(in int szam)
{
    szam = 200;   // HIBA
}
```

Az `in` paraméter **csak olvasható**.

---

# 2. Miért van szükség az `in` paraméterre?

Normál paraméterátadásnál egy értéktípus esetén az érték másolódik:

```csharp
void Kiir(int szam)
{
    Console.WriteLine(szam);
}
```

Az `in` ezzel szemben lehetővé teszi, hogy a metódus **referencián keresztül** férjen hozzá az eredeti változóhoz, miközben nem módosíthatja azt.

Ez különösen nagy méretű struktúrák (`struct`) esetén lehet hasznos, mert nem feltétlenül kell az egész struktúrát lemásolni.

---

# 3. `in` és `ref` összehasonlítása

A két paraméterátadási mód hasonló, de fontos különbség van közöttük.

### `ref`

```csharp
void Novel(ref int szam)
{
    szam++;
}
```

A metódus:

- olvashatja;
- módosíthatja

a változót.

### `in`

```csharp
void Kiir(in int szam)
{
    Console.WriteLine(szam);
}
```

A metódus:

- olvashatja;
- **nem módosíthatja**

a változót.

Tehát:

| Paraméter |                  Olvasható |    Módosítható | Előzetes érték szükséges |
| --------- | -------------------------: | -------------: | -----------------------: |
| normál    |                       igen | csak a másolat |                      nem |
| `in`      |                       igen |        **nem** |                 **igen** |
| `ref`     |                       igen |       **igen** |                 **igen** |
| `out`     | nem az érték beérkezésekor |       **igen** |                  **nem** |

---

# 4. `in` és `out` különbsége

Az `out` esetén a metódus feladata, hogy értéket adjon a paraméternek:

```csharp
void GetSzam(out int szam)
{
    szam = 100;
}
```

Az `in` esetén viszont a metódus **kap egy már létező értéket**, amelyet csak olvashat:

```csharp
void Kiir(in int szam)
{
    Console.WriteLine(szam);
}
```

Ezért:

```text
in
↓
már van érték
↓
csak olvasás

out
↓
még nincs szükség értékre
↓
a metódus ad értéket
```

---

# 5. Az `in` paramétert inicializálni kell

Mivel az `in` paraméter a metódus számára egy már meglévő értéket jelent, a hívó változónak rendelkeznie kell értékkel.

Helyes:

```csharp
int szam = 100;

Kiir(in szam);
```

Ez viszont hibás:

```csharp
int szam;

Kiir(in szam);
```

A változó nincs inicializálva.

---

# 6. Az `in` használata a metódus hívásakor

Az `in` kulcsszó megadható a hívásnál:

```csharp
int szam = 100;

Kiir(in szam);
```

A metódus deklarációja:

```csharp
void Kiir(in int szam)
{
    Console.WriteLine(szam);
}
```

Itt tehát mindkét oldalon szerepel:

```text
in int szam
```

és:

```text
in szam
```

---

# 7. Az `in` elhagyható a hívásnál

A C# egyik érdekessége, hogy bizonyos esetekben a hívásnál az `in` kulcsszó **elhagyható**.

Például:

```csharp
void Kiir(in int szam)
{
    Console.WriteLine(szam);
}
```

Meghívható így:

```csharp
int szam = 100;

Kiir(szam);
```

A C# tudja, hogy a metódus `in` paramétert vár.

Megadható explicit módon is:

```csharp
Kiir(in szam);
```

Mindkettő működhet.

---

# 8. Miért érdekes ez a `ref`-hez képest?

A `ref` esetében a hívásnál **kötelező** a `ref`:

```csharp
Novel(ref szam);
```

Az `in` esetében viszont az `in` a hívásból elhagyható:

```csharp
Kiir(szam);
```

vagy:

```csharp
Kiir(in szam);
```

Ez az egyik fontos szintaktikai különbség.

---

# 9. `in` használata struktúrákkal

Az `in` leginkább akkor érdekes, amikor nagyobb méretű értéktípusokat, például struktúrákat adunk át.

Például:

```csharp
struct Pont
{
    public double X;
    public double Y;
}
```

Egy metódus:

```csharp
void Kiir(in Pont pont)
{
    Console.WriteLine($"X: {pont.X}");
    Console.WriteLine($"Y: {pont.Y}");
}
```

Használata:

```csharp
Pont p = new Pont
{
    X = 10,
    Y = 20
};

Kiir(in p);
```

A metódus hozzáfér a `Pont` adataihoz, de nem módosíthatja az eredeti struktúrát.

---

# 10. Miért lehet gyorsabb?

Tegyük fel, hogy van egy nagy struktúránk:

```csharp
struct NagyAdat
{
    public long A;
    public long B;
    public long C;
    public long D;
    public long E;
    // ...
}
```

Normál értékparaméter esetén az érték másolása szükséges lehet:

```csharp
void Feldolgoz(NagyAdat adat)
{
    // ...
}
```

`in` használatával:

```csharp
void Feldolgoz(in NagyAdat adat)
{
    // ...
}
```

a metódus referencián keresztül férhet hozzá az adathoz, miközben nem módosíthatja azt.

Ez csökkentheti a másolás költségét.

**Fontos:** kis típusoknál, például `int`, `double` vagy `bool` esetén általában nincs gyakorlati teljesítményelőnye annak, hogy `in`-t használunk.

---

# 11. `in` referencia + readonly

Az `in` paraméter lényegében ezt a két tulajdonságot kapcsolja össze:

```text
referencia
    +
csak olvasható hozzáférés
```

Ezért a metódus:

```csharp
void Feldolgoz(in NagyAdat adat)
{
    Console.WriteLine(adat.A);
}
```

olvashatja:

```csharp
adat.A
```

de nem írhatja:

```csharp
adat.A = 100; // HIBA
```

---

# 12. `in` és referencia típusok

Az `in` nem csak értéktípusoknál használható.

Például:

```csharp
void Kiir(in string szoveg)
{
    Console.WriteLine(szoveg);
}
```

Viszont itt az `in` használata általában nem jelent különösebb előnyt.

A `string` már eleve referencia típus, ezért ilyen egyszerű esetekben a normál paraméterátadás az általánosabb megoldás:

```csharp
void Kiir(string szoveg)
{
    Console.WriteLine(szoveg);
}
```

Az `in` elsősorban **nagy értéktípusok, különösen struktúrák** esetén érdekes.

---

# 13. Az `in` nem azt jelenti, hogy az objektum belseje sem módosítható

Ez egy fontos finomság.

Ha egy referencia típusú objektumot adunk át `in` paraméterként, akkor maga a referencia nem cserélhető le, de az objektum állapota bizonyos esetekben módosítható.

Például:

```csharp
class Ember
{
    public string Nev { get; set; }
}
```

És:

```csharp
void Modosit(in Ember ember)
{
    ember.Nev = "János";
}
```

Az `in` itt nem teszi az `Ember` objektumot teljes egészében immutable objektummá.

A referencia változtatása azonban nem megengedett:

```csharp
void Modosit(in Ember ember)
{
    ember = new Ember(); // HIBA
}
```

Tehát:

> Az `in` elsősorban magát a **paraméterként átadott referenciát** teszi csak olvashatóvá, nem automatikusan az objektum teljes belső állapotát.

---

# 14. `in` és `readonly struct`

Az `in` különösen jól együttműködik a `readonly struct` típussal.

Például:

```csharp
readonly struct Pont
{
    public readonly double X;
    public readonly double Y;

    public Pont(double x, double y)
    {
        X = x;
        Y = y;
    }
}
```

Metódus:

```csharp
void Kiir(in Pont pont)
{
    Console.WriteLine($"{pont.X}, {pont.Y}");
}
```

Itt egyértelműen látszik a cél:

> nagyobb értéktípus átadása másolás nélkül, csak olvasási célra.

---

# 15. `in` és metódus túlterhelés

Az `in` a metódusok túlterhelésénél is érdekes.

Például:

```csharp
void Pelda(int szam)
{
}

void Pelda(in int szam)
{
}
```

Ezekkel azonban óvatosan kell bánni, mert az `in` paraméter és a normál értékparaméter közötti különbség nem minden hívási helyzetben használható egyszerűen túlterhelési megkülönböztetésre.

A gyakorlatban nem célszerű ilyen módon túlterheléseket létrehozni pusztán az `in` miatt.

---

# 16. `in` és `ref readonly`

A C#-ban találkozhatunk a `ref readonly` fogalmával is.

Ez szintén a **referencián keresztüli, csak olvasható hozzáféréshez** kapcsolódik.

Például egy metódus visszatérhet `ref readonly` értékkel:

```csharp
ref readonly int GetErtek()
{
    // ...
}
```

Ez azonban már egy fejlettebb téma.

Az alapvető különbség:

```text
in
→ paraméterátadás

ref readonly
→ referencia szerinti, csak olvasható visszatérés / referencia
```

---

# 17. A négy paraméterátadási mód együtt

Most már érdemes együtt látni a négy fontos formát.

### Normál paraméter

```csharp
void Pelda(int x)
```

A metódus egy értéket kap.

### `ref`

```csharp
void Pelda(ref int x)
```

A metódus egy meglévő változót kap, és módosíthatja.

### `out`

```csharp
void Pelda(out int x)
```

A metódusnak értéket kell előállítania.

### `in`

```csharp
void Pelda(in int x)
```

A metódus meglévő értéket kap, de csak olvashatja.

---

# 18. A négy forma egy táblázatban

| Paraméter | Meglévő érték kell? |     Olvasható |        Módosítható | Tipikus cél                |
| --------- | ------------------: | ------------: | -----------------: | -------------------------- |
| normál    |                igen |          igen | csak helyi másolat | általános paraméter        |
| `in`      |                igen |          igen |            **nem** | nagy értéktípus olvasása   |
| `ref`     |                igen |          igen |           **igen** | meglévő változó módosítása |
| `out`     |                 nem | kezdetben nem |           **igen** | eredmény visszaadása       |

Ezt érdemes megjegyezni:

```text
        BE      KI
         │       │
         │       │
normal   ✓       -
in       ✓       -
ref      ✓       ✓
out      -       ✓
```

Az `in` tehát lényegében:

**„Add ide referenciával, de én csak olvasni fogom.”**

---

# 19. Mikor érdemes használni?

Az `in` használata elsősorban akkor indokolt, ha:

- nagyobb `struct` értéket adunk át;
- nem szeretnénk az értéket lemásolni;
- a metódusnak csak olvasnia kell az adatot;
- fontos, hogy a metódus ne módosíthassa a paramétert.

Egyszerű `int`, `double` vagy `bool` esetén általában nincs szükség rá.

Például ezt:

```csharp
void Negyzet(in int szam)
{
    Console.WriteLine(szam * szam);
}
```

általában nem érdemes így megírni:

```csharp
void Negyzet(int szam)
{
    Console.WriteLine(szam * szam);
}
```

helyett.

Az `in` fő előnye nagyobb értéktípusoknál jelentkezhet.

---

# 20. Összefoglalás

Az `in` egy **csak olvasható referencia-paraméter**.

```csharp
void Feldolgoz(in Adat adat)
{
    // adat olvasható
    // adat módosítása nem megengedett
}
```

A hívó változójának már rendelkeznie kell értékkel:

```csharp
Adat adat = ...;

Feldolgoz(in adat);
```

A `ref`-hez hasonlóan referencián keresztül történik az átadás, de:

```text
ref
↓
olvasás + módosítás

in
↓
csak olvasás

out
↓
eredmény létrehozása
```

### A három kulcsszó legegyszerűbben

> **`in`** → „Csak olvasd!”

> **`ref`** → „Olvasd és módosítsd!”

> **`out`** → „Adj vissza egy értéket!”

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű `in` paraméter

Készíts egy `Kiir()` metódust, amely `in int` paramétert kap, és kiírja annak értékét.

---

## 2. `in` és módosítás

Készíts egy `in int` paramétert fogadó metódust, majd próbáld meg módosítani a paraméter értékét.

Figyeld meg a fordító hibaüzenetét.

---

## 3. `in` és négyzet

Készíts egy `Negyzet()` metódust, amely `in int` paraméterként kap egy számot, és kiírja annak négyzetét.

---

## 4. `in` és köb

Készíts egy `Kub()` metódust, amely `in int` paramétert kap, és kiírja a szám köbét.

---

## 5. `in` inicializálás

Próbáld meg `in` paraméterként átadni egy olyan `int` változót, amelynek még nem adtál értéket.

Vizsgáld meg, milyen fordítási hibát kapsz.

---

## 6. `in` és `ref` összehasonlítása

Készíts két metódust:

```text id="r7u4tq"
NovelIn()
NovelRef()
```

Az első `in`, a második `ref` paramétert használjon.

Vizsgáld meg, hogy melyik képes módosítani a hívó változóját.

---

## 7. `in` és `out` összehasonlítása

Készíts egy `in` és egy `out` paramétert használó metódust.

Vizsgáld meg:

- melyikhez kell előzetesen inicializált változó;
- melyiknél kell a metódusnak értéket adnia.

---

## 8. Két `in` paraméter

Készíts egy `Osszead()` metódust, amely két `in int` paramétert kap, és visszaadja az összegüket.

---

## 9. Három `in` paraméter

Készíts egy `Osszeg()` metódust, amely három `in int` paraméterből kiszámítja az összeget.

---

## 10. `in double`

Készíts egy `KorTerulet()` metódust, amely `in double` paraméterként kapja a kör sugarát, majd kiszámítja a területét.

---

## 11. `in` struktúrával

Hozz létre egy `Pont` nevű struktúrát:

```text id="32t6zw"
X
Y
```

Készíts egy metódust, amely `in Pont` paramétert kap, és kiírja a koordinátákat.

---

## 12. Pontok távolsága

A `Pont` struktúrát használva készíts egy metódust, amely két `in Pont` paraméterből kiszámítja a két pont távolságát.

---

## 13. Téglalap struktúrával

Hozz létre egy `Teglalap` struktúrát:

```text id="v7xwqb"
Szelesseg
Magassag
```

Készíts egy metódust, amely `in Teglalap` paramétert kap, és kiszámítja a területét.

---

## 14. Nagy struktúra

Hozz létre egy olyan struktúrát, amely legalább 8 különböző mezőt tartalmaz.

Készíts egy metódust, amely `in` paraméterként kapja meg, és kiírja az adatait.

---

## 15. `in` és objektum

Hozz létre egy `Szemely` osztályt `Nev` és `Kor` tulajdonságokkal.

Készíts egy `Kiir()` metódust, amely `in Szemely` paramétert kap.

Vizsgáld meg, hogy az objektum tulajdonságai módosíthatók-e.

---

## 16. `in` hívás explicit és implicit formában

Készíts egy `Kiir(in int szam)` metódust.

Próbáld ki mindkét hívási formát:

```text id="2h6zxl"
Kiir(szam);
```

és:

```text id="dq8f1f"
Kiir(in szam);
```

Figyeld meg, hogy mindkettő működik-e.

---

## 17. `in` több adattal

Készíts egy `Adatok()` metódust, amely három `in` paramétert kap:

```text id="n7zj3p"
string nev
int kor
double atlag
```

A metódus írja ki az adatokat.

---

## 18. `in` és számítás

Készíts egy metódust, amely két `in double` paramétert kap, és visszaadja:

- az összeget;
- a különbséget;
- a szorzatot.

Az eredményeket normál visszatérési érték helyett megfelelően válaszd meg a metódus felépítését.

---

## 19. `in`, `ref` és `out` együtt

Készíts egy metódust, amely:

- egy `in` paraméterből csak olvas;
- egy `ref` paramétert módosít;
- egy `out` paraméteren keresztül új eredményt ad vissza.

Teszteld mindhárom paraméterátadási mód működését.

---

## 20. Komplex feladat – geometriai adatok

Hozz létre egy `Pont` nevű `readonly struct` típust `X` és `Y` koordinátákkal.

Készíts egy metódust, amely:

- két `in Pont` paramétert kap;
- kiszámítja a két pont távolságát;
- az eredményt visszaadja;
- közben egyik pontot sem módosíthatja.

A programban vizsgáld meg, hogy az `in` hogyan biztosítja a csak olvasható hozzáférést a struktúrákhoz.
