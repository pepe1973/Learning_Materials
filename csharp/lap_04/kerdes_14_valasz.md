# Mi a `break` és a `continue` szerepe `C#` esetén?

# A `break` és a `continue` szerepe C#-ban

A `break` és a `continue` olyan **vezérlésátadó utasítások**, amelyekkel a ciklusok (`for`, `foreach`, `while`, `do...while`) normál végrehajtási menetét tudjuk megváltoztatni.

A két utasítás közötti legfontosabb különbség:

```text
break
→ teljesen kilép a ciklusból

continue
→ kihagyja az aktuális iteráció hátralévő részét,
  és a következő iterációval folytatja
```

---

# 1. A `break` utasítás

A `break` segítségével **azonnal kiléphetünk az aktuális ciklusból**.

Alakja:

```csharp
break;
```

Például:

```csharp
for (int i = 1; i <= 10; i++)
{
    if (i == 6)
    {
        break;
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
5
```

Amikor `i` értéke `6`, végrehajtódik:

```csharp
break;
```

és a program kilép a `for` ciklusból.

---

# 2. Mi történik `break` esetén?

A program végrehajtása:

```text
1 → 2 → 3 → 4 → 5 → 6
                    │
                  break
                    │
                    ▼
              ciklus vége
```

A `6` már nem kerül kiírásra, és a ciklus sem folytatódik.

---

# 3. `break` használata `while` ciklusban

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

A `break` tehát nem csak `for` ciklusban használható.

Alkalmazható:

- `for`
- `foreach`
- `while`
- `do...while`

ciklusokban is.

---

# 4. `break` használata `do...while` ciklusban

```csharp
int i = 1;

do
{
    if (i == 6)
    {
        break;
    }

    Console.WriteLine(i);
    i++;

} while (i <= 10);
```

Amikor `i` eléri a `6` értéket, a `break` megszakítja a ciklust.

---

# 5. `break` használata `foreach` esetén

A `break` különösen hasznos lehet kereséskor.

```csharp
string[] nevek =
{
    "Anna",
    "Béla",
    "Csaba",
    "Dóra"
};

foreach (string nev in nevek)
{
    if (nev == "Csaba")
    {
        Console.WriteLine("Megtaláltam!");
        break;
    }
}
```

Amikor megtaláljuk a keresett elemet, nincs értelme a többi elemet tovább vizsgálni.

---

# 6. `break` és keresés

Egy gyakori programozási minta:

```csharp
bool megtalalt = false;

foreach (int szam in szamok)
{
    if (szam == 25)
    {
        megtalalt = true;
        break;
    }
}
```

A `break` segítségével a keresés **az első találat után befejeződik**.

---

# 7. A `continue` utasítás

A `continue` nem lép ki a ciklusból.

Ehelyett:

> **megszakítja az aktuális iterációt, és a következő iterációval folytatja a ciklust.**

Alakja:

```csharp
continue;
```

Példa:

```csharp
for (int i = 1; i <= 10; i++)
{
    if (i == 6)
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
5
7
8
9
10
```

A `6` kimarad, de a ciklus folytatódik.

---

# 8. Mi történik `continue` esetén?

A végrehajtás:

```text
1 → 2 → 3 → 4 → 5 → 6
                    │
                 continue
                    │
                    ▼
                   7
                    │
                   8
                    │
                  ...
```

Tehát a `continue` **nem szünteti meg a ciklust**.

Csak az aktuális iteráció hátralévő utasításait hagyja ki.

---

# 9. `continue` használata `while` ciklusban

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

---

# 10. Fontos veszély `while` esetén

`while` és `do...while` esetén különösen figyelni kell a ciklus vezérlőváltozójára.

Ez például **végtelen ciklust** okozhat:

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

Amikor `i` eléri az `5`-öt:

```csharp
continue;
```

végrehajtódik.

Ezután az `i++` már nem hajtódik végre.

Így:

```text
i = 5
i = 5
i = 5
...
```

A feltétel mindig igaz marad.

### Helyesen például:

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

Itt az `i` növelése a `continue` előtt történik.

---

# 11. `break` és `continue` összehasonlítása

| Utasítás        | Hatása                         |
| --------------- | ------------------------------ |
| `break`         | Kilép a ciklusból              |
| `continue`      | Kihagyja az aktuális iterációt |
| `break` után    | A ciklus véget ér              |
| `continue` után | A ciklus folytatódik           |

Egyszerűen:

```text
break
↓
STOP

continue
↓
SKIP → következő iteráció
```

---

# 12. Példa egymás mellett

### `break`

```csharp
for (int i = 1; i <= 10; i++)
{
    if (i == 5)
    {
        break;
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
```

### `continue`

```csharp
for (int i = 1; i <= 10; i++)
{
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

A különbség nagyon jól látható:

```text
break    → 1 2 3 4

continue → 1 2 3 4 6 7 8 9 10
```

---

# 13. `break` és `continue` `foreach` esetén

### `break`

```csharp
foreach (int szam in szamok)
{
    if (szam > 100)
    {
        break;
    }

    Console.WriteLine(szam);
}
```

Ha talál egy 100-nál nagyobb számot, teljesen leáll a ciklus.

### `continue`

```csharp
foreach (int szam in szamok)
{
    if (szam < 0)
    {
        continue;
    }

    Console.WriteLine(szam);
}
```

A negatív számokat kihagyja, de a ciklus folytatódik.

---

# 14. `continue` használata szűrésre

A `continue` segítségével egyszerű szűréseket is megvalósíthatunk.

Például csak a páros számokat szeretnénk kiírni:

```csharp
for (int i = 1; i <= 20; i++)
{
    if (i % 2 != 0)
    {
        continue;
    }

    Console.WriteLine(i);
}
```

A páratlan számoknál a `continue` miatt a `Console.WriteLine()` kimarad.

---

# 15. `break` használata kilépési feltételként

Például egy program addig kér be adatokat, amíg a felhasználó `exit` értéket nem ad.

```csharp
while (true)
{
    Console.Write("Írj valamit: ");
    string? szoveg = Console.ReadLine();

    if (szoveg == "exit")
    {
        break;
    }

    Console.WriteLine($"Beírtad: {szoveg}");
}
```

Itt a:

```csharp
while (true)
```

szándékosan végtelen ciklust hoz létre.

A kilépést a `break` biztosítja.

---

# 16. `break` és `switch`

A `break` nemcsak ciklusokban használható, hanem a `switch` szerkezetben is.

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
        Console.WriteLine("Ismeretlen nap");
        break;
}
```

Itt a `break` azt jelenti, hogy az adott `case` végrehajtása után a program kilép a `switch` szerkezetből.

Ez különbözik a ciklusban használt `break` szerepétől, de az alapelv ugyanaz:

> **kilépés az aktuális vezérlési szerkezetből.**

---

# 17. Beágyazott ciklusok és `break`

Ha ciklus van egy másik ciklusban, a `break` alapértelmezés szerint **csak a legbelső ciklusból lép ki**.

```csharp
for (int i = 1; i <= 3; i++)
{
    for (int j = 1; j <= 3; j++)
    {
        if (j == 2)
        {
            break;
        }

        Console.WriteLine($"{i} - {j}");
    }
}
```

A belső `for` ciklus szakad meg, a külső ciklus tovább folytatódik.

---

# 18. Beágyazott ciklusok és `continue`

A `continue` szintén az **aktuális ciklusra** vonatkozik.

```csharp
for (int i = 1; i <= 3; i++)
{
    for (int j = 1; j <= 3; j++)
    {
        if (j == 2)
        {
            continue;
        }

        Console.WriteLine($"{i} - {j}");
    }
}
```

Itt a belső ciklus `j == 2` esetén kihagyja az adott iterációt.

---

# 19. Mikor használjuk a `break`-et?

Tipikus esetek:

- keresésnél, ha megtaláltuk az elemet;
- hibás vagy nem megfelelő állapot felismerésekor;
- felhasználói kilépésnél;
- menürendszerből történő kilépésnél;
- végtelen ciklus megszakítására;
- ha már nincs értelme a ciklust folytatni.

Például:

```csharp
foreach (string nev in nevek)
{
    if (nev == "Péter")
    {
        Console.WriteLine("Megtaláltuk.");
        break;
    }
}
```

---

# 20. Mikor használjuk a `continue`-t?

Tipikus esetek:

- bizonyos elemek kihagyásakor;
- szűrésnél;
- bizonyos feltételek esetén a ciklus hátralévő részének átugrásakor.

Például:

```csharp
foreach (int szam in szamok)
{
    if (szam < 0)
    {
        continue;
    }

    Console.WriteLine(szam);
}
```

Ez minden negatív számot kihagy.

---

# Összefoglalás

A két utasítás legfontosabb különbségét így érdemes megjegyezni:

```text
┌───────────────┐
│     break     │
│               │
│ KILÉP a       │
│ ciklusból     │
└───────────────┘
```

és:

```text
┌───────────────┐
│   continue    │
│               │
│ KIHAGYJA az   │
│ iterációt     │
└───────────────┘
```

### `break`

```csharp
if (feltétel)
{
    break;
}
```

→ **teljesen megszakítja a ciklust.**

### `continue`

```csharp
if (feltétel)
{
    continue;
}
```

→ **kihagyja az aktuális iterációt, majd folytatja a ciklust.**

A legegyszerűbb megjegyzés:

> **`break` = állj meg!**
> **`continue` = ezt hagyd ki, menj tovább!**

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Kilépés `break` segítségével

Írj egy `for` ciklust, amely kiírja az `1–100` közötti számokat, de `50` elérésekor a `break` segítségével álljon le.

---

## 2. Páros számok kihagyása

Írj egy `for` ciklust `1–20` között.

A `continue` segítségével hagyd ki a páros számokat, és csak a páratlan számokat írd ki.

---

## 3. Páratlan számok kihagyása

Írj egy `for` ciklust `1–20` között.

A `continue` segítségével hagyd ki a páratlan számokat.

---

## 4. Keresés tömbben

Hozz létre egy egész számokat tartalmazó tömböt.

Keresd meg benne a `25` értéket.

Ha megtaláltad, a `break` segítségével fejezd be a keresést.

---

## 5. Első negatív szám

Hozz létre egy egész számokat tartalmazó tömböt.

Keresd meg az első negatív számot.

Amikor megtaláltad, `break` segítségével állítsd le a keresést.

---

## 6. Negatív számok kihagyása

Hozz létre egy egész számokat tartalmazó tömböt.

`foreach` és `continue` segítségével csak a nem negatív számokat írd ki.

---

## 7. Ötös számok kihagyása

Írd ki az `1–100` közötti számokat.

Minden olyan számot hagyj ki `continue` segítségével, amely osztható `5`-tel.

---

## 8. Keresés adott határig

Vizsgálj meg egy tömböt.

A ciklus álljon le `break` segítségével, ha `100`-nál nagyobb értéket talál.

---

## 9. Jelszó

Kérj be jelszót egy ciklusban.

Ha a felhasználó a helyes jelszót adja meg, `break` segítségével lépj ki a ciklusból.

A helyes jelszó legyen:

```text
titok123
```

---

## 10. `continue` és felhasználói bevitel

Kérj be `10` egész számot.

A negatív számokat ne dolgozd fel, hanem `continue` segítségével hagyd ki.

A végén írd ki a nem negatív számok összegét.

---

## 11. Első páros szám

Hozz létre egy tömböt.

Keresd meg az első páros számot.

A megtalálás után `break` segítségével fejezd be a keresést.

---

## 12. Számok összege

Írd össze az `1–100` közötti számokat.

Ha az összeg eléri vagy meghaladja az `500` értéket, `break` segítségével állítsd le a ciklust.

A végén írd ki az összeget és azt a számot, amelynél a ciklus leállt.

---

## 13. Csak háromjegyű számok

Készíts egy egész számokat tartalmazó tömböt.

`foreach` és `continue` segítségével csak a háromjegyű számokat írd ki.

---

## 14. `break` és `continue` együtt

Írj egy programot, amely `1–100` között vizsgálja a számokat.

- A `3`-mal osztható számokat hagyja ki `continue` segítségével.
- Ha eléri a `80` értéket, álljon le `break` segítségével.

---

## 15. Prímszám keresése

Kérj be egy pozitív egész számot.

Vizsgáld meg, hogy van-e a számnak az `1`-en és önmagán kívül más osztója.

Ha találsz osztót, `break` segítségével állítsd le a keresést.

---

## 16. Menürendszer

Készíts `while (true)` ciklussal menüt:

```text
1 - Üdvözlés
2 - Információ
3 - Kilépés
```

A `3` kiválasztásakor `break` segítségével lépj ki a ciklusból.

---

## 17. Hibás adatok kihagyása

Készíts egy egész számokat tartalmazó tömböt.

A `foreach` ciklusban a negatív értékeket `continue` segítségével hagyd ki.

A pozitív értékeket add össze.

---

## 18. Első ismétlődő elem

Hozz létre egy egész számokat tartalmazó tömböt.

Keresd meg az első olyan elemet, amely korábban már szerepelt a tömbben.

A megtalálás után `break` segítségével állítsd le a keresést.

---

## 19. Beágyazott ciklus

Készíts két egymásba ágyazott `for` ciklust.

Írasd ki az `1–5` közötti szorzótáblát.

A belső ciklust `break` segítségével állítsd le, ha a szorzó eléri a `3` értéket.

Figyeld meg, hogy a külső ciklus tovább folytatódik.

---

## 20. Komplex feladat – számfeldolgozás

Készíts programot, amely egy egész számokat tartalmazó tömböt dolgoz fel.

A program:

- `continue` segítségével hagyja ki a negatív számokat;
- számolja meg a páros számokat;
- számolja meg a páratlan számokat;
- adja össze a pozitív számokat;
- `break` segítségével álljon le, ha talál egy `0` értéket;
- a végén írja ki az összesített eredményeket.

A feladat célja a **`foreach` + `continue` + `break` együttes használatának** gyakorlása.
