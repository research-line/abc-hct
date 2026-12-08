# Atkin–Lehner-Sektorschranken, universelle l-Potenzsättigung und explizite Primpotenz-Elimination über Frey-Kurven — Begleitarbeit v0.1

[English](README.md)

**Atkin–Lehner-Sektorschranken, universelle l-Potenzsättigung und explizite Primpotenz-Elimination über Frey-Kurven**, von Lukas Geiger. Version 0.1, 8 December 2026.

- Zenodo-Eintrag (v0.1): [10.5281/zenodo.24973400](https://doi.org/10.5281/zenodo.24973400)
- Concept-DOI (alle Versionen, zum Zitieren verwenden): [10.5281/zenodo.24973399](https://doi.org/10.5281/zenodo.24973399)
- Lizenz: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

Dies ist eine Begleitarbeit zu Paper A ([10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). Sie beweist die unbedingte universelle l-Potenz-Altformsättigung 0 <= v_l(deg phi_E) - v_l(r_E^{new,eps}) <= v_l(c_old(E)) <= v_l(Phi(E)) für alle Primzahlen l >= 5 auf minimalen quadratfreien Frey-Kurven mit voller rationaler 2-Torsion, die Petersson-freie Atkin–Lehner-Sektorschranke log r_E^{new,eps} << N_E / 2^{omega(N_E)} + N_E^{1/2+o(1)}, die exakte euklidische Kovolumen-Projektionsidentität samt Split-Prim-Abgrenzung (NG-M19a/b) sowie den unbedingten Ausschluss von p = 3 und 300/301 ungeraden Primbasen 5 <= p <= 2000 (p != 17) auf |p^r - q^s| = 16 für r, s >= 5, gcd(rs,6)=1 neben dem Neumann–Setzer-Entweichsatz (NG-M14), gestützt durch neun kalte 5-Gate-Lean-4-Zertifikate.

Anspruchsgrenze: Eigenständige unbedingte modulare und diophantische Sätze; polynomielle Sektorschranken bei beschränktem omega(N_E) sowie Primbasen p, q > 2000 auf |p^r - q^s| = 16 bleiben in diesem Frey-Rahmen offen.

## Dateien

- [Englisches PDF](frey_sector_saturation_router_v0.1_en.pdf), 18 Seiten, und [Quelle](frey_sector_saturation_router_v0.1_en.tex).
- [Deutsches PDF](frey_sector_saturation_router_v0.1_de.pdf), 17 Seiten, und [Quelle](frey_sector_saturation_router_v0.1_de.tex).
- [manifest.json](manifest.json) mit SHA-256-Prüfsummen und Bytegrößen aller Dateien.

## Kompilierung

Aus diesem Verzeichnis dreimal je Sprache mit pdfLaTeX übersetzen:

```sh
pdflatex -interaction=nonstopmode -halt-on-error frey_sector_saturation_router_v0.1_en.tex
pdflatex -interaction=nonstopmode -halt-on-error frey_sector_saturation_router_v0.1_de.tex
```

## Zitierweise

Bitte über die Concept-DOI [10.5281/zenodo.24973399](https://doi.org/10.5281/zenodo.24973399) zitieren, die stets auf die neueste Version verweist.

Copyright © 2026 Lukas Geiger. Dieses Paper-Paket steht unter CC BY 4.0. Für die Software des Repositorys gilt weiterhin die MIT-Lizenz.
