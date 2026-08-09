# Hogyan kezeli a `C#` az `időpontokat`?

# Időpontok kezelése C#-ban

A C# a dátumok és időpontok kezelésére több beépített típust biztosít. A legfontosabbak:

- `DateTime` – dátum és időpont
- `DateOnly` – csak dátum
- `TimeOnly` – csak időpont
- `TimeSpan` – időtartam
- `DateTimeOffset` – dátum és időpont időzóna-eltolással

Ezek a `System` névtérben találhatók.

---

## 1. A `DateTime` típus

A leggyakrabban használt dátum- és időponttípus a `DateTime`.

```csharp
DateTime most = DateTime.Now;
```

A `DateTime.Now` az aktuális **helyi dátumot és időpontot** adja vissza.

Például:

```text
2026. 08. 04. 07:30:25
```

A `DateTime` tehát egyszerre képes tárolni:

```text
év
hónap
nap
óra
perc
másodperc
```

valamint nagy pontossággal a másodperc törtrészeit is.

---

# 2. Aktuális dátum és idő

### Helyi idő

```csharp
DateTime most = DateTime.Now;
```

### UTC idő

```csharp
DateTime mostUtc = DateTime.UtcNow;
```

A kettő közötti különbség:

```text
DateTime.Now
    ↓
helyi idő

DateTime.UtcNow
    ↓
UTC idő
```

Ha például Magyarországon nyári időszámítás van, a helyi idő két órával előrébb járhat az UTC-nél.

---

# 3. Csak az aktuális dátum

A `DateTime.Today` az aktuális dátumot adja vissza, de az időpont része éjfél:

```csharp
DateTime datum = DateTime.Today;
```

Például:

```text
2026. 08. 04. 00:00:00
```

A `DateTime.Today` tehát lényegében:

```csharp
DateTime.Now.Date
```

---

# 4. Saját dátum és időpont létrehozása

A `DateTime` konstruktorával saját időpontot is létrehozhatunk:

```csharp
DateTime idopont = new DateTime(
    2026,
    8,
    4,
    14,
    30,
    0
);
```

Ez:

```text
2026. 08. 04. 14:30:00
```

A paraméterek sorrendje:

```text
év
hónap
nap
óra
perc
másodperc
```

---

# 5. A `DateTime` fontos tulajdonságai

Egy `DateTime` értékből külön-külön lekérhetjük az egyes részeket:

```csharp
DateTime most = DateTime.Now;

Console.WriteLine(most.Year);
Console.WriteLine(most.Month);
Console.WriteLine(most.Day);

Console.WriteLine(most.Hour);
Console.WriteLine(most.Minute);
Console.WriteLine(most.Second);
```

A legfontosabb tulajdonságok:

| Tulajdonság   | Jelentése            |
| ------------- | -------------------- |
| `Year`        | év                   |
| `Month`       | hónap                |
| `Day`         | nap                  |
| `Hour`        | óra                  |
| `Minute`      | perc                 |
| `Second`      | másodperc            |
| `Millisecond` | ezredmásodperc       |
| `DayOfWeek`   | a hét napja          |
| `DayOfYear`   | az év hányadik napja |
| `Date`        | csak a dátum         |
| `TimeOfDay`   | csak az idő          |

---

# 6. Dátumok összehasonlítása

A `DateTime` értékeket össze lehet hasonlítani:

```csharp
DateTime a = new DateTime(2026, 8, 1);
DateTime b = new DateTime(2026, 8, 10);

if (a < b)
{
    Console.WriteLine("a korábbi.");
}
```

Használhatjuk például:

```csharp
a < b
a > b
a == b
a <= b
a >= b
```

---

# 7. Dátumhoz idő hozzáadása

A `DateTime` nem módosítható közvetlenül, mert **immutable**, vagyis módosíthatatlan típus.

Ezért például:

```csharp
DateTime datum = DateTime.Now;

DateTime ujDatum = datum.AddDays(5);
```

Az eredeti `datum` nem változik.

Az `Add...` metódusok új `DateTime` értéket adnak vissza.

Néhány fontos metódus:

```csharp
AddDays()
AddHours()
AddMinutes()
AddSeconds()
AddMilliseconds()
AddMonths()
AddYears()
```

Például:

```csharp
DateTime holnap = DateTime.Now.AddDays(1);
```

---

# 8. Időpont kivonása

Két `DateTime` érték kivonásakor `TimeSpan` eredményt kapunk:

```csharp
DateTime kezdet = new DateTime(2026, 8, 1);
DateTime vege = new DateTime(2026, 8, 10);

TimeSpan kulonbseg = vege - kezdet;
```

A `kulonbseg` értéke:

```text
9 nap
```

Ez nagyon fontos kapcsolat:

```text
DateTime - DateTime
        ↓
    TimeSpan
```

---

# 9. A `TimeSpan`

A `TimeSpan` nem egy időpontot, hanem egy **időtartamot** jelent.

Például:

```csharp
TimeSpan ido = new TimeSpan(2, 30, 0);
```

Ez:

```text
2 óra 30 perc
```

A `TimeSpan` használható például:

- két időpont közötti különbségre;
- egy folyamat időtartamára;
- várakozási időre;
- idő hozzáadására vagy kivonására.

Például:

```csharp
DateTime kezdet = DateTime.Now;

DateTime vege = kezdet.AddHours(3);

TimeSpan idotartam = vege - kezdet;
```

---

# 10. `TimeSpan` fontos tulajdonságai

```csharp
TimeSpan ido = new TimeSpan(2, 30, 15);
```

Lekérdezhetjük például:

```csharp
ido.Days
ido.Hours
ido.Minutes
ido.Seconds
ido.TotalHours
ido.TotalMinutes
ido.TotalSeconds
```

Fontos különbség:

```csharp
ido.Hours
```

csak az órarész értékét adja vissza.

Míg:

```csharp
ido.TotalHours
```

a teljes időtartamot órában adja meg.

---

# 11. `DateOnly`

Ha csak a **dátumra** van szükségünk, a modern C#-ban használhatjuk a `DateOnly` típust.

```csharp
DateOnly datum = new DateOnly(2026, 8, 4);
```

Ez csak:

```text
2026. 08. 04.
```

értéket reprezentál.

Nincs benne:

```text
óra
perc
másodperc
```

Ez például születési dátum esetén logikusabb lehet, mint a `DateTime`.

---

# 12. `TimeOnly`

Ha csak az **időpontra** van szükségünk, használhatjuk a `TimeOnly` típust:

```csharp
TimeOnly idopont = new TimeOnly(14, 30);
```

Ez:

```text
14:30
```

A dátumot nem tartalmazza.

Például egy üzlet nyitási idejéhez:

```csharp
TimeOnly nyitas = new TimeOnly(8, 0);
TimeOnly zaras = new TimeOnly(17, 0);
```

---

# 13. `DateOnly`, `TimeOnly`, `DateTime`

A három típus szerepe:

```text
DateOnly
   ↓
csak dátum

TimeOnly
   ↓
csak időpont

DateTime
   ↓
dátum + időpont
```

Például:

```csharp
DateOnly szuletesnap =
    new DateOnly(1990, 5, 10);

TimeOnly nyitas =
    new TimeOnly(8, 0);

DateTime esemeny =
    new DateTime(2026, 8, 4, 14, 30);
```

---

# 14. `DateTimeOffset`

A `DateTime` önmagában nem tárolja úgy az időzóna-eltolást, ahogy sok alkalmazásnak szüksége lehet rá.

Erre használható a `DateTimeOffset`.

Például:

```csharp
DateTimeOffset idopont = DateTimeOffset.Now;
```

Ez egy dátumot, időpontot és UTC-eltolást is reprezentál.

Például:

```text
2026. 08. 04. 14:30:00 +02:00
```

A `+02:00` azt jelenti, hogy az adott időpont két órával előrébb van az UTC-nél.

---

# 15. `DateTime` és `DateTimeOffset`

Egyszerűen megfogalmazva:

### `DateTime`

Egy dátum és időpont reprezentációja.

```csharp
DateTime now = DateTime.Now;
```

### `DateTimeOffset`

Egy dátum, időpont és UTC-eltolás reprezentációja.

```csharp
DateTimeOffset now = DateTimeOffset.Now;
```

Ha egy alkalmazásnak több időzónával, például nemzetközi felhasználókkal kell dolgoznia, a `DateTimeOffset` sok esetben jobb választás.

---

# 16. `DateTimeKind`

A `DateTime` rendelkezik egy `Kind` tulajdonsággal:

```csharp
DateTime datum = DateTime.Now;

Console.WriteLine(datum.Kind);
```

Lehetséges értékei:

```text
Local
Utc
Unspecified
```

### `Local`

A helyi időt jelenti.

### `Utc`

UTC időt jelent.

### `Unspecified`

Nem határozza meg, hogy az időpont helyi vagy UTC idő.

Ez különösen fontos, amikor időzónák között alakítunk át időpontokat.

---

# 17. Formázás

Egy `DateTime` értéket többféle formában kiírhatunk.

Például:

```csharp
DateTime most = DateTime.Now;

Console.WriteLine(most.ToString());
```

Saját formátumot is megadhatunk:

```csharp
Console.WriteLine(
    most.ToString("yyyy-MM-dd HH:mm:ss")
);
```

Például:

```text
2026-08-04 14:30:25
```

Néhány gyakori formátumjelölés:

| Jelölés | Jelentés     |
| ------- | ------------ |
| `yyyy`  | év           |
| `MM`    | hónap        |
| `dd`    | nap          |
| `HH`    | óra, 24 órás |
| `mm`    | perc         |
| `ss`    | másodperc    |

---

# 18. Szöveg átalakítása dátummá

Fordított irányban is szükség lehet átalakításra.

Például:

```csharp
string szoveg = "2026-08-04";

DateTime datum = DateTime.Parse(szoveg);
```

Ha a bemenet nem biztos, hogy helyes, biztonságosabb a:

```csharp
DateTime.TryParse()
```

használata.

Például:

```csharp
if (DateTime.TryParse(szoveg, out DateTime datum))
{
    Console.WriteLine(datum);
}
else
{
    Console.WriteLine("Hibás dátum.");
}
```

A `TryParse` előnye, hogy hibás bemenet esetén nem kivétellel kell számolnunk.

---

# 19. Nullable dátum és időpont

A korábban tanult nullable típusok itt is használhatók.

Például:

```csharp
DateTime? idopont = null;
```

Ez azt jelenti, hogy az időpont **nincs megadva**.

Ugyanez:

```csharp
DateOnly? datum = null;
TimeOnly? ido = null;
```

Ez különösen hasznos adatbázisokból származó adatoknál.

---

# 20. Melyik típust mikor használjuk?

| Típus            | Mire használjuk?              |
| ---------------- | ----------------------------- |
| `DateTime`       | dátum + időpont               |
| `DateOnly`       | csak dátum                    |
| `TimeOnly`       | csak időpont                  |
| `TimeSpan`       | időtartam                     |
| `DateTimeOffset` | dátum + időpont + UTC-eltolás |

Egy egyszerű alkalmazásban gyakran elegendő a:

```text
DateTime
TimeSpan
```

összeállítás.

Modern .NET alkalmazásokban azonban érdemes mindig azt a típust választani, amely pontosan kifejezi, hogy **dátumról, időpontról, időtartamról vagy időzóna-eltolással rendelkező időpontról** van-e szó.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Aktuális időpont

Készíts programot, amely kiírja:

- az aktuális helyi dátumot és időpontot;
- az aktuális UTC időt;
- az aktuális dátumot időpont nélkül.

---

## 2. Dátum létrehozása

Hozz létre egy `DateTime` objektumot a következő időpontra:

```text
2026. augusztus 20. 15:30
```

Írd ki külön az év, hónap, nap, óra és perc értékét.

---

## 3. Dátum hozzáadása

Hozz létre egy `DateTime` értéket.

Számítsd ki:

- a következő napot;
- az egy héttel későbbi dátumot;
- a következő hónapot;
- az egy évvel későbbi dátumot.

---

## 4. Két időpont különbsége

Hozz létre két `DateTime` értéket.

Számítsd ki a két időpont között eltelt időt `TimeSpan` segítségével.

Írd ki:

- napokban;
- órákban;
- percekben.

---

## 5. Munkaidő kiszámítása

Egy dolgozó munkakezdése:

```text
08:00
```

A munkavégzés vége:

```text
16:30
```

`DateTime` vagy megfelelő időkezelési típus segítségével számítsd ki a munkával töltött időt.

---

## 6. `DateOnly` használata

Hozz létre egy `DateOnly` változót egy személy születési dátumának tárolására.

Írd ki a dátumot, majd próbáld meg lekérni belőle az évet, hónapot és napot.

---

## 7. `TimeOnly` használata

Hozz létre két `TimeOnly` értéket:

```text
08:00
16:30
```

Vizsgáld meg, melyik időpont a korábbi.

---

## 8. `DateTimeOffset`

Hozz létre egy `DateTimeOffset` értéket.

Írd ki:

- a dátumot;
- az időpontot;
- az UTC-eltolást.

---

## 9. Dátum beolvasása

Kérj be a felhasználótól egy dátumot szövegként.

A `DateTime.TryParse()` segítségével ellenőrizd, hogy helyes dátumot adott-e meg.

Helyes dátum esetén írd ki a dátumot, hibás adat esetén jeleníts meg hibaüzenetet.

---

## 10. Következő időpont kiszámítása

Kérd be a felhasználótól egy esemény dátumát és időpontját.

Számítsd ki, hogy az esemény hány nap, óra és perc múlva következik be az aktuális időponthoz képest.

Kezeld azt az esetet is, amikor az esemény már elmúlt.
