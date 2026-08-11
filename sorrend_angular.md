Természetesen. Egy apró pontosítás: a mai Angular neve egyszerűen **Angular**; az **AngularJS** a régebbi, 1.x ág neve. Ha a mai, TypeScript-alapú Angularra gondolsz, ezt a sorrendet ajánlom.

## Angular tanulási sorrend

### 1. Webes és JavaScript-alapok

- HTML
- CSS
- JavaScript
- DOM
- eseménykezelés
- HTTP
- JSON
- REST API
- Promise
- `async/await`

### 2. TypeScript

- típusok
- változók
- függvények
- objektumok
- interface
- `type`
- class
- constructor
- access modifierök
- generikusok
- enumok
- modulok
- `import` / `export`

### 3. Angular alapfogalmak

- Mi az Angular?
- Angular története
- Angular és TypeScript kapcsolata
- komponensalapú architektúra
- SPA
- dependency injection
- Angular CLI
- Angular alkalmazás felépítése

### 4. Angular projekt létrehozása

- Node.js
- npm
- Angular CLI
- projekt létrehozása
- fejlesztői szerver
- build
- projektstruktúra
- `angular.json`
- `package.json`

### 5. Angular komponensek

- komponens fogalma
- komponens létrehozása
- selector
- template
- style
- standalone component
- komponensek egymásba ágyazása

### 6. Template-ek és template syntax

- interpoláció
- property binding
- event binding
- kétirányú adatbinding
- template expression
- template reference variable

Például:

```html
<h1>{{ title }}</h1>
<button (click)="save()">Mentés</button>
```

### 7. Adatbinding

- interpolation
- property binding
- event binding
- two-way binding
- `[property]`
- `(event)`
- `[(...)]`

### 8. Feltételes megjelenítés

- `@if`
- `@else`
- feltételes renderelés
- régebbi Angular-kód esetén `*ngIf`

### 9. Listák

- `@for`
- tömbök megjelenítése
- `track`
- dinamikus listák
- elemek hozzáadása
- módosítása
- törlése

Régebbi Angular-kódban találkozhatsz:

```html
<li *ngFor="let book of books"></li>
```

### 10. Event kezelés

- `(click)`
- `(input)`
- `(change)`
- `(submit)`
- `$event`
- saját események

### 11. Űrlapok

- template-driven forms
- reactive forms
- `FormControl`
- `FormGroup`
- `FormArray`
- `Validators`
- validáció
- hibák megjelenítése

### 12. Komponensek közötti kommunikáció

- szülő → gyermek
- `input`
- gyermek → szülő
- `output`
- `EventEmitter`
- modern signal-alapú input/output
- közös adatok kezelése

```text
Szülő
  │
  │ adat
  ▼
Gyermek
  │
  │ esemény
  ▼
Szülő
```

### 13. Lifecycle

- komponens életciklusa
- inicializálás
- frissítés
- eltávolítás
- `ngOnInit`
- `ngOnChanges`
- `ngOnDestroy`
- modern lifecycle API-k

### 14. Dependency Injection

Ez az Angular egyik **legfontosabb sajátossága**.

- dependency injection fogalma
- dependency
- injector
- provider
- service injektálása
- `inject()`
- constructor injection
- provider scope

### 15. Services

- service létrehozása
- service szerepe
- üzleti logika elkülönítése
- közös adatok kezelése
- service és komponens kapcsolata

Például:

```text
Component
    │
    ▼
 Service
    │
    ▼
 REST API
```

### 16. Routing

- Angular Router
- route
- `Router`
- `Routes`
- `routerLink`
- `router-outlet`
- dinamikus route
- route paraméter
- query paraméter
- nested route
- 404 oldal
- programozott navigáció
- route guard

### 17. Angular HTTP kliens

- `HttpClient`
- GET
- POST
- PUT
- PATCH
- DELETE
- JSON
- HTTP státuszkódok
- request
- response
- HTTP hibák

```text
Angular
   │
   │ HTTP
   ▼
REST API
   │
   ▼
Backend
   │
   ▼
Adatbázis
```

### 18. CRUD alkalmazás

Érdemes itt elkészíteni egy teljes alkalmazást:

```text
Create
Read
Update
Delete
```

Például egy könyvkezelő alkalmazást:

```text
Könyvek
│
├── lista
├── új könyv
├── módosítás
└── törlés
```

Ez az egyik legjobb mérföldkő az Angular alapjainak elsajátítására.

### 19. RxJS

Angularban nagyon fontos.

- Observable
- Observer
- Subscription
- `subscribe()`
- `pipe()`
- operátorok
- `map`
- `filter`
- `tap`
- `switchMap`
- `catchError`
- `debounceTime`
- `combineLatest`
- `forkJoin`

### 20. Observable és HTTP együtt

- HTTP Observable
- API-adatok kezelése
- loading state
- error state
- subscription
- subscription megszüntetése
- async pipe

### 21. `async` pipe

- Observable megjelenítése template-ben
- automatikus feliratkozás
- automatikus leiratkozás
- `async` pipe és subscription kapcsolata

### 22. Angular Signals

A modern Angular egyik fontos állapotkezelési mechanizmusa.

- `signal()`
- signal olvasása
- signal módosítása
- `computed()`
- `effect()`
- signal és komponens
- signal és template
- signal és Observable kapcsolata

### 23. Állapotkezelés

- lokális state
- komponens state
- megosztott state
- globális state
- service alapú state
- Signals
- RxJS
- NgRx

### 24. Route Guard és jogosultságkezelés

- authentication
- authorization
- route guard
- védett route
- login állapot
- jogosultsági szintek

### 25. Interceptorok

- HTTP interceptor
- request módosítása
- response kezelése
- authentication token hozzáadása
- központi hibakezelés
- logging

Például:

```text
Component
    ↓
HttpClient
    ↓
Interceptor
    ↓
HTTP kérés
    ↓
Backend
```

### 26. Hibakezelés

- TypeScript hibák
- Angular hibák
- HTTP hibák
- RxJS `catchError`
- globális hibakezelés
- felhasználóbarát hibaüzenetek

### 27. Lazy loading

- lazy-loaded route
- dinamikus import
- code splitting
- kezdeti betöltés csökkentése
- feature-ök külön betöltése

### 28. Angular architektúra

Egy nagyobb alkalmazás szerkezete például:

```text
src/
│
├── app/
│   ├── components/
│   ├── pages/
│   ├── services/
│   ├── models/
│   ├── guards/
│   ├── interceptors/
│   ├── pipes/
│   └── ...
│
├── assets/
└── styles.css
```

Meg kell tanulni, hogy **melyik logika hová kerüljön**.

### 29. Pipes

- pipe fogalma
- beépített pipe-ok
- `date`
- `currency`
- `number`
- `uppercase`
- `lowercase`
- saját pipe készítése

### 30. Direktívák

- direktíva fogalma
- attribute directive
- saját direktíva
- DOM viselkedésének módosítása

### 31. Saját komponensek és újrafelhasználhatóság

- reusable component
- input/output
- content projection
- `ng-content`
- komponenskönyvtárak
- UI komponensek

### 32. Angular Material / UI könyvtárak

- Angular Material
- gombok
- táblázatok
- dialog
- snackbar
- form elemek
- navigáció
- reszponzív felület

### 33. Tesztelés

- unit teszt
- komponens teszt
- service teszt
- HTTP teszt
- Vitest
- Angular testing tools
- end-to-end teszt
- Playwright

### 34. Teljesítmény-optimalizálás

- change detection
- OnPush
- Signals
- `track`
- lazy loading
- code splitting
- memoizálás
- felesleges renderelések csökkentése

### 35. TypeScript + Angular haladó szinten

- fejlett generikusok
- utility type-ok
- típusbiztos API-k
- typed forms
- typed routing
- saját típusok és modellek

### 36. Backend-integráció

Ezen a szinten egy teljes stack alkalmazást érdemes készíteni:

```text
Angular
   │
   │ REST API
   ▼
Express / Django
   │
   ▼
MongoDB / MySQL / PostgreSQL
```

Például:

```text
Angular
   ↓
Express.js
   ↓
MongoDB
```

vagy:

```text
Angular
   ↓
Django REST API
   ↓
SQLite / PostgreSQL
```

### 37. SSR és modern Angular

Végül:

- SSR
- SSG
- hydration
- Angular SSR
- prerendering
- server-side rendering
- full-stack Angular alkalmazások

---

# Rövidített tanulási útvonal

Ha a teljes listát egyetlen sorrendbe sűrítjük:

```text
1.  HTML / CSS / JavaScript
        ↓
2.  TypeScript
        ↓
3.  Angular alapfogalmak
        ↓
4.  Angular CLI + Vite
        ↓
5.  Komponensek
        ↓
6.  Template syntax
        ↓
7.  Adatbinding
        ↓
8.  @if / @for
        ↓
9.  Event kezelés
        ↓
10. Űrlapok
        ↓
11. Komponensek közötti kommunikáció
        ↓
12. Lifecycle
        ↓
13. Dependency Injection
        ↓
14. Services
        ↓
15. Routing
        ↓
16. HttpClient
        ↓
17. CRUD
        ↓
18. RxJS
        ↓
19. Observable
        ↓
20. async pipe
        ↓
21. Signals
        ↓
22. State management
        ↓
23. Guards
        ↓
24. Interceptors
        ↓
25. Hibakezelés
        ↓
26. Lazy loading
        ↓
27. Pipes
        ↓
28. Direktívák
        ↓
29. Projektarchitektúra
        ↓
30. Angular Material
        ↓
31. Tesztelés
        ↓
32. Teljesítmény-optimalizálás
        ↓
33. Haladó TypeScript
        ↓
34. Backend-integráció
        ↓
35. SSR / SSG / hydration
```

### A három nagy frontend framework összehasonlításához

A **React → Vue → Angular** tanulási sorrendben sok közös fogalommal fogsz találkozni:

| Fogalom           | React         | Vue                | Angular         |
| ----------------- | ------------- | ------------------ | --------------- |
| Komponens         | ✓             | ✓                  | ✓               |
| Props/Input       | Props         | Props              | Input           |
| Események         | Events        | Emits              | Output          |
| Lokális állapot   | `useState`    | `ref` / `reactive` | Signals         |
| Lifecycle         | `useEffect`   | Lifecycle Hooks    | Lifecycle Hooks |
| Routing           | React Router  | Vue Router         | Angular Router  |
| State management  | Redux/Zustand | Pinia              | Signals/NgRx    |
| API               | `fetch`/Axios | `fetch`/Axios      | `HttpClient`    |
| Reactive rendszer | Hooks         | Reactivity         | Signals + RxJS  |
| Template          | JSX           | HTML template      | HTML template   |
| Nyelv             | JavaScript/TS | JavaScript/TS      | **TypeScript**  |

**Angularnál különösen fontos a TypeScript, a Dependency Injection, az RxJS, a Signals és az Angular Router**, mert ezek adják az Angular sajátos működésének jelentős részét.
