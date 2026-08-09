# Mi a különbség az `SDK` és a `Runtime` között?

A **.NET SDK (Software Development Kit)** és a **.NET Runtime** két különböző célra szolgáló összetevő.

- A **Runtime** egy .NET alkalmazás **futtatásához** szükséges.
- Az **SDK** a .NET alkalmazások **fejlesztéséhez** szükséges.

Egyszerűen megfogalmazva:

> **Ha csak használni (futtatni) szeretnél egy .NET alkalmazást, elegendő a Runtime. Ha fejleszteni is szeretnél, akkor az SDK-ra van szükséged.**

---

# A Runtime feladata

A **.NET Runtime** biztosítja az alkalmazások futtatásához szükséges környezetet.

Többek között tartalmazza:

- a **CLR (Common Language Runtime)** futtatókörnyezetet;
- a **JIT (Just-In-Time) fordítót**;
- a **Garbage Collectort (GC)**;
- az alapvető .NET osztálykönyvtárakat.

A Runtime **nem tartalmaz fordítót**, ezért új programokat nem lehet vele készíteni.

### Mire használható?

- Meglévő .NET alkalmazások futtatása.
- Saját vagy mások által készített programok használata.

---

# Az SDK feladata

Az **SDK (Software Development Kit)** a fejlesztéshez szükséges teljes eszközkészlet.

Tartalmazza:

- a **.NET Runtime-ot**;
- a **C# fordítót (csc)**;
- a **`dotnet` parancssori eszközt**;
- projekt- és sablonkezelő eszközöket;
- build és publish eszközöket.

Az SDK-val új projekteket hozhatunk létre, lefordíthatjuk, futtathatjuk és publikálhatjuk őket.

---

# Az SDK és a Runtime kapcsolata

```text
            .NET SDK

 ┌──────────────────────────┐
 │                          │
 │  Fordító (csc)           │
 │  dotnet CLI              │
 │  Projekt sablonok        │
 │  Build eszközök          │
 │                          │
 │     .NET Runtime         │
 │   (CLR, JIT, GC stb.)    │
 │                          │
 └──────────────────────────┘
```

Az SDK **magában foglalja a Runtime-ot**.

Ezért ha telepíted az SDK-t, külön Runtime telepítésére általában nincs szükség.

---

# Mire használható a Runtime?

Példa:

Egy fejlesztő elkészít egy alkalmazást:

```text
Szamologep.exe
```

A felhasználó csak futtatni szeretné.

Ehhez elegendő a megfelelő .NET Runtime telepítése.

---

# Mire használható az SDK?

Ha szeretnél új projektet létrehozni:

```bash
dotnet new console
```

Programot fordítani:

```bash
dotnet build
```

Programot futtatni:

```bash
dotnet run
```

Vagy kiadni (publish):

```bash
dotnet publish
```

akkor SDK szükséges.

---

# Mit tartalmaznak?

| Funkció               | Runtime | SDK |
| --------------------- | :-----: | :-: |
| CLR                   |    ✔    |  ✔  |
| JIT fordító           |    ✔    |  ✔  |
| Garbage Collector     |    ✔    |  ✔  |
| Alaposztálykönyvtárak |    ✔    |  ✔  |
| C# fordító (`csc`)    |    ✖    |  ✔  |
| `dotnet new`          |    ✖    |  ✔  |
| `dotnet build`        |    ✖    |  ✔  |
| `dotnet publish`      |    ✖    |  ✔  |
| Projekt sablonok      |    ✖    |  ✔  |

---

# Telepítés

Ha a hivatalos .NET telepítőt használod, általában két lehetőség közül választhatsz:

- **Runtime**
- **SDK**

Ha fejlesztő vagy, szinte mindig az **SDK** telepítése ajánlott.

---

# Hogyan ellenőrizhető?

Telepített SDK-k listája:

```bash
dotnet --list-sdks
```

Példa:

```text
9.0.100
10.0.100-preview
```

---

Telepített Runtime-ok listája:

```bash
dotnet --list-runtimes
```

Példa:

```text
Microsoft.NETCore.App 9.0.0
Microsoft.AspNetCore.App 9.0.0
```

---

# Gyakorlati példa

Tegyük fel, hogy letöltesz egy .NET-ben írt számlázóprogramot.

- **Használni szeretnéd** → elegendő a Runtime.
- **Módosítani vagy továbbfejleszteni szeretnéd** → szükséged lesz az SDK-ra.

---

# Mikor melyiket telepítsük?

| Feladat                         | Szükséges |
| ------------------------------- | --------- |
| Program futtatása               | Runtime   |
| Konzolos alkalmazás fejlesztése | SDK       |
| ASP.NET Core fejlesztés         | SDK       |
| Hibakeresés                     | SDK       |
| Fordítás                        | SDK       |
| Új projekt létrehozása          | SDK       |

---

# Összefoglalás

A **.NET Runtime** a .NET alkalmazások futtatásához szükséges környezet: tartalmazza a **CLR**, a **JIT fordító**, a **Garbage Collector** és az alapvető osztálykönyvtárak komponenseit. Ezzel szemben a **.NET SDK** a fejlesztéshez szükséges teljes eszközkészlet, amely a Runtime mellett tartalmazza a C# fordítót, a `dotnet` parancssori eszközöket, projekt-sablonokat és build/publish funkciókat is. Röviden: **Runtime = futtatás**, **SDK = fejlesztés + futtatás**.
