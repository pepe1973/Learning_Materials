# Mit takar a `boxing` és az `unboxing` fogalom?

A C#-ban a **boxing** és az **unboxing** az **érték típusok** és a **referencia típusok** közötti átalakítást jelenti. Leggyakrabban akkor találkozunk velük, amikor egy érték típusú változót `object` típusba helyezünk, majd onnan visszanyerjük az eredeti érték típusú értéket.

---

# 1. Boxing

A **boxing** során egy **érték típusú értéket** egy referencia típusú `object` változóba helyezünk.

Például:

```csharp
int szam = 100;

object adat = szam;
```

Itt:

```text
int
 ↓
boxing
 ↓
object
```

A `szam` értéke bekerül egy objektumba, amelyre az `adat` változó hivatkozik.

Egyszerűsített szemléltetés:

```text
szam
 │
 ▼
┌─────────┐
│   100   │   ← int érték
└─────────┘

        boxing
           ↓

adat
 │
 ▼
┌─────────────┐
│   object    │
│      ↓      │
│     100     │
└─────────────┘
```

A boxing során tehát az érték típusú értékből egy **objektum jön létre a heapen**, amely tartalmazza az értéket.

---

# 2. Mikor történik boxing?

A legegyszerűbb eset:

```csharp
int szam = 42;

object obj = szam;
```

De például egy metódus paraméterének átadásakor is történhet:

```csharp
void Kiir(object adat)
{
    Console.WriteLine(adat);
}

int szam = 100;

Kiir(szam);
```

A `Kiir()` metódus `object` paramétert vár, ezért a `szam` értékén **boxing** történik.

---

# 3. Unboxing

Az **unboxing** a boxing ellentéte.

Egy `object` típusú változóban lévő érték típusú értéket visszaalakítunk az eredeti érték típusra.

```csharp
int szam = 100;

object obj = szam;     // boxing

int masik = (int)obj;  // unboxing
```

Folyamat:

```text
int
 ↓
boxing
 ↓
object
 ↓
unboxing
 ↓
int
```

Az unboxingnál **explicit típusátalakítást** kell alkalmazni:

```csharp
int masik = (int)obj;
```

---

# 4. Nagyon fontos: az unboxing típusa egyezzen

Ha ezt tesszük:

```csharp
int szam = 100;
object obj = szam;
```

akkor helyes:

```csharp
int eredmeny = (int)obj;
```

Viszont ez hibát okoz:

```csharp
double eredmeny = (double)obj;
```

Annak ellenére, hogy egy `int` értéket matematikailag át lehet alakítani `double`-re.

Az `object` valójában egy **boxed `int` értéket** tartalmaz, ezért először `int`-té kell unboxolni.

```csharp
int szam = (int)obj;
double eredmeny = szam;
```

---

# 5. Boxing és unboxing együtt

Egy teljes példa:

```csharp
int eredeti = 25;

// Boxing
object obj = eredeti;

// Unboxing
int visszakapott = (int)obj;

Console.WriteLine(eredeti);
Console.WriteLine(visszakapott);
```

Eredmény:

```text
25
25
```

A folyamat:

```text
        BOXING
int ──────────────► object
 │                    │
 │                    │
 │                    ▼
25                  25
 │                    │
 └────────────────────┘
        UNBOXING
```

---

# 6. Miért van szükség boxingra?

Azért, mert az `object` a .NET típus rendszerében minden típus közös őse.

Ez lehetővé teszi például, hogy egy `object` változó különböző típusú adatokat tároljon:

```csharp
object adat;

adat = 100;
adat = "Hello";
adat = true;
```

Amikor az `int` értéket az `object` változóba helyezzük:

```csharp
adat = 100;
```

akkor boxing történik.

A `string` és a `bool` esetében más részletek is vannak, de a `bool` érték típus, ezért ott szintén boxing történhet.

---

# 7. Boxing és referencia típusok

Fontos, hogy **nem minden típusnál történik boxing**.

A boxing elsősorban **érték típus → `object` / referencia típus** átalakítás.

Például:

```csharp
int szam = 10;
object obj = szam;       // BOXING
```

Viszont:

```csharp
string nev = "Péter";
object obj = nev;        // NEM boxing
```

A `string` eleve referencia típus, ezért itt egyszerűen egy referencia kerül az `object` változóba.

---

# 8. Boxing teljesítménybeli hatása

A boxingnak lehet teljesítménybeli költsége.

Például:

```csharp
int szam = 10;
object obj = szam;
```

A rendszernek létre kell hoznia egy objektumot a heapen, és abba kell becsomagolnia az `int` értékét.

Ha ezt nagyon sokszor tesszük, az:

- memóriafoglalással jár;
- többletmunkát jelent;
- növelheti a garbage collector terhelését.

Ezért teljesítményérzékeny kódban érdemes elkerülni a szükségtelen boxingot.

---

# 9. Boxing generikus típusoknál

A modern C# programozásban a **generikus típusok** sok esetben segítenek elkerülni a boxingot.

Például egy nem generikus kollekció:

```csharp
ArrayList lista = new ArrayList();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

Az `int` értékek `object`-ként kerülnek a listába, ezért boxing történik.

Ezzel szemben:

```csharp
List<int> lista = new List<int>();

lista.Add(10);
lista.Add(20);
lista.Add(30);
```

Itt nincs szükség arra, hogy az `int` értékeket `object`-be csomagoljuk.

Ez az egyik fontos oka annak, hogy a modern C# programozásban a **generikus kollekciókat** részesítjük előnyben.

---

# 10. Boxing és unboxing összefoglalva

|                          | Boxing                 | Unboxing               |
| ------------------------ | ---------------------- | ---------------------- |
| Irány                    | érték típus → `object` | `object` → érték típus |
| Példa                    | `object o = 10;`       | `int x = (int)o;`      |
| Explicit cast kell?      | Általában nem          | Igen                   |
| Objektum jön létre?      | Igen                   | Nem új boxing objektum |
| Van teljesítményköltség? | Igen                   | Igen                   |

A legfontosabb példa:

```csharp
int szam = 100;

// Boxing
object obj = szam;

// Unboxing
int eredmeny = (int)obj;
```

Tehát nagyon röviden:

> **Boxing:** egy érték típusú értéket `object`-be „becsomagolunk”.

> **Unboxing:** az `object`-ben lévő értéket visszavesszük az eredeti érték típusba.

És egy fontos szabály:

**Az unboxing során az eredeti érték típusnak megfelelő típust kell megadni.**
