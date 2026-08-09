# Mit lehet tudni a `ternáris operátorról` `C#` esetén?

# A ternáris operátor C#-ban

A **ternáris operátor** a C# egyik feltételes operátora. Segítségével egy feltétel alapján **két lehetséges érték közül választhatunk**.

Az elnevezés onnan származik, hogy az operátornak **három operandusa** van.

A ternáris operátor általános alakja:

```csharp
feltétel ? igaz_érték : hamis_érték
```

Jelentése:

> Ha a feltétel igaz, az `igaz_érték`, ellenkező esetben a `hamis_érték` lesz a kifejezés eredménye.

---

# 1. Egyszerű példa

```csharp
int eletkor = 20;

string eredmeny = eletkor >= 18 ? "Nagykorú" : "Kiskorú";

Console.WriteLine(eredmeny);
```

A feltétel:

```csharp
eletkor >= 18
```

igaz, ezért:

```text
eredmeny = "Nagykorú"
```

Ha például:

```csharp
int eletkor = 16;
```

akkor:

```text
eredmeny = "Kiskorú"
```

---

# 2. A ternáris operátor felépítése

A következő kód:

```csharp
string eredmeny = eletkor >= 18 ? "Nagykorú" : "Kiskorú";
```

három részből áll:

```text
eletkor >= 18
      │
      ▼
   feltétel
      │
      ?
      │
 ┌────┴────┐
 ▼         ▼
"Nagy..."  "Kiskorú"
  igaz       hamis
```

A szerkezete tehát:

```text
feltétel ? igaz_érték : hamis_érték
```

A `?` és a `:` együtt alkotják a ternáris operátor szerkezetét.

---

# 3. Ternáris operátor és `if`

A ternáris operátor sok esetben egy egyszerű `if-else` rövid változatának tekinthető.

Például:

```csharp
int eletkor = 20;

string eredmeny;

if (eletkor >= 18)
{
    eredmeny = "Nagykorú";
}
else
{
    eredmeny = "Kiskorú";
}
```

Ugyanez ternáris operátorral:

```csharp
int eletkor = 20;

string eredmeny =
    eletkor >= 18 ? "Nagykorú" : "Kiskorú";
```

A második megoldás rövidebb.

---

# 4. Fontos különbség az `if` és a ternáris operátor között

A ternáris operátor **egy értéket ad vissza**, ezért kiválóan használható értékadásnál.

```csharp
int nagyobb = a > b ? a : b;
```

Az `if` esetén általában külön változóértékadást kell végezni:

```csharp
int nagyobb;

if (a > b)
{
    nagyobb = a;
}
else
{
    nagyobb = b;
}
```

A ternáris operátor tehát különösen akkor praktikus, ha egy feltétel alapján **egy értéket szeretnénk kiválasztani**.

---

# 5. Számértékek kiválasztása

Nem csak szövegeket választhatunk.

```csharp
int a = 10;
int b = 20;

int nagyobb = a > b ? a : b;

Console.WriteLine(nagyobb);
```

Eredmény:

```text
20
```

---

# 6. Matematikai kifejezések

A két ágban kifejezéseket is használhatunk:

```csharp
int a = 10;
int b = 5;

int eredmeny = a > b ? a + b : a - b;
```

Mivel `a > b` igaz:

```text
eredmeny = 15
```

---

# 7. `bool` érték visszaadása

A ternáris operátorral `bool` értéket is előállíthatunk:

```csharp
int szam = 10;

bool pozitiv = szam > 0 ? true : false;
```

Ez működik, de ebben az esetben **felesleges a ternáris operátor**, mert közvetlenül is írható:

```csharp
bool pozitiv = szam > 0;
```

Ez egyszerűbb és olvashatóbb.

---

# 8. Szövegek kiválasztása

Gyakori felhasználási mód:

```csharp
bool bejelentkezve = true;

string uzenet =
    bejelentkezve ? "Üdvözöljük!" : "Kérjük, jelentkezzen be!";
```

Ez különösen akkor hasznos, amikor két rövid szöveg közül kell választani.

---

# 9. Ternáris operátor metódushívásban

Nem kötelező változóba menteni az eredményt.

Például:

```csharp
int eletkor = 25;

Console.WriteLine(
    eletkor >= 18 ? "Nagykorú" : "Kiskorú"
);
```

A `Console.WriteLine()` közvetlenül megkapja a ternáris kifejezés eredményét.

---

# 10. Több feltétel

A ternáris operátor feltételében logikai operátorokat is használhatunk:

```csharp
int eletkor = 25;
bool diak = true;

string eredmeny =
    eletkor < 30 && diak
        ? "Kedvezmény jár"
        : "Nincs kedvezmény";
```

Itt a feltétel:

```csharp
eletkor < 30 && diak
```

---

# 11. Ternáris operátor és `&&`

Például:

```csharp
bool vanJogositvany = true;
int eletkor = 25;

string eredmeny =
    eletkor >= 18 && vanJogositvany
        ? "Vezethet"
        : "Nem vezethet";
```

A ternáris operátor tehát a logikai operátorokkal együtt is használható.

---

# 12. Ternáris operátor és `||`

```csharp
int nap = 6;

string eredmeny =
    nap == 6 || nap == 7
        ? "Hétvége"
        : "Hétköznap";
```

Ha `nap` értéke `6` vagy `7`, az első szöveget kapjuk.

---

# 13. Ternáris operátor és `!`

```csharp
bool bejelentkezve = false;

string eredmeny =
    !bejelentkezve
        ? "Be kell jelentkezni"
        : "Üdvözöljük";
```

A `!` megfordítja a `bool` értékét.

---

# 14. Ternáris operátor nullable értékekkel

A ternáris operátor nullable változókkal is használható:

```csharp
int? kor = null;

string eredmeny =
    kor.HasValue ? kor.Value.ToString() : "Nincs megadva";
```

Itt megvizsgáljuk, hogy a `kor` rendelkezik-e értékkel.

Modern C# esetén használható például:

```csharp
string eredmeny =
    kor is not null ? kor.Value.ToString() : "Nincs megadva";
```

---

# 15. Ternáris operátor és `null`

Egyszerű null-ellenőrzésre is használható:

```csharp
string? nev = null;

string eredmeny =
    nev != null ? nev : "Ismeretlen";
```

Ez azonban sokszor rövidebben írható a null-összefűző operátorral:

```csharp
string eredmeny = nev ?? "Ismeretlen";
```

Ezért fontos felismerni, hogy nem minden ternáris kifejezés a legjobb megoldás.

---

# 16. Ternáris operátor egymásba ágyazva

Elméletileg több ternáris operátort is egymásba lehet ágyazni.

Például:

```csharp
int jegy = 4;

string eredmeny =
    jegy == 5 ? "Jeles" :
    jegy == 4 ? "Jó" :
    jegy == 3 ? "Közepes" :
    jegy == 2 ? "Elégséges" :
    "Elégtelen";
```

Ez működik, de **nem mindig jó ötlet**.

Sok egymásba ágyazott ternáris kifejezés gyorsan nehezen olvashatóvá válik.

Ilyen esetben általában jobb választás lehet az `if-else` vagy a `switch`.

---

# 17. Zárójelek használata

Összetett kifejezéseknél érdemes zárójeleket használni.

Például:

```csharp
int eredmeny =
    (a > b) ? a : b;
```

Bonyolultabb feltételnél:

```csharp
string eredmeny =
    (eletkor >= 18 && vanJogositvany)
        ? "Vezethet"
        : "Nem vezethet";
```

Ez olvashatóbbá teszi a kódot.

---

# 18. Típusok a két ágban

A `?` és `:` utáni két kifejezésnek kompatibilis típusúnak kell lennie.

Például ez természetes:

```csharp
string eredmeny =
    feltetel ? "Igen" : "Nem";
```

Mindkét ág `string`.

Ez is működhet:

```csharp
double eredmeny =
    feltetel ? 10 : 10.5;
```

A C# képes megfelelő közös típust meghatározni.

Viszont különböző, egymással nem kompatibilis típusok problémát okozhatnak.

---

# 19. A ternáris operátor kifejezés

Nagyon fontos megérteni, hogy a ternáris operátor **kifejezés**, amelynek van értéke.

Például:

```csharp
int eredmeny = feltetel ? 10 : 20;
```

A jobb oldalon lévő teljes kifejezés:

```text
feltetel ? 10 : 20
```

valamilyen értéket ad vissza.

Ezért használhatjuk:

```csharp
int x = feltetel ? 10 : 20;
```

vagy:

```csharp
Console.WriteLine(feltetel ? 10 : 20);
```

---

# 20. Mikor érdemes használni?

A ternáris operátor különösen jó, amikor:

- két érték közül választunk;
- rövid a feltétel;
- rövid a két lehetséges eredmény;
- értéket akarunk előállítani;
- egy változót akarunk egyszerűen inicializálni.

Például:

```csharp
string eredmeny =
    szam % 2 == 0 ? "Páros" : "Páratlan";
```

Ez nagyon jól olvasható.

---

# 21. Mikor ne használjuk?

Nem érdemes túl bonyolult logikát ternáris operátorba zsúfolni.

Például egy ilyen kód már nehezen olvasható:

```csharp
string eredmeny =
    a > b && b > c ? "A" :
    a == b || b == c ? "B" :
    !aktiv ? "C" :
    "D";
```

Ilyen esetben jobb lehet:

```csharp
if (...)
{
    ...
}
else if (...)
{
    ...
}
else
{
    ...
}
```

A jó kód egyik fontos szempontja az **olvashatóság**.

---

# 22. Ternáris operátor és `if-else` összehasonlítása

| Szempont                    | Ternáris             | `if-else`               |
| --------------------------- | -------------------- | ----------------------- |
| Szintaxis                   | rövid                | hosszabb                |
| Két érték közötti választás | kiváló               | szintén használható     |
| Összetett logika            | kevésbé alkalmas     | alkalmasabb             |
| Több ág                     | nehezen olvasható    | jól kezelhető           |
| Érték visszaadása           | természetes          | külön értékadás kellhet |
| Olvashatóság                | rövid esetben kiváló | összetett esetben jobb  |

---

# 23. Tipikus gyakorlati példa

Tegyük fel, hogy egy számról szeretnénk eldönteni, hogy páros vagy páratlan:

```csharp
int szam = 15;

string eredmeny =
    szam % 2 == 0 ? "Páros" : "Páratlan";

Console.WriteLine(eredmeny);
```

A működés:

```text
15 % 2 == 0
     │
     └── false
          │
          ▼
    "Páratlan"
```

---

# 24. Egy másik gyakori példa

A nagyobb szám kiválasztása:

```csharp
int a = 15;
int b = 20;

int nagyobb = a > b ? a : b;
```

A `nagyobb` értéke:

```text
20
```

Ez egy tipikus olyan helyzet, ahol a ternáris operátor nagyon jól használható.

---

# Összefoglalás

A ternáris operátor általános formája:

```csharp
feltétel ? igaz_érték : hamis_érték;
```

Például:

```csharp
string eredmeny =
    eletkor >= 18 ? "Nagykorú" : "Kiskorú";
```

A működése:

```text
             feltétel
                │
          ┌─────┴─────┐
        true         false
         │              │
         ▼              ▼
   igaz_érték       hamis_érték
```

A ternáris operátor legfontosabb tulajdonsága, hogy **egy feltétel alapján két érték közül választ**.

Érdemes így megjegyezni:

```text
? → ha igaz
: → ha hamis
```

A ternáris operátor elsősorban **rövid, egyszerű feltételes értékválasztásra** való. Ha a logika összetetté válik, általában az `if-else` vagy a `switch` olvashatóbb megoldás.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Páros vagy páratlan

Kérj be egy egész számot.

Ternáris operátor segítségével döntsd el, hogy a szám páros vagy páratlan.

Az eredményt szöveges formában írd ki.

---

## 2. Nagykorú vagy kiskorú

Kérd be a felhasználó életkorát.

Ternáris operátor segítségével állapítsd meg, hogy:

- nagykorú;
- vagy kiskorú.

---

## 3. Két szám közül a nagyobb

Kérj be két egész számot.

A ternáris operátor segítségével határozd meg a nagyobb számot.

Kezeld azt az esetet is, amikor a két szám egyenlő.

---

## 4. Pozitív vagy negatív

Kérj be egy egész számot.

A ternáris operátor segítségével írd ki, hogy a szám:

- pozitív;
- negatív;
- vagy nulla.

---

## 5. Hétvége

Kérj be egy számot `1–7` között.

A ternáris operátor segítségével döntsd el, hogy az adott nap hétvége-e.

---

## 6. Kedvezmény

Kérd be egy vásárlás végösszegét.

Ha az összeg legalább `20 000 Ft`, akkor legyen `10%` kedvezmény, egyébként `0%`.

A kedvezmény mértékét ternáris operátorral határozd meg.

---

## 7. Páros számok összehasonlítása

Kérj be két egész számot.

A ternáris operátor segítségével határozd meg, hogy:

- melyik a nagyobb;
- vagy egyenlők-e.

---

## 8. Belépés

Legyen egy `bool` változó:

```text
bejelentkezve
```

Ternáris operátor segítségével állíts elő egy üzenetet:

- `Üdvözöljük!`
- `Kérjük, jelentkezzen be!`

---

## 9. Jogosítvány

Kérd be:

- a felhasználó életkorát;
- egy `bool` változóban azt, hogy van-e jogosítványa.

Ternáris operátor segítségével döntsd el, hogy vezethet-e.

A feltétel:

- legalább 18 éves;
- és van jogosítványa.

---

## 10. Vizsgajegy

Kérj be egy vizsgajegyet.

Ternáris operátor segítségével döntsd el, hogy:

- sikeres a vizsga, ha a jegy legalább `2`;
- sikertelen, ha a jegy `1`.

---

## 11. Hőmérséklet

Kérj be egy hőmérsékletet.

A ternáris operátor segítségével állapítsd meg, hogy:

- pozitív;
- vagy nulla/negatív.

---

## 12. Null érték kezelése

Hozz létre egy nullable `string` változót.

Ternáris operátor segítségével adj vissza:

- `"Van érték"` szöveget, ha nem `null`;
- `"Nincs érték"` szöveget, ha `null`.

---

## 13. Életkori kategória

Kérj be egy életkort.

Ternáris operátor segítségével határozd meg, hogy:

- `"Felnőtt"` – legalább 18 éves;
- `"Fiatalkorú"` – 18 év alatt.

---

## 14. Minimum két szám között

Kérj be két számot.

A ternáris operátor segítségével határozd meg a kisebb értéket.

---

## 15. Előjel megváltoztatása

Kérj be egy egész számot.

Ha a szám pozitív, hozz létre belőle negatív értéket, egyébként hagyd változatlanul.

A választást ternáris operátorral végezd.

---

## 16. Páros szám növelése

Kérj be egy egész számot.

Ha páros, növeld meg `10`-zel, ha páratlan, növeld meg `5`-tel.

A művelet kiválasztását ternáris operátorral végezd.

---

## 17. Belépési jogosultság

Kérd be:

- a felhasználó életkorát;
- azt, hogy adminisztrátor-e.

A felhasználó akkor kapjon `"Engedélyezve"` eredményt, ha:

- legalább 18 éves;
- vagy adminisztrátor.

Egyébként legyen `"Tiltva"`.

---

## 18. Három szám legnagyobbika

Kérj be három egész számot.

Ternáris operátorok segítségével határozd meg a három közül a legnagyobbat.

Próbáld meg úgy megoldani, hogy ne használj `if` utasítást.

---

## 19. Jegy szöveges értékelése

Kérj be egy `1–5` közötti jegyet.

Ternáris operátorok segítségével készíts olyan programot, amely:

- `5` esetén `"Jeles"`;
- `4` esetén `"Jó"`;
- `3` esetén `"Közepes"`;
- `2` esetén `"Elégséges"`;
- `1` esetén `"Elégtelen"`

eredményt ad.

Figyeld meg, hogy a sok egymásba ágyazott ternáris kifejezés mennyire teszi olvashatóvá vagy nehezen olvashatóvá a programot.

---

## 20. Komplex feltétel

Kérd be:

- a vásárlás összegét;
- a vásárló életkorát;
- azt, hogy diák-e.

A vásárló akkor kapjon `"Kedvezmény jár"` eredményt, ha:

- az összeg legalább `20 000 Ft` és a vásárló diák;
- **vagy** a vásárló legalább 65 éves.

Ellenkező esetben:

```text
Nincs kedvezmény.
```

A feladatot **egy ternáris kifejezéssel** oldd meg.
