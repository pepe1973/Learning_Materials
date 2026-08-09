# Mit értünk `C#` esetén `konstansok` alatt?

# C# konstansok

C# esetén a **konstans (constant)** olyan névvel ellátott érték, amelynek az értéke a program futása során **nem változtatható meg**.

A konstansokat akkor használjuk, amikor egy értéknek a program teljes működése alatt változatlannak kell maradnia.

Például:

```csharp
const double PI = 3.14159;
```

A `PI` értéke ezután nem módosítható.

---

## 1. Konstans létrehozása

A konstans deklarálásához a `const` kulcsszót használjuk:

```csharp
const int MAX_ELETKOR = 120;
```

A felépítése:

```text
const     → konstans kulcsszó
int       → adattípus
MAX_ELETKOR → konstans neve
120       → értéke
```

A deklaráláskor **kötelező értéket adni** a konstansnak:

```csharp
const int MAX = 100;
```

Ez viszont hibás:

```csharp
const int MAX;
```

Mivel a konstansnak nincs kezdőértéke.

---

## 2. A konstans értéke nem módosítható

Például:

```csharp
const int MAX_PONTSZAM = 100;

MAX_PONTSZAM = 200;
```

A második sor fordítási hibát eredményez, mert egy konstans értékét nem lehet megváltoztatni.

Ez a legfontosabb különbség a változó és a konstans között:

```csharp
int pontszam = 100;
pontszam = 200;       // ✓ Megengedett

const int MAX = 100;
MAX = 200;            // ✗ Hiba
```

---

# 3. Miért használunk konstansokat?

Tegyük fel, hogy egy programban többször szükségünk van a kör π értékére.

Nem célszerű mindenhol ezt írni:

```csharp
double terulet1 = 10 * 10 * 3.14159;
double terulet2 = 5 * 5 * 3.14159;
double terulet3 = 8 * 8 * 3.14159;
```

Helyette:

```csharp
const double PI = 3.14159;

double terulet1 = 10 * 10 * PI;
double terulet2 = 5 * 5 * PI;
double terulet3 = 8 * 8 * PI;
```

Ennek több előnye van:

- könnyebb olvasni a programot;
- egyértelműbb, mit jelent az érték;
- nem kell ugyanazt az értéket többször leírni;
- kisebb az elírás lehetősége;
- egy helyen definiáljuk az értéket.

---

# 4. Gyakori konstansok

Például:

```csharp
const int MAX_ELETKOR = 120;
const int MIN_ELETKOR = 0;
const double PI = 3.14159;
const int NAPOK_HETE = 7;
const int HONAPOK_EVE = 12;
```

Ezek olyan értékek, amelyek a program adott logikája szerint állandóak.

---

# 5. Konstans szöveg is lehet

Nemcsak számokat tárolhatunk konstansként.

```csharp
const string PROGRAM_NEV = "Könyvesbolt";
```

Használata:

```csharp
Console.WriteLine(PROGRAM_NEV);
```

Eredmény:

```text
Könyvesbolt
```

---

# 6. `const` és adattípusok

A `const` több alapvető adattípussal használható:

```csharp
const int MAX = 100;
const double PI = 3.14159;
const decimal AFA = 0.27m;
const bool AKTIV = true;
const char ELVALASZTO = ';';
const string UZENET = "Hello!";
```

A konstans tehát **nem külön adattípus**.

A `const` azt határozza meg, hogy az érték **nem változtatható meg**.

---

# 7. `const` és `var`

A `const` esetében mindig meg kell adnunk a típust:

```csharp
const int MAX = 100;
```

Ez nem használható:

```csharp
const var MAX = 100; // HIBA
```

A `var` és a `const` tehát nem kombinálható ilyen módon.

---

# 8. Konstansok elnevezése

A C#-ban a konstansok nevére gyakran ezt a konvenciót használják:

```text
NAGYBETUS_ALAHUZAS
```

Például:

```csharp
const int MAX_PONTSZAM = 100;
const double PI = 3.14159;
const string PROGRAM_NEV = "Tesztprogram";
```

Ez azonban **elnevezési konvenció**, nem nyelvi követelmény.

Ez technikailag szintén helyes:

```csharp
const int maxPontszam = 100;
```

A Microsoft C# kódolási konvenciói között a konstansoknál a **PascalCase** használata is gyakori:

```csharp
const int MaxPontszam = 100;
```

A lényeg, hogy egy projekten belül legyünk következetesek.

---

# 9. Konstansok osztályban

Konstansokat osztályon belül is létrehozhatunk:

```csharp
class Jatek
{
    public const int MaxPontszam = 100;
}
```

Ezután:

```csharp
Console.WriteLine(Jatek.MaxPontszam);
```

Itt nem kell `Jatek` objektumot létrehozni a konstans eléréséhez.

---

# 10. `const` és `readonly`

A `const` mellett C#-ban létezik a `readonly` kulcsszó is.

Például:

```csharp
const int MAX = 100;
```

és:

```csharp
readonly int max;
```

A kettő **nem ugyanaz**.

A `const` értéke:

- már fordításkor ismert;
- nem változtatható meg.

A `readonly` mező értéke viszont például a konstruktorban még beállítható:

```csharp
class Termek
{
    public readonly int Ar;

    public Termek(int ar)
    {
        Ar = ar;
    }
}
```

Így különböző objektumok különböző értéket kaphatnak:

```text
Termék 1 → Ar = 1000
Termék 2 → Ar = 2500
Termék 3 → Ar = 5000
```

Miközben az adott objektum `Ar` értéke a konstruktor lefutása után már nem módosítható.

Egyszerűsítve:

```text
const
  ↓
fordításkor ismert, állandó érték

readonly
  ↓
futáskor beállítható, utána nem módosítható
```

---

# 11. Mikor érdemes `const`-ot használni?

Akkor érdemes konstansot használni, ha egy érték:

**1. Logikailag állandó**

```csharp
const int NAPOK_HETE = 7;
```

**2. Több helyen szerepel a programban**

```csharp
const double PI = 3.14159;
```

**3. Nevet szeretnénk adni egy „mágikus számnak” vagy szövegnek**

Kevésbé beszédes:

```csharp
if (pontszam > 100)
```

Beszédesebb:

```csharp
const int MAX_PONTSZAM = 100;

if (pontszam > MAX_PONTSZAM)
```

A másodikból rögtön látható, hogy mit jelent a `100`.

---

# 12. Változó vagy konstans?

Érdemes megjegyezni:

```csharp
int kor = 25;
kor = 26;
```

→ **változó**

Míg:

```csharp
const int MAX_ELETKOR = 120;
```

→ **konstans**

Összefoglalva:

| Tulajdonság          | Változó         | Konstans               |
| -------------------- | --------------- | ---------------------- |
| Kulcsszó             | nincs / `var`   | `const`                |
| Érték módosítható?   | Igen            | Nem                    |
| Kezdőérték kötelező? | Nem mindig      | Igen                   |
| Típus                | Van             | Van                    |
| Példa                | `int kor = 25;` | `const int MAX = 120;` |

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Maximális életkor

Hozz létre egy `MAX_ELETKOR` nevű konstansot, amely `120` értéket tárol.

Írd ki a konzolra az értékét.

---

## 2. Kör területe

Hozz létre egy `PI` nevű `double` típusú konstansot.

Egy változóban tárold a kör sugarát, majd számítsd ki a kör területét.

A képlet:

```text
T = r² × PI
```

---

## 3. ÁFA

Hozz létre egy konstansot, amely a magyarországi 27%-os ÁFA értékét tárolja.

Egy változóban tárold egy termék nettó árát, majd számítsd ki az ÁFA összegét.

---

## 4. Hét napjai

Hozz létre egy `NAPOK_HETE` nevű egész típusú konstansot.

Értéke legyen:

```text
7
```

Használd fel egy számításban, amely egy megadott napokban kifejezett időtartamot hetekre és napokra bont.

---

## 5. Maximális pontszám

Hozz létre:

```text
MAX_PONTSZAM
```

nevű konstansot `100` értékkel.

Hozz létre egy `pontszam` változót, majd vizsgáld meg, hogy a pontszám elérte-e a maximális értéket.

---

## 6. Program neve

Hozz létre egy `PROGRAM_NEV` nevű `string` konstansot.

Ezután jelenítsd meg:

```text
Program: [program neve]
```

formában.

---

## 7. Téglalap számítása

Hozz létre két változót a téglalap szélességéhez és magasságához.

Hozz létre egy `METER_TO_CM` nevű konstansot, amely azt határozza meg, hogy egy méter hány centiméter.

Használd fel a konstansot a számításban.

---

## 8. Kedvezmény

Hozz létre egy `KEDVEZMENY` nevű `decimal` konstansot, amely 10%-os kedvezményt jelent.

Egy változóban tárold egy termék árát, majd számítsd ki a kedvezmény összegét és a kedvezményes árat.

---

## 9. Konstans módosításának vizsgálata

Hozz létre egy egész típusú konstansot.

Próbáld meg a program későbbi részében módosítani az értékét.

Figyeld meg a fordító által jelzett hibát, majd távolítsd el a hibás értékadást.

---

## 10. Változó vagy konstans?

Készíts egy programot, amelyben az alábbi adatokról kell eldöntened, hogy **változóként vagy konstansként** érdemes-e tárolni őket:

- egy személy életkora;
- egy termék ára;
- egy hét napjainak száma;
- a körülbelüli π értéke;
- egy felhasználó neve;
- a program neve;
- egy játék maximális pontszáma.

Mindegyikhez hozz létre megfelelő C# változót vagy konstansot, majd indokold meg magadnak a választásodat.
