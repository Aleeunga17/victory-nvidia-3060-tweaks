# Panoramica (Italiano)

Questa repo raccoglie in modo ordinato tutto quello che abbiamo imparato per far
girare GTA VI Xbox con VIctory su una **RTX 3060 12 GB**.

Obiettivo: FPS stabili, meno stutter e meno pop-in delle texture, mantenendo
grafica e audio simili a Series S.

## Cosa c'è dentro

- `docs/FIXES_ACCEPTED.md`: i 3 fix che funzionano e sono rimasti.
- `docs/FIXES_REJECTED.md`: i 4 cache nuovi (provati insieme, troppo stutter) e
  gli altri esperimenti scartati.
- `docs/CANDIDATES.md`: idee nuove, **non** costruite e **non** testate.
- `docs/RESULTS.md`: numeri dei run misurati.
- `profiles/templates/`: profili puliti, con i percorsi personali sostituiti da
  segnaposto.
- `scripts/preflight-profile.ps1`: controllo rapido prima di un test.

## Regole semplici

- Solo commit locali: nessun push senza un ok esplicito.
- Nessun file di gioco, eseguibile, log o SDK pubblicato.
- Il gioco si avvia solo su richiesta; i tasti solo con lo strumento concordato.
- Se la grafica peggiora o fa flicker, si ferma subito e si torna al profilo buono.

Il profilo buono è `camp-all-three-fixes-fg6-dlss.json`: DLSS performance, 540,
framegen 6/DLSS, texture room 80.
