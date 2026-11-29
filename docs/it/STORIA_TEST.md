# Storia dei test (Italiano)

## Fix accettati

Tre switch locali sono stati provati insieme e accettati:
`VICTORY_DRAW_CULL_AUTO=1`, `VICTORY_ROOT_CONST_CACHE=1`,
`VICTORY_BAKE_DETECT_CACHE=1`. L'utente ha detto che guidando c'era meno stutter
e che le immagini erano molto buone. Exe: SHA `1462EAB8...`.

## Impostazioni salvate

Dal menu F1 sono stati salvati `VICTORY_MENU_FG_TYPE=dlss` e
`VICTORY_MENU_FRAMEGEN=6`. Il menu dice 6X, non 4X: se si vuole 4X va chiesto
prima di cambiare.

## Quattro cache nuovi

Costruiti in una build dedicata, tutti default off nel binario e accesi solo dal
profilo. Non era un crash: il gioco ha fatto il riavvio dopo il warm-up. Però
entrando nel mondo il frame è crollato a 1,7 fps / 594 ms e poi 3,3 fps / 300 ms,
con circa 1200 pipeline in creazione. L'utente ha chiesto di fermare e tornare al
profilo buono. I profili individuali esistono ma non sono stati provati.

## Stato attuale

Con frame generation l'utente vede circa 50/60 FPS, ma le texture caricano ancora
lentamente. Ray tracing rimandato. Nessun push pubblico senza ok.
