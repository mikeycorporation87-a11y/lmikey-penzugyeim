# Pénzügyeim

Egyszerű, statikus pénzügyi nyilvántartó app. Bevételek, kiadások és egyenleg
havi bontásban, kategóriákkal, havi trend grafikonnal és Excel exporttal.

## Funkciók

- Bevételek és kiadások nyilvántartása kategóriákkal
- Havi navigáció és összesítők (bevétel / kiadás / egyenleg)
- Trend grafikon (oszlop + vonal)
- Kategória bontás (fánk diagram)
- **Excel export** több munkalappal (összesítő, kategóriák, havi részletes)
- **JSON mentés / import** biztonsági másolathoz
- Adatok a böngésző `localStorage`-jában tárolódnak (kizárólag a saját gépeden)

## Helyi futtatás

A `index.html` önálló — bármelyik böngészőben megnyitható, nem kell szerver.
Vagy egy egyszerű HTTP szerver:

```bash
python3 -m http.server 8000
# vagy
npx serve .
```

## Railway deploy

1. Töltsd fel a fájlokat egy GitHub repóba (vagy húzd be Railway CLI-vel).
2. A Railway dashboardon: **New Project → Deploy from GitHub repo**.
3. Válaszd ki a repót — Railway automatikusan érzékeli a `Dockerfile`-t és buildelni kezd.
4. Build után a Settings → Networking alatt kattints a **Generate Domain** gombra a publikus URL-hez.

A `PORT` env változót a Railway automatikusan beállítja, az nginx config template
ezt használja induláskor (`envsubst` segítségével, ami az nginx:alpine image része).

## Railway CLI-vel (alternatíva)

```bash
railway login
railway init
railway up
railway domain
```

## Struktúra

```
penzugyeim/
├── index.html           # Az egész alkalmazás (HTML + CSS + JS egy fájlban)
├── Dockerfile           # Nginx-alapú konténer
├── nginx.conf.template  # Nginx config a PORT env változó támogatással
├── railway.json         # Railway build/deploy config
├── .dockerignore
└── README.md
```

## Adattárolás

Az app a böngésző `localStorage`-jét használja, kulcs: `penzugyeim:tranzakciok`.
Az adatok nem hagyják el a böngésződet, nincs backend, nincs adatbázis.

Biztonsági mentéshez használd a **Mentés (JSON)** gombot rendszeresen. Új gépen vagy
böngészőben az **Import (JSON)** gombbal töltheted vissza az adataidat.

## Excel export struktúra

A letöltött `penzugyeim.xlsx` az alábbi munkalapokat tartalmazza:

- **Összesítő**: havi bevétel / kiadás / egyenleg + végösszeg
- **Kategóriák**: kategóriánként összesített bevétel és kiadás
- **YYYY-hónap**: minden hónapnak külön munkalap a részletes tranzakciókkal

## Színek

A paletta természetes, meleg árnyalatokra épül:
- Sötétzöld `#2A4D3E` — domináns szín, főcímek, egyenleg
- Arany `#CFA043` — akcentus, gombok, hangsúly
- Zsálya `#8BA17D` — másodlagos szöveg, bevételek
- Homok `#E2DCD3` — keretek, halvány háttér
- Krém `#FDF8F0` — fő háttér
- Terrakotta `#B76E55` — kiadások, törlés
