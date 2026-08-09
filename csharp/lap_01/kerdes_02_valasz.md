# Mi a `.NET`?

A **.NET** (ejtsd: _dotnet_) egy **ingyenes, nyílt forráskódú (open source), többplatformos fejlesztői platform**, amelyet a Microsoft fejleszt és tart karban. Segítségével különféle típusú alkalmazások készíthetők, például webes, asztali, mobil- és felhőalapú alkalmazások.

Egyszerűbben megfogalmazva:

> **A .NET egy olyan platform, amely biztosítja a programok futtatásához szükséges környezetet, valamint a fejlesztéshez szükséges könyvtárakat és eszközöket.**

A **C#** egy programozási nyelv, míg a **.NET** az a platform, amelyen a C#-ban írt alkalmazások futnak.

---

# Rövid történeti áttekintés

- **2002** – Megjelent az első **.NET Framework**, amely elsősorban Windows rendszereken futott.
- **2016** – Megjelent a **.NET Core**, amely már Windows, Linux és macOS rendszereket is támogatott.
- **2020** – A .NET Core és a .NET Framework fejlesztési iránya egyesült **.NET 5** néven.
- Azóta évente jelennek meg új verziók (.NET 6, 7, 8, 9, ...), amelyek tovább bővítik a platform képességeit.

---

# Mire használható a .NET?

A .NET segítségével fejleszthetünk:

- Konzolos alkalmazásokat
- Webalkalmazásokat
- REST API-kat
- Mikro-szolgáltatásokat
- Windows asztali alkalmazásokat
- Mobilalkalmazásokat
- Felhőszolgáltatásokat
- IoT alkalmazásokat
- Játékokat (például a Unity játékmotor C# nyelvet használ)

---

# A .NET felépítése

```text
                 .NET Platform
                       │
 ┌─────────────────────┼─────────────────────┐
 │                     │                     │
 ▼                     ▼                     ▼
Programozási      Futtatókörnyezet      Osztálykönyvtárak
   nyelvek              (CLR)              (BCL/FCL)
 │
 ├── C#
 ├── F#
 └── Visual Basic
```

A .NET több részből áll:

- **Programozási nyelvek** (például C#, F#, Visual Basic)
- **CLR (Common Language Runtime)** – a programok futtatásáért felelős környezet
- **Osztálykönyvtárak** – előre elkészített funkciók és API-k ezrei

---

# A .NET fő összetevői

## 1. CLR (Common Language Runtime)

A CLR a .NET futtatókörnyezete.

Feladatai többek között:

- a program futtatása;
- memóriakezelés;
- Garbage Collection;
- kivételkezelés;
- biztonsági ellenőrzések;
- Just-In-Time (JIT) fordítás.

---

## 2. BCL (Base Class Library)

A BCL a .NET alapvető osztálykönyvtára.

Például:

- fájlkezelés;
- hálózati kommunikáció;
- szövegkezelés;
- dátumkezelés;
- kollekciók;
- matematikai műveletek.

Ennek köszönhetően sok gyakori feladatot nem kell a nulláról megírni.

---

## 3. SDK (Software Development Kit)

A .NET SDK tartalmazza:

- a fordítót;
- a parancssori eszközöket;
- projektkezelő eszközöket;
- sablonokat új projektek létrehozásához.

Például:

```bash
dotnet new console
dotnet build
dotnet run
dotnet publish
```

---

## 4. Runtime

A Runtime szükséges a lefordított alkalmazások futtatásához.

Ha csak futtatni szeretnél egy .NET alkalmazást, általában elegendő a Runtime telepítése; fejlesztéshez az SDK szükséges.

---

# Hogyan fut egy C# program?

```text
C# forráskód

       │

       ▼

C# fordító

       │

       ▼

IL (Intermediate Language)

       │

       ▼

CLR

       │

       ▼

JIT fordítás

       │

       ▼

Natív gépi kód

       │

       ▼

Program futása
```

A C# forráskódot először **IL (Intermediate Language)** köztes nyelvre fordítják. Futáskor a CLR a **JIT (Just-In-Time)** fordító segítségével alakítja ezt natív gépi kóddá.

---

# A .NET előnyei

- Platformfüggetlen (Windows, Linux, macOS)
- Nyílt forráskódú
- Ingyenesen használható
- Nagy teljesítmény
- Automatikus memóriakezelés
- Gazdag osztálykönyvtár
- Kiváló fejlesztői eszközök
- Egységes fejlesztési környezet

---

# .NET és .NET Framework

| .NET Framework                          | Modern .NET           |
| --------------------------------------- | --------------------- |
| Csak Windows                            | Windows, Linux, macOS |
| Fejlesztése lezárult, karbantartási mód | Aktív fejlesztés      |
| Régi vállalati alkalmazások             | Új fejlesztések       |
| Korlátozott platformtámogatás           | Többplatformos        |

Új projektekhez általában a **modern .NET** használata ajánlott.

---

# A .NET ökoszisztéma

A .NET platform számos fejlesztési keretrendszert foglal magában, például:

- **ASP.NET Core** – webalkalmazások és REST API-k fejlesztésére
- **Entity Framework Core** – adatbázis-kezeléshez
- **.NET MAUI** – többplatformos mobil- és asztali alkalmazásokhoz
- **Windows Forms** – klasszikus Windows alkalmazásokhoz
- **WPF (Windows Presentation Foundation)** – modern Windows felhasználói felületekhez

---

# C# és .NET kapcsolata

Gyakori tévhit, hogy a C# és a .NET ugyanaz.

- **C#** → programozási nyelv
- **.NET** → fejlesztői platform

Egy hasonlat:

- **C#** olyan, mint egy beszélt nyelv (például a magyar).
- **.NET** olyan, mint az a környezet, amely lehetővé teszi, hogy ezen a nyelven írt programok elkészüljenek és fussanak.

---

# Összefoglalás

A **.NET** egy modern, nyílt forráskódú, többplatformos fejlesztői platform, amely biztosítja a C# és más támogatott nyelveken írt alkalmazások futtatásához szükséges környezetet, valamint gazdag osztálykönyvtárakat és fejlesztői eszközöket. A .NET segítségével ugyanazon alapokra építve készíthetők konzolos, webes, mobil-, asztali és felhőalapú alkalmazások, ezért napjaink egyik legfontosabb szoftverfejlesztési platformja.
