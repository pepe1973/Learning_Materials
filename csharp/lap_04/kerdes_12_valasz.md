# Mit lehet tudni a `while vezérlési szerkezetről` `C#` esetén?

# A `while` vezérlési szerkezet C#-ban

A `while` egy **ciklusszerkezet**, amely egy adott utasítássorozatot **mindaddig ismétel, amíg egy feltétel igaz**.

Alapvetően akkor használjuk, amikor **nem feltétlenül tudjuk előre, hányszor kell lefutnia a ciklusnak**, hanem egy feltételtől függ, hogy mikor fejeződjön be.

---

## 1. A `while` alapvető felépítése

Szintaxisa:

```csharp
while (feltétel)
{
    // végrehajtandó utasítások
}
```

Például:

```csharp
int i = 1;

while (i <= 5)
{
    Console.WriteLine(i);
    i++;
}
```

Eredmény:

```text
1
2
3
4
5
```

A ciklus addig fut, amíg:

```csharp
i <= 5
```

igaz.

---

## 2. Hogyan működik?

A `while` ciklus működésének sorrendje:

```text
        ┌──────────────┐
        │   feltétel   │
        └──────┬───────┘
               │
          igaz │ │ hamis
               │ └──────────► ciklus vége
               ▼
       ┌────────────────┐
       │ ciklustörzs    │
       └───────┬────────┘
               │
               └──────────► feltétel újra
```

Fontos:

> A `while` **minden iteráció előtt** megvizsgálja a feltételt.

---

## 3. A ciklus legalább egyszer lefut?

**Nem feltétlenül.**

Mivel a `while` először a feltételt vizsgálja:

```csharp
int i = 10;

while (i < 5)
{
    Console.WriteLine(i);
}
```

ebben az esetben a ciklustörzs **egyszer sem hajtódik végre**, mert:

```text
10 < 5 → hamis
```

Ez fontos különbség a `do...while` ciklushoz képest.

---

# 4. `while` és `do...while`

### `while`

Először feltételt vizsgál:

```csharp
while (feltétel)
{
    // ...
}
```

Ezért akár **0 alkalommal** is lefuthat.

### `do...while`

Először végrehajtja a ciklust, és csak utána vizsgálja a feltételt:

```csharp
do
{
    // ...
}
while (feltétel);
```

Ezért **legalább egyszer** lefut.

---

## 5. Egyszerű számlálás

A `while` használható számlálásra is:

```csharp
int i = 1;

while (i <= 10)
{
    Console.WriteLine(i);
    i++;
}
```

Itt a `for` ciklus is természetes választás lenne:

```csharp
for (int i = 1; i <= 10; i++)
{
    Console.WriteLine(i);
}
```

A `while` azonban akkor válik igazán hasznossá, amikor az ismétlések száma nem előre meghatározott.

---

# 6. Felhasználói bevitel kezelése

A `while` egyik tipikus alkalmazása a felhasználói adatbevitel.

Például:

```csharp
string? jelszo = "";

while (jelszo != "titok")
{
    Console.Write("Jelszó: ");
    jelszo = Console.ReadLine();
}

Console.WriteLine("Sikeres bejelentkezés!");
```

A program addig kér újabb jelszót, amíg a felhasználó nem adja meg a megfelelő értéket.

---

# 7. A ciklus vezérlőváltozója

Gyakran használunk egy változót, amelynek értéke befolyásolja a ciklus működését.

```csharp
int szam = 1;

while (szam <= 5)
{
    Console.WriteLine(szam);
    szam++;
}
```

A `szam` a ciklus vezérlésében vesz részt.

Ha elfelejtjük módosítani:

```csharp
int szam = 1;

while (szam <= 5)
{
    Console.WriteLine(szam);
}
```

akkor a feltétel mindig igaz marad.

---

# 8. Végtelen ciklus

Ha a `while` feltétele folyamatosan igaz, **végtelen ciklus** jön létre.

```csharp
while (true)
{
    Console.WriteLine("Fut...");
}
```

Ez a ciklus önmagától nem fejeződik be.

Végtelen ciklus például akkor is létrejöhet, ha megfeledkezünk a vezérlőváltozó módosításáról:

```csharp
int i = 0;

while (i < 10)
{
    Console.WriteLine(i);
}
```

Itt `i` soha nem változik meg.

---

# 9. `break` használata

A `break` segítségével bármikor kiléphetünk a ciklusból.

```csharp
int i = 1;

while (i <= 10)
{
    if (i == 6)
    {
        break;
    }

    Console.WriteLine(i);
    i++;
}
```

Eredmény:

```text
1
2
3
4
5
```

A `break` teljesen megszakítja a ciklust.

---

# 10. Végtelen ciklus és `break`

A `while (true)` gyakran használható olyan esetben, amikor a kilépési feltételt a ciklus belsejében kezeljük.

```csharp
while (true)
{
    Console.Write("Írj be valamit: ");
    string? szoveg = Console.ReadLine();

    if (szoveg == "exit")
    {
        break;
    }

    Console.WriteLine($"Ezt írtad: {szoveg}");
}
```

A ciklus addig működik, amíg a felhasználó be nem írja:

```text
exit
```

---

# 11. `continue` használata

A `continue` kihagyja az aktuális iteráció hátralévő részét, majd a program visszatér a `while` feltételének vizsgálatához.

```csharp
int i = 0;

while (i < 10)
{
    i++;

    if (i == 5)
    {
        continue;
    }

    Console.WriteLine(i);
}
```

Eredmény:

```text
1
2
3
4
6
7
8
9
10
```

Az `5` kimarad.

### Fontos!

`while` esetén különösen figyelni kell arra, hogy a `continue` előtt megtörténjen a vezérlőváltozó megfelelő módosítása.

Például ez problémás lehet:

```csharp
int i = 0;

while (i < 10)
{
    if (i == 5)
    {
        continue;
    }

    i++;
}
```

Amikor `i` értéke `5`, a `continue` miatt az `i++` nem hajtódik végre, így a ciklus végtelenné válhat.

---

# 12. `while` és feltételes szerkezet

A `while` ciklusban természetesen használhatunk `if` szerkezetet is.

```csharp
int i = 1;

while (i <= 20)
{
    if (i % 2 == 0)
    {
        Console.WriteLine(i);
    }

    i++;
}
```

Ez a páros számokat írja ki `1` és `20` között.

---

# 13. Összegzés `while` ciklussal

Az `1–100` közötti számok összegét is kiszámíthatjuk:

```csharp
int i = 1;
int osszeg = 0;

while (i <= 100)
{
    osszeg += i;
    i++;
}

Console.WriteLine(osszeg);
```

A ciklus minden körben hozzáadja az aktuális értéket az `osszeg` változóhoz.

---

# 14. Adatbevitel addig, amíg...

A `while` egyik legfontosabb felhasználási módja:

> **„Addig csináld, amíg a felhasználó megfelelő adatot nem ad.”**

Például csak pozitív szám elfogadása:

```csharp
int szam = 0;

while (szam <= 0)
{
    Console.Write("Adj meg egy pozitív számot: ");
    int.TryParse(Console.ReadLine(), out szam);
}

Console.WriteLine($"A megadott szám: {szam}");
```

---

# 15. `TryParse` és `while`

A `while` és a `TryParse` nagyon jól használható együtt.

Például:

```csharp
int szam;

while (!int.TryParse(Console.ReadLine(), out szam))
{
    Console.WriteLine("Hibás adat! Próbáld újra:");
}

Console.WriteLine($"A szám: {szam}");
```

A ciklus addig kér új adatot, amíg a felhasználó valóban egész számot nem ad meg.

Ez egy nagyon gyakori C#-os programozási minta.

---

# 16. Tömb bejárása `while` segítségével

A `while` tömbök feldolgozására is alkalmas:

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

int i = 0;

while (i < szamok.Length)
{
    Console.WriteLine(szamok[i]);
    i++;
}
```

Itt nekünk kell gondoskodnunk:

- az index kezdeti értékéről;
- a feltételről;
- az index növeléséről.

Ezért tömbbejárásnál sok esetben egyszerűbb a `foreach`.

---

# 17. `for` és `while` összehasonlítása

A következő két kód ugyanazt az eredményt adja:

### `for`

```csharp
for (int i = 0; i < 10; i++)
{
    Console.WriteLine(i);
}
```

### `while`

```csharp
int i = 0;

while (i < 10)
{
    Console.WriteLine(i);
    i++;
}
```

A `for` esetén a ciklushoz tartozó három fontos elem:

```text
kezdőérték
feltétel
léptetés
```

egy helyen található.

A `while` esetén ezek különállnak.

---

# 18. Mikor használjunk `while` ciklust?

A `while` különösen jó választás, ha az ismétlések száma **nem ismert előre**.

Például:

```text
Kérj be adatot addig,
amíg az megfelelő nem lesz.
```

vagy:

```text
Olvasd az adatokat addig,
amíg nincs több adat.
```

vagy:

```text
Futtasd a programot addig,
amíg a felhasználó ki nem lép.
```

---

# 19. Mikor használjunk inkább `for` ciklust?

Ha pontosan vagy jól meghatározhatóan tudjuk, hogy hányszor kell ismételni valamit, gyakran a `for` a jobb választás.

Például:

```csharp
for (int i = 0; i < 100; i++)
{
    Console.WriteLine(i);
}
```

Itt egyértelmű, hogy 100 iterációt szeretnénk.

Ezzel szemben:

```csharp
while (jelszo != "titok")
{
    // ...
}
```

nem tudjuk előre, hogy hány alkalommal kell majd lefuttatni a ciklust.

---

# 20. A `while` és `foreach` különbsége

A `foreach` elsősorban egy kollekció elemeinek bejárására szolgál:

```csharp
foreach (int szam in szamok)
{
    Console.WriteLine(szam);
}
```

A `while` ezzel szemben általánosabb feltételes ismétlést biztosít:

```csharp
while (feltetel)
{
    // ...
}
```

Ezért például felhasználói adatbevitelhez a `while` természetesebb.

---

# 21. A `while` és a `do...while` legfontosabb különbsége

### `while`

```csharp
while (feltetel)
{
    // ...
}
```

A feltétel **előbb** kerül ellenőrzésre.

Ezért:

```text
0 vagy több alkalommal
```

futhat le.

### `do...while`

```csharp
do
{
    // ...
}
while (feltetel);
```

A feltétel **utólag** kerül ellenőrzésre.

Ezért:

```text
legalább 1 alkalommal
```

fut le.

---

# 22. Tipikus hibák

### 1. Elfelejtjük módosítani a vezérlőváltozót

```csharp
int i = 0;

while (i < 10)
{
    Console.WriteLine(i);
}
```

→ végtelen ciklus.

### 2. Rossz feltételt írunk

```csharp
while (i > 10)
```

amikor valójában:

```csharp
i < 10
```

kellene.

### 3. Hibás `continue` használat

A `continue` miatt előfordulhat, hogy a vezérlőváltozó módosítása kimarad.

### 4. Véletlenül mindig igaz feltétel

```csharp
while (true)
{
    // ...
}
```

Ez önmagában végtelen ciklus.

---

# 23. A `while` általános mintái

### Számlálás

```csharp
int i = 0;

while (i < 10)
{
    // ...
    i++;
}
```

### Adatbekérés

```csharp
while (!adatMegfelelo)
{
    // adat bekérése
}
```

### Kilépés `break` segítségével

```csharp
while (true)
{
    // ...

    if (kilepes)
    {
        break;
    }
}
```

### Kollekció index alapú bejárása

```csharp
int i = 0;

while (i < tomb.Length)
{
    // tomb[i]
    i++;
}
```

---

# Összefoglalás

A `while` egy olyan ciklus, amely:

> **addig hajtja végre a ciklustörzset, amíg a megadott feltétel igaz.**

Alapformája:

```csharp
while (feltétel)
{
    // utasítások
}
```

Legfontosabb jellemzői:

- a feltételt **a ciklus elején** vizsgálja;
- akár **egyszer sem** futhat le;
- nem szükséges előre tudni az iterációk számát;
- használható `break` és `continue` utasításokkal;
- gyakori felhasználási területe a felhasználói adatbevitel;
- tömbök és egyéb kollekciók feldolgozására is használható;
- a `do...while` ciklustól abban különbözik, hogy a `while` először vizsgálja a feltételt.

**Egyszerűen megjegyezve:**

```text
while → "amíg ez igaz, ismételd"
```

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Számok kiírása

`while` ciklus segítségével írd ki az `1–10` közötti egész számokat.

---

## 2. Visszaszámlálás

Készíts programot, amely `while` ciklussal `10`-től `1`-ig visszaszámol.

A végén írja ki:

```text
Indulás!
```

---

## 3. Páros számok

Írd ki `while` ciklussal az `1–100` közötti páros számokat.

---

## 4. Összegzés

Számítsd ki `while` segítségével az `1–100` közötti egész számok összegét.

---

## 5. Szorzótábla

Kérj be egy egész számot.

`while` ciklussal írd ki a szám `1–10` közötti szorzótábláját.

---

## 6. Pozitív szám bekérése

Kérj be egy egész számot.

Addig kérd újra, amíg a felhasználó pozitív számot nem ad meg.

---

## 7. Jelszó

Készíts programot, amely jelszót kér a felhasználótól.

Addig kérdezze újra, amíg a megfelelő jelszót meg nem adja.

A helyes jelszó legyen:

```text
titok123
```

---

## 8. `TryParse` használata

Kérj be egy egész számot.

A `TryParse` segítségével ellenőrizd, hogy valóban egész számot adott-e meg a felhasználó.

Hibás bevitel esetén kérd újra az adatot.

---

## 9. Tartomány ellenőrzése

Kérj be egy `1–100` közötti egész számot.

Addig kérd újra, amíg a megadott érték nem esik ebbe a tartományba.

---

## 10. Számok összeadása

Kérj be a felhasználótól egymás után egész számokat.

A bevitel addig folytatódjon, amíg a felhasználó `0`-t nem ad meg.

A program a végén írja ki a megadott számok összegét.

A `0` ne számítson bele az összegbe.

---

## 11. Pozitív és negatív számok

Kérj be egymás után egész számokat.

A bevitel `0` esetén fejeződjön be.

A program számolja meg külön:

- a pozitív számokat;
- a negatív számokat.

---

## 12. Legnagyobb szám keresése

Kérj be egymás után egész számokat.

A `0` jelentse a bevitel végét.

A program határozza meg a megadott számok közül a legnagyobbat.

---

## 13. Találd ki a számot!

A program tartson nyilván egy előre meghatározott titkos számot.

A felhasználónak addig kell tippelnie, amíg el nem találja.

Minden sikertelen próbálkozás után jelezd:

- túl nagy a tipp;
- túl kicsi a tipp.

---

## 14. Menüvezérelt program

Készíts egyszerű konzolos menüt:

```text
1 - Üdvözlés
2 - Aktuális dátum
3 - Kilépés
```

A program `while` ciklusban működjön, és addig jelenítse meg a menüt, amíg a felhasználó a `3`-as lehetőséget nem választja.

---

## 15. Faktoriális

Kérj be egy pozitív egész számot.

`while` ciklus segítségével számítsd ki a faktoriálisát.

Például:

```text
5! = 120
```

---

## 16. Számjegyek száma

Kérj be egy pozitív egész számot.

`while` segítségével határozd meg, hány számjegyből áll.

Például:

```text
12345 → 5 számjegy
```

---

## 17. Számjegyek összege

Kérj be egy pozitív egész számot.

`while` segítségével számítsd ki a számjegyeinek összegét.

Például:

```text
1234 → 10
```

---

## 18. Szöveg karaktereinek feldolgozása

Kérj be egy szöveget.

`while` ciklussal járd be a karaktereit, és számold meg:

- hány betű;
- hány számjegy;
- hány szóköz

található benne.

---

## 19. Tömb bejárása

Hozz létre egy egész számokat tartalmazó tömböt.

`while` ciklussal járd be a tömböt, és írd ki az elemeket.

Számold meg közben azt is, hogy hány páros elem található a tömbben.

---

## 20. Komplex feladat – menü és adatok

Készíts egy egyszerű konzolos programot, amely `while` ciklussal működő menüt tartalmaz:

```text
1 - Szám hozzáadása
2 - Számok kiírása
3 - Összeg
4 - Átlag
5 - Legnagyobb szám
6 - Kilépés
```

A programban a felhasználó egymás után számokat adhasson hozzá egy kollekcióhoz.

A menü addig jelenjen meg, amíg a felhasználó a `6`-os lehetőséget nem választja.

A program kezelje a hibás felhasználói bevitelt is.
