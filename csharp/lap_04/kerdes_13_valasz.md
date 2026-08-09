# Mit lehet tudni a `do while vezérlési szerkezetről` `C#` esetén?

# A `do...while` vezérlési szerkezet C#-ban

A `do...while` egy **ciklusszerkezet**, amely egy utasítássorozatot ismételten végrehajt, **miközben egy feltétel igaz**.

Legfontosabb tulajdonsága:

> A ciklustörzs **legalább egyszer biztosan végrehajtódik**, mert a feltételt csak a ciklus végén ellenőrzi.

Ez különbözteti meg leginkább a `while` ciklustól.

---

## 1. A `do...while` alapvető felépítése

Szintaxisa:

```csharp
do
{
    // végrehajtandó utasítások
}
while (feltétel);
```

Figyeljünk arra, hogy a `while` után **pontosvessző (`;`)** áll!

Egyszerű példa:

```csharp
int i = 1;

do
{
    Console.WriteLine(i);
    i++;
}
while (i <= 5);
```

Eredmény:

```text
1
2
3
4
5
```

---

# 2. Hogyan működik?

A `do...while` működési sorrendje:

```text
        ┌──────────────────┐
        │ ciklustörzs      │
        └────────┬─────────┘
                 │
                 ▼
        ┌──────────────────┐
        │    feltétel      │
        └────────┬─────────┘
                 │
          ┌──────┴──────┐
        igaz           hamis
          │              │
          │              └──► ciklus vége
          │
          └──────────────► ciklustörzs
```

Tehát:

1. végrehajtja a ciklustörzset;
2. megvizsgálja a feltételt;
3. ha igaz, újra végrehajtja a ciklustörzset;
4. ha hamis, kilép a ciklusból.

---

# 3. A `while` és a `do...while` különbsége

Ez az egyik legfontosabb különbség a két ciklus között.

### `while`

```csharp
while (feltétel)
{
    // utasítások
}
```

A feltétel **először** kerül kiértékelésre.

### `do...while`

```csharp
do
{
    // utasítások
}
while (feltétel);
```

A feltétel **a ciklus után** kerül kiértékelésre.

Ezért:

| Ciklus       | A ciklustörzs minimális végrehajtása |
| ------------ | -----------------------------------: |
| `while`      |                                    0 |
| `do...while` |                                    1 |

---

# 4. Példa, ahol látható a különbség

Nézzük ugyanazt a feltételt.

### `while`

```csharp
int szam = 10;

while (szam < 5)
{
    Console.WriteLine("Hello");
}
```

A `"Hello"` **egyszer sem** jelenik meg.

Miért?

```text
10 < 5 → hamis
```

A ciklus el sem indul.

### `do...while`

```csharp
int szam = 10;

do
{
    Console.WriteLine("Hello");
}
while (szam < 5);
```

Eredmény:

```text
Hello
```

A ciklus egyszer lefutott, és csak utána derült ki, hogy:

```text
10 < 5 → hamis
```

---

# 5. Mikor használjuk a `do...while` ciklust?

A `do...while` különösen akkor hasznos, amikor **legalább egyszer mindenképpen szeretnénk végrehajtani valamit**.

Tipikus példák:

- menük;
- felhasználói adatbekérés;
- jelszó bekérése;
- szám bekérése egy adott tartományból;
- játékok;
- újrapróbálkozás;
- olyan műveletek, amelyek után döntjük el, hogy folytatjuk-e.

---

# 6. Felhasználói adat bekérése

Például kérjünk be egy számot:

```csharp
int szam;

do
{
    Console.Write("Adj meg egy pozitív számot: ");
    int.TryParse(Console.ReadLine(), out szam);
}
while (szam <= 0);

Console.WriteLine($"A megadott szám: {szam}");
```

Itt a program **legalább egyszer** biztosan bekéri a számot.

Ez a `do...while` egyik leggyakoribb felhasználása.

---

# 7. Tartomány ellenőrzése

Tegyük fel, hogy csak `1–100` közötti számot fogadunk el.

```csharp
int szam;

do
{
    Console.Write("Adj meg egy 1 és 100 közötti számot: ");
    int.TryParse(Console.ReadLine(), out szam);
}
while (szam < 1 || szam > 100);
```

A program addig kér új értéket, amíg a megadott szám nem megfelelő.

---

# 8. `TryParse` használata

A `do...while` és a `TryParse` nagyon jól együtt használható.

```csharp
int szam;

do
{
    Console.Write("Adj meg egy egész számot: ");
}
while (!int.TryParse(Console.ReadLine(), out szam));

Console.WriteLine($"A megadott szám: {szam}");
```

A program:

1. bekéri az adatot;
2. megpróbálja egész számmá alakítani;
3. ha nem sikerül, újra bekéri;
4. ha sikerül, kilép.

---

# 9. Menü készítése `do...while` segítségével

A `do...while` egyik klasszikus felhasználási módja a menürendszer.

```csharp
int valasztas;

do
{
    Console.WriteLine("1 - Új adat");
    Console.WriteLine("2 - Adatok listázása");
    Console.WriteLine("3 - Kilépés");
    Console.Write("Választás: ");

    int.TryParse(Console.ReadLine(), out valasztas);

    switch (valasztas)
    {
        case 1:
            Console.WriteLine("Új adat hozzáadása...");
            break;

        case 2:
            Console.WriteLine("Adatok listázása...");
            break;

        case 3:
            Console.WriteLine("Kilépés...");
            break;

        default:
            Console.WriteLine("Érvénytelen választás!");
            break;
    }

} while (valasztas != 3);
```

Miért jó erre a `do...while`?

Mert a menüt **legalább egyszer meg kell jeleníteni**.

---

# 10. `do...while` és `break`

A `break` segítségével azonnal kiléphetünk a ciklusból.

```csharp
do
{
    Console.Write("Parancs: ");
    string? parancs = Console.ReadLine();

    if (parancs == "exit")
    {
        break;
    }

    Console.WriteLine($"A parancs: {parancs}");

} while (true);
```

Ez egy olyan ciklus, amelyből a `break` segítségével lépünk ki.

---

# 11. `do...while` és `continue`

A `continue` itt is használható.

```csharp
int i = 0;

do
{
    i++;

    if (i == 3)
    {
        continue;
    }

    Console.WriteLine(i);

} while (i < 5);
```

Eredmény:

```text
1
2
4
5
```

A `3` kimarad.

A `do...while` esetén is fontos, hogy a `continue` ne akadályozza meg a ciklusvezérléshez szükséges változók módosítását.

---

# 12. Számok bekérése

Például kérjünk be számokat addig, amíg a felhasználó `0`-t nem ad.

```csharp
int szam;

do
{
    Console.Write("Adj meg egy számot (0 = kilépés): ");
    int.TryParse(Console.ReadLine(), out szam);

    if (szam != 0)
    {
        Console.WriteLine($"A szám: {szam}");
    }

} while (szam != 0);
```

A `0` jelenti a ciklus végét.

---

# 13. Jelszó ellenőrzése

A `do...while` jó választás lehet jelszó bekérésére is.

```csharp
string? jelszo;

do
{
    Console.Write("Jelszó: ");
    jelszo = Console.ReadLine();

} while (jelszo != "titok123");

Console.WriteLine("Sikeres bejelentkezés!");
```

A felhasználónak legalább egyszer meg kell adnia a jelszót.

---

# 14. Újrapróbálkozás

Képzeljünk el egy programot, amelyben egy művelet után megkérdezzük:

> Szeretnéd újra végrehajtani?

```csharp
string? valasz;

do
{
    Console.WriteLine("A művelet végrehajtása...");

    Console.Write("Szeretnéd újra? (i/n): ");
    valasz = Console.ReadLine();

} while (valasz == "i");
```

Ez természetes módja az ismételt végrehajtás megvalósításának.

---

# 15. `do...while` és `switch`

A két vezérlési szerkezet gyakran együtt használható.

```csharp
int valasztas;

do
{
    Console.WriteLine();
    Console.WriteLine("1 - Üdvözlés");
    Console.WriteLine("2 - Dátum");
    Console.WriteLine("3 - Kilépés");

    int.TryParse(Console.ReadLine(), out valasztas);

    switch (valasztas)
    {
        case 1:
            Console.WriteLine("Hello!");
            break;

        case 2:
            Console.WriteLine(DateTime.Now);
            break;

        case 3:
            Console.WriteLine("Viszlát!");
            break;

        default:
            Console.WriteLine("Hibás választás!");
            break;
    }

} while (valasztas != 3);
```

Ez egy nagyon gyakori konzolos programozási minta.

---

# 16. Számlálás `do...while` segítségével

A `do...while` számlálásra is alkalmas:

```csharp
int i = 1;

do
{
    Console.WriteLine(i);
    i++;
}
while (i <= 5);
```

Eredmény:

```text
1
2
3
4
5
```

Ebben az esetben azonban a `for` ciklus általában természetesebb:

```csharp
for (int i = 1; i <= 5; i++)
{
    Console.WriteLine(i);
}
```

---

# 17. Tömb bejárása `do...while` segítségével

Technikailag tömb bejárására is használható:

```csharp
int[] szamok = { 10, 20, 30, 40, 50 };

int i = 0;

do
{
    Console.WriteLine(szamok[i]);
    i++;
}
while (i < szamok.Length);
```

Működik, de erre általában a `foreach` vagy a `for` olvashatóbb.

A `do...while` akkor lenne problémás, ha a tömb üres lehet:

```csharp
int[] szamok = { };
```

Ebben az esetben a ciklus egyszer mindenképpen megpróbálná elérni:

```csharp
szamok[0]
```

ami hibát okozna.

Ez jól mutatja, hogy a `do...while` használatánál mindig figyelembe kell venni:

> **Biztosan végre kell hajtani legalább egyszer a ciklus törzsét?**

---

# 18. Végtelen `do...while` ciklus

Ilyet is létrehozhatunk:

```csharp
do
{
    Console.WriteLine("Fut...");
}
while (true);
```

Ez végtelen ciklus.

Gyakran `break` segítségével használjuk:

```csharp
do
{
    Console.Write("Parancs: ");
    string? parancs = Console.ReadLine();

    if (parancs == "exit")
    {
        break;
    }

} while (true);
```

---

# 19. `while`, `do...while` és `for`

A három ciklus főbb jellemzői:

| Ciklus       | Feltétel vizsgálata | Tipikus használat                      |
| ------------ | ------------------- | -------------------------------------- |
| `for`        | Elöl                | Ismert számú ismétlés                  |
| `while`      | Elöl                | Feltételtől függő ismétlés             |
| `do...while` | Hátul               | Legalább egyszer végrehajtandó művelet |

Egyszerűen:

```text
for
→ "Ismételd ennyiszer."

while
→ "Ismételd, amíg igaz."

do...while
→ "Csináld meg legalább egyszer, aztán ismételd, amíg igaz."
```

---

# 20. A `do...while` legfontosabb szabálya

A legfontosabb dolgot érdemes megjegyezni:

```csharp
do
{
    // ez egyszer biztosan lefut
}
while (feltétel);
```

Még akkor is lefut egyszer, ha a feltétel kezdettől fogva hamis.

Például:

```csharp
int x = 100;

do
{
    Console.WriteLine("Végrehajtás");
}
while (x < 10);
```

Eredmény:

```text
Végrehajtás
```

Mert:

```text
1. végrehajtás
2. feltételvizsgálat: 100 < 10 → hamis
3. kilépés
```

---

# Összefoglalás

A `do...while` egy **utótesztelő ciklus**.

Alapvető szintaxisa:

```csharp
do
{
    // utasítások
}
while (feltétel);
```

A legfontosabb tulajdonsága:

> **A ciklustörzs legalább egyszer végrehajtódik.**

Leggyakrabban használható:

- felhasználói adatbekérésre;
- hibás adatok újrakérésére;
- menürendszerekre;
- jelszó bekérésére;
- játékokban;
- újrapróbálkozásra;
- olyan esetekben, amikor egy műveletet először végre kell hajtani, és csak utána döntjük el, hogy folytassuk-e.

A három alapvető ciklust érdemes így megkülönböztetni:

```text
for
→ ismert vagy jól meghatározható ismétlésszám

while
→ lehet, hogy egyszer sem kell végrehajtani

do...while
→ legalább egyszer végre kell hajtani
```

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Számok kiírása

`do...while` ciklus segítségével írd ki az `1–10` közötti egész számokat.

---

## 2. Visszaszámlálás

Készíts programot, amely `10`-től `1`-ig visszaszámol `do...while` ciklussal.

A végén írja ki:

```text
Indulás!
```

---

## 3. Pozitív szám bekérése

Kérj be egy egész számot.

Addig kérd újra, amíg a felhasználó pozitív számot nem ad meg.

A program legalább egyszer mindenképpen kérje be az adatot.

---

## 4. Tartomány ellenőrzése

Kérj be egy `1–100` közötti egész számot.

Ha a felhasználó nem megfelelő értéket ad meg, kérd újra.

---

## 5. `TryParse` használata

Kérj be egy egész számot.

A `TryParse` segítségével ellenőrizd, hogy a felhasználó valóban egész számot adott-e meg.

Hibás bevitel esetén kérd újra az adatot.

---

## 6. Jelszó ellenőrzése

Készíts programot, amely addig kér jelszót, amíg a felhasználó a megfelelő jelszót nem adja meg.

A helyes jelszó legyen:

```text
titok123
```

---

## 7. Menü

Készíts egy egyszerű menüt:

```text
1 - Üdvözlés
2 - Dátum és idő
3 - Kilépés
```

A menü `do...while` ciklusban működjön.

A program addig fusson, amíg a felhasználó a `3`-as lehetőséget nem választja.

---

## 8. Számok összeadása

Kérj be egymás után egész számokat.

A felhasználó `0` megadásával fejezze be a bevitelt.

A program írja ki a megadott számok összegét.

---

## 9. Pozitív és negatív számok

Kérj be egymás után számokat.

A `0` legyen a bevitel vége.

A program számolja meg külön:

- hány pozitív;
- hány negatív

számot adott meg a felhasználó.

---

## 10. Szorzótábla

Kérj be egy egész számot.

`do...while` segítségével írd ki a szám `1–10` közötti szorzótábláját.

---

## 11. Faktoriális

Kérj be egy pozitív egész számot.

`do...while` segítségével számítsd ki a faktoriálisát.

---

## 12. Számjegyek száma

Kérj be egy pozitív egész számot.

`do...while` segítségével határozd meg, hány számjegyből áll.

Például:

```text
12345 → 5
```

---

## 13. Számjegyek összege

Kérj be egy pozitív egész számot.

Számítsd ki `do...while` segítségével a számjegyeinek összegét.

Például:

```text
12345 → 15
```

---

## 14. Találd ki a számot!

A program tartson nyilván egy titkos számot.

A felhasználó addig tippeljen, amíg el nem találja.

Minden próbálkozás után jelezd:

- túl nagy;
- túl kicsi;
- helyes tipp.

A játék használjon `do...while` ciklust.

---

## 15. Újra szeretnéd?

Készíts egy programot, amely végrehajt egy egyszerű műveletet, majd megkérdezi:

```text
Szeretnéd újra végrehajtani? (i/n)
```

Ha `i` a válasz, a program ismételje meg a műveletet.

---

## 16. Menü több művelettel

Készíts menüt:

```text
1 - Összeadás
2 - Kivonás
3 - Szorzás
4 - Osztás
5 - Kilépés
```

A program `do...while` ciklussal működjön.

A választás alapján hajtsa végre a megfelelő műveletet.

---

## 17. Egész szám ellenőrzése

Kérj be egy egész számot.

A program addig kérje újra az adatot, amíg a felhasználó érvényes egész számot nem ad meg.

A megoldásban használj:

```text
TryParse
do...while
```

---

## 18. Jelszó és próbálkozások száma

Készíts jelszóellenőrző programot.

A felhasználónak legfeljebb **3 próbálkozása** legyen.

A program:

- kérje be a jelszót;
- ellenőrizze;
- számolja a próbálkozásokat;
- helyes jelszó esetén engedje tovább a felhasználót;
- három hibás próbálkozás után jelezze, hogy a hozzáférés megtagadva.

---

## 19. Egyszerű számológép

Készíts egyszerű számológépet `do...while` segítségével.

A program kérje be:

- az első számot;
- a műveleti jelet;
- a második számot.

Támogatott műveletek:

```text
+
-
*
/
```

A művelet után kérdezze meg a felhasználót, hogy szeretné-e folytatni.

---

## 20. Komplex feladat – könyvkezelő menü

Készíts egy egyszerű konzolos könyvkezelő programot.

A program `do...while` ciklussal működő menüt tartalmazzon:

```text
1 - Könyv hozzáadása
2 - Könyvek listázása
3 - Könyvek száma
4 - Könyvek átlagára
5 - Legdrágább könyv
6 - Kilépés
```

A `Book` osztály legalább a következő adatokat tartalmazza:

```text
Cim
Szerzo
Ar
```

A programnak lehetővé kell tennie több könyv rögzítését és feldolgozását.

A menü addig jelenjen meg, amíg a felhasználó a `6`-os lehetőséget nem választja.
