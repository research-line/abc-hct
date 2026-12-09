# abc: Anforderungsprofil einer erfolgversprechenden Route (Stand 2026-11-07)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Autor: `automated-verifier` (independent-review-pass, external-verifier) · Leitung = aktiver Agent · Auftrag des Nutzers vom 2026-11-07. Status: Steuerdokument, PARTIAL_RESULT, kein Claim.

## 1. Was das Projekt hat

- Ein geschlossenes Äquivalenznetz auf der A2-Frey-Familie: abc ⇔ near-radical auf dem I-Zweig (E1) ⇔ Modulgradvermutung (H5, Frey, Pastén Rem. 3.3) ⇔ ungerader Teil des Shimura-Grads F_f (Ribet–Takahashi, ABC-2ADIC-ASYMP-20261107) ⇔ Szpiro ⇔ h_F(E_Frey) ≤ (½+ε)log N. Über deg = 4π²‖f‖²/(c²·vol(E)) mit ‖f‖² ≍ N^{1±ε} und vol(E) = e^{−2h_F} reproduziert die Kette S8: δ₀ ≈ N·C.
- Bezahlte Teile: p-lokaler Transfer p ≥ 5 (C42-Identität), ∏t_q ≪ C^ε (A‑1), Q-Normvertrag, 2-adische Reduktion als Rang 1 (Reduktion, kein abc-Weg).
- Alle Routen stehen an derselben Stelle: Das nächste Gate ist jeweils abc selbst. Der ganze abc-Gehalt sitzt in der reellen Periode der Frey-Kurve (vol(E) ≈ C^{−1}).

## 2. Notwendige Merkmale einer Route (Prüfliste)

| Nr. | Merkmal | Warum notwendig | Prüfung |
|---|---|---|---|
| N1 | **Echter oberer Satz:** ein bewiesener Satz, der eine der Netzgrößen (C, δ₀, F_f, h_F, Hüllenvolumen) **polynomial in N** nach oben beschränkt, ohne abc vorauszusetzen | Bis zum 2026-11-03 gab es nur exponentielle Eingänge (Baker, Stewart–Yu log c ≪ N^{1/3}(log N)³) und Pasténs Szpiro-Schranke log Δ ≪ N; keine polynomiale | Eingang nennen, Exponent nennen, Unabhängigkeit vom Ziel zeigen |
| N2 | **Exponenten-Senkungsmechanismus:** Die Route muss erklären, wie der Exponent vom Eingang (z. B. 24) in Richtung 1+ε sinkt | Ein fester Exponent > 1 ist schwaches abc, nicht abc | Gibt es einen Parameter (Faserung, Metrik, Stufe), dessen Optimierung den Exponenten senkt? |
| N3 | **Platz für die Extremaltripel:** Stewart–Tijdeman, van Frankenhuijsen, Bright: unendlich oft c > rad·exp(6,563·√log c / log log c) | Jede Zielungleichung ohne ε-Verlust oder ohne subexponentiellen Spielraum ist widerlegt | Zielungleichung in die Form C ≤ f(N) bringen und gegen die Extremaltripel halten (Filter JOSHI-ST-FILTER) |
| N4 | **Lokalität:** Die Route muss die Periode/Faltings-Höhe/Hülle selbst beschränken, nicht nur Kongruenzen, Tamagawa-Zahlen oder 2-Anteile | Alles außer der Periode ist unbedingt polynomial kontrolliert (§1) | Welche Größe wird beschränkt? |
| N5 | **Falsifizierbarkeit:** Datentest auf LMFDB (4994 Frey-Klassen) und auf den bekannten Extremaltripeln (de Smit) vor jedem Beweisversuch | Kostenkontrolle | Gate mit Sprungbedingung |

> **NACHTRAG [C 2026-11-07] — PRÄZISIERT (N1, Datenbeleg; Gestalt A überholt)**
> (1) **Datenbeleg für N1:** Auf 10619 LMFDB-Klassen (semistabil, volle 2-Torsion, N ≤ 5·10⁵) trägt der 2-Anteil des Modulgrads nach Abzug von ∏c_p, 2^{ω(N)}, Rang und v₂∏(p±1) einen Faktor ≈ N^{0,2–0,3}, robust gegen Kurvenauswahl und innerhalb fester ω(N) = 3…6 (ln-N-Koeffizient 0,2–0,4). Keine getestete lokale Größe trägt ihn. Das ist die Wand N1 auf Datenebene: Schon die 2-Potenz des Modulgrads ist nicht aus lokalen Daten beschränkbar. Beleg: `abc_route2_circularity_2026-11-07/probe/n03_controls_result.json`, Ledger ABC-2ADIC-CONTROLS-20261107.
> (2) **Gestalt A ist überholt:** Soulés Theorem 1 erfüllt N1 nicht; Prop. 6 vi ist als Aussage falsch, und die Methode Prop. 12 + Minkowski hat nach Xiaos Lemma auf keiner Faserung eine positive Marge (ABC-SOULE-XIAO-20261107). **Zusatz zu N1:** Ein polynomialer oberer Satz kann nicht aus dem Vorzeichen einer Pencil-Höhenabschätzung kommen; die geometrische Steigungsungleichung L'² ≥ (2m/r)·deg φ_*L' steht ihm entgegen.

## 3. Wie eine Route aussähe (vier Gestalten, nach heutigem Stand bewertet)

**Gestalt A, Parshin–Moret-Bailly/Soulé (arithmetische Fläche, Minkowski).** Hüllenvolumen = ω̄_P² einer Kodaira-Faser; obere Schranke durch Minkowski auf den globalen Schnitten eines explizit metrisierten Geradenbündels. Soulé (arXiv:2611.05217, 2026-11-03, **ungeprüft**) behauptet h(P) ≤ (12+ε)·log|Δ_F|/[F:ℚ] + β und daraus c ≤ A(ε)·N^{24+ε}. **Das ist genau die Bindung „Hülle an echten oberen Satz“, an der ATS scheitert.** N1 erfüllt (falls korrekt), N2 offen (24 → 1 ist das ganze Problem), N3 erfüllt (polynomial lässt subexponentielle Ausreißer zu), N4 erfüllt (bindet ω̄_P², also die Höhe selbst).

**Gestalt B, Shimura-Kurven (Pastén).** Modulare Parametrisierungen über Shimura-Kurven; unbedingt log Δ ≪ N log log N, semistabil log Δ ≪ N (arXiv:2609.17390, 2026-09). N1 nur exponentiell, N4 erfüllt. Für die Frey-Familie schwächer als Stewart–Yu; für allgemeine Kurven neu.

**Gestalt C, ATS/IUT (Joshi-Reparatur).** 21 Pakete, alle PARTIAL_RESULT; die Hülle wird nirgends an einen Satz vom Typ N1 gebunden; die Identität μ_R·σ/γ = c/R zeigt, dass die lokalen Zertifikate tautologisch sind. N1 nicht erfüllt. Filter N3 läuft (JOSHI-ST-FILTER).

**Gestalt D, Linearformen in Logarithmen (Baker, Stewart–Yu).** Echte Sätze, exponentieller Exponent; kein Mechanismus N2.

**Gemeinsame Form:** Eingang T (N1) → Transfer auf die Frey-Periode oder den Shimura-Grad (N4) → Exponentensenkung (N2) → Konsistenz mit Extremaltripeln (N3) → abc.

## 4. Entscheidung: neue Rangfolge

| Rang | Route | Stärkste Evidenz | Genau ein nächstes Gate | Sprungbedingung |
|---:|---|---|---|---|
| 1 | **Soulé-Bindung (Gestalt A), neu** | Einziger bekannter polynomialer Eingang (N1), bindet die Höhe selbst (N4); Preprint vom 2026-11-03, SOURCE_REPORTED | **Lesegate:** §6 (Theorem 1) und §7 (Theorem B, Theorem 3 Szpiro, Theorem 4 uniform) im Volltext prüfen; dann für die A2-Familie festhalten, welche Projektpflichten bei Exponent 24 bezahlt sind (δ₀ ≪ N^{25+ε}, F_f polynomial, Siegel-Folgerung) und wo der Exponent im Beweis entsteht (Geschlecht 6 der Kodaira-Faser, Minkowski-Verlust) | Fachwelt widerlegt oder der Autor zieht zurück ⇒ Route gestrichen, Rang 1 zurück an die 2-adische Reduktion; Exponent entsteht an einer Stelle ohne Senkungsparameter ⇒ Route ist schwaches abc ohne N2, wird als bezahlter Eingang geführt, nicht als Weg |
| 2 | 2-adischer Modulgrad (bisher 1) | Reduktion, Datentest läuft | unverändert (ABC-2ADIC-ASYMP-20261107) | unverändert |
| 3 | Frey-Hecke-Idealroute | unverändert | unverändert | unverändert |
| 4 | HCT/Q-Budget | unverändert | unverändert | unverändert |
| 5 | Sektor-/Fejérroute | unverändert | unverändert | unverändert |
| — | Joshi/ATS-Reparatur | kein N1-Eingang | JOSHI-ST-FILTER (N3) und ATS-Stewart–Yu-Konsistenztest | besteht ein Paket N3 nicht ⇒ Paket beendet; Konsistenztest verliert Information ⇒ Kette als Beweismaschine beendet |

Claim-Grenze: Die Rangänderung beruht auf einem ungeprüften Preprint; sie bindet keinen Claim und ändert keinen Hauptclaim. Sie ist eine Steuerentscheidung: Der aussichtsreichste Eingang wird zuerst gelesen.

## 5. Ehrliche Einstufung

Mit den Projektmitteln allein ist abc nicht erreichbar; alle projekteigenen Routen sind am nächsten Gate abc-äquivalent. Die einzige Entwicklung, die das Bild ändern könnte, kommt von außen (Soulé). Das Projekt kann dort drei Dinge beitragen: (i) prüfen, (ii) die Konsequenzen für die Frey-Familie und die eigenen Pflichten exakt ausrechnen, (iii) prüfen, ob die Frey-spezifische Struktur (volle 2-Torsion, Modulgrad, Shimura) den Exponenten auf der A2-Familie senkt.

## Nicht behauptet

Keine Aussage über die Wahrheit von abc oder die Richtigkeit von Soulés Beweis; Quellen nach Abstract und Einleitung gebunden.

> **NACHTRAG [C 2026-11-07] — PRÄZISIERT (N1-Datenbeleg, Umrechnung):** Der im Nachtrag N1 genannte nichtlokale Faktor „≈ N^{0,25–0,3}“ ist die zu grobe Umrechnung des gemessenen Koeffizienten c ≈ 0,35 je ln N des 2-Überschusses e (Basis 2). Richtig: 2^{c·ln N} = N^{c·ln 2} ≈ **N^{0,24}** (Auswahlkontrollen N^{0,20}–N^{0,22}; festes ω(N) N^{0,14}–N^{0,29}). Die N1-Aussage (nichtlokaler, mit N wachsender Eingang) bleibt. **Beleg:** `abc_route2_circularity_2026-11-07/PROOF_ADDENDUM_2ADIC.md` (NACHTRAG Umrechnung).
