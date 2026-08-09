# Milyen `null-kezelő operátorok` léteznek `C#` esetén?

# Null-kezelő operátorok C#-ban

A C#-ban több olyan operátor is létezik, amelyek segítségével a **`null` érték kezelését** egyszerűbbé és biztonságosabbá tehetjük.

A legfontosabb null-kezelő operátorok:

| Operátor | Megnevezés                | Mire használható?                                       |
| -------- | ------------------------- | ------------------------------------------------------- |
| `?.`     | null-feltételes operátor  | Csak akkor hajt végre műveletet, ha az érték nem `null` |
| `?[]`    | null-feltételes indexelés | Null-biztos indexelés                                   |
| `??`     | null-összefűző operátor   | Alapértelmezett értéket ad, ha az érték `null`          |
| `??=`    | null-összefűző értékadás  | Csak `null` esetén ad értéket                           |
| `!`      | null-forgiving operátor   | Jelzi a fordítónak, hogy az érték várhatóan nem `null`  |

Fontos, hogy a `?` karakternek több különböző szerepe is lehet C#-ban. Például nullable típusoknál is találkozhatunk vele:

```csharp
int? szam;
```

Ez azonban **nem ugyanaz**, mint a `?.` null-feltételes operátor.

---

# 1. Null-feltételes operátor – `?.`

A `?.` segítségével biztonságosan érhetünk el egy objektum tulajdonságát vagy metódusát.

Nézzük először a problémát:

```csharp
string nev = null;

Console.WriteLine(nev.Length);
```

Ez futás közben `NullReferenceException` kivételt okozhat, mert a `nev` értéke `null`.

A `?.` használatával:

```csharp
string nev = null;

Console.WriteLine(nev?.Length);
```

Ha `nev` `null`, akkor a kifejezés eredménye is `null`, és nem történik `NullReferenceException`.

Ha viszont:

```csharp
string nev = "Péter";

Console.WriteLine(nev?.Length);
```

akkor az eredmény:

```text
5
```

---

# 2. `?.` objektumoknál

Nemcsak `string` esetén használható.

Például:

```csharp
class Ember
{
    public string Nev { get; set; }
}
```

Ha:

```csharp
Ember ember = null;
```

akkor:

```csharp
Console.WriteLine(ember?.Nev);
```

nem okoz `NullReferenceException` hibát.

A kifejezés eredménye `null` lesz.

---

# 3. `?.` metódushívásnál

A null-feltételes operátor metódushívásnál is használható:

```csharp
string nev = null;

int? hossz = nev?.Length;
```

Hasonlóan:

```csharp
Ember ember = null;

ember?.Bemutatkozik();
```

Ha `ember` `null`, akkor a `Bemutatkozik()` metódus nem kerül meghívásra.

Ha nem `null`, akkor a metódus meghívódik.

---

# 4. Null-feltételes indexelés – `?[]`

A `?[]` segítségével null-biztosan érhetünk el egy tömbelemhez vagy indexelhető elemhez.

Például:

```csharp
string[] nevek = null;

Console.WriteLine(nevek?[0]);
```

Ha a `nevek` értéke `null`, akkor nem történik `NullReferenceException`.

Az eredmény `null`.

Ha:

```csharp
string[] nevek = { "Péter", "Anna", "János" };

Console.WriteLine(nevek?[0]);
```

akkor:

```text
Péter
```

A `?[]` tehát lényegében az indexelés null-biztos változata.

---

# 5. Null-összefűző operátor – `??`

A `??` segítségével **alapértelmezett értéket adhatunk**, ha egy kifejezés eredménye `null`.

Például:

```csharp
string nev = null;

string eredmeny = nev ?? "Ismeretlen";
```

Az `eredmeny` értéke:

```text
Ismeretlen
```

Ha azonban:

```csharp
string nev = "Péter";

string eredmeny = nev ?? "Ismeretlen";
```

akkor:

```text
Péter
```

marad az eredmény.

---

# 6. A `??` működése

A:

```csharp
string eredmeny = nev ?? "Ismeretlen";
```

nagyjából úgy értelmezhető:

```csharp
if (nev != null)
{
    eredmeny = nev;
}
else
{
    eredmeny = "Ismeretlen";
}
```

Tehát:

```text
nem null → az eredeti érték
null     → az alapértelmezett érték
```

---

# 7. `??` nullable értéktípusokkal

A `??` nemcsak referencia típusokkal használható.

Például:

```csharp
int? szam = null;

int eredmeny = szam ?? 100;
```

Ekkor:

```text
eredmeny = 100
```

Ha:

```csharp
int? szam = 25;

int eredmeny = szam ?? 100;
```

akkor:

```text
eredmeny = 25
```

---

# 8. Null-összefűző értékadás – `??=`

A `??=` azt jelenti:

> **Csak akkor adj értéket a változónak, ha az jelenleg `null`.**

Például:

```csharp
string nev = null;

nev ??= "Ismeretlen";
```

Ezután:

```text
nev = "Ismeretlen"
```

Ha azonban:

```csharp
string nev = "Péter";

nev ??= "Ismeretlen";
```

akkor a változó értéke változatlan marad:

```text
nev = "Péter"
```

---

# 9. `??=` és `??` különbsége

Nagyon fontos megkülönböztetni őket.

### `??`

Egy **új értéket állít elő**:

```csharp
string nev = null;

string eredmeny = nev ?? "Ismeretlen";
```

A `nev` nem változik.

---

### `??=`

Magát a **változót módosítja**, ha `null`:

```csharp
string nev = null;

nev ??= "Ismeretlen";
```

Ekkor `nev` értéke is megváltozik.

Tehát:

```text
??   → alapértelmezett értéket választ
??=  → alapértelmezett értéket ad a változónak
```

---

# 10. Null-forgiving operátor – `!`

A null-forgiving operátor szintén `!` karakter, de **nem azonos a logikai NEM (`!`) operátorral**.

Például:

```csharp
string? nev = null;

string masikNev = nev!;
```

A `!` itt azt jelzi a fordítónak:

> „Tudom, hogy ez az érték itt nem `null`.”

Ez elsősorban a **nullable reference type** rendszerrel kapcsolatban fontos.

---

# 11. A null-forgiving operátor nem ellenőriz

Ez nagyon fontos!

A:

```csharp
nev!
```

**nem ellenőrzi**, hogy a `nev` ténylegesen nem `null`.

Csak a fordítónak szól.

Például:

```csharp
string? nev = null;

string masikNev = nev!;

Console.WriteLine(masikNev.Length);
```

A program futás közben ettől még `NullReferenceException` hibát kaphat.

Tehát:

```text
! → nem teszi nem-null értékké a változót
! → csak elnyomja a nullable figyelmeztetést
```

Ezért körültekintően kell használni.

---

# 12. `?.` és `??` együtt

A két operátor nagyon gyakran együtt használható.

Például:

```csharp
string? nev = null;

string eredmeny = nev?.ToUpper() ?? "NINCS NÉV";
```

A működés:

```text
nev nem null
    ↓
ToUpper()
    ↓
eredmény

nev null
    ↓
?
    ↓
null
    ↓
??
    ↓
"NINCS NÉV"
```

Ez egy nagyon gyakori és hasznos C#-os megoldás.

---

# 13. `?.` + `??` objektumoknál

Például:

```csharp
Ember? ember = null;

string nev = ember?.Nev ?? "Ismeretlen";
```

Ha `ember` `null`, akkor:

```text
ember?.Nev → null
```

majd:

```text
null ?? "Ismeretlen"
```

eredménye:

```text
"Ismeretlen"
```

---

# 14. Többszintű null-kezelés

A `?.` egymás után is használható:

```csharp
string? varos = ember?.Cim?.Varos?.Nev;
```

A rendszer csak akkor lép tovább, ha az előző objektum nem `null`.

Ez különösen hasznos egymásba ágyazott objektumoknál.

Például:

```text
ember
  ↓
Cim
  ↓
Varos
  ↓
Nev
```

Ha bármelyik elem `null`, akkor a teljes kifejezés `null` lehet.

---

# 15. Null-kezelés metódushívással

A `?.` eseményeknél is használható.

Például:

```csharp
ValtozasTortent?.Invoke();
```

Ez azt jelenti, hogy a `ValtozasTortent` esemény csak akkor kerül meghívásra, ha van hozzá feliratkozott kezelő.

Ez már inkább az **eseménykezelés** témaköréhez kapcsolódik.

---

# 16. A `?` többféle szerepe

C#-ban könnyű összekeverni a különböző `?` használatokat.

### Nullable értéktípus

```csharp
int? kor;
```

A `kor` lehet `null`.

### Null-feltételes operátor

```csharp
ember?.Nev
```

Null-biztos hozzáférés.

### Null-feltételes indexelés

```csharp
nevek?[0]
```

Null-biztos indexelés.

### Null-összefűző operátor

```csharp
nev ?? "Ismeretlen"
```

Alapértelmezett érték.

### Null-összefűző értékadás

```csharp
nev ??= "Ismeretlen";
```

Értékadás csak `null` esetén.

---

# 17. A legfontosabb null-kezelő operátorok

Érdemes ezt a négyet különösen jól megtanulni:

```text
?.    → null-biztos hozzáférés
?[]   → null-biztos indexelés
??    → alapértelmezett érték
??=   → alapértelmezett értékadás
```

A `!` null-forgiving operátor inkább akkor kerül elő, amikor már ismerjük a **nullable reference types** működését.

---

# 18. Összefoglaló példa

A következő kód több null-kezelő megoldást is alkalmaz:

```csharp
string? nev = null;

string eredmeny = nev?.ToUpper() ?? "ISMERETLEN";

Console.WriteLine(eredmeny);
```

Működése:

```text
nev
 ↓
null
 ↓
nev?.ToUpper()
 ↓
null
 ↓
?? "ISMERETLEN"
 ↓
"ISMERETLEN"
```

---

# Null-kezelő operátorok – összefoglaló

| Operátor | Megnevezés                | Példa             | Funkció                               |
| -------- | ------------------------- | ----------------- | ------------------------------------- |
| `?.`     | null-feltételes           | `obj?.Nev`        | Null esetén nem folytatja a műveletet |
| `?[]`    | null-feltételes indexelés | `tomb?[0]`        | Null-biztos indexelés                 |
| `??`     | null-összefűző            | `nev ?? "Nincs"`  | Alapértelmezett érték                 |
| `??=`    | null-összefűző értékadás  | `nev ??= "Nincs"` | Értékadás csak `null` esetén          |
| `!`      | null-forgiving            | `nev!`            | Nullable figyelmeztetés elnyomása     |

A mindennapi C# programozásban a **`?.`, `??` és `??=`** különösen fontosak.

---

# Gyakorlófeladatok – megoldás nélkül

## 1. Null érték vizsgálata `??` segítségével

Hozz létre egy nullable `string` változót `null` értékkel.

A `??` operátor segítségével adj neki egy `"Ismeretlen"` alapértelmezett értéket, és írd ki az eredményt.

---

## 2. Null-feltételes hosszmeghatározás

Hozz létre egy `string?` változót.

A `?.` segítségével határozd meg a szöveg hosszát úgy, hogy `null` esetén ne keletkezzen kivétel.

---

## 3. `??=` használata

Hozz létre egy `string?` változót `null` értékkel.

A `??=` segítségével adj neki egy alapértelmezett nevet.

Írd ki a változó értékét.

---

## 4. `??` és `??=` összehasonlítása

Készíts két nullable `string` változót.

Az egyiknél `??`, a másiknál `??=` segítségével adj meg alapértelmezett értéket.

Vizsgáld meg, mi történik magával a változóval.

---

## 5. Null-biztos tömbkezelés

Hozz létre egy `string[]?` típusú tömböt.

A `?[]` segítségével próbáld meg elérni a tömb első elemét úgy, hogy a tömb `null` értéke ne okozzon kivételt.

---

## 6. Objektum null-kezelése

Hozz létre egy `Ember` osztályt `Nev` tulajdonsággal.

Hozz létre egy `Ember?` változót `null` értékkel.

A `?.` segítségével próbáld meg lekérni a nevet.

---

## 7. Alapértelmezett név

Hozz létre egy nullable `Ember` objektumot.

A program írja ki:

```text
Péter
```

ha van név, egyébként:

```text
Ismeretlen személy
```

Használd együtt a `?.` és `??` operátorokat.

---

## 8. Többszintű objektum

Hozz létre az alábbi struktúrához hasonló osztályokat:

```text
Ember
 └── Cim
      └── Varos
           └── Nev
```

Vizsgáld meg `?.` segítségével a város nevét úgy, hogy bármelyik objektum lehet `null`.

---

## 9. Nullable egész szám

Hozz létre egy:

```csharp
int?
```

típusú változót.

Ha az értéke `null`, adj neki `100` alapértelmezett értéket a `??` segítségével.

Ezután próbáld ki nem `null` értékkel is.

---

## 10. Null-biztos felhasználói adatok

Készíts egy egyszerű `Felhasznalo` osztályt:

- `Nev`
- `Email`
- `Telefonszam`

tulajdonságokkal.

A program kezelje azt az esetet, amikor:

- a felhasználó objektum `null`;
- a név `null`;
- az e-mail `null`;
- a telefonszám `null`.

Használd a `?.`, `??` és `??=` operátorokat, és adj megfelelő alapértelmezett értékeket.
