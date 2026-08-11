# Mi a `böngésző` és mi a feladata?

A **böngésző (web browser)** egy olyan kliensprogram, amelynek segítségével a felhasználó **weboldalakat és webalkalmazásokat érhet el az interneten vagy helyi hálózaton keresztül**.

Ismertebb böngészők például:

- Google Chrome
- Mozilla Firefox
- Microsoft Edge
- Safari
- Opera

A böngésző a **kliensoldalon** helyezkedik el:

```text
┌──────────────────┐
│    FELHASZNÁLÓ   │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│     BÖNGÉSZŐ     │
│                  │
│ Chrome / Firefox │
│ Edge / Safari    │
└────────┬─────────┘
         │
         │ HTTP / HTTPS
         ▼
┌──────────────────┐
│     BACKEND      │
│     SZERVER      │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│    ADATBÁZIS     │
└──────────────────┘
```

---

# 1. Weboldalak letöltése

A böngésző egyik legfontosabb feladata, hogy **HTTP vagy HTTPS kéréseket küldjön a szervereknek**.

Ha beírjuk a címsorba:

```text
https://example.com
```

a böngésző kapcsolatot kezdeményez a szerverrel.

Egyszerűsítve:

```text
Böngésző
    │
    │ GET /
    ▼
Webszerver
    │
    │ HTTP válasz
    ▼
Böngésző
```

---

# 2. HTML feldolgozása

A szerver például HTML-kódot küldhet:

```html
<h1>Könyvesbolt</h1>
<p>Üdvözöljük!</p>
```

A böngésző ezt **értelmezi és megjeleníti**.

A felhasználó ebből már ezt látja:

```text
Könyvesbolt

Üdvözöljük!
```

A böngésző tehát nem egyszerűen letölti a HTML-t, hanem **feldolgozza és kirendereli**.

---

# 3. CSS feldolgozása

A HTML elsősorban a dokumentum szerkezetét határozza meg, a CSS pedig a megjelenést.

Például:

```css
h1 {
    font-size: 32px;
}
```

A böngésző feldolgozza a CSS-t, majd ennek megfelelően jeleníti meg az oldalt.

```text
HTML
 ↓
szerkezet

CSS
 ↓
megjelenés

Böngésző
 ↓
képernyő
```

---

# 4. JavaScript futtatása

A modern weboldalak jelentős része JavaScriptet is használ.

Például:

```javascript
document.querySelector('button').addEventListener('click', () => {
    alert('Sikeres kattintás!');
});
```

A böngésző JavaScript-motorja végrehajtja ezt a kódot.

A Chrome például a **V8 JavaScript-motort** használja.

---

# 5. Webalkalmazások futtatása

A böngésző ma már nem csak statikus weboldalak megjelenítésére szolgál.

Komplex alkalmazások is futtathatók benne:

- Gmail
- Google Docs
- online áruházak
- banki alkalmazások
- adminisztrációs felületek
- React alkalmazások

Például:

```text
┌─────────────────────────┐
│        BÖNGÉSZŐ         │
│                         │
│   React alkalmazás      │
│          ↓              │
│      JavaScript         │
│          ↓              │
│      HTTP / HTTPS       │
│          ↓              │
│       Backend API       │
└─────────────────────────┘
```

---

# 6. HTTP-kérések küldése

A böngésző a webes kommunikáció egyik legfontosabb kliense.

Például JavaScriptből:

```javascript
fetch('/api/books');
```

A böngésző elküldi a HTTP-kérést:

```http
GET /api/books HTTP/1.1
```

A szerver pedig válaszol:

```http
HTTP/1.1 200 OK
Content-Type: application/json
```

---

# 7. HTTP-válaszok feldolgozása

A böngésző képes feldolgozni a szerver válaszait.

Például JSON esetén:

```json
[
    {
        "title": "Egri csillagok"
    }
]
```

A JavaScript ezt feldolgozhatja:

```javascript
const response = await fetch('/api/books');
const books = await response.json();
```

Ezután a frontend megjelenítheti az adatokat.

---

# 8. DOM létrehozása

A böngésző a HTML-ből egy **DOM-ot (Document Object Model)** hoz létre.

Például:

```html
<body>
    <h1>Könyvek</h1>
    <p>Egri csillagok</p>
</body>
```

A böngésző ezt egy objektumstruktúraként kezeli:

```text
Document
   │
   └── html
        │
        └── body
             ├── h1
             │    └── "Könyvek"
             │
             └── p
                  └── "Egri csillagok"
```

A JavaScript ezt a struktúrát módosíthatja.

---

# 9. Felhasználói események kezelése

A böngésző érzékeli a felhasználói műveleteket.

Például:

- kattintás,
- billentyűlenyomás,
- egérmozgás,
- görgetés,
- űrlap elküldése.

JavaScriptben például:

```javascript
button.addEventListener('click', () => {
    console.log('Kattintás történt.');
});
```

---

# 10. Űrlapok kezelése

A böngésző képes HTML-űrlapok kezelésére.

Például:

```html
<form>
    <input type="text" />
    <input type="password" />
    <button>Bejelentkezés</button>
</form>
```

A böngésző:

- megjeleníti az űrlapot,
- fogadja a beírt adatokat,
- bizonyos HTML-validációkat végrehajt,
- elküldheti az adatokat a szervernek.

---

# 11. Cookie-k és webes tárolók kezelése

A böngésző különböző adatokat is képes tárolni.

Például:

### Cookie

```text
sessionId=abc123
```

### localStorage

```javascript
localStorage.setItem('theme', 'dark');
```

### sessionStorage

Ezek különböző célokra használhatók, például munkamenethez, beállításokhoz vagy kliensoldali állapot tárolásához.

---

# 12. Biztonsági feladatok

A böngésző fontos biztonsági mechanizmusokat is alkalmaz.

Ilyen például a **Same-Origin Policy**, amely korlátozza, hogy egy weboldal milyen más eredetű erőforrásokhoz férhet hozzá.

A böngésző emellett kezeli például:

- HTTPS/TLS kapcsolatokat,
- tanúsítványokat,
- cookie-k biztonsági attribútumait,
- CORS szabályokat,
- sandboxolást.

Ezért a böngésző nem egyszerűen egy „HTML-megjelenítő”, hanem egy összetett, biztonsági szempontból is erősen szabályozott futtatási környezet.

---

# 13. A böngésző fontosabb részei

Egyszerűsített formában:

```text
┌─────────────────────────────┐
│          BÖNGÉSZŐ            │
│                             │
│  ┌───────────────────────┐  │
│  │ Rendering engine      │  │
│  │ HTML + CSS feldolgozás│  │
│  └───────────────────────┘  │
│                             │
│  ┌───────────────────────┐  │
│  │ JavaScript engine     │  │
│  │ JavaScript futtatása  │  │
│  └───────────────────────┘  │
│                             │
│  ┌───────────────────────┐  │
│  │ Networking             │  │
│  │ HTTP / HTTPS           │  │
│  └───────────────────────┘  │
│                             │
│  ┌───────────────────────┐  │
│  │ Storage / Security    │  │
│  │ Cookie, CORS, stb.    │  │
│  └───────────────────────┘  │
└─────────────────────────────┘
```

---

# 14. Böngésző, frontend és backend kapcsolata

Érdemes ezt a három fogalmat megkülönböztetni:

### Böngésző

Egy **program**, például Chrome vagy Firefox.

### Frontend

A webalkalmazás **kliensoldali része**, amely a böngészőben fut.

### Backend

A **szerveroldali alkalmazás**, amely a kéréseket feldolgozza.

Például:

```text
Felhasználó
     │
     ▼
┌─────────────┐
│   Chrome    │  ← böngésző
│             │
│ React app   │  ← frontend
└──────┬──────┘
       │
       │ HTTPS
       ▼
┌─────────────┐
│  ASP.NET    │  ← backend
│  / Node.js  │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│  Adatbázis  │
└─────────────┘
```

---

# 15. Mi történik egy weboldal megnyitásakor?

Ha például beírjuk:

```text
https://example.com
```

nagyon leegyszerűsítve a következő történik:

```text
1. URL megadása
       ↓
2. DNS-feloldás
       ↓
3. Kapcsolat létrehozása
       ↓
4. HTTPS esetén TLS-kézfogás
       ↓
5. HTTP-kérés küldése
       ↓
6. Szerver feldolgozza
       ↓
7. HTTP-válasz érkezik
       ↓
8. HTML feldolgozása
       ↓
9. CSS feldolgozása
       ↓
10. JavaScript futtatása
       ↓
11. Oldal kirenderelése
       ↓
12. Felhasználó látja az oldalt
```

---

# Összefoglalás

A **böngésző** egy kliensprogram és egyben egy összetett futtatási környezet, amely lehetővé teszi weboldalak és webalkalmazások használatát.

Legfontosabb feladatai:

- **HTTP/HTTPS kérések küldése**
- **HTTP-válaszok fogadása**
- **HTML feldolgozása**
- **CSS feldolgozása**
- **JavaScript futtatása**
- **weboldalak kirenderelése**
- **DOM kezelése**
- **felhasználói események kezelése**
- **űrlapok kezelése**
- **cookie-k és webes tárolók kezelése**
- **biztonsági szabályok betartatása**
- **frontend alkalmazások futtatása**

A legfontosabb összefüggés:

```text
┌──────────────┐
│  BÖNGÉSZŐ    │
│              │
│  FRONTEND    │
└──────┬───────┘
       │
       │ HTTP / HTTPS
       ▼
┌──────────────┐
│   BACKEND    │
└──────┬───────┘
       │
       ▼
┌──────────────┐
│  ADATBÁZIS   │
└──────────────┘
```

**Röviden:** a böngésző a felhasználó oldalán futó program, amely a frontend kódot végrehajtja, a webes tartalmat megjeleníti, és HTTP/HTTPS segítségével kommunikál a backend szerverekkel.
