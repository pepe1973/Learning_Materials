# Mit értünk `algoritmus` alatt?

Az **algoritmus** egy **egyértelmű, véges számú, meghatározott sorrendben végrehajtandó lépésekből álló utasítássorozat**, amely egy adott probléma megoldására szolgál.

Egyszerűbben megfogalmazva:

> **Az algoritmus egy pontos recept arra, hogyan kell egy feladatot lépésről lépésre végrehajtani.**

Az algoritmus **független a programozási nyelvtől**. Ugyanaz az algoritmus megvalósítható C#, Java, Python, JavaScript vagy bármely más programozási nyelven.

---

# Miért fontos az algoritmus?

A számítógép nem tud önállóan "kitalálni" egy megoldást. Pontosan meg kell mondanunk neki:

- mit kell csinálnia;
- milyen sorrendben;
- milyen feltételek mellett;
- mikor kell befejeznie a végrehajtást.

Ezt írja le az algoritmus.

---

# Mindennapi példa

Egy recept is algoritmusnak tekinthető.

### Feladat

Készítsünk egy csésze teát.

### Algoritmus

1. Forralj vizet.
2. Tedd a teafiltert a bögrébe.
3. Öntsd rá a forró vizet.
4. Várj 3 percet.
5. Vedd ki a filtert.
6. Ízlés szerint adj hozzá cukrot vagy citromot.

Ha valaki ezeket a lépéseket ugyanebben a sorrendben végrehajtja, mindig ugyanazt az eredményt kapja.

---

# Programozási példa

### Feladat

Két szám összeadása.

### Algoritmus

1. Olvasd be az első számot.
2. Olvasd be a második számot.
3. Add össze őket.
4. Írd ki az eredményt.

Pszeudokód:

```text id="w4prhu"
BE a
BE b

összeg = a + b

KI összeg
```

Ez az algoritmus bármely programozási nyelven megvalósítható.

---

# Az algoritmus tulajdonságai

## 1. Egyértelmű

Minden lépés pontosan meghatározott.

Például:

❌ Rossz:

```text id="8bd95l"
Számold ki valahogy.
```

✔ Jó:

```text id="bptpxa"
Összeg = első szám + második szám
```

---

## 2. Véges

Az algoritmusnak egyszer be kell fejeződnie.

Példa:

```text id="aq8v4h"
1.
2.
3.
Vége.
```

Nem lehet végtelen ciklus, hacsak nem ez a program célja (például egy webszerver folyamatos működése).

---

## 3. Meghatározott sorrend

A lépések sorrendje fontos.

Példa:

```text id="qvtubv"
1. Nyisd ki az ajtót.
2. Menj be.
```

Nem célszerű fordított sorrendben végrehajtani.

---

## 4. Bemenet

Az algoritmus gyakran adatokat kap.

Például:

```text id="ihqcg7"
5
7
```

---

## 5. Kimenet

Az algoritmus eredményt ad.

Például:

```text id="fv5zws"
12
```

---

# Az algoritmus felépítése

```text id="3g5gvq"
Bemenet

     │

     ▼

Algoritmus

     │

     ▼

Kimenet
```

---

# Algoritmus és program kapcsolata

```text id="1bz2iw"
Probléma

     │

     ▼

Algoritmus

     │

     ▼

Programozási nyelv

     │

     ▼

Program
```

Az algoritmus a **megoldás logikája**, míg a program ennek konkrét megvalósítása.

---

# Algoritmus leírásának módjai

## 1. Szöveges leírás

```text id="q6qk7d"
Olvasd be a számot.

Ha pozitív,

írd ki.

Ellenkező esetben

írj ki hibát.
```

---

## 2. Pszeudokód

```text id="eckqaz"
BE szám

HA szám > 0

    KI szám

KÜLÖNBEN

    KI "Hiba"

VÉGE
```

---

## 3. Folyamatábra

```text id="g08ytq"
Kezdés

   │

Beolvasás

   │

Szám > 0 ?

 /      \

Igen    Nem

 │        │

Kiírás  Hiba

 │        │

 └──┬─────┘

    │

   Vége
```

---

# Alapvető algoritmikus szerkezetek

Minden algoritmus három alapvető vezérlési szerkezetből épül fel.

## 1. Szekvencia

A lépések egymás után hajtódnak végre.

```text id="4yqzt4"
Olvasd be

Számolj

Írd ki
```

---

## 2. Elágazás

Feltételtől függően más-más útvonal következik.

```text id="uzd6xj"
Ha esik az eső

    vigyél esernyőt

különben

    ne vigyél
```

---

## 3. Ismétlés

Ugyanazokat a lépéseket többször hajtjuk végre.

```text id="kjlwm9"
Amíg van feladat

    dolgozz
```

---

# Jó algoritmus jellemzői

- Egyértelmű.
- Átlátható.
- Véges.
- Hatékony.
- Könnyen megérthető.
- Kevés erőforrást használ.
- Könnyen módosítható.

---

# Algoritmus és hatékonyság

Két algoritmus ugyanazt az eredményt adhatja, de nem azonos sebességgel.

Például:

- az egyik 1 másodperc alatt végez;
- a másik 10 perc alatt.

Ezért fontos az algoritmusok hatékonyságának vizsgálata (például idő- és memóriaigény szempontjából).

---

# Hétköznapi példák algoritmusokra

- recept elkészítése;
- LEGO összeszerelési útmutató;
- GPS útvonaltervezés;
- lift vezérlése;
- ATM működése;
- keresés egy telefon névjegyzékében;
- banki átutalás feldolgozása.

---

# Összefoglalás

Az **algoritmus** egy pontosan meghatározott, véges lépéssorozat, amely egy adott probléma megoldását írja le. Meghatározza, hogy milyen bemenetből milyen műveletek végrehajtásával milyen kimenetet kapunk. Az algoritmus független a programozási nyelvtől, ezért ugyanaz a megoldási elv számos különböző nyelven megvalósítható. A programozás alapja nem maga a kódírás, hanem a jó algoritmus megtervezése: ha az algoritmus helyes és jól felépített, annak megvalósítása különböző programozási nyelveken már elsősorban szintaktikai feladat.
