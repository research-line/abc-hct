# Arithmetische Positivität direkter Bilder: Noether-Jet-Zerlegung und ihre Konsequenz für Soulés Marge (idea-mining, Phase C)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24046159` · Version v0.1 DOI: `10.5281/zenodo.24046160`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Stand: 7. November 2026 · Leitung: `automated-verifier` (independent-review-pass, external-provider) · Status: PARTIAL_RESULT, eigene Herleitung ohne Fachprüfung; kein Claim. Bezug: ABC-SOULE-NOREPAIR-20261107, Ideenspeicher Lauf 2026-11-07 (2), Prime-Wahl P1 mit Einordnung P12.

## 1. Frage

Soulés Kette braucht deg φ_*(L) > −10k/3 für L = ω_{X/Y} − 2E₁ − 2E₂ (Rang 2); vorhanden ist −11k + Torsion mit Torsion = 4k + 4k_eff ≤ 24 (k = 4). Gibt es eine „Positivität direkter Bilder“, die deg φ_*(L) unabhängig von der Torsion an exzeptionellen Punkten nach unten beschränkt?

## 2. Noether-Jet-Zerlegung (exakt)

Sei B = 2E₁ + 2E₂ (Schnitte E_i ≅ Y). Die Restriktion liefert die exakte Sequenz auf X
  0 → ω(−B) → ω → ω|_B → 0,
und nach Anwenden von φ_*:
  0 → φ_*(ω − B) → φ_*ω → J := φ_*(ω|_B) → R¹φ_*(ω − B) → R¹φ_*ω → 0.
Ränge: φ_*ω hat Rang g = 6, φ_*(ω−B) Rang 2 (generisch), J Rang 4 (zwei Jets der Ordnung 1 an zwei Schnitten), R¹φ_*(ω−B) Rang 1 (dual zu φ_*B, Rang 1), R¹φ_*ω = O_Y. Die Abbildung φ_*ω → J ist daher generisch surjektiv, und
  **deg φ_*(ω − B) = deg φ_*ω − deg J + ℓ(Koker),  ℓ(Koker) ≥ 0 Torsionslänge.**

**Grad von J.** O_{2E} hat die Filtration 0 → O_E(−E) → O_{2E} → O_E → 0, also deg φ_*(ω|_{2E_i}) = ω·E_i + (ω·E_i − E_i²). Relative Adjunktion für Schnitte: (ω + E_i)·E_i = 0, also E_i² = −ω·E_i. Mit Prop. 5 (ω·B_i = 2k): deg J = Σ_i 3·ω·E_i = 12k.

**Grad der Hodge-Garbe.** Noether für die glatte Faserung: 12·deg φ_*ω = ω² + δ = 12k + 0, also deg φ_*ω = k.

**Kontrolle.** deg φ_*(ω − B) = k − 12k + ℓ(Koker) = −11k + ℓ(Koker): identisch mit Soulés (16)–(22) (GRR −11k) plus Torsion. ℓ(Koker) = deg(R¹φ_*(ω−B))_tor = 4k + 4k_eff nach ABC-SOULE-GAP/NOREPAIR. ∎

**Arithmetische Fassung.** Dieselbe Sequenz mit adelischen Metriken: deĝ(φ_*(L̄)) = deĝ(φ_*ω̄) − deĝ(J̄) + ℓ(Koker) + O(d), mit der arithmetischen Noether-Formel (Faltings 1984, Moret-Bailly 1989: 12·deĝ det φ_*ω̄ = ω̄² + Σ_v δ_v log Nv + Σ_σ δ(X_σ) − 4d log 2π) und der arithmetischen Adjunktion (ω̄ + Ē_i)·Ē_i = O(d) (Arakelov-Metrik). Also
  deĝ(φ_*(L̄)) ≥ ω̄²/12 + (Σδ_v log Nv + Σδ_σ)/12 − 3(ω̄·Ē₁ + ω̄·Ē₂) + ℓ(Koker) − O(d).
Nach Cor. 1 (Grad-0-Klassen) ist ω̄·Ē_i = (ω·E_i/ω²)·ω̄² + O(εω̄²) + O(d) = ω̄²/6 + …, und Faltings' δ(X_σ) ist nach unten beschränkt (Wilms 2016: explizite untere Schranke nur im Geschlecht), die δ_v sind ≥ 0. Ergebnis: deĝ(φ_*(L̄)) ≥ (1/12 − 1 + ε)ω̄² + ℓ(Koker) − O(d) = −(11/12 − ε)ω̄² + ℓ(Koker) − O(d). **Das ist exakt q = 11/12 − Torsion/ω̄², Soulés Zahl.** Keine Positivität direkter Bilder liefert mehr; der gesamte Spielraum ist ℓ(Koker).

> **NACHTRAG [C 2026-11-07] — PRÄZISIERT (zweiseitige Starrheit, aus der Review-Recherche independent-review-pass übernommen)**
> Die untere Schranke in §2 ist in Wahrheit eine Gleichung: deĝ(H_sup) ist die Weil-Höhe von P' bezüglich det φ'_*(L') auf Y' (Grauert, Soulés (32)), und Cor. 1, angewandt auf ±(det φ'_*(L') + q⟨ω',ω'⟩) vom Grad 0, gibt |deĝ(φ_*(L̄)) + q ω̄²| ≤ ε ω̄² + O_ε(d). Der arithmetische Grad ist also asymptotisch **gleich** −q ω̄² mit q = (7 − 4k_eff/k)/12 ≥ 5/12. Eine Schranke mit c < 5/18 < q ist für Punkte großer Höhe algebraisch unmöglich; mit δ-Term ist sie Parshin–Moret-Bailly selbst. **Beleg:** `AUSWERTUNG_GEMINI_ARGON_HIGH.md` §2, `GEMINI_ARGON_HIGH_RECHERCHE.md` §2.

> **NACHTRAG [C 2026-11-07] — PRÄZISIERT (Rang-r-Marge, Ausweg A)**
> Die Reparaturrichtung „Hilfsbündel mit r ≥ 3“ hat die Marge M_r = r₁ − (2m/r)·q (zwei kleinste Minima ≤ 2/r der Summe; Faktor 2m/r, nicht m/r wie bei independent-review-pass). Sweep im Gitter ⟨G, B₁, B₂, F⟩ (local compute server, `soule_margin_rank_r.py`): kein effektives Bündel mit positiver Marge, auch nicht mit dem günstigsten Clifford-Rang. **Beleg:** `AUSWERTUNG_GEMINI_ARGON_HIGH.md` §3, `soule_margin_rank_r_result.json`.

> **NACHTRAG [C 2026-11-07] — ÜBERHOLT (durch die Rang-2-Margenidentität)**
> §2 zerlegt deg φ_*(ω − B) in Hodge-Grad, Jet-Grad und Torsion. Die zugestellte Identität −L'² + m·deg φ_*L' = −ℓ(Z) − 2m·deg V ≤ 0 (Xiaos Lemma für Pencils, nachgerechnet in `AUSWERTUNG_NOGO_UND_PHASENRAUM.md`) macht die Zerlegung überflüssig: Für jedes basispunktfreie Rang-2-Bündel ist deg φ_*L' ≤ L'²/m, also für Soulés L: ≤ −10k/3, genau die Grenze, die Soulé überschreiten müsste. Die „Bilanz“ aus §3 ist damit kein Zählergebnis, sondern eine Steigungsungleichung; Reparaturrichtungen 1–2 aus §3 entfallen für Rang 2 vollständig.

## 3. Konsequenz

1. Für die Hodge-Garbe φ_*ω̄ selbst ist arithmetische Positivität ein Satz (Noether plus δ-Schranken; Moriwaki/Kawaguchi–Moriwaki relative Bogomolov). Für das negativ getwistete Unterbündel ist der Grad **determiniert**: Hodge-Grad minus Jet-Grad plus Torsion. Der Jet-Grad 12k übersteigt den Hodge-Grad k um 11k; die Torsion kann höchstens 4k + 4k_eff = 24 (k = 4) beitragen, nötig wären mehr als 23k/3 ≈ 30,7. Es gibt in dieser Faserung mit diesem Bündel **keinen anderen Beitrag**. Damit ist die Nicht-Reparierbarkeit (ABC-SOULE-NOREPAIR-20261107) strukturell erklärt: Nicht die Zählweise ist das Problem, sondern die Bilanz.
2. Jede Reparatur muss die Bilanz ändern: kleinerer Jet-Grad (weniger oder flachere Verschwindungsbedingungen, d. h. anderer Twist B) oder größerer Hodge-Grad (andere Faserung, größeres Geschlecht) oder verteilte Torsion (Fasern, in denen h⁰ des Twists überall springt, P6). Die Marge m/(r₁ − mq) muss danach neu berechnet werden; die durchgerechneten Alternativen (ρ-Pullbacks uF + v𝓛 bis u = 6, nicht-spezielle Bündel vom Fasergrad 7) ergaben keine positive Marge.
3. **Einordnung (P12).** deĝ(φ_*ω̄_{X_P}) = d·h_Fal(Jac X_P) + archimedische Terme. Über Noether ist Parshins ω̄_P² ≤ c·δ(F) + O(d) gleichwertig zu 12·d·h_Fal(Jac X_P) ≤ (c + 1)δ(F) + O(d) bis auf die nichtnegativen Terme δ_v (gute Reduktion außerhalb des festen S) und δ_σ. Die gesuchte „Positivität“ ist also die Frey–Szpiro-Höhenvermutung für die Geschlecht-6-Jacobischen der Fasern über Zahlkörpern F wachsenden Grades, mit expliziter Abhängigkeit von log|Δ_F|. Das ist dieselbe Wand wie bei allen anderen Routen (Frey-Periode, Kongruenzmasse, Hüllenvolumen), nur in einem anderen Geschlecht.

## 4. Ergebnis der Exploration

Negativ, aber scharf: Es gibt keine arithmetische Positivität direkter Bilder, die Soulés Marge retten könnte, weil der Grad des Unterbündels exakt bestimmt ist und der einzige freie Term (Torsion an exzeptionellen Punkten) gezählt und zu klein ist. Die Reparaturrichtungen sind benannt (Twist, Faserung, verteilte Torsion) und liegen außerhalb der vorliegenden Konstruktion.

## Nicht behauptet

Keine Aussage über die Richtigkeit von Theorem 1 insgesamt, über Parshins Vermutung, über abc; die arithmetische Fassung in §2 verwendet Cor. 1 und die Noether-Formel mit Konstanten, die nicht nachgerechnet sind; keine Fachprüfung.

> **NACHTRAG [C 2026-11-07] — PRÄZISIERT (Lesart der 15 „positiven“ Gitterpunkte in `soule_margin_rank_r_result.json`)**
> Der Sweep meldet `positive_margin_count: 15`, alle mit m = 2, r = 2 unter der Annahme `rank_assumption: clifford-max` (Rang aus der Clifford-Schranke gesetzt, nicht berechnet) und ω·L = 0, z. B. L² = −832, deg φ_*L = χ = −412, M = 1/6. Für diese Punkte gilt −L² + 2·deg φ_*L = 832 − 824 = 8 > 0, im Widerspruch zur Rang-2-Koszul-Identität −L² + m·deg φ_*L = −ℓ(Z) − 2m·deg V ≤ 0. Da die Identität ein Satz ist, sind diese Gitterpunkte **keine Gegenbeispiele, sondern unzulässige Konfigurationen**: Die Annahme „φ_*L hat Rang 2 und das generische |L_y| ist basispunktfrei“ ist dort nicht erfüllbar (ein g¹₂ auf der Geschlecht-6-Faser mit diesen Zahlen existiert nicht als bpf Pencil mit c₂(φ^*E) = 0). Die Aussage „der Sweep findet für Soulés L nichts“ bleibt richtig (`soule_L`-Eintrag). Befund des Kapsel-Workers, nachgerechnet; das Kapsel-Paper verwendet den Sweep nicht.
