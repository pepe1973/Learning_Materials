# Milyen `értékadó operátorok` léteznek `C#` esetén?

# Értékadó operátorok C#-ban

Az **értékadó operátorok** feladata, hogy egy változónak értéket adjunk, illetve egy meglévő értéket valamilyen művelet eredményével módosítsunk.

A legegyszerűbb értékadó operátor:

```csharp
=
```

Ehhez kapcsolódnak az **összetett értékadó operátorok** is:

```text
+=
-=
*=
/=
%=
&=
|=
^=
<<=
>>=
>>>=
```

A legfontosabbakat érdemes először megtanulni.

---

# 1. Egyszerű értékadás – `=`

Az `=` operátor egy értéket rendel egy változóhoz.

```csharp
int szam = 10;
```

Itt:

```text
szam ← 10
```

A `10` értéket hozzárendeljük a `szam` változóhoz.

A változó később új értéket is kaphat:

```csharp
int szam = 10;

szam = 25;
```

Ekkor a `szam` értéke:

```text
25
```

---

# 2. Kifejezés eredményének értékadása

Nemcsak konkrét értéket adhatunk egy változónak, hanem egy kifejezés eredményét is:

```csharp
int a = 10;
int b = 5;

int eredmeny = a + b;
```

Az `eredmeny` értéke:

```text
15
```

Az értékadás jobb oldalán tehát egy kifejezés is szerepelhet.

---

# 3. Többszörös értékadás

Bizonyos esetekben több változónak is adhatunk értéket egy kifejezéssel:

```csharp
int a, b, c;

a = b = c = 10;
```

Mindhárom változó értéke:

```text
10
```

Az értékadás **jobbról balra** történik:

```text
c = 10
b = c
a = b
```

---

# 4. Összetett értékadó operátorok

Az összetett értékadó operátorok egy műveletet és az értékadást kombinálják.

Például:

```csharp
int szam = 10;

szam += 5;
```

Ez ugyanazt jelenti, mint:

```csharp
szam = szam + 5;
```

Az eredmény:

```text
15
```

---

# 5. `+=` – hozzáadás és értékadás

```csharp
int szam = 10;

szam += 3;
```

Ugyanaz, mint:

```csharp
szam = szam + 3;
```

Eredmény:

```text
13
```

Szövegeknél is használható:

```csharp
string szoveg = "Szia ";

szoveg += "Péter";
```

Ekkor:

```text
Szia Péter
```

---

# 6. `-=` – kivonás és értékadás

```csharp
int szam = 20;

szam -= 7;
```

Ugyanaz, mint:

```csharp
szam = szam - 7;
```

Eredmény:

```text
13
```

---

# 7. `*=` – szorzás és értékadás

```csharp
int szam = 10;

szam *= 5;
```

Ugyanaz, mint:

```csharp
szam = szam * 5;
```

Eredmény:

```text
50
```

---

# 8. `/=` – osztás és értékadás

```csharp
int szam = 20;

szam /= 4;
```

Ugyanaz, mint:

```csharp
szam = szam / 4;
```

Eredmény:

```text
5
```

`int` esetén itt is érvényes az egész osztás szabálya.

Például:

```csharp
int szam = 10;

szam /= 3;
```

eredménye:

```text
3
```

---

# 9. `%=` – maradékos osztás és értékadás

```csharp
int szam = 17;

szam %= 5;
```

Ugyanaz, mint:

```csharp
szam = szam % 5;
```

Eredmény:

```text
2
```

---

# 10. Az öt leggyakrabban használt összetett operátor

| Operátor | Jelentése | Hosszú forma |
| -------- | --------- | ------------ |
| `+=`     | hozzáadás | `x = x + y`  |
| `-=`     | kivonás   | `x = x - y`  |
| `*=`     | szorzás   | `x = x * y`  |
| `/=`     | osztás    | `x = x / y`  |
| `%=`     | maradék   | `x = x % y`  |

Ezeket a korábban tanult aritmetikai operátorokkal együtt érdemes megtanulni.

---

# 11. Bitenkénti értékadó operátorok

A C# az összetett értékadásnál a **bitenkénti műveleteket** is támogatja.

### `&=`

Bitenkénti AND:

```csharp
int x = 12;

x &= 10;
```

Ugyanaz, mint:

```csharp
x = x & 10;
```

---

### `|=`

Bitenkénti OR:

```csharp
int x = 12;

x |= 10;
```

Ugyanaz, mint:

```csharp
x = x | 10;
```

---

### `^=`

Bitenkénti XOR:

```csharp
int x = 12;

x ^= 10;
```

Ugyanaz, mint:

```csharp
x = x ^ 10;
```

Fontos: a `^` **nem hatványozás**, hanem XOR operátor.

---

# 12. Biteltolási értékadó operátorok

A C# biteltolásnál is rendelkezik összetett értékadó operátorokkal.

### `<<=`

Balra tolás:

```csharp
int x = 4;

x <<= 2;
```

Ez ugyanaz, mint:

```csharp
x = x << 2;
```

---

### `>>=`

Jobbra tolás:

```csharp
int x = 16;

x >>= 2;
```

Ez ugyanaz, mint:

```csharp
x = x >> 2;
```

---

### `>>>=`

Ez az újabb C# verziókban az **előjel nélküli jobb shiftet** jelenti:

```csharp
x >>>= 2;
```

Ez ugyanazt a műveletet végzi, mint:

```csharp
x = x >>> 2;
```

Ezekkel azonban érdemes csak akkor foglalkozni, amikor már ismerjük a **bitenkénti operátorokat és a bináris számábrázolást**.

---

# 13. Null-összefűző értékadás – `??=`

A C#-ban van egy különösen hasznos értékadó operátor:

```csharp
??=
```

Ez akkor ad értéket a változónak, ha annak értéke `null`.

Például:

```csharp
string nev = null;

nev ??= "Ismeretlen";
```

Ekkor:

```text
nev = "Ismeretlen"
```

Ha azonban:

```csharp
string nev = "Péter";

nev ??= "Ismeretlen";
```

akkor a változó értéke nem változik:

```text
nev = "Péter"
```

A `??=` lényegében egy rövidített forma:

```csharp
if (nev == null)
{
    nev = "Ismeretlen";
}
```

Ez különösen hasznos nullable referencia típusoknál és nullable értéktípusoknál.

---

# 14. `++` és `--` – értékadó operátorok?

A következőket:

```csharp
x++;
x--;
```

gyakran az értékadás körébe is sorolják, mert módosítják a változó értékét.

Technikailag azonban érdemes őket külön kezelni: ezek **inkrementáló és dekrementáló operátorok**.

Például:

```csharp
int x = 10;

x++;
```

ugyanazt az eredményt adja, mint:

```csharp
x += 1;
```

---

# 15. Értékadás és összehasonlítás

Nagyon fontos különbséget tenni:

```csharp
=
```

és

```csharp
==
```

között.

### `=`

Értékadás:

```csharp
int x = 10;
```

### `==`

Összehasonlítás:

```csharp
if (x == 10)
{
    // ...
}
```

Tehát:

```text
=   → értéket ad
==  → összehasonlít
```

Ez az egyik leggyakoribb kezdő programozási hiba.

---

# 16. Az értékadó operátorok teljesebb áttekintése

| Operátor | Jelentés                                |                |
| -------- | --------------------------------------- | -------------- |
| `=`      | egyszerű értékadás                      |                |
| `+=`     | összeadás + értékadás                   |                |
| `-=`     | kivonás + értékadás                     |                |
| `*=`     | szorzás + értékadás                     |                |
| `/=`     | osztás + értékadás                      |                |
| `%=`     | maradékos osztás + értékadás            |                |
| `&=`     | AND + értékadás                         |                |
| `        | =`                                      | OR + értékadás |
| `^=`     | XOR + értékadás                         |                |
| `<<=`    | balra tolás + értékadás                 |                |
| `>>=`    | jobbra tolás + értékadás                |                |
| `>>>=`   | előjel nélküli jobbra tolás + értékadás |                |
| `??=`    | null esetén értékadás                   |                |

A mindennapi programozásban a leggyakrabban ezekkel találkozunk:

```text
=
+=
-=
*=
/=
%=
??=
```

---

# 17. Értékadás és típuskonverzió

Értékadáskor a C# ellenőrzi, hogy a jobb oldali érték hozzárendelhető-e a bal oldali változó típusához.

Például:

```csharp
int szam = 10;
double ertek = szam;
```

Ez megengedett, mert az `int` → `double` implicit konverzió lehetséges.

Viszont:

```csharp
double szam = 10.5;

// int ertek = szam;
```

nem megengedett implicit módon.

Explicit konverzióra van szükség:

```csharp
int ertek = (int)szam;
```

---

# Összefoglalás

Az értékadó operátorok segítségével **értéket rendelünk változókhoz vagy módosítjuk azok aktuális értékét**.

A legfontosabbak:

```text
=       egyszerű értékadás
+=      hozzáadás és értékadás
-=      kivonás és értékadás
*=      szorzás és értékadás
/=      osztás és értékadás
%=      maradékos osztás és értékadás
??=     értékadás csak null esetén
```

Haladóbb témakörben:

```text
&=
|=
^=
<<=
>>=
>>>=
```

is fontos lehet.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Egyszerű értékadás

Hozz létre három `int` változót, és adj nekik különböző értékeket az `=` operátor segítségével.

Írd ki mindhárom változó értékét.

---

## 2. Változó módosítása

Hozz létre egy `szam` nevű változót `100` értékkel.

Ezután módosítsd az értékét többször egyszerű `=` értékadással.

Minden módosítás után írd ki az értéket.

---

## 3. `+=`

Hozz létre egy `int` változót `50` értékkel.

A `+=` operátor segítségével adj hozzá:

- `10`-et;
- `20`-at;
- `30`-at.

---

## 4. `-=`

Hozz létre egy `int` változót `1000` értékkel.

A `-=` operátor segítségével vonj ki belőle egymás után három különböző értéket.

---

## 5. `*=`

Hozz létre egy `int` változót `2` értékkel.

A `*=` segítségével szorozd meg egymás után:

- `3`-mal;
- `4`-gyel;
- `5`-tel.

---

## 6. `/=`

Hozz létre egy `double` változót `1000` értékkel.

A `/=` segítségével oszd el egymás után `2`-vel, `5`-tel és `10`-zel.

---

## 7. `%=` használata

Hozz létre egy `int` változót `157` értékkel.

A `%=` operátor segítségével határozd meg a `10`-zel való osztás maradékát.

---

## 8. Műveletek kombinálása

Hozz létre egy `szam` változót `100` értékkel.

Végezd el rajta egymás után:

```text
+ 20
- 10
× 5
÷ 2
```

Az egyes műveletekhez kizárólag az összetett értékadó operátorokat használd.

---

## 9. Fizetés módosítása

Egy dolgozó fizetése `400000` Ft.

A programban:

1. adj hozzá `50000` Ft-ot;
2. majd vonj le `20000` Ft-ot;
3. végül emeld meg 10%-kal.

Használj értékadó operátorokat.

---

## 10. Pontszám

Egy játékos pontszáma kezdetben `0`.

A program során:

- kapjon `100` pontot;
- kapjon további `50` pontot;
- veszítsen `25` pontot;
- kapjon `200` pontot.

Az érték módosításához használj összetett értékadó operátorokat.

---

## 11. Szöveg összefűzése

Hozz létre egy `string` változót:

```text
"Szia"
```

A `+=` segítségével fűzd hozzá:

```text
", Péter!"
```

Írd ki az eredményt.

---

## 12. Többszörös értékadás

Hozz létre három `int` változót.

Egyetlen értékadási kifejezéssel adj mindháromnak `100` értéket.

---

## 13. `++` és `+=` összehasonlítása

Hozz létre két változót azonos kezdőértékkel.

Az egyik értékét `++` segítségével növeld, a másikét `+= 1` segítségével.

Ellenőrizd, hogy az eredmény azonos-e.

---

## 14. `??=` alapfeladat

Hozz létre egy nullable `string` változót `null` értékkel.

A `??=` operátor segítségével adj neki alapértelmezett szöveget.

---

## 15. `??=` meglévő értékkel

Hozz létre egy `string` változót, amely már tartalmaz egy nevet.

Használd a `??=` operátort egy másik név megadására.

Vizsgáld meg, hogy megváltozott-e az eredeti érték.

---

## 16. Egyszerű bankszámla

Hozz létre egy `egyenleg` változót `100000` Ft kezdőértékkel.

Szimulálj:

- egy `25000` Ft-os befizetést;
- egy `10000` Ft-os befizetést;
- egy `30000` Ft-os kifizetést.

Használj összetett értékadó operátorokat.

---

## 17. Készletkezelés

Egy raktárban kezdetben `500` termék található.

Szimuláld értékadó operátorok segítségével:

- 100 termék érkezését;
- 50 termék eladását;
- 75 termék érkezését;
- 200 termék eladását.

Írd ki a végső készletet.

---

## 18. Számláló

Készíts egy számlálót `0` kezdőértékkel.

Egy ciklus segítségével növeld az értékét `+=` operátorral minden iterációban.

A ciklus fusson tízszer.

---

## 19. Bitenkénti értékadás

Hozz létre két egész számot.

Próbáld ki rajtuk:

```text
&=
|=
^=
```

operátorokat.

Írd ki minden művelet után az eredményt.

---

## 20. Egyszerű számológép értékadó operátorokkal

Készíts programot, amely:

1. bekér egy kezdőértéket;
2. bekér egy műveletet (`+`, `-`, `*`, `/`);
3. bekér egy második számot;
4. az értékadó operátorok segítségével módosítja az eredeti változót;
5. kiírja a végeredményt.

Például:

```text
Kezdőérték: 100
Művelet: *
Második szám: 5

Eredmény: 500
```
