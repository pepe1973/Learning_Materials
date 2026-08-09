# Mire jó a `TryParse` függvény?

# A `TryParse()` metódus szerepe C#-ban

A `TryParse()` metódusok arra szolgálnak, hogy egy **szöveges értéket megpróbáljunk egy adott adattípussá alakítani**, miközben a hibás bemenetet **kivétel (exception) létrehozása nélkül** tudjuk kezelni.

Ez különösen hasznos, amikor a felhasználótól kapunk adatot, mert nem tudhatjuk előre, hogy valóban megfelelő formátumú adatot fog-e megadni.

---

## 1. Miért van szükség `TryParse()`-ra?

Tegyük fel, hogy a felhasználótól egy számot kérünk be:

```csharp
Console.Write("Adj meg egy számot: ");
string szoveg = Console.ReadLine();

int szam = int.Parse(szoveg);
```

Ha a felhasználó ezt írja be:

```text
abc
```

akkor az `int.Parse()` kivételt fog okozni.

A `TryParse()` ezzel szemben:

```csharp
bool sikerult = int.TryParse(szoveg, out int szam);
```

nem dob kivételt a sikertelen átalakítás miatt.

---

# 2. A `TryParse()` működése

A metódus két fontos dolgot csinál:

1. megpróbálja átalakítani a szöveget;
2. `true` vagy `false` értékkel jelzi, hogy sikerült-e.

Például:

```csharp
string szoveg = "123";

bool sikerult = int.TryParse(
    szoveg,
    out int szam
);
```

Ebben az esetben:

```text
sikerult → true
szam     → 123
```

Ha viszont:

```csharp
string szoveg = "abc";

bool sikerult = int.TryParse(
    szoveg,
    out int szam
);
```

akkor:

```text
sikerult → false
```

A `szam` értékére sikertelen próbálkozás esetén nem érdemes építeni.

---

# 3. Az `out` paraméter szerepe

A `TryParse()` egyik fontos része az `out` paraméter.

Például:

```csharp
int.TryParse(szoveg, out int szam);
```

A `TryParse()` két eredményt ad vissza:

```text
                 TryParse()
                    │
          ┌─────────┴─────────┐
          ↓                   ↓
      true/false          átalakított érték
      visszatérési         out paraméter
        érték
```

A `true` vagy `false` a metódus visszatérési értéke.

A ténylegesen átalakított értéket pedig az `out` változó kapja meg.

---

# 4. A leggyakoribb használat

A `TryParse()`-t általában `if` feltételben használjuk:

```csharp
Console.Write("Adj meg egy egész számot: ");

string szoveg = Console.ReadLine();

if (int.TryParse(szoveg, out int szam))
{
    Console.WriteLine($"A megadott szám: {szam}");
}
else
{
    Console.WriteLine("Nem érvényes egész szám.");
}
```

Ha a felhasználó ezt írja be:

```text
125
```

akkor:

```text
A megadott szám: 125
```

Ha ezt:

```text
alma
```

akkor:

```text
Nem érvényes egész szám.
```

---

# 5. `Parse()` és `TryParse()` különbsége

Ez egy fontos különbség.

### `Parse()`

```csharp
int szam = int.Parse(szoveg);
```

Ha az átalakítás nem sikerül, kivétel keletkezik.

### `TryParse()`

```csharp
bool siker = int.TryParse(
    szoveg,
    out int szam
);
```

Ha az átalakítás nem sikerül, egyszerűen:

```text
false
```

értéket kapunk.

| Tulajdonság                  | `Parse()`        | `TryParse()`    |
| ---------------------------- | ---------------- | --------------- |
| Átalakítja a szöveget        | igen             | igen            |
| Hibás bemenet esetén kivétel | igen             | nem             |
| `true/false` eredmény        | nem              | igen            |
| `out` paraméter              | nem              | igen            |
| Felhasználói bemenethez      | kevésbé alkalmas | nagyon alkalmas |

---

# 6. `Convert` és `TryParse`

A `Convert` osztály is képes konverzióra:

```csharp
int szam = Convert.ToInt32(szoveg);
```

De hibás bemenet esetén ez is kivételt okozhat.

Ezért felhasználói bemenet ellenőrzésénél gyakran jobb:

```csharp
int.TryParse(szoveg, out int szam)
```

---

# 7. Nem csak `int` esetén használható

A `TryParse()` nem kizárólag egész számokra használható.

### `double`

```csharp
double.TryParse(
    szoveg,
    out double ertek
);
```

### `decimal`

```csharp
decimal.TryParse(
    szoveg,
    out decimal ar
);
```

### `bool`

```csharp
bool.TryParse(
    szoveg,
    out bool eredmeny
);
```

### `DateTime`

```csharp
DateTime.TryParse(
    szoveg,
    out DateTime datum
);
```

---

# 8. `DateTime.TryParse()`

A dátumok feldolgozásánál is nagyon hasznos.

```csharp
Console.Write("Adj meg egy dátumot: ");

string szoveg = Console.ReadLine();

if (DateTime.TryParse(szoveg, out DateTime datum))
{
    Console.WriteLine($"A dátum: {datum}");
}
else
{
    Console.WriteLine("Hibás dátum.");
}
```

Ha például:

```text
2026.08.20
```

értéket adunk meg, akkor sikeres lehet az átalakítás.

Hibás bemenet esetén pedig:

```text
Hibás dátum.
```

jelenik meg.

---

# 9. `TryParse()` ciklussal

A `TryParse()` különösen jól használható akkor, ha addig akarjuk kérni az adatot, amíg a felhasználó helyes értéket nem ad meg.

```csharp
int szam;

while (true)
{
    Console.Write("Adj meg egy számot: ");

    if (int.TryParse(Console.ReadLine(), out szam))
    {
        break;
    }

    Console.WriteLine("Hibás érték!");
}

Console.WriteLine($"A szám: {szam}");
```

Itt a program addig kérdez, amíg a felhasználó nem ad meg érvényes egész számot.

---

# 10. Miért jobb a felhasználói bemenethez?

A felhasználó által megadott adatot mindig érdemes **bizonytalannak tekinteni**.

Például:

```text
123
```

érvényes egész szám.

De:

```text
abc
12.5
12a
üres szöveg
```

nem feltétlenül alakítható `int` típussá.

A `TryParse()` lehetővé teszi, hogy ezt kulturáltan kezeljük:

```csharp
if (int.TryParse(szoveg, out int szam))
{
    // helyes adat
}
else
{
    // hibás adat
}
```

---

# 11. A `TryParse()` általános mintája

A használatának tipikus szerkezete:

```csharp
if (Típus.TryParse(szöveg, out Típus változó))
{
    // sikeres átalakítás
}
else
{
    // sikertelen átalakítás
}
```

Például:

```csharp
if (double.TryParse(szoveg, out double szam))
{
    Console.WriteLine(szam);
}
else
{
    Console.WriteLine("Hibás szám.");
}
```

---

# 12. Fontos: a `TryParse()` nem „kivételkezelés”

A `TryParse()` használata nem ugyanaz, mint a `try-catch`.

A `try-catch` segítségével kivételeket kezelünk:

```csharp
try
{
    int szam = int.Parse(szoveg);
}
catch
{
    Console.WriteLine("Hibás érték.");
}
```

A `TryParse()` viszont eleve úgy van megtervezve, hogy **sikertelen konverzió esetén ne kivétellel jelezze a hibát**:

```csharp
if (int.TryParse(szoveg, out int szam))
{
    // siker
}
else
{
    // sikertelen konverzió
}
```

Ezért egyszerű adatellenőrzésnél általában a `TryParse()` a célszerűbb.

---

# 13. Összefoglalás

A `TryParse()` tehát egy **biztonságos konverziós mechanizmus**.

Feladata:

> Megpróbál egy szöveges értéket egy adott adattípussá alakítani, és `true`/`false` értékkel jelzi, hogy sikerült-e.

Például:

```csharp
if (int.TryParse("123", out int szam))
{
    Console.WriteLine(szam);
}
```

A lényeg:

```text
"123"
  │
  ▼
TryParse()
  │
  ├── siker → true + 123
  │
  └── hiba  → false
```

**Felhasználói bemenet feldolgozásakor a `TryParse()` az egyik legfontosabb eszköz az adatok ellenőrzésére.**

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egész szám ellenőrzése

Kérj be a felhasználótól egy egész számot.

A `TryParse()` segítségével ellenőrizd, hogy valóban egész számot adott-e meg.

---

## 2. Hibás bemenet kezelése

Kérj be egy egész számot.

Ha a felhasználó hibás értéket ad meg, írj ki egy hibaüzenetet.

Ha helyes értéket ad meg, írd ki a szám kétszeresét.

---

## 3. Pozitív egész szám

Kérj be egy egész számot.

A program csak akkor fogadja el, ha a szám pozitív.

Használd együtt a `TryParse()` metódust és egy feltételt.

---

## 4. `double.TryParse()`

Kérj be egy lebegőpontos számot.

A `double.TryParse()` segítségével ellenőrizd a bemenetet.

Siker esetén írd ki a szám négyzetét.

---

## 5. `decimal.TryParse()`

Kérj be egy termékárat.

A `decimal.TryParse()` segítségével ellenőrizd, hogy az ár helyes szám-e.

Ha igen, számítsd ki a 27%-os ÁFÁ-val növelt árat.

---

## 6. `DateTime.TryParse()`

Kérj be a felhasználótól egy dátumot.

A `DateTime.TryParse()` segítségével ellenőrizd a dátum helyességét.

Helyes dátum esetén írd ki:

- az évet;
- a hónapot;
- a napot.

---

## 7. Ismételt bekérés

Írj programot, amely addig kér be egy egész számot, amíg a felhasználó érvényes egész számot nem ad meg.

A megoldáshoz használj `while` ciklust és `int.TryParse()` metódust.

---

## 8. Három szám bekérése

Kérj be három egész számot.

Mindhárom esetben ellenőrizd `TryParse()` segítségével, hogy helyes-e a bemenet.

Csak akkor számítsd ki az átlagukat, ha mindhárom érték helyes.

---

## 9. Menü választása

Készíts egy egyszerű menüt:

```text
1 - Új adat
2 - Adatok listázása
3 - Kilépés
```

A felhasználó egy számot adjon meg.

A `TryParse()` segítségével ellenőrizd a választást, és hibás adat esetén jeleníts meg hibaüzenetet.

---

## 10. Komplex bemenet-ellenőrzés

Készíts programot, amely bekéri egy személy:

- életkorát;
- magasságát;
- születési dátumát.

Használd:

```text
int.TryParse()
double.TryParse()
DateTime.TryParse()
```

A program csak akkor folytassa a feldolgozást, ha mindhárom adat érvényes.

Ezután jelenítse meg a megadott adatokat.
