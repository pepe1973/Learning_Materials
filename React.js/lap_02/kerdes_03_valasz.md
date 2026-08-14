# # Mi az `src` mappa szerepe?

Az **`src` (source)** mappa a React alkalmazás **forráskódjának központi helye**. Ide kerül az alkalmazás fejlesztés során írt kódjának nagy része.

Egy kezdő React + Vite projektben például:

```text
src/
├── assets/
├── App.css
├── App.jsx
├── index.css
└── main.jsx
```

## Mi kerülhet az `src` mappába?

### React komponensek

```text
src/
└── components/
    ├── Header.jsx
    ├── Footer.jsx
    └── BookCard.jsx
```

### Oldalak

```text
src/
└── pages/
    ├── HomePage.jsx
    ├── BooksPage.jsx
    └── LoginPage.jsx
```

### Egyéb JavaScript fájlok

Például:

```text
src/
├── hooks/
├── services/
├── utils/
└── contexts/
```

### CSS és egyéb erőforrások

```text
src/
├── styles/
└── assets/
```

---

## Mi történik ezekkel a fájlokkal?

Az `src` fájljait a **Vite feldolgozza és buildeli**.

Például:

```text
src/
   │
   ├── App.jsx
   ├── main.jsx
   ├── components/
   └── styles/
          │
          ▼
       Vite
          │
          ▼
      buildelés
          │
          ▼
       dist/
```

A fejlesztés során tehát elsősorban az `src` mappában dolgozunk, míg a kész alkalmazás előállított fájljai a build során általában a **`dist`** mappába kerülnek.

---

## `src` és `public` különbsége

Ez egy fontos különbség:

| `src`                      | `public`                                        |
| -------------------------- | ----------------------------------------------- |
| Forráskód                  | Statikus fájlok                                 |
| Vite feldolgozza           | Vite jellemzően változtatás nélkül szolgálja ki |
| `.jsx`, `.js`, `.css` stb. | képek, faviconok stb.                           |
| Importálható               | Közvetlen URL-en érhető el                      |
| Build folyamat része       | Közvetlenül másolható a buildbe                 |

### Röviden

> **Az `src` mappa a React alkalmazás forráskódjának helye. Itt találhatók a komponensek, oldalak, JavaScript/JSX fájlok, CSS-ek és az alkalmazás működéséhez szükséges egyéb forrásfájlok.**

A legfontosabb gondolat:

```text
src = amit a fejlesztő megír
        ↓
      Vite
        ↓
dist = amit a böngészőnek kiszolgálunk
```
