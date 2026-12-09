# K2 — Pasten-/Shimura-Mechanismus gegen CR-2b-b/JBOUND

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Stand:** 2026-08-13 01:23 CEST
**Status:** `PASTEN_MECHANISM_RELEVANT_NO_DIRECT_CR2BB_JBOUND_TRANSFER`
**Art:** quellengebundener Literatur-Digest und endliche Machbarkeitsprüfung; kein Produktionslauf
**Claim-Grenze:** kein CR-2b-b-, JBOUND- oder abc-Abschluss

## 1. Ergebnis

K2 ist als Literatur- und Transferprüfung abgeschlossen. Pastens Mechanismus
ist für die offene Größenlast strukturell relevant, schließt aber den
aktuellen Same-Level-Engpass nicht.

Der kontrollierte Gegenstand bei Pasten ist eine **globale Produktmasse von
Bewertungsexponenten an schlechten Primstellen**. Der offene abc/HCT-Gegenstand
ist dagegen die feste `q`-adische Same-Level-Kongruenzmasse

\[
  \sum_q L_{\mathrm{new}}^{\mathrm{exc}}(E,q)\log q
\]

beziehungsweise `log|D_ker(E)|`. Es liegt kein Satz vor, der die zweite Größe
in die erste injiziert oder aus der ersten die benötigte
Frey-Orbit-Repulsion ableitet.

## 2. Präzisierung der Literaturzuordnung

Zwei verschiedene Arbeiten müssen getrennt werden:

1. Hector Pasten, *The largest prime factor of n²+1 and improvements on
   subexponential ABC*, Inventiones mathematicae 236 (2024), 373–385,
   DOI `10.1007/s00222-024-01244-6`, arXiv `2312.03566v1`.
2. Hector Pasten, *Shimura curves and the abc conjecture*, Journal of Number
   Theory 254 (2024), 214–335, DOI `10.1016/j.jnt.2023.07.002`,
   arXiv `1705.09251v1`.

Die Inventiones-Arbeit verbessert die Stewart–Yu-Schranke erstmals seit mehr
als zwei Jahrzehnten. Sie ersetzt transzendente Methoden jedoch nicht durch
einen rein modularen Beweis. Ihr Ablauf ist:

1. Primteiler mit großen und kleinen Exponenten trennen;
2. eine elliptische Kurve an das abc-Tripel anhängen;
3. für die großen Exponenten eine Shimura-Kurven-Abschätzung aus der
   separaten JNT-Arbeit einsetzen;
4. anschließend zu linearen Formen in Logarithmen zurückkehren.

Der vereinfachte frühere Satz „modulare Methoden statt Siebe“ war daher als
Mechanismusbeschreibung zu grob.

## 3. Quantitative Anker

Die gebundene Inventiones-Fassung stellt der Stewart–Yu-Form

\[
  \log c \le q\exp\!\left(\kappa
    \frac{\log_3 R}{\log_2 R}\log R\right)
\]

die Verbesserung

\[
  \log c \le q\exp\!\left(\kappa
    \sqrt{(\log R)\log_2 R}\right)
\]

gegenüber. Der importierte Shimura-Baustein kontrolliert globale Produkte von
Diskriminantenbewertungen, unter anderem in der Form

\[
  \prod_{p\mid N^*} v_p(\Delta)
  \le \kappa_{S,\varepsilon}N^{11/2+\varepsilon},
\]

und für abc-Tripel

\[
  \prod_{p\mid abc}v_p(abc)
  \le \kappa_\varepsilon\operatorname{rad}(abc)^{8/3+\varepsilon}.
\]

Die Quelle des modularen Gewinns ist der Vergleich klassischer und
quaternionischer/Shimura-Parametrisierungen zusammen mit einer unabhängigen
Untergrenze für quaternionische Petersson-Normen.

## 4. Abgleich mit dem lokalen CR-2b-b-Vertrag

Der lokale Vertrag verlangt

```text
log|D_ker(E)| = o(log N), idealerweise D_ker(E)=1,
```

und für FAQS mindestens

```text
sum_q length_q(addressierte Restmasse) * log q
    <= epsilon * log N + C_epsilon.
```

Am Reyssat-Anker ist die Situation bereits enger lokalisiert:

- `N=240672`, `q=3863`;
- Same-Level-Atkin–Lehner-Zelle mit `D<=306`;
- generische, modulargradfreie Hülle `L_new<=1104`;
- beobachtete Ankerlänge `1`;
- weiterhin offenes Tor
  `PNEW-AGG-HCT-JBOUND-SAMELEVEL-ORBITREPEL`.

Pastens Produktabschätzung bezahlt **Bewertungsexponenten über viele schlechte
Primstellen**. Sie kontrolliert nicht die Zahl und Tiefe primitiver neuer
Begleitorbits in einer festen Same-Level-Zelle. Insbesondere ersetzt sie den
Dimensionsfaktor `D` nicht durch eine effektive externe Orbitmasse von
`N^{o(1)}`-Größe.

## 5. Fünf fehlende Brückenpflichten

Für einen echten Transfer wären mindestens folgende neue Sätze nötig:

1. eine Ungleichung von `L_new^exc(E,q)` oder `log|D_ker(E)|` zu
   Shimura-Parametrisierungsquotienten oder integralen quaternionischen
   Formnormen;
2. Uniformität in `q` und im Frey-Leiter bei festen lokalen Typen;
3. echte Same-Level-Orbit-Repulsion statt einer globalen
   Bewertungsexponentenabschätzung;
4. eine rechte Seite, die unabhängig von Modulargrad, Ziel-Kongruenzideal,
   `L(Ad E,1)` und dem abc-äquivalenten Periodenziel kontrolliert wird;
5. Aggregation zur FAQS-Schranke
   `sum_q L_new^exc(E,q) log q <= epsilon log N + C_epsilon`.

Punkt 4 ist entscheidend: Der lokale Multi-Prim-Inhalt misst denselben
Kongruenzideal-/Modulargrad-Support und ist deshalb keine unabhängige
Obergrenze. Ein Shimura-Transfer müsste diese Zirkularitätswand durch eine
neue integrale Norm- oder Gradrelation tatsächlich überwinden.

## 6. Verifikation

- Zwei Primärquellen-PDFs und fünf lokale CR-2b/JBOUND-Notizen sind
  bytegenau gebunden (`7/7`).
- Produzenten-Selbsttest: `22/22` Mutationen verworfen.
- Unabhängiger Verifikator: `24/24` Mutationen verworfen.
- `py_compile` mit externem Bytecodeziel und Ruff `--no-cache`: PASS.
- Semantisch neutraler Quellenbyteangriff auf die Same-Level-Sturm-Notiz:
  Produzent und Verifikator jeweils fail-closed mit
  `source byte hash mismatch: samelevel_sturm`.
- Kein `.pyc` wurde für diese Skripte in workspace erzeugt.

Kernhashes:

```text
contract  d9c56354b7fc48953141882012bad7fd280cf0cfeb4678e5023b096a4a37f1fe
producer  2b1b22b687efd74b513f8899e06990d313970b174337c537e8a661cb61bab1a5
verifier  d45850fbf70351d89b8fbeab3474d4ca501f6a1d4d84146abe409016e61f1e72
result    cfdd9d0914e90e17d063126be51029efeed88d267feefcc81c32e5bfaa657c24
receipt   e714c8342394e80746fdd0133b7101a88b7de778aa327fb3694375ea797f6c70
```

## 7. Routenentscheidung

Geschlossen ist nur `K2 — Pasten-Digest und Machbarkeitsnotiz`. Offen bleiben
CR-2b-b, Same-Level-Orbit-Repulsion und JBOUND. Die nächste inhaltliche Frage
lautet:

> Lässt sich das Same-Level-Kongruenzideal in eine integrale Shimura-seitige
> Norm oder einen Parametrisierungsquotienten abbilden, dessen externe
> Orbitmasse nichtzirkulär durch `N^{o(1)}` beschränkt werden kann?

Ohne eine solche typisierte und nichtzirkuläre Brücke darf Pastens Ergebnis
nicht als JBOUND-Fortschritt gebucht werden.

## 8. Primärquellen

- <https://arxiv.org/abs/2312.03566>
- <https://arxiv.org/abs/1705.09251>
