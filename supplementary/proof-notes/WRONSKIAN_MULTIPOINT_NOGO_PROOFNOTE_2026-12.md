# Proof Note: Wronskian LP Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions (Capsule A)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973378` · Version v0.1 DOI: `10.5281/zenodo.24973379`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

- **Date:** December 2026
- **Taxonomy Coverage:** `NG-M07`, `NG-M08`, `NG-M13`, `NG-M17`, `NG-M20`
- **Companion Paper:** *Wronskian Linear-Programming Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions to Elementary Height Proofs of the abc Conjecture* (`wronskian_multipoint_nogo_en.pdf` / `wronskian_multipoint_nogo_de.pdf`)

---

## 1. Wronskian Linear-Programming Dichotomy & Bombieri–Vinogradov Density (`NG-M08`)

For a primitive positive integer triple $a + b = c$ ($c > 2$, $R = \operatorname{rad}(abc)$) and prime-weighted arithmetic derivation
$$D_w n := n \sum_{p \mid n} \frac{v_p(n)}{p}\,w_p \in \frac{n}{\operatorname{rad}(n)}\mathbb{Z},$$
with additivity defect $\mathcal{E}(w) := D_w c - D_w a - D_w b$ and Wronskians $W_{ab} := a D_w b - b D_w a$, $W_{ac} := a D_w c - c D_w a$, $W_{bc} := b D_w c - c D_w b$:

1. **Exact Additivity ($\mathcal{E}(w) = 0$):** Smith normal form gives $W_{ab}(\ker_{\mathbb{Z}} \mathcal{E}) = G\mathbb{Z}$ with $G = \nu \frac{abc}{R}$ ($\nu \mid \prod_{p \mid abc} v_p(abc) = c^{o(1)}$). Linear-programming duality forces
   $$\|w\|_\infty \;\ge\; \frac{c |w_{\mathrm{norm}}|}{R S_{\mathrm{eff}}} \;\ge\; \frac{c\nu}{R\log_2 c} \qquad \Bigl(S_{\mathrm{eff}} = \min\!\bigl(s_a+s_b, \tfrac{c}{b}(s_a+s_c), \tfrac{c}{a}(s_b+s_c)\bigr) \le \log_2 c\Bigr).$$
   Whenever $R \le c^{1-\delta}$ ($\delta > 0$), every short box $\|w\|_\infty \le c^{\delta/2}$ is empty already over $\mathbb{R}$ for sufficiently large $c$. Adding conic square-root congruences ($A x^2 + B y^2 = C z^2$) restricts to a sublattice and raises the integer minimum $H_{\min}$ by a factor $\tau \ge 1$.
2. **Non-Zero Defect ($\mathcal{E}(w) \ne 0$):** The identities $W_{ac} - W_{ab} = a\,\mathcal{E}(w)$ and $W_{bc} + W_{ab} = b\,\mathcal{E}(w)$ break third-factor divisibility $L_c \mid W_{ab}$, admitting trivial witnesses $\|w\|_\infty \le 2$ on all $1{,}269/1{,}269$ benchmark triples (`MAC_GATE_2B_WRONSKIAN_CONIC.json`).
3. **Bombieri–Vinogradov Density & Exponentiation (`ABC-QG-DICHTE`, `ABC-QG-POTENZ`):** On prime-square triples $1 + (x^2-1) = x^2$ ($x = mp$, $x \equiv 27 \pmod{40}$), for every $0 < \gamma < 1/(4r)$, positive-density primes $p \in [P, 2P)$ enforce $H_{\min} > p^\gamma$ while $h_{\mathbb{R}} = 2$ ($m=1$) or $h_{\mathbb{R}} \asymp_m p^{-1} \to 0$ ($m > 1$). Exponentiation $c = p^{2 \cdot 3^j}$ forces both $H_{\min} > p^\gamma$ and $c/R > p^\tau$ as positive powers of $\log c / \log\log c$. At $c = 3^{69}$, exact residue exclusion proves $h_{\mathbb{R}} \approx 25.846$ versus exact integer minimum $H_{\min} = 852{,}384$ (first reachable level $j = 32{,}979$).

---

## 2. $S_3^k$ Root-Extraction Tower Saturation (`NG-M07`)

For $t \in K \setminus \{0,1\}$, $L = K(\sqrt{t})$, and $s = (1+\sqrt{t})/2$, with normalized logarithmic deficit $\mathcal{D}_K(t) := h(t) - \log R_K(t) - \log \operatorname{rd} K$, $J_K(t) := \frac{1}{d}\sum_{v_\mathfrak{p}(t)>0}(\lceil v_\mathfrak{p}(t)/2 \rceil - 1)\log N\mathfrak{p}$, $B_K(t) := \frac{1}{d}\sum_\sigma \log^+(1/|\sigma(t)|)$, and $C_K(t) := J_K(t) + \frac{1}{2} B_K(t)$:
- Single step: $|\mathcal{D}_L(s) - \mathcal{D}_K(t) + C_K(t)| \le \frac{11}{2}\log 2$.
- Conjugate sum under $s \leftrightarrow 1 - s$: $J_L(s) + J_L(1-s) = J_K((1-t)/4)$ and $C_L(s) + C_L(1-s) = C_K(1-t) + O(1)$, blocking selective conjugate pruning.
- Tower telescoping: $2^{-k}\log c + \sum_{i<k} C_{K_i}(t_i) \ge \log(c/R) - O(k)$. Explicit infinite family: $T_m = (1, 7^{3^m}-1, 7^{3^m})$. Empirical check (`MAC_GATE_2A_S3_TOWER.json`): $0/1{,}269$ non-degenerate corpus survivors at $k \ge 3$.

---

## 3. Belyi–Kummer Galois–Schur Orthogonality on $C_n \times C_n$ (`Satz K2-1*` / `NG-M13`)

For $C_n \colon X^n + Y^n = Z^n$ ($n \ge 4$, $g = (n-1)(n-2)/2 \ge 3$), $F = \mathbb{Q}(\zeta_n)$, $Q_i = [a_i^{1/n} : b_i^{1/n} : c_i^{1/n}] \in C_n(K_i)$, and $x_i = [Q_i - P_{\mathrm{base}}] \in J(C_n)(K_i) \otimes \mathbb{Q}$:
1. For prime exponents $n = p \ge 5$, $\gcd(p, p-1) = 1$ and pairwise coprimality of $(a_i,b_i,c_i)$ restrict $G_i = \operatorname{Gal}(K_i/F) \le \mathbb{F}_p^2$ unconditionally to $\{\top, H_Y, H_X, H_Z\}$, so every orbit contains a full $\mathbb{P}^1$-fiber.
2. Since $\operatorname{Pic}^0(\mathbb{P}^1) = 0$, $\sum_{\tau \in G_i}(\tau(Q_i) - P_{\mathrm{base}}) = 0$ in $J(C_n)(F)\otimes \mathbb{Q}$. Over linearly disjoint $K_1, K_2 / F$ with $\operatorname{Gal}(K_1 K_2/F) \cong G_1 \times G_2$, $\operatorname{Gal}$-invariance of $\langle \cdot, \cdot \rangle_{\mathrm{NT}}$ and Schur orthogonality force $\langle x_1, x_2 \rangle_{\mathrm{NT}} = 0$, $\cos\theta = 0$, and $h_D(Q_1, Q_2) = +2 > 0$.
3. Verified on $C_4$ over $\mathbb{Q}(5^{1/4}, 34^{1/4})$ (`MAC_K1_K3_K2_STAGE1_20261207.json`): $\langle x_1, x_2 \rangle_{\mathrm{NT}} = 0 \cdot 10^{-38}$ and $h_D = +2.000000000000 > 0$.

---

## 4. Multipoint Traps (`NG-M17`), $S_3$-Diagonals, and Buium $\delta_p$-Jets (`NG-M20`)

1. **Two-Horn Obstruction on $(\mathbb{P}^1_{\mathbb{Z}})^m$ (`Satz BP1-1` / `NG-M17`):**
   - *Horn 1:* Shared coordinate vanishing orders on $H^0(\mathbb{P}^1, \mathcal{O}(d_i))$ satisfy $\sum_i (k_{i,0}\log a_i + k_{i,1}\log b_i + k_{i,\infty}\log c_i) \le \sum_i d_i \log c_i$; in the split-slope model with fixed $S_0 = S_{\mathrm{prev}} \cup \{\infty\}$ and Ridout's theorem ($\mu_{\mathrm{sh},m} \le 2+\varepsilon$), $\theta_m + \frac{1-\theta_m}{2}\mu_{\mathrm{sh},m} \le 1 + \frac{1-\theta_m}{2}\varepsilon$.
   - *Horn 2:* In the point-coupled multilinear lattice $\prod_i J_i \mid F(P_1,\dots,P_m)$, the vanishing hyperplane $F_{0,1} = (c_1 X_1 - a_1 Y_1)\prod_{j\ge 2} Y_j$ has norm $\le \sqrt{2}\,c_1$, whereas any non-vanishing form obeys $\|F\|_2 \ge 2^{-m/2}\prod_i a_i b_i / R_i$ (`5,367.33 * R_1 R_2` on balanced corpus pairs in `MAC_GOAL_BP3_BP1_R_20261208.json`).
2. **Disjoint $S_3$-Diagonals & Buium $\delta_p$-Jets (`Satz BP1-2` / `NG-M20`):**
   - For every disjoint prime $p \in S_2 \setminus S_1$, $p$ divides *none* of the six $S_3$ diagonal evaluations $D_\gamma$ ($\gamma \in S_3$), with $|D_\gamma| < c_1 c_2$ and involution anti-symmetry $\tau_j + \tau_{\sigma(j)} = 0$, $\sum_{j=1}^6 \tau_j = 0$.
   - General binary fiber specialization obeys $|\sum_{j=0}^d u_j a^j c^{d-j}| \le (\sum |u_j|) c^d$.
   - For the integer Fermat difference quotient $\delta_p^{\mathrm{id}}(x) = (x - x^p)/p$, $p\delta_p^{\mathrm{id}}(a) + p\delta_p^{\mathrm{id}}(b) - p\delta_p^{\mathrm{id}}(c) = (a+b)^p - a^p - b^p$; every prime power $q^e \mid c$ with $\gcd(q,p)=1$ divides $\delta_p^{\mathrm{id}}(c)$ untruncated; and $|\delta_p^{\mathrm{id}}(c)|_\infty \ge c^p/(2p)$ for all $c \ge 2$.


---

## Final Zenodo & Spur-B Verification Record (2026-12-08)

- **Published Companion Paper:** Concept DOI `10.5281/zenodo.24973378` (v0.1 Record `10.5281/zenodo.24973379`).
- **Spur-B Multipoint $S_3$-Diagonal & Buium Verification (`compute/MAC_SPUR_B_BP3_BP1_20261208.json`):** SHA-256 `6e83c9eef1b7d03939208a8e0e33f22e501e25025023b6fce49acb23b640c496` — 469 ordered Top-40 pairs ($c_2 \ge 5 c_1$), 6,006 disjoint-prime $\times$ 6-form checks, 0 divisibility hits (100% $p$-adic units on $S_2 \setminus S_1$, $|D_\gamma| < c_1 c_2$ throughout).
