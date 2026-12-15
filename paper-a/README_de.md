# Die abc-Landschaft · Paper A v2.2

[English](README.md) · [Zenodo v2.2](https://zenodo.org/records/25220963) · [Alle Versionen](https://doi.org/10.5281/zenodo.21916900)

**Ein Atlas der Beweise, offenen Wege und Hindernisse** von Lukas Geiger. Die neue Fassung führt von der Summe **1 + 8 = 9** zu drei verschiedenen Fragen. Welche außergewöhnlichen Summen passen noch in ein Größenintervall? Welche Primzahl müsste eine unmögliche Teilbarkeit erfüllen? Und welche Eigenschaft der Frey-Kurve müsste für jede Summe gelten?

- [Deutsch, 58 Seiten](v2.2/paper/abc_landscape_de.pdf) · [LaTeX](v2.2/paper/abc_landscape_de.tex)
- [Englisch, 54 Seiten](v2.2/paper/abc_landscape_en.pdf) · [LaTeX](v2.2/paper/abc_landscape_en.tex)
- [Prüfsummen](v2.2/manifest.json) · [Zwei Prüfergebnisse](v2.2/supplementary/lean/replay-atlas.json) · [Satztypen und Abhängigkeiten](v2.2/supplementary/lean/atlas_proof_targets.json)

Der Atlas ordnet die Beweise von OpenAI und von Alpöge, Anonymous und Claude ein. Er dokumentiert die eigenen Teilergebnisse, einschließlich ausgewählter Ansätze aus Paper B. Der Schritt von einzelnen Frey-Kurven zu einer einheitlichen Abschätzung bleibt offen.

Die Ergänzung zu Projekt 11 enthält eine strenge Höhenschranke und den Vergleich mit einem festen Tripel. Daraus entsteht im Text eine endliche Suche. [Anleitung und Eingabedateien](../alpoge/README_de.md) trennen die beiden geprüften Sätze vom weiterführenden schriftlichen Argument. Für den Atlas wird nur die Datei `ABCAtlas.ndjson` an die ursprüngliche Lösung von F02 angehängt.

Zum Setzen im Verzeichnis `v2.2/paper` je Sprache dreimal `pdflatex -interaction=nonstopmode -halt-on-error abc_landscape_de.tex` bzw. die englische Datei ausführen. Die vier Anhänge müssen daneben liegen. Für die Texte gilt [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Die Hinweise zu Mathlib stehen im Verzeichnis des Papers.

## Archiv der Version 2.1

**Vom Landschaftsbild zum Atlas: Multi-Routen-Kartographie einer laufenden Expedition zur *abc*-Vermutung** (Zenodo-Reihentitel: *The abc Landscape: Multi-Route Cartography of an Ongoing Expedition*), von Lukas Geiger. Version 2.1, 8. Dezember 2026.

- Zenodo-Eintrag (v2.1): [10.5281/zenodo.24978074](https://doi.org/10.5281/zenodo.24978074)
- Konzept-DOI (alle Versionen, zum Zitieren): [10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)
- Lizenz: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

Version 2.1 bündelt das Parshin–Moret-Bailly-Büschel-/Nef-No-Go (Klasse VI, Begleitarbeit [10.5281/zenodo.24046159](https://doi.org/10.5281/zenodo.24046159)), die 2-adische Modulgrad-Messung über 10.619 semistabile Isogenieklassen (`N <= 499.290`), die Schließungswelle Dezember 2026 `NG-M07`–`NG-M20` samt positiven Frey-Sektorsätzen (Begleitarbeiten [10.5281/zenodo.24973342](https://doi.org/10.5281/zenodo.24973342), [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378), [10.5281/zenodo.24973399](https://doi.org/10.5281/zenodo.24973399)), achtzehn kalte 5-Gate-Lean-4-Zertifikate (`0 sorry`, `leanprover/lean4:v4.36.0`) sowie eine sachliche SOTA-Abgrenzung zu L. Alpöges 41 Lean-4-Spezifikationsdateien vom 07.12.2026 (forensisches Begleitaudit [10.5281/zenodo.24977938](https://doi.org/10.5281/zenodo.24977938)). Ein Beweis der *abc*-Vermutung wird in diesem Programm nicht beansprucht.

### Dateien

- [Deutsches PDF](abc_landscape_v2.1_de.pdf), 49 Seiten, und [Quelle](abc_landscape_v2.1_de.tex).
- [Englisches PDF](abc_landscape_v2.1_en.pdf), 46 Seiten, und [Quelle](abc_landscape_v2.1_en.tex).
- KI-Offenlegungen: [DE](ai_disclosure_STANDARD_de.tex), [EN](ai_disclosure_STANDARD_en.tex).
- [manifest.json](manifest.json) mit SHA-256-Prüfsummen und Dateigrößen.

Copyright © 2026 Lukas Geiger. Dieses Paper-Paket steht unter CC BY 4.0.
