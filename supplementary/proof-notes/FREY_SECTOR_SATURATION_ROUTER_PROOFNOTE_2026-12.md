# Proof Note: Atkin–Lehner Sector Bounds, Universal $\ell$-Power Saturation, and Route R Elimination (Capsule B)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973399` · Version v0.1 DOI: `10.5281/zenodo.24973400`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

- **Date:** December 2026
- **Taxonomy Coverage:** `BP-3'`, `NG-M14`, `NG-M16` / `NG-C07`, `NG-M18`, `NG-M19a`, `NG-M19b`, `Route R`
- **Companion Paper:** *Atkin–Lehner Sector Bounds, Universal $\ell$-Power Saturation, and Explicit Prime-Power Elimination via Frey Curves* (`frey_sector_saturation_router_en.pdf` / `frey_sector_saturation_router_de.pdf`)

---

## 1. Oldform Support, Connecting Isogenies, and Multi-Branch Counterexamples (`Satz BP3-1`, `NG-M16`)

Let $E = E_{a,b,c}/\mathbb{Q}$ be a minimal squarefree Frey curve with $E[2](\mathbb{Q}) \cong (\mathbb{Z}/2\mathbb{Z})^2$, modular degree $m_E = \deg(\varphi_E)$, Manin constant $c(E)$, and component-group product $\Phi(E) := \prod_{p \mid N_E} v_p(\Delta_{\min}(E))$.
1. **$\{2,3\}$-Smooth Isogenies (`Mazur 1978`, `Kenku 1982`, `Agashe–Ribet–Stein 2012`):** Because $X_0(4\ell)(\mathbb{Q})$ has only cusps for all $\ell \ge 5$, $\bar{\rho}_{E,\ell}$ is irreducible for all $\ell \ge 5$ and any cyclic $\psi \colon E_{\mathrm{opt}} \to E$ has degree $2^a 3^b$. Hence $c(E) \in 2^{\mathbb{Z}}3^{\mathbb{Z}}$ and $v_\ell(m_E) = v_\ell(r_E)$ for all $\ell \ge 5$.
2. **Subpolynomial Oldform Bound:** $S = \sum_{p \mid N_E} v_p(\Delta_{\min}(E)) \le 6\log_2 c + 4$ and $k = \omega(N_E) \le (1+o(1))\frac{\log R}{\log\log R}$ give $\Phi(E) \le (S/k)^k \le c^{o(1)}$. Every prime $\ell \ge 5$ dividing $m_E$ with $\ell \nmid \Phi(E)$ comes from a pure same-level co-newform congruence inside $S_2^{\mathrm{new}}(\Gamma_0(N_E))^{\varepsilon(E)}$.
3. **Empirical Census & Counterexamples (`MAC_BP3_BP2_STAGE1_20261208.json`):** Across $232$ squarefree Frey curves ($N_E \le 1{,}500$), $43/232$ carry pure same-level congruences (up to $65 = 5\cdot 13$ at $N_E = 1{,}311$), while $3/232$ curves ($N_E \in \{345, 782, 1{,}482\}$) satisfy $v_\ell(m_E) = 2 > 1 = v_\ell(\Phi(E))$ (`NG-M16` / `NG-C07`).

---

## 2. Unconditional Universal $\ell$-Power Saturation (`Satz BP3-2'`)

Via Ribet's perfect $\mathbb{Z}$-duality $L \cong \operatorname{Hom}_{\mathbb{Z}}(\mathbb{T}, \mathbb{Z})$ (`Ribet 1983`, Thm. 2.2) and the exact ideal intersections
$$\operatorname{Ann}_{\mathbb{T}}(L_\perp) = \operatorname{Ann}_{\mathbb{T}}(L^{\mathrm{old}}) \cap \operatorname{Ann}_{\mathbb{T}}(L_\perp^{\mathrm{new}}), \qquad \operatorname{Ann}_{\mathbb{T}}(L^{\mathrm{old}}) = \bigcap_{p \mid N_E} \operatorname{Ann}_{\mathbb{T}}(L^{p\text{-old}}),$$
we obtain over $\mathbb{Z}$ without localization loss:
$$\operatorname{lcm}\bigl(c_{\mathrm{old}}(E), r_E^{\mathrm{new}}\bigr) \;\Big|\; r_E \;\Big|\; c_{\mathrm{old}}(E)\cdot r_E^{\mathrm{new}}, \qquad \operatorname{lcm}_{p \mid N_E} c_{p\text{-old}}(E) \;\Big|\; c_{\mathrm{old}}(E) \;\Big|\; \prod_{p \mid N_E} c_{p\text{-old}}(E).$$
Descending to the reduced anemic lower-level Hecke algebra $A_{0,p} = \operatorname{im}(\mathbb{Z}[T_q : q \nmid N_E] \to \operatorname{End}_{\mathbb{Q}}(S_2(\Gamma_0(N_E/p), \mathbb{Q})))$ (note $p \nmid M_g$ everywhere since $N_E$ is squarefree) and applying `Nyssen (1996)` / `Carayol (1994)` (using absolute irreducibility of $\bar{\rho}_{E,\ell}$ for $\ell \ge 5$), `Igusa (1959)` (good reduction of $J_0(M_g)$ at $p \nmid M_g$), and `Raynaud (1974, §2.1 & Cor. 3.3.6)` over $\mathbb{Z}_{\ell^2}$ ($e = 1 < \ell - 1$ for $\ell \ge 5$) proves $v_\ell(c_{p\text{-old}}(E)) \le v_\ell(v_p(\Delta_{\min}(E)))$ for all $p \mid N_E$ (including $p = \ell \ge 5$). Therefore, unconditionally for **all** primes $\ell \ge 5$:
$$0 \;\le\; v_\ell(m_E) - v_\ell\bigl(r_E^{\mathrm{new},\varepsilon}\bigr) \;\le\; v_\ell\bigl(c_{\mathrm{old}}(E)\bigr) \;\le\; v_\ell\bigl(\Phi(E)\bigr).$$
Verified identically across all $17/17$ tested squarefree Frey curves (`MAC_GOAL_BP3_BP1_R_20261208.json`).

---

## 3. Petersson-Free KMRX–Pasten Sector Bound & Euclidean Covolume Traps (`Satz BP3-3`, `Satz BP3-4`)

1. **Petersson-Free Sector Bound (`Satz BP3-3` / `NG-M18`):** Using the algebraic sector annihilator $M_E = \prod_{[g] \in \mathcal{X}} P_{[g]}(a_{q_0}(f_E)) \cdot \prod_{[g] \in \mathcal{Y}} Q_{[g]}(a_{n_g}(f_E))$ ($r_E^{\mathrm{new},\varepsilon} \mid M_E$), Deligne's bound, Sturm's bound, Kumar–Mondal–Ross–Xue (`arXiv:2609.17806v1`, Thm. 1.2, Cor. 2.2, Cor. 2.7, Prop. 3.2 with $C_0^{\mathrm{new}} = 2085$), and Pasten's Mertens cancellation (`arXiv:2609.17390v1`, §3):
   $$\log r_E^{\mathrm{new},\varepsilon} \;\ll\; d_\varepsilon \log q_0 + N_E^{1/2+o(1)} \;\ll\; \frac{N_E}{2^{\omega(N_E)}} + N_E^{1/2+o(1)},$$
   which is $o(N_E)$ as $\omega(N_E) \to \infty$ without Petersson norms, while capping at $O(N_E)$ when $\omega(N_E)$ is bounded (`NG-M18`).
2. **Euclidean Covolume Projection & Circularity (`Satz BP3-4` / `NG-M19a` / `NG-M19b`):** For $B \ge B_{\mathrm{sat}}(N_E, \varepsilon)$,
   $$r_E^{\mathrm{new},\varepsilon} \;=\; \bigl\|\Phi_B(f_E)^\perp\bigr\|_2 \cdot \frac{\operatorname{covol}\bigl(\Phi_B(L_\perp^{\mathrm{new},\varepsilon})\bigr)}{\operatorname{covol}\bigl(\Phi_B(L^{\mathrm{new},\varepsilon})\bigr)}.$$
   Because $K_{\mathrm{all}} \subset K_\perp$ has corank $1$ and vanishes identically on $f_E$, Bombieri–Vaaler bounds on $K_\perp$ can capture vanishing Hecke relations, while every $c \in K_\perp \setminus K_{\mathrm{all}}$ obeys $\|c\|_2 \ge \operatorname{covol}(K_\perp)/\operatorname{covol}(K_{\mathrm{all}})$, cancelling identically back to $r_E^{\mathrm{new},\varepsilon}$ (`NG-M19a`). Moreover, scalar resultant GCDs $G_k(E)$ fail to eliminate split primes $\ell \nmid r_E^{\mathrm{new},\varepsilon}$ whose conjugate ideals alternate across auxiliary $q_m$ (`NG-M19b`), whereas the two-operator ring $\mathbb{Z}[T_{q_1}, T_{q_2}]$ breaks the trap via $u_1 + u_2 - u_1 u_2 = (1,1)$ on $(\ell,1), (1,\ell) \in \mathbb{Z}\times\mathbb{Z}$.

---

## 4. Route R Elimination (`p <= 2,000`) and Neumann–Setzer Escape (`Satz R-K1-1`, `NG-M14`)

1. **Unconditional $p \ne 3$ and Mod-3 Sign Splitting:** For $|3^r - q^s| = 16$ ($r,s \ge 5$ odd, $\gcd(rs,6)=1$), the integral minimal model $y^2 + xy = x^3 + \frac{15-P}{4}x^2 - Px$ has odd conductor $3q$ and lowers by Ribet to $S_2(\Gamma_0(3)) = \{0\}$. Thus $3 \nmid pq$, forcing $p \equiv 2, q \equiv 1 \pmod 3$ in $p^r - q^s = 16$ and the reversed congruence in $q^s - p^r = 16$.
2. **Strict $t \notin \{p, q_0, \ell'\}$ Elimination up to $p \le 2{,}000$ (`MAC_ROUTE_R_CERT_2000_WITNESSES_20261208.json`, `MAC_ROUTE_R_PASS2_29PAIRS_20261208.json`):** $300/301$ odd primes $5 \le p \le 2{,}000$ ($p \ne 17$) are eliminated for all $q > 53$; all $2{,}080/2{,}080$ locally admissible positive-genus pairs with $q \le 53$ yield $0$ survivors (`2,051` elementary local exclusions + `29` modular rank-$0$ exclusions, including `5` pairs requiring explicit non-unit $t \notin \{p, q_0, \ell'\}$ witnesses). Only $17^r - q^s = 16$ ($q > 2{,}000, q \equiv 1 \pmod 3$) remains below $2{,}000$ (`17a1`).
3. **Characteristic-0 Neumann–Setzer Escape (`NG-M14`, `MAC_GATE_K1_S2_20261207.json`):** For any prime set $\mathcal{V} = \{2, 3, \dots, V\}$ ($M_{\mathcal{V}} = \prod_{3 \le t \le V} t$), rational Neumann–Setzer curves $A_u \colon y^2 + xy = x^3 + \frac{u-1}{4}x^2 - x$ with $q = u^2 + 64$ prime and $M_{\mathcal{V}} \mid u$ are $\mathbb{F}_t$-isomorphic to $E_{P_0, Q_0}$ for all $t \in \mathcal{V}$, yielding $a_t(A_u) = a_t(E_{P_0,Q_0})$ in $\mathbb{Z}$ and leaving coupled Laurent-window witnesses such as $(p, q) = (8{,}224{,}649{,}658{,}289,\ 113{,}969{,}823{,}192{,}289)$ at $(\ell, \ell') = (31, 29)$.


---

## Final Zenodo & Spur-B Verification Record (2026-12-08)

- **Published Companion Paper:** Concept DOI `10.5281/zenodo.24973399` (v0.1 Record `10.5281/zenodo.24973400`).
- **Spur-B Exact Gram & Modular Verification (`compute/MAC_SPUR_B_BP3_BP1_20261208.json`):** SHA-256 `6e83c9eef1b7d03939208a8e0e33f22e501e25025023b6fce49acb23b640c496` — 17/17 ideal-intersection sandwiches (`Satz BP3-2'`), 14/14 two-prime Route-R conductors up to $N_E = 2537$ ($d_\varepsilon = 61$, exact Bareiss Gram covolume relative error `4.59e-80`, `NG-M19b` scalar resultant excess witness $N_E = 1457$ with $G_{25} = 640 = 4 \cdot 160$ vs. $r_E(\mathbb{Z}[T_2, T_3, T_5]) = 160$), and 0 / 6,006 disjoint-prime divisibility hits across 469 Top-40 corpus pairs.
