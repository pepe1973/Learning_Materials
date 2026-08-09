# Mit lehet tudni a `switch vezérlési szerkezetről` `C#` esetén?

# A `switch` vezérlési szerkezet C#-ban

A `switch` egy **többágú vezérlési szerkezet**, amelyet akkor használunk, amikor egy kifejezés értéke alapján több lehetséges eset közül kell választanunk.

Egyszerűen megfogalmazva:

> **Vizsgáld meg egy érték tartalmát, és az értéknek megfelelő kódot hajtsd végre.**

A `switch` sok esetben áttekinthetőbb megoldást ad, mint egy hosszú `if`–`else if` lánc.

---

# 1. A `switch` alapvető felépítése

A klasszikus `switch` szerkezet:

```csharp
switch (kifejezés)
{
    case érték1:
        // utasítások
        break;

    case érték2:
        // utasítások
        break;

    default:
        // ha egyik eset sem teljesül
        break;
}
```

Például:

```csharp
int nap = 3;

switch (nap)
{
    case 1:
        Console.WriteLine("Hétfő");
        break;

    case 2:
        Console.WriteLine("Kedd");
        break;

    case 3:
        Console.WriteLine("Szerda");
        break;

    default:
        Console.WriteLine("Ismeretlen nap");
        break;
}
```

Mivel a `nap` értéke `3`, ezért a következő ág hajtódik végre:

```csharp
case 3:
    Console.WriteLine("Szerda");
    break;
```

---

# 2. A `case` kulcsszó

A `case` segítségével adjuk meg az egyes lehetséges értékeket.

```csharp
case 1:
    // ...
    break;

case 2:
    // ...
    break;
```

A program összehasonlítja a `switch` kifejezésének értékét a `case` értékekkel.

Ha egyezést talál, végrehajtja az adott `case` törzsét.

---

# 3. A `break` szerepe

A klasszikus `switch` esetén a `break` segítségével jelezzük, hogy az adott `case` végrehajtása után ki kell lépni a `switch` szerkezetből.

```csharp
int nap = 2;

switch (nap)
{
    case 1:
        Console.WriteLine("Hétfő");
        break;

    case 2:
        Console.WriteLine("Kedd");
        break;
}
```

A `break` után a program folytatja a végrehajtást a `switch` után következő utasítással.

---

# 4. A `default` ág

A `default` akkor hajtódik végre, ha egyik `case` sem illeszkedik.

```csharp
int nap = 9;

switch (nap)
{
    case 1:
        Console.WriteLine("Hétfő");
        break;

    case 2:
        Console.WriteLine("Kedd");
        break;

    default:
        Console.WriteLine("Érvénytelen nap.");
        break;
}
```

Mivel nincs `case 9`, ezért a `default` ág fut le.

A `default` használata nem kötelező.

---

# 5. A `switch` működése

A működés leegyszerűsítve:

```text
             switch értéke
                    │
       ┌────────────┼────────────┐
       ▼            ▼            ▼
    case 1       case 2       case 3
       │            │            │
       ▼            ▼            ▼
     kód 1        kód 2        kód 3
       │            │            │
       └────────────┴────────────┘
                    │
                  default
                    │
              ha nincs egyezés
```

---

# 6. `switch` használata karakterekkel

Nemcsak egész számokat használhatunk.

Például:

```csharp
char menu = 'A';

switch (menu)
{
    case 'A':
        Console.WriteLine("Új adat");
        break;

    case 'B':
        Console.WriteLine("Adatok megtekintése");
        break;

    case 'C':
        Console.WriteLine("Kilépés");
        break;

    default:
        Console.WriteLine("Érvénytelen választás.");
        break;
}
```

---

# 7. `switch` használata stringgel

Szövegeket is vizsgálhatunk:

```csharp
string parancs = "start";

switch (parancs)
{
    case "start":
        Console.WriteLine("A program elindul.");
        break;

    case "stop":
        Console.WriteLine("A program leáll.");
        break;

    case "pause":
        Console.WriteLine("A program szünetel.");
        break;

    default:
        Console.WriteLine("Ismeretlen parancs.");
        break;
}
```

Ez különösen hasznos lehet például parancssoros programoknál.

---

# 8. Több `case` ugyanahhoz a kódhoz

Előfordulhat, hogy több érték esetén ugyanazt szeretnénk végrehajtani.

Például:

```csharp
int nap = 6;

switch (nap)
{
    case 6:
    case 7:
        Console.WriteLine("Hétvége");
        break;

    default:
        Console.WriteLine("Hétköznap");
        break;
}
```

Ebben az esetben a `6` és a `7` ugyanahhoz a kódhoz tartozik.

---

# 9. `switch` és `if` összehasonlítása

Nézzünk egy példát `if` segítségével:

```csharp
if (nap == 1)
{
    Console.WriteLine("Hétfő");
}
else if (nap == 2)
{
    Console.WriteLine("Kedd");
}
else if (nap == 3)
{
    Console.WriteLine("Szerda");
}
else
{
    Console.WriteLine("Ismeretlen");
}
```

Ugyanez `switch` segítségével:

```csharp
switch (nap)
{
    case 1:
        Console.WriteLine("Hétfő");
        break;

    case 2:
        Console.WriteLine("Kedd");
        break;

    case 3:
        Console.WriteLine("Szerda");
        break;

    default:
        Console.WriteLine("Ismeretlen");
        break;
}
```

Ebben az esetben a `switch` általában **áttekinthetőbb**.

---

# 10. Mikor érdemes `switch`-et használni?

A `switch` különösen akkor hasznos, amikor:

- egy változó több konkrét értékét vizsgáljuk;
- menürendszert készítünk;
- parancsokat dolgozunk fel;
- egy enumeráció értékei között választunk;
- több különböző esethez külön művelet tartozik.

Például egy menü:

```csharp
int valasztas = 2;

switch (valasztas)
{
    case 1:
        Console.WriteLine("Új könyv");
        break;

    case 2:
        Console.WriteLine("Könyvek listázása");
        break;

    case 3:
        Console.WriteLine("Könyv törlése");
        break;

    case 0:
        Console.WriteLine("Kilépés");
        break;

    default:
        Console.WriteLine("Hibás választás.");
        break;
}
```

---

# 11. A `switch` és az `enum`

A `switch` nagyon jól használható `enum` típusokkal.

Például:

```csharp
enum Nap
{
    Hetfo,
    Kedd,
    Szerda,
    Csutortok,
    Pentek,
    Szombat,
    Vasarnap
}
```

Ezután:

```csharp
Nap nap = Nap.Szerda;

switch (nap)
{
    case Nap.Hetfo:
        Console.WriteLine("Hétfő");
        break;

    case Nap.Kedd:
        Console.WriteLine("Kedd");
        break;

    case Nap.Szerda:
        Console.WriteLine("Szerda");
        break;

    default:
        Console.WriteLine("Másik nap");
        break;
}
```

---

# 12. Modern `switch` – switch expression

A modern C# egyik fontos lehetősége a **switch expression**.

Ez különbözik a hagyományos `switch` utasítástól.

Például:

```csharp
int nap = 3;

string nev = nap switch
{
    1 => "Hétfő",
    2 => "Kedd",
    3 => "Szerda",
    4 => "Csütörtök",
    5 => "Péntek",
    6 => "Szombat",
    7 => "Vasárnap",
    _ => "Érvénytelen nap"
};
```

Itt a `switch` **értéket ad vissza**.

A `_` jelentése:

> minden olyan eset, amelyre korábban nem volt illeszkedő ág.

Ez hasonló szerepet tölt be, mint a hagyományos `switch` esetén a `default`.

---

# 13. `switch statement` és `switch expression`

Fontos megkülönböztetni a két formát.

### Hagyományos `switch` statement

```csharp
switch (nap)
{
    case 1:
        Console.WriteLine("Hétfő");
        break;

    case 2:
        Console.WriteLine("Kedd");
        break;

    default:
        Console.WriteLine("Ismeretlen");
        break;
}
```

### `switch` expression

```csharp
string eredmeny = nap switch
{
    1 => "Hétfő",
    2 => "Kedd",
    _ => "Ismeretlen"
};
```

A második forma különösen akkor kényelmes, ha a cél **egy érték meghatározása**.

---

# 14. A `_` discard pattern

A modern `switch` expressionben:

```csharp
_ => "Ismeretlen"
```

az `_` azt jelenti, hogy:

> bármely más érték.

Például:

```csharp
string eredmeny = nap switch
{
    1 => "Hétfő",
    2 => "Kedd",
    3 => "Szerda",
    _ => "Másik nap"
};
```

Ha `nap` értéke például `8`, akkor a `_` ág lesz megfelelő.

---

# 15. `switch` feltételekkel

A modern C# lehetővé teszi úgynevezett **guard feltételek** használatát is a `when` kulcsszóval.

Például:

```csharp
int szam = 15;

switch (szam)
{
    case int x when x > 10:
        Console.WriteLine("10-nél nagyobb");
        break;

    case int x when x <= 10:
        Console.WriteLine("10 vagy kisebb");
        break;
}
```

A `when` segítségével az egyszerű értékegyezésen túl további feltételt adhatunk meg.

---

# 16. `switch` expression `when` feltétellel

A `when` a modern `switch` expression esetén is használható:

```csharp
int szam = 15;

string eredmeny = szam switch
{
    > 100 => "Nagyon nagy",
    > 10 => "Nagy",
    > 0 => "Pozitív",
    0 => "Nulla",
    _ => "Negatív"
};
```

Ez már a C# **pattern matching** képességeit használja.

---

# 17. Relációs minták

Modern C#-ban nem feltétlenül kell konkrét értékeket megadnunk.

Például:

```csharp
int eletkor = 25;

string kategoria = eletkor switch
{
    < 18 => "Kiskorú",
    >= 18 and < 65 => "Felnőtt",
    >= 65 => "Idős",
    _ => "Érvénytelen"
};
```

Itt a `switch` nem egyszerűen konkrét értékeket hasonlít össze, hanem **tartományokat** is képes kezelni.

---

# 18. Logikai minták

A modern C# pattern matching segítségével logikai kapcsolatokat is létrehozhatunk.

Például:

```csharp
int eletkor = 30;

string eredmeny = eletkor switch
{
    >= 18 and < 65 => "Aktív korú",
    < 18 or >= 65 => "Más korosztály",
    _ => "Ismeretlen"
};
```

Itt:

```text
and → és
or  → vagy
not → nem
```

is használható mintákban.

---

# 19. Típusvizsgálat `switch` segítségével

A `switch` nemcsak értékeket, hanem típusokat is képes vizsgálni.

```csharp
object adat = 25;

string eredmeny = adat switch
{
    int => "Egész szám",
    double => "Lebegőpontos szám",
    string => "Szöveg",
    bool => "Logikai érték",
    _ => "Ismeretlen típus"
};
```

Ez a **pattern matching** egyik fontos felhasználási területe.

---

# 20. Null kezelése `switch` segítségével

A `switch` a `null` értéket is kezelheti:

```csharp
string? nev = null;

string eredmeny = nev switch
{
    null => "Nincs név",
    _ => $"Név: {nev}"
};
```

---

# 21. Mikor jobb az `if`?

A `switch` nem minden esetben a legjobb választás.

Ha például egy összetett logikai feltételt szeretnénk vizsgálni:

```csharp
if (eletkor >= 18 && vanJogositvany && !eltiltva)
{
    Console.WriteLine("Vezethet.");
}
```

az `if` sokszor természetesebb és olvashatóbb.

A `switch` inkább akkor előnyös, amikor **több lehetséges esetet** akarunk jól elkülöníteni.

---

# 22. Hagyományos és modern `switch`

Érdemes mindkettőt megtanulni.

### Hagyományos:

```csharp
switch (valasztas)
{
    case 1:
        Console.WriteLine("Első");
        break;

    case 2:
        Console.WriteLine("Második");
        break;

    default:
        Console.WriteLine("Egyéb");
        break;
}
```

### Modern:

```csharp
string eredmeny = valasztas switch
{
    1 => "Első",
    2 => "Második",
    _ => "Egyéb"
};
```

A hagyományos `switch` elsősorban **utasítások végrehajtására**, a `switch expression` pedig gyakran **érték előállítására** alkalmas.

---

# Összefoglalás

A `switch` egy **többágú vezérlési szerkezet**, amely egy kifejezés alapján választ a különböző lehetőségek közül.

A hagyományos forma:

```csharp
switch (ertek)
{
    case 1:
        // ...
        break;

    case 2:
        // ...
        break;

    default:
        // ...
        break;
}
```

A modern `switch expression`:

```csharp
string eredmeny = ertek switch
{
    1 => "Első",
    2 => "Második",
    _ => "Egyéb"
};
```

A C# modern változataiban a `switch` ennél jóval többre képes: támogatja többek között a **pattern matchinget, relációs mintákat, logikai mintákat, típusmintákat és `when` feltételeket**.

### Röviden:

| Fogalom             | Feladat                         |
| ------------------- | ------------------------------- |
| `switch`            | Több lehetséges eset kezelése   |
| `case`              | Egy konkrét eset megadása       |
| `break`             | Kilépés a `switch`-ből          |
| `default`           | Egyetlen `case` sem illeszkedik |
| `switch expression` | Egy érték előállítása           |
| `_`                 | Minden más eset                 |
| `when`              | További feltétel megadása       |
| pattern matching    | Összetettebb minták vizsgálata  |

---

# Gyakorlófeladatok – megoldás nélkül

## 1. A hét napjai

Kérj be egy számot `1–7` között.

`switch` segítségével írd ki a megfelelő nap nevét.

Érvénytelen szám esetén jelenjen meg egy hibaüzenet.

---

## 2. Egyszerű menü

Készíts konzolos menüt:

```text
1 - Új adat
2 - Adatok listázása
3 - Adat módosítása
4 - Adat törlése
0 - Kilépés
```

A felhasználó választását `switch` segítségével kezeld.

---

## 3. Osztályzat

Kérj be egy `1–5` közötti jegyet.

`switch` segítségével írd ki a jegy szöveges megfelelőjét.

---

## 4. Évszak

Kérj be egy hónapszámot `1–12` között.

`switch` segítségével határozd meg, melyik évszakhoz tartozik.

---

## 5. Hétvége vagy hétköznap

Kérj be egy napot `1–7` közötti számmal.

`switch` segítségével döntsd el, hogy hétköznap vagy hétvége.

A `6` és `7` értékek ugyanahhoz az ághoz tartozzanak.

---

## 6. Műveletválasztó

Kérj be két számot és egy műveleti jelet:

```text
+
-
*
/
```

`switch` segítségével hajtsd végre a megfelelő matematikai műveletet.

A nullával való osztást is kezeld.

---

## 7. Menürendszer

Készíts olyan menüt, amelyben a felhasználó az alábbi lehetőségek közül választhat:

```text
1 - Kör területének számítása
2 - Négyzet területének számítása
3 - Téglalap területének számítása
4 - Háromszög területének számítása
```

A választást `switch` segítségével kezeld.

---

## 8. Karaktervizsgálat

Kérj be egy karaktert.

`switch` segítségével döntsd el, hogy:

- `+`
- `-`
- `*`
- `/`

műveleti jelről van-e szó.

Ismeretlen karakter esetén jelezd a hibát.

---

## 9. Szöveges parancsok

Kérj be egy parancsot:

```text
start
stop
pause
restart
```

`switch` segítségével jelenítsd meg a parancshoz tartozó üzenetet.

---

## 10. Napszak

Kérj be egy számot `0–23` között, amely egy órát jelöl.

`switch` segítségével határozd meg:

- `0–5`: éjszaka;
- `6–11`: reggel;
- `12–17`: délután;
- `18–23`: este.

A feladatot modern `switch` expression segítségével is próbáld megoldani.

---

## 11. Év hónapjai

Kérj be egy hónapszámot.

`switch` segítségével írd ki a hónap nevét.

Érvénytelen érték esetén jelenjen meg `"Érvénytelen hónap"`.

---

## 12. Közlekedési lámpa

Kérj be egy szöveget:

```text
piros
sárga
zöld
```

`switch` segítségével írd ki, hogy az adott szín esetén:

- meg kell állni;
- fel kell készülni;
- vagy tovább lehet haladni.

---

## 13. Évszak és hónap

Kérj be egy hónapszámot.

`switch` segítségével állapítsd meg az évszakot úgy, hogy a megfelelő hónapok ugyanahhoz a `case`-hez tartozzanak.

---

## 14. `enum` használata

Hozz létre egy `enum` típust az alábbi értékekkel:

```text
Hetfo
Kedd
Szerda
Csutortok
Pentek
Szombat
Vasarnap
```

Egy változó értéke alapján `switch` segítségével írd ki a nap nevét.

---

## 15. `switch expression`

Oldd meg a következő feladatot **switch expression** segítségével.

Egy `1–5` közötti jegyből állíts elő szöveges értékelést:

```text
5 → Jeles
4 → Jó
3 → Közepes
2 → Elégséges
1 → Elégtelen
```

---

## 16. Tartományok vizsgálata

Kérj be egy egész számot.

Modern C# `switch` pattern matching segítségével állapítsd meg:

```text
0 alatt       → Negatív
0             → Nulla
1–10          → Kis szám
11–100        → Közepes szám
100 felett    → Nagy szám
```

---

## 17. Életkori kategória

Kérj be egy életkort.

Modern `switch` expression és relációs minták segítségével állapítsd meg:

```text
0–12          → Gyermek
13–17         → Tinédzser
18–64         → Felnőtt
65 felett     → Idős
```

Az érvénytelen életkort is kezeld.

---

## 18. Típusvizsgálat

Hozz létre egy `object` típusú változót.

Adj neki különböző típusú értékeket, például:

- `int`;
- `double`;
- `string`;
- `bool`.

`switch` pattern matching segítségével állapítsd meg az érték típusát.

---

## 19. Null érték kezelése

Hozz létre egy nullable `string` változót.

Modern `switch` expression segítségével állíts elő egy üzenetet:

- `null` esetén: `"Nincs adat"`;
- érték esetén: `"Adat érkezett"`.

---

## 20. Komplex menürendszer

Készíts egy konzolos könyvkezelő menüt:

```text
1 - Könyvek listázása
2 - Könyv hozzáadása
3 - Könyv módosítása
4 - Könyv törlése
5 - Keresés
0 - Kilépés
```

A menüpontokat `switch` segítségével kezeld.

A program egyelőre csak írja ki, hogy melyik műveletet választotta a felhasználó.

**Extra feladat:** ugyanezt próbáld megvalósítani modern `switch expression` használatával is.
