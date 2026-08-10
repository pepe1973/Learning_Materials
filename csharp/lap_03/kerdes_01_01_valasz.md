# Mit értünk `C#` esetén `változók` alatt?

Rendben. Az előző magyarázatot kibővítem, és a végén külön részben adok **10 gyakorlófeladatot megoldás nélkül**.

# C# változók

C# esetén a **változó** egy névvel ellátott tároló, amelyben a program adatot tárolhat. A változónak van egy **típusa**, **neve** és **aktuális értéke**.

Például:

```csharp
int eletkor = 25;
```

Ebben:

```text
int       → adattípus
eletkor   → változó neve
25        → kezdeti érték
```

A változó értéke a program futása során megváltoztatható:

```csharp
int eletkor = 25;

eletkor = 26;

Console.WriteLine(eletkor);
```

Eredmény:

```text
26
```

---

## 1. Változó deklarálása

A változó létrehozását **deklarációnak** nevezzük:

```csharp
int eletkor;
```

Ezzel létrehoztuk az `eletkor` nevű `int` típusú változót.

Ezután értéket adhatunk neki:

```csharp
eletkor = 25;
```

A két lépés összevonható:

```csharp
int eletkor = 25;
```

Ilyenkor a változó deklarációja és inicializálása egyszerre történik.

---

## 2. Gyakran használt adattípusok

A változók különböző típusú adatokat tárolhatnak.

```csharp
int eletkor = 25;
double atlag = 4.75;
decimal ar = 1299.99m;
bool aktiv = true;
char betu = 'A';
string nev = "Péter";
```

| Típus     | Példa      | Jelentése                    |
| --------- | ---------- | ---------------------------- |
| `int`     | `25`       | egész szám                   |
| `long`    | `1000000`  | nagy egész szám              |
| `double`  | `4.75`     | lebegőpontos szám            |
| `decimal` | `1299.99m` | nagy pontosságú tizedes szám |
| `bool`    | `true`     | igaz/hamis                   |
| `char`    | `'A'`      | egyetlen karakter            |
| `string`  | `"Péter"`  | szöveg                       |

---

## 3. A változó értékének módosítása

A változó értékét az `=` operátorral módosíthatjuk:

```csharp
int pontszam = 10;

pontszam = 20;
pontszam = 35;
```

A végén:

```text
pontszam = 35
```

Az előző értékeket felülírjuk.

---

## 4. Változók használata számításokban

A változókat kifejezésekben is használhatjuk:

```csharp
int a = 10;
int b = 20;

int osszeg = a + b;

Console.WriteLine(osszeg);
```

Eredmény:

```text
30
```

Más műveleteket is végezhetünk:

```csharp
int a = 20;
int b = 6;

Console.WriteLine(a + b); // 26
Console.WriteLine(a - b); // 14
Console.WriteLine(a * b); // 120
Console.WriteLine(a / b); // 3
Console.WriteLine(a % b); // 2
```

A `%` a **maradékos osztás**, vagyis modulo operátor.

---

## 5. A `var` kulcsszó

C#-ban használhatjuk a `var` kulcsszót is:

```csharp
var nev = "Péter";
var eletkor = 25;
var atlag = 4.75;
```

A fordító az inicializáló érték alapján meghatározza a típust:

```text
var nev = "Péter";
       ↓
    string

var eletkor = 25;
       ↓
      int

var atlag = 4.75;
       ↓
    double
```

A `var` használata **nem jelenti azt, hogy a változónak nincs típusa**.

Például:

```csharp
var eletkor = 25;
eletkor = "Péter"; // HIBA
```

Az `eletkor` típusa `int` maradt.

---

## 6. Konstansok

A változókkal ellentétben a **konstans értéke nem módosítható**.

```csharp
const double PI = 3.14159;
```

Ezután nem írhatjuk:

```csharp
PI = 3.14; // HIBA
```

A különbség:

```text
Változó:
int kor = 25;
kor = 26;       ✓

Konstans:
const int MAX = 100;
MAX = 200;      ✗
```

---

## 7. Változók bekérése a felhasználótól

A `Console.ReadLine()` segítségével szöveget olvashatunk be:

```csharp
Console.Write("Mi a neved? ");

string? nev = Console.ReadLine();

Console.WriteLine($"Szia, {nev}!");
```

Ha számot szeretnénk bekérni, a beolvasott szöveget át kell alakítani:

```csharp
Console.Write("Hány éves vagy? ");

int eletkor = int.Parse(Console.ReadLine()!);

Console.WriteLine($"Te {eletkor} éves vagy.");
```

---

## 8. Változók és szöveg összekapcsolása

A változókat string interpolációval is beilleszthetjük egy szövegbe:

```csharp
string nev = "Péter";
int eletkor = 25;

Console.WriteLine($"A nevem {nev}, és {eletkor} éves vagyok.");
```

Eredmény:

```text
A nevem Péter, és 25 éves vagyok.
```

A `$` jelzi, hogy interpolált stringet használunk.

---

## 9. Változók és logikai értékek

A `bool` típus két értéket vehet fel:

```csharp
true
false
```

Például:

```csharp
bool felnott = true;
bool aktiv = false;
```

Gyakran feltételekben használjuk:

```csharp
int eletkor = 20;

if (eletkor >= 18)
{
    Console.WriteLine("Felnőtt.");
}
```

---

## 10. Értékadás és összehasonlítás

Fontos különbség:

```csharp
=
```

és:

```csharp
==
```

Az `=` értékadás:

```csharp
int kor = 25;
```

A `==` összehasonlítás:

```csharp
if (kor == 25)
{
    Console.WriteLine("A kor 25.");
}
```

Tehát:

```text
=   → értékadás
==  → egyenlőség vizsgálata
```

---

## 11. Változók hatóköre

A változó csak azon a területen használható, ahol érvényes.

Például:

```csharp
int a = 10;

if (a > 5)
{
    int b = 20;

    Console.WriteLine(b);
}
```

A `b` változó az `if` blokkon kívül már nem használható:

```csharp
Console.WriteLine(b); // HIBA
```

Ezt a változó **hatókörének (scope)** nevezzük.

---

## 12. Érték típusú és referencia típusú változók

C#-ban alapvetően megkülönböztetünk **érték típusokat** és **referencia típusokat**.

Érték típus például:

```csharp
int a = 10;
int b = a;

b = 20;
```

Ekkor:

```text
a → 10
b → 20
```

A `b` módosítása nem módosítja `a` értékét.

Referencia típusnál viszont egy objektumra való hivatkozásról van szó:

```csharp
Person p1 = new Person();
Person p2 = p1;
```

Ilyenkor `p1` és `p2` ugyanarra az objektumra hivatkozhat.

Ez a téma az **osztályok és objektumok** tanulásakor válik részletesen fontossá.

---

# Gyakorlófeladatok – megoldás nélkül

Az alábbi feladatokat érdemes **önállóan megoldani**, lehetőleg először segítség nélkül.

### 1. Alapvető változók

Hozz létre három változót:

- egy nevet;
- egy életkort;
- egy magasságot.

Írd ki mindhárom értékét a konzolra.

---

### 2. Matematikai műveletek

Hozz létre két egész számot tároló változót.

Számítsd ki és írd ki:

- az összegüket;
- a különbségüket;
- a szorzatukat;
- az egész osztás eredményét;
- az osztási maradékot.

---

### 3. Téglalap

Hozz létre egy `szelesseg` és egy `magassag` változót.

Számítsd ki:

- a téglalap területét;
- a téglalap kerületét.

Az eredményeket írd ki a konzolra.

---

### 4. Celsius → Fahrenheit

Hozz létre egy `celsius` nevű változót.

A következő képlet segítségével számítsd ki a Fahrenheit értéket:

```text
F = C × 9 / 5 + 32
```

Írd ki mindkét értéket.

---

### 5. Felhasználó adatainak bekérése

Kérd be a felhasználó:

- nevét;
- életkorát;
- lakóhelyét.

Ezután jelenítsd meg egy mondatban:

```text
Péter 25 éves és Szegeden lakik.
```

A konkrét adatok természetesen a felhasználó által megadott értékek legyenek.

---

### 6. Átlag számítása

Hozz létre három változót három osztályzattal.

Számítsd ki a három jegy átlagát, majd írd ki két tizedesjeggyel.

Például:

```text
Jegyek: 4, 5, 3
Átlag: 4,00
```

---

### 7. Változó értékének módosítása

Hozz létre egy `pontszam` nevű változót `100` kezdőértékkel.

Ezután:

1. adj hozzá 50 pontot;
2. vonj le 30 pontot;
3. szorozd meg kettővel.

Minden lépés után írd ki a változó aktuális értékét.

---

### 8. Egész és tizedes szám

Hozz létre:

```text
int
double
decimal
```

típusú változókat.

Adj mindegyiknek megfelelő értéket, majd írd ki az értékeket és próbáld meg megfigyelni a három típus közötti különbséget.

---

### 9. `var` használata

Hozz létre `var` segítségével:

- egy egész számot;
- egy tizedes számot;
- egy szöveget;
- egy logikai értéket.

Ezután próbáld meg egy másik típusú értéket hozzárendelni valamelyik változóhoz. Figyeld meg, mi történik fordításkor.

---

### 10. Egyszerű pénztár

Hozz létre három termékárat tároló változót.

Számítsd ki:

1. a három termék összárát;
2. a 27%-os ÁFA összegét;
3. a bruttó végösszeget.

A program végén jelenítsd meg például:

```text
Nettó összeg: 10000 Ft
ÁFA: 2700 Ft
Bruttó összeg: 12700 Ft
```

A feladatokat úgy érdemes megoldani, hogy **minden adatot változókban tárolsz**, és nem közvetlenül az értékeket írod bele a számításokba.
