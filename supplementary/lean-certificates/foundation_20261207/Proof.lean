import Mathlib.NumberTheory.ModularForms.DedekindEta
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped BigOperators
open Filter Topology

namespace ResearchProofs.Projects.Abc

/-!
# Formal Proofs for Foundational `abc` Building Blocks (`Proof.lean`)

Zero-`sorry`, zero-custom-axiom implementation of all four definitions and eight theorems specified
in the frozen contract `Spec.lean`.
-/

/-- FH100 Type-II even-exponent exclusion (`BEWEISNOTIZ_12.md#FH100-TYPEII-CLOSURE`):
For any odd prime `p`, odd natural number `q`, `k ≥ 1`, and `r ≥ 2`,
neither `q^(2k) + 1 = 16 * p^r` nor `q^(2k) = 16 * p^r + 1` has a solution. -/
theorem fh100_typeII_even_no_solution (p q k r : ℕ)
    (hp : Nat.Prime p) (hp_odd : Odd p) (hq_odd : Odd q)
    (hk : 1 ≤ k) (hr : 2 ≤ r) :
    q ^ (2 * k) + 1 ≠ 16 * p ^ r ∧ q ^ (2 * k) ≠ 16 * p ^ r + 1 := by
  have _ : 1 ≤ k := hk
  have hqk_odd : Odd (q ^ k) := Odd.pow hq_odd
  rcases hqk_odd with ⟨m, hm⟩
  have hsq : q ^ (2 * k) = (2 * m + 1) ^ 2 := by
    calc
      q ^ (2 * k) = (q ^ k) ^ 2 := by rw [mul_comm, pow_mul]
      _ = (2 * m + 1) ^ 2 := by rw [hm]
  have hp3 : 3 ≤ p := by
    rcases hp_odd with ⟨t, ht⟩
    have hp2 := hp.two_le
    omega
  have hpr9 : 9 ≤ p ^ r := by
    calc
      9 = 3 ^ 2 := by norm_num
      _ ≤ 3 ^ r := Nat.pow_le_pow_right (by norm_num) hr
      _ ≤ p ^ r := Nat.pow_le_pow_left hp3 r
  constructor
  · intro h1
    rw [hsq] at h1
    have hmod : ((2 * m + 1) ^ 2 + 1) % 4 = 2 := by
      have : (2 * m + 1) ^ 2 + 1 = 4 * (m * m + m) + 2 := by ring
      omega
    have hrhs : (16 * p ^ r) % 4 = 0 := by omega
    omega
  · intro h2
    rw [hsq] at h2
    have hprod : m * (m + 1) = 4 * p ^ r := by
      have : (2 * m + 1) ^ 2 = 4 * (m * (m + 1)) + 1 := by ring
      omega
    have h4 : 4 ∣ m ∨ 4 ∣ (m + 1) := by
      have hrem : m % 4 = 0 ∨ m % 4 = 1 ∨ m % 4 = 2 ∨ m % 4 = 3 := by omega
      rcases hrem with h0 | h1 | h2m | h3
      · left; omega
      · exfalso
        have : (m * (m + 1)) % 4 = 2 := by
          have hm_eq : m = 4 * (m / 4) + 1 := by omega
          have : m * (m + 1) = 4 * (4 * (m / 4) * (m / 4) + 3 * (m / 4)) + 2 := by
            conv_lhs => rw [hm_eq]
            ring
          omega
        omega
      · exfalso
        have : (m * (m + 1)) % 4 = 2 := by
          have hm_eq : m = 4 * (m / 4) + 2 := by omega
          have : m * (m + 1) = 4 * (4 * (m / 4) * (m / 4) + 5 * (m / 4) + 1) + 2 := by
            conv_lhs => rw [hm_eq]
            ring
          omega
        omega
      · right; omega
    rcases h4 with ⟨u, rfl⟩ | ⟨u, hu⟩
    · have hu_eq : u * (4 * u + 1) = p ^ r := by linarith
      have hu_dvd : u ∣ p ^ r := ⟨4 * u + 1, hu_eq.symm⟩
      have h4u_dvd : (4 * u + 1) ∣ p ^ r := ⟨u, by rw [mul_comm]; exact hu_eq.symm⟩
      rcases (Nat.dvd_prime_pow hp).mp hu_dvd with ⟨i, _, hi⟩
      rcases (Nat.dvd_prime_pow hp).mp h4u_dvd with ⟨j, _, hj⟩
      rcases Nat.eq_zero_or_pos i with rfl | hi_pos
      · simp only [pow_zero] at hi
        subst hi
        omega
      · have hp_dvd_u : p ∣ u := by
          rw [hi]
          exact dvd_pow_self p (Nat.ne_of_gt hi_pos)
        rcases Nat.eq_zero_or_pos j with rfl | hj_pos
        · simp only [pow_zero] at hj
          have hu0 : u = 0 := by omega
          subst hu0
          simp only [zero_mul] at hu_eq
          omega
        · have hp_dvd_4u1 : p ∣ (4 * u + 1) := by
            rw [hj]
            exact dvd_pow_self p (Nat.ne_of_gt hj_pos)
          have hp_dvd_4u : p ∣ 4 * u := dvd_mul_of_dvd_right hp_dvd_u 4
          have hp_dvd_1 : p ∣ 1 := (Nat.dvd_add_right hp_dvd_4u).mp hp_dvd_4u1
          exact Nat.Prime.not_dvd_one hp hp_dvd_1
    · have hu_pos : 1 ≤ u := by omega
      have hm_eq : m * u = p ^ r := by
        have : m * (m + 1) = 4 * (m * u) := by
          rw [hu]
          ring
        omega
      have hm_dvd : m ∣ p ^ r := ⟨u, hm_eq.symm⟩
      have hu_dvd : u ∣ p ^ r := ⟨m, by rw [mul_comm]; exact hm_eq.symm⟩
      rcases (Nat.dvd_prime_pow hp).mp hm_dvd with ⟨i, _, hi⟩
      rcases (Nat.dvd_prime_pow hp).mp hu_dvd with ⟨j, _, hj⟩
      rcases Nat.eq_zero_or_pos i with rfl | hi_pos
      · simp only [pow_zero] at hi
        omega
      · rcases Nat.eq_zero_or_pos j with rfl | hj_pos
        · simp only [pow_zero] at hj
          subst hj
          omega
        · have hp_dvd_m : p ∣ m := by
            rw [hi]
            exact dvd_pow_self p (Nat.ne_of_gt hi_pos)
          have hp_dvd_u : p ∣ u := by
            rw [hj]
            exact dvd_pow_self p (Nat.ne_of_gt hj_pos)
          have hp_dvd_m1 : p ∣ (m + 1) := by
            rw [hu]
            exact dvd_mul_of_dvd_right hp_dvd_u 4
          have hp_dvd_1 : p ∣ 1 := (Nat.dvd_add_right hp_dvd_m).mp hp_dvd_m1
          exact Nat.Prime.not_dvd_one hp hp_dvd_1

/-- Direct specialization of `fh100_typeII_even_no_solution` to distinct odd primes `p ≠ q`
matching the literal premise set of `BEWEISNOTIZ_12.md#FH100-TYPEII-CLOSURE` for even `s = 2k`. -/
theorem fh100_typeII_even_primes (p q k r : ℕ)
    (hp : Nat.Prime p) (hq : Nat.Prime q) (_hpq : p ≠ q)
    (hp2 : p ≠ 2) (hq2 : q ≠ 2) (hk : 1 ≤ k) (hr : 2 ≤ r) :
    q ^ (2 * k) + 1 ≠ 16 * p ^ r ∧ q ^ (2 * k) ≠ 16 * p ^ r + 1 := by
  have hp_odd : Odd p := hp.odd_of_ne_two hp2
  have hq_odd : Odd q := hq.odd_of_ne_two hq2
  exact fh100_typeII_even_no_solution p q k r hp hp_odd hq_odd hk hr

/-- Elementary even-exponent square classification (`(Y^k - X)(Y^k + X) = 16`, isolating the
single solution `(9, 16, 25)` recorded in `BEWEISNOTIZ_12.md#FH100-B02-ODD-CORE`; note that
`FH100-TYPEI-SQUARE` treats odd exponents separately):
For positive integers `X, Y ≥ 1` and `k ≥ 1`, `X^2 + 16 = Y^(2k)` holds if and only if
`k = 1`, `X = 3`, and `Y = 5`. -/
theorem fh100_square_plus_16_even_power (X Y k : ℕ)
    (hX : 1 ≤ X) (hY : 1 ≤ Y) (hk : 1 ≤ k) :
    X ^ 2 + 16 = Y ^ (2 * k) ↔ k = 1 ∧ X = 3 ∧ Y = 5 := by
  constructor
  · intro h
    set Z := Y ^ k
    have hZ2 : X ^ 2 + 16 = Z ^ 2 := by
      simpa [Z, mul_comm, pow_mul] using h
    have hXZ : X < Z := by nlinarith
    set d := Z - X
    have hd_pos : 1 ≤ d := by omega
    have hZ_eq : Z = X + d := by omega
    have hd_prod : d * (2 * X + d) = 16 := by
      rw [hZ_eq] at hZ2
      nlinarith
    have hd_le : d ≤ 4 := by nlinarith
    have hdX : d = 2 ∧ X = 3 := by
      interval_cases d <;> omega
    have hZ5 : Y ^ k = 5 := by
      change Z = 5
      omega
    have hk1 : k = 1 := by
      by_contra hkne
      have hk2 : 2 ≤ k := by omega
      have hY_cases : Y ≤ 1 ∨ Y = 2 ∨ 3 ≤ Y := by omega
      rcases hY_cases with hY1 | rfl | hY3
      · have hY_eq1 : Y = 1 := by omega
        rw [hY_eq1, one_pow] at hZ5
        omega
      · rcases eq_or_lt_of_le hk2 with rfl | hk3
        · norm_num at hZ5
        · have : 2 ^ 3 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk3
          omega
      · have : 3 ^ 2 ≤ Y ^ k := by
          calc
            3 ^ 2 ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk2
            _ ≤ Y ^ k := Nat.pow_le_pow_left hY3 k
        omega
    subst hk1
    simp only [pow_one] at hZ5
    exact ⟨rfl, hdX.2, hZ5⟩
  · rintro ⟨rfl, rfl, rfl⟩
    norm_num

/-- Finite partial product of the archimedean `|η(τ)|^24` majorant on `Im(τ) = y ≥ √3 / 2`
(`PAPER_A__abc_landscape` Theorem 2.2 `thm:eta_bound`). -/
noncomputable def etaMajorantPartial (y : ℝ) (N : ℕ) : ℝ :=
  Real.exp (-2 * Real.pi * y) *
    ∏ n ∈ Finset.Icc 1 N, (1 + Real.exp (-2 * Real.pi * (n : ℝ) * y)) ^ 24

/-- Infinite archimedean majorant `e^(-2πy) * ∏'_{n=0}^∞ (1 + e^(-2π(n+1)y))^24`.
At the fundamental-domain boundary `y = √3 / 2`, this equals
`e^(-π√3) * ∏_{n=1}^∞ (1 + e^(-π n √3))^24` (`PAPER_A__abc_landscape` Theorem 2.2 eq. 248). -/
noncomputable def etaMajorant (y : ℝ) : ℝ :=
  Real.exp (-2 * Real.pi * y) *
    ∏' n : ℕ, (1 + Real.exp (-2 * Real.pi * ((n + 1 : ℕ) : ℝ) * y)) ^ 24

private lemma prod_le_prod_real {ι : Type*} (s : Finset ι) (f g : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i) (hfg : ∀ i ∈ s, f i ≤ g i) :
    ∏ i ∈ s, f i ≤ ∏ i ∈ s, g i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
      rw [Finset.prod_insert ha, Finset.prod_insert ha]
      have hfa : 0 ≤ f a := hf a (Finset.mem_insert_self a s)
      have hfga : f a ≤ g a := hfg a (Finset.mem_insert_self a s)
      have hga : 0 ≤ g a := le_trans hfa hfga
      have hfs : 0 ≤ ∏ i ∈ s, f i :=
        Finset.prod_nonneg (fun i hi => hf i (Finset.mem_insert_of_mem hi))
      have h_ih : ∏ i ∈ s, f i ≤ ∏ i ∈ s, g i :=
        ih (fun i hi => hf i (Finset.mem_insert_of_mem hi))
           (fun i hi => hfg i (Finset.mem_insert_of_mem hi))
      exact mul_le_mul hfga h_ih hfs hga

private lemma geom_sum_Icc_le (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q < 1) (N : ℕ) :
    ∑ n ∈ Finset.Icc 1 N, q ^ n ≤ q / (1 - q) := by
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  rw [le_div_iff₀ h1q]
  have h_tel : ∀ k : ℕ, (∑ n ∈ Finset.Icc 1 k, q ^ n) * (1 - q) = q - q ^ (k + 1) := by
    intro k
    induction k with
    | zero =>
        have he : Finset.Icc (1 : ℕ) 0 = ∅ := by decide
        rw [he, Finset.sum_empty, zero_mul, zero_add, pow_one, sub_self]
    | succ j ihj =>
        have hs : Finset.Icc 1 (j + 1) = insert (j + 1) (Finset.Icc 1 j) := by
          ext x; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
        have hnm : (j + 1) ∉ Finset.Icc 1 j := by simp only [Finset.mem_Icc]; omega
        rw [hs, Finset.sum_insert hnm, add_mul, ihj]
        ring
  rw [h_tel N]
  have hpow_nonneg : 0 ≤ q ^ (N + 1) := pow_nonneg hq0 (N + 1)
  linarith

private lemma exp_two_pi_y_ge_229 {y : ℝ} (hy : Real.sqrt 3 / 2 ≤ y) :
    (229 : ℝ) ≤ Real.exp (2 * Real.pi * y) := by
  have hsqrt3 : (1732 : ℝ) / 1000 ≤ Real.sqrt 3 := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]
    norm_num
  have hpi : (31415 : ℝ) / 10000 < Real.pi := by
    have h := Real.pi_gt_d4
    norm_num at h ⊢
    exact h
  have h2py : (5441 : ℝ) / 1000 ≤ 2 * Real.pi * y := by nlinarith
  let u : ℝ := (5441 : ℝ) / 8000
  have hu_nonneg : 0 ≤ u := by norm_num [u]
  have htaylor : ∑ i ∈ Finset.range 5, u ^ i / (Nat.factorial i : ℝ) ≤ Real.exp u :=
    Real.sum_le_exp_of_nonneg hu_nonneg 5
  have hsum_val : (19725 : ℝ) / 10000 ≤ ∑ i ∈ Finset.range 5, u ^ i / (Nat.factorial i : ℝ) := by
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, Nat.factorial]
    norm_num [u]
  have hexp_u : (19725 : ℝ) / 10000 ≤ Real.exp u := le_trans hsum_val htaylor
  have hpow8 : (229 : ℝ) ≤ ((19725 : ℝ) / 10000) ^ 8 := by norm_num
  have hexp_8u : ((19725 : ℝ) / 10000) ^ 8 ≤ Real.exp (8 * u) := by
    calc
      ((19725 : ℝ) / 10000) ^ 8 ≤ (Real.exp u) ^ 8 :=
        pow_le_pow_left₀ (by norm_num) hexp_u 8
      _ = Real.exp ((8 : ℕ) * u) := (Real.exp_nat_mul u 8).symm
      _ = Real.exp (8 * u) := by norm_num
  have h8u_eq : 8 * u = (5441 : ℝ) / 1000 := by norm_num [u]
  have hexp_mono : Real.exp (8 * u) ≤ Real.exp (2 * Real.pi * y) := by
    apply Real.exp_le_exp.mpr
    rw [h8u_eq]
    exact h2py
  exact le_trans hpow8 (le_trans hexp_8u hexp_mono)

/-- Uniform finite-truncation bound for `etaMajorantPartial`:
For all `y ≥ √3 / 2` and every `N : ℕ`, `etaMajorantPartial y N ≤ 49 / 10000 < 0.005`. -/
theorem universal_eta_majorant_bound (y : ℝ) (hy : Real.sqrt 3 / 2 ≤ y) (N : ℕ) :
    etaMajorantPartial y N ≤ (49 : ℝ) / 10000 ∧ (49 : ℝ) / 10000 < (5 : ℝ) / 1000 := by
  refine ⟨?_, by norm_num⟩
  unfold etaMajorantPartial
  set q := Real.exp (-2 * Real.pi * y)
  have h_exp_ge : (229 : ℝ) ≤ Real.exp (2 * Real.pi * y) := exp_two_pi_y_ge_229 hy
  have hq_pos : 0 < q := Real.exp_pos _
  have hq_le : q ≤ (1 : ℝ) / 229 := by
    have hq_inv : q = (Real.exp (2 * Real.pi * y))⁻¹ := by
      simp only [q]
      rw [show -2 * Real.pi * y = -(2 * Real.pi * y) by ring, Real.exp_neg]
    rw [hq_inv, one_div]
    exact inv_anti₀ (by norm_num) h_exp_ge
  have hq_lt1 : q < 1 := by linarith
  have h_prod_le :
      ∏ n ∈ Finset.Icc 1 N, (1 + Real.exp (-2 * Real.pi * (n : ℝ) * y)) ^ 24 ≤
        Real.exp (24 * ∑ n ∈ Finset.Icc 1 N, q ^ n) := by
    calc
      ∏ n ∈ Finset.Icc 1 N, (1 + Real.exp (-2 * Real.pi * (n : ℝ) * y)) ^ 24
        ≤ ∏ n ∈ Finset.Icc 1 N, Real.exp (24 * q ^ n) := by
          refine prod_le_prod_real (Finset.Icc 1 N) _ _
            (fun n _ => by positivity) (fun n _ => ?_)
          have hqn : Real.exp (-2 * Real.pi * (n : ℝ) * y) = q ^ n := by
            simp only [q]
            rw [← Real.exp_nat_mul]
            congr 1
            ring
          rw [hqn]
          calc
            (1 + q ^ n) ^ 24 = (q ^ n + 1) ^ 24 := by ring
            _ ≤ (Real.exp (q ^ n)) ^ 24 :=
                pow_le_pow_left₀ (by positivity) (Real.add_one_le_exp (q ^ n)) 24
            _ = Real.exp ((24 : ℕ) * q ^ n) := (Real.exp_nat_mul (q ^ n) 24).symm
            _ = Real.exp (24 * q ^ n) := by norm_num
      _ = Real.exp (∑ n ∈ Finset.Icc 1 N, 24 * q ^ n) := (Real.exp_sum _ _).symm
      _ = Real.exp (24 * ∑ n ∈ Finset.Icc 1 N, q ^ n) := by rw [Finset.mul_sum]
  have h_sum_le : 24 * ∑ n ∈ Finset.Icc 1 N, q ^ n ≤ (2 : ℝ) / 19 := by
    have hgeom := geom_sum_Icc_le q hq_pos.le hq_lt1 N
    have hq_frac : q / (1 - q) ≤ (1 : ℝ) / 228 := by
      rw [div_le_div_iff₀ (by linarith) (by norm_num)]
      linarith
    linarith
  have h_exp_2_19 : Real.exp ((2 : ℝ) / 19) ≤ (19 : ℝ) / 17 := by
    have h1 : (17 : ℝ) / 19 ≤ Real.exp (-(2 : ℝ) / 19) := by
      have := Real.add_one_le_exp (-(2 : ℝ) / 19)
      linarith
    have h2 : Real.exp ((2 : ℝ) / 19) = (Real.exp (-(2 : ℝ) / 19))⁻¹ := by
      rw [← Real.exp_neg]
      congr 1
      ring
    rw [h2]
    have h3 : (Real.exp (-(2 : ℝ) / 19))⁻¹ ≤ ((17 : ℝ) / 19)⁻¹ :=
      inv_anti₀ (by norm_num) h1
    linarith [show ((17 : ℝ) / 19)⁻¹ = (19 : ℝ) / 17 by norm_num]
  calc
    q * ∏ n ∈ Finset.Icc 1 N, (1 + Real.exp (-2 * Real.pi * (n : ℝ) * y)) ^ 24
      ≤ q * Real.exp (24 * ∑ n ∈ Finset.Icc 1 N, q ^ n) :=
        mul_le_mul_of_nonneg_left h_prod_le hq_pos.le
    _ ≤ q * Real.exp ((2 : ℝ) / 19) :=
        mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr h_sum_le) hq_pos.le
    _ ≤ ((1 : ℝ) / 229) * ((19 : ℝ) / 17) :=
        mul_le_mul hq_le h_exp_2_19 (Real.exp_pos _).le (by norm_num)
    _ ≤ (49 : ℝ) / 10000 := by norm_num

private lemma prod_range_succ_eq_prod_Icc {α : Type*} [CommMonoid α] (g : ℕ → α) (N : ℕ) :
    ∏ k ∈ Finset.range N, g (k + 1) = ∏ n ∈ Finset.Icc 1 N, g n := by
  induction N with
  | zero =>
      have h : Finset.Icc (1 : ℕ) 0 = ∅ := by decide
      rw [h]
      simp
  | succ m ih =>
      have hs : Finset.Icc 1 (m + 1) = insert (m + 1) (Finset.Icc 1 m) := by
        ext x; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
      have hnm : (m + 1) ∉ Finset.Icc 1 m := by simp only [Finset.mem_Icc]; omega
      rw [Finset.prod_range_succ, ih, hs, Finset.prod_insert hnm, mul_comm]

/-- Full complex Dedekind eta bound on the `SL₂(ℤ)` fundamental domain
(`PAPER_A__abc_landscape` Theorem 2.2 `thm:eta_bound`):
For every `τ : ℂ` with `√3 / 2 ≤ τ.im`, the boundary infinite product is `Multipliable` and
Mathlib's Dedekind eta function `ModularForm.eta τ` satisfies
`‖ModularForm.eta τ‖ ^ 24 ≤ etaMajorant (√3 / 2) ≤ 49 / 10000 < 0.005`. -/
theorem dedekind_eta_fundamental_domain_bound (τ : ℂ) (hτ : Real.sqrt 3 / 2 ≤ τ.im) :
    Multipliable
        (fun n : ℕ ↦ (1 + Real.exp (-2 * Real.pi * ((n + 1 : ℕ) : ℝ) * (Real.sqrt 3 / 2))) ^ 24) ∧
      ‖ModularForm.eta τ‖ ^ 24 ≤ etaMajorant (Real.sqrt 3 / 2) ∧
      etaMajorant (Real.sqrt 3 / 2) ≤ (49 : ℝ) / 10000 ∧
      (49 : ℝ) / 10000 < (5 : ℝ) / 1000 := by
  set y₀ : ℝ := Real.sqrt 3 / 2
  have hy₀_pos : 0 < y₀ := by positivity
  have hτ_pos : 0 < τ.im := lt_of_lt_of_le hy₀_pos hτ
  set q₀ : ℝ := Real.exp (-2 * Real.pi * y₀)
  have hq₀_nonneg : 0 ≤ q₀ := (Real.exp_pos _).le
  have hq₀_lt1 : q₀ < 1 := by
    simp only [q₀]
    rw [Real.exp_lt_one_iff]
    nlinarith [Real.pi_pos]
  have h_mult_base :
      Multipliable (fun n : ℕ ↦ 1 + Real.exp (-2 * Real.pi * ((n + 1 : ℕ) : ℝ) * y₀)) := by
    apply multipliable_one_add_of_summable
    have h_eq :
        (fun i : ℕ ↦ ‖Real.exp (-2 * Real.pi * ((i + 1 : ℕ) : ℝ) * y₀)‖) =
          fun i : ℕ ↦ q₀ ^ (i + 1) := by
      ext i
      rw [Real.norm_of_nonneg (Real.exp_pos _).le]
      simp only [q₀]
      rw [← Real.exp_nat_mul]
      congr 1
      push_cast
      ring
    rw [h_eq]
    exact (summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one hq₀_nonneg hq₀_lt1)
  have h_hasProd24 :
      HasProd
        (fun n : ℕ ↦ (1 + Real.exp (-2 * Real.pi * ((n + 1 : ℕ) : ℝ) * y₀)) ^ 24)
        ((∏' n : ℕ, (1 + Real.exp (-2 * Real.pi * ((n + 1 : ℕ) : ℝ) * y₀))) ^ 24) :=
    h_mult_base.hasProd.pow 24
  have h_mult24 :
      Multipliable
        (fun n : ℕ ↦ (1 + Real.exp (-2 * Real.pi * ((n + 1 : ℕ) : ℝ) * y₀)) ^ 24) :=
    h_hasProd24.multipliable
  have h_tendsto_maj :
      Tendsto (fun N : ℕ ↦ etaMajorantPartial y₀ N) atTop (𝓝 (etaMajorant y₀)) := by
    have h_prod_nat := h_hasProd24.tendsto_prod_nat
    rw [← h_hasProd24.tprod_eq] at h_prod_nat
    have h_mul := h_prod_nat.const_mul (Real.exp (-2 * Real.pi * y₀))
    refine h_mul.congr (fun N => ?_)
    unfold etaMajorantPartial
    congr 1
    simpa [Nat.cast_add, Nat.cast_one] using
      (prod_range_succ_eq_prod_Icc
        (fun m : ℕ ↦ (1 + Real.exp (-2 * Real.pi * (m : ℝ) * y₀)) ^ 24) N)
  have h_maj_le : etaMajorant y₀ ≤ (49 : ℝ) / 10000 :=
    le_of_tendsto' h_tendsto_maj (fun N => (universal_eta_majorant_bound y₀ le_rfl N).1)
  have hq_norm_lt1 : ‖Function.Periodic.qParam 1 τ‖ < 1 := by
    rw [Function.Periodic.qParam, Complex.norm_exp, Real.exp_lt_one_iff]
    have hre : (2 * (Real.pi : ℂ) * Complex.I * τ / ((1 : ℝ) : ℂ)).re = -2 * Real.pi * τ.im := by
      simp [Complex.mul_re, Complex.mul_im]
    rw [hre]
    nlinarith [Real.pi_pos]
  have h_mult_cx : Multipliable (fun n : ℕ ↦ 1 - ModularForm.eta_q n τ) := by
    simpa [ModularForm.eta_q] using ModularForm.multipliable_one_sub_pow hq_norm_lt1
  have h_tendsto_cx :
      Tendsto
        (fun N : ℕ ↦
          ‖Function.Periodic.qParam 24 τ‖ ^ 24 *
            ‖∏ k ∈ Finset.range N, (1 - ModularForm.eta_q k τ)‖ ^ 24)
        atTop
        (𝓝 (‖ModularForm.eta τ‖ ^ 24)) := by
    have h_p := h_mult_cx.hasProd.tendsto_prod_nat
    have h_norm24 : Continuous (fun z : ℂ ↦ ‖z‖ ^ 24) := (continuous_norm.pow 24)
    have h_np := (h_norm24.tendsto _).comp h_p
    have h_full := h_np.const_mul (‖Function.Periodic.qParam 24 τ‖ ^ 24)
    simpa [ModularForm.eta, norm_mul, mul_pow, Function.comp_def] using h_full
  have h_q24_le : ‖Function.Periodic.qParam 24 τ‖ ^ 24 ≤ Real.exp (-2 * Real.pi * y₀) := by
    rw [Function.Periodic.qParam, Complex.norm_exp, ← Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    have hre24 :
        (2 * (Real.pi : ℂ) * Complex.I * τ / ((24 : ℝ) : ℂ)).re = -2 * Real.pi * τ.im / 24 := by
      have h24 : (((24 : ℝ) : ℂ)) = (24 : ℂ) := by norm_num
      rw [h24]
      simp [Complex.div_ofNat_re, Complex.mul_re, Complex.mul_im]
    rw [hre24]
    nlinarith [Real.pi_pos, hτ]
  have h_eta_q_le : ∀ k : ℕ,
      ‖1 - ModularForm.eta_q k τ‖ ≤
        1 + Real.exp (-2 * Real.pi * (((k + 1 : ℕ) : ℝ)) * y₀) := by
    intro k
    have h1 : ‖1 - ModularForm.eta_q k τ‖ ≤ 1 + ‖ModularForm.eta_q k τ‖ := by
      simpa using norm_sub_le (1 : ℂ) (ModularForm.eta_q k τ)
    have h2 : ‖ModularForm.eta_q k τ‖ = Real.exp (-2 * Real.pi * ((k + 1 : ℕ) : ℝ) * τ.im) := by
      rw [ModularForm.eta_q_eq_cexp, Complex.norm_exp]
      congr 1
      have hk_cast : ((k : ℂ) + 1) = (((k + 1 : ℕ) : ℝ) : ℂ) := by push_cast; ring
      rw [hk_cast]
      simp [Complex.mul_re, Complex.mul_im]
    have h3 :
        Real.exp (-2 * Real.pi * ((k + 1 : ℕ) : ℝ) * τ.im) ≤
          Real.exp (-2 * Real.pi * ((k + 1 : ℕ) : ℝ) * y₀) := by
      apply Real.exp_le_exp.mpr
      have hpk_pos : 0 < 2 * Real.pi * ((k + 1 : ℕ) : ℝ) := by positivity
      have h_mul_le := mul_le_mul_of_nonneg_left hτ hpk_pos.le
      linarith
    linarith
  have h_step_le : ∀ N : ℕ,
      ‖Function.Periodic.qParam 24 τ‖ ^ 24 *
          ‖∏ k ∈ Finset.range N, (1 - ModularForm.eta_q k τ)‖ ^ 24 ≤
        etaMajorantPartial y₀ N := by
    intro N
    have h_pnorm :
        ‖∏ k ∈ Finset.range N, (1 - ModularForm.eta_q k τ)‖ ^ 24 ≤
          ∏ n ∈ Finset.Icc 1 N, (1 + Real.exp (-2 * Real.pi * (n : ℝ) * y₀)) ^ 24 := by
      rw [norm_prod, ← Finset.prod_pow]
      have h_rng :
          ∏ k ∈ Finset.range N, ‖1 - ModularForm.eta_q k τ‖ ^ 24 ≤
            ∏ k ∈ Finset.range N,
              (1 + Real.exp (-2 * Real.pi * (((k + 1 : ℕ) : ℝ)) * y₀)) ^ 24 := by
        refine prod_le_prod_real (Finset.range N) _ _
          (fun _ _ => by positivity) (fun k _ => ?_)
        exact pow_le_pow_left₀ (norm_nonneg _) (h_eta_q_le k) 24
      refine le_trans h_rng ?_
      exact le_of_eq
        (prod_range_succ_eq_prod_Icc
          (fun m : ℕ ↦ (1 + Real.exp (-2 * Real.pi * (m : ℝ) * y₀)) ^ 24) N)
    unfold etaMajorantPartial
    exact mul_le_mul h_q24_le h_pnorm (by positivity) (Real.exp_pos _).le
  have h_eta_le_maj : ‖ModularForm.eta τ‖ ^ 24 ≤ etaMajorant y₀ :=
    le_of_tendsto_of_tendsto h_tendsto_cx h_tendsto_maj (Filter.Eventually.of_forall h_step_le)
  exact ⟨h_mult24, h_eta_le_maj, h_maj_le, by norm_num⟩

/-- Local root-extraction valuation loss weight `f(v) = max(0, ⌊(v - 1) / 2⌋)`
(`ZAHLKOERPER.md` eq. 13, `ZWEITER_SCHRITT.md` eq. 36, `ZweiterSchritt.gp` line 1). -/
def jWeight (v : ℤ) : ℕ :=
  if 0 < v then Int.toNat ((v - 1) / 2) else 0

/-- Exact local root-extraction valuation balance and `S₃`-complement splitting
(`ABC-QG-FELD` & `ABC-QG-KETTE`). -/
theorem wurzelzug_local_step_and_split :
    (∀ v : ℤ, 0 < v → (v - 2 * (jWeight v : ℤ) = if v % 2 = 1 then 1 else 2)) ∧
    (∀ vs v1s : ℤ,
      ((vs < 0 ∧ v1s = vs) ∨ (0 ≤ vs ∧ 0 ≤ v1s ∧ (vs = 0 ∨ v1s = 0))) →
      jWeight vs + jWeight v1s = jWeight (vs + v1s)) := by
  constructor
  · intro v hv
    simp only [jWeight, hv, ↓reduceIte]
    split_ifs <;> omega
  · intro vs v1s h
    rcases h with ⟨hneg, hv_eq⟩ | ⟨_, _, hzero⟩
    · rw [hv_eq]
      have h1 : ¬ (0 < vs) := by omega
      have h2 : ¬ (0 < vs + vs) := by omega
      simp [jWeight, h1, h2]
    · rcases hzero with rfl | rfl <;> simp [jWeight]

/-- Effective three-way Wronskian LP weight denominator
`S = min(s_a + s_b, (c/b)(s_a + s_c), (c/a)(s_b + s_c))` (`GEWICHTSNORM.md` eq. 7). -/
noncomputable def wronskianEffWeight (a b c Sa Sb Sc : ℝ) : ℝ :=
  min (Sa + Sb) (min ((c / b) * (Sa + Sc)) ((c / a) * (Sb + Sc)))

/-- Unconditional three-way additive Wronskian upper envelope (`GEWICHTSNORM.md` lines 18–23). -/
theorem wronskian_three_way_envelope
    (a b c Sa Sb Sc H ua ub uc : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : a + b = c)
    (hH : 0 ≤ H) (hSa : 0 ≤ Sa) (hSb : 0 ≤ Sb) (hSc : 0 ≤ Sc)
    (hua : |ua| ≤ H * Sa) (hub : |ub| ≤ H * Sb) (huc : |uc| ≤ H * Sc)
    (h_add : a * ua + b * ub = c * uc) :
    |a * (b * ub) - b * (a * ua)| ≤
      min (H * (a * b * (Sa + Sb))) (min (H * (a * c * (Sa + Sc))) (H * (b * c * (Sb + Sc)))) := by
  have _ : 0 ≤ H ∧ 0 ≤ Sa ∧ 0 ≤ Sb ∧ 0 ≤ Sc := ⟨hH, hSa, hSb, hSc⟩
  have hc_pos : 0 < c := by linarith
  have hab_pos : 0 < a * b := mul_pos ha hb
  have hac_pos : 0 < a * c := mul_pos ha hc_pos
  have hbc_pos : 0 < b * c := mul_pos hb hc_pos
  have h1 : |a * (b * ub) - b * (a * ua)| ≤ H * (a * b * (Sa + Sb)) := by
    have heq : a * (b * ub) - b * (a * ua) = (a * b) * (ub - ua) := by ring
    rw [heq, abs_mul, abs_of_pos hab_pos]
    have hdiff : |ub - ua| ≤ H * (Sa + Sb) := by
      calc
        |ub - ua| ≤ |ub| + |ua| := abs_sub _ _
        _ ≤ H * Sb + H * Sa := add_le_add hub hua
        _ = H * (Sa + Sb) := by ring
    nlinarith
  have h2 : |a * (b * ub) - b * (a * ua)| ≤ H * (a * c * (Sa + Sc)) := by
    have heq : a * (b * ub) - b * (a * ua) = (a * c) * (uc - ua) := by
      have hbub : b * ub = c * uc - a * ua := by linarith
      rw [hbub, ← hc]
      ring
    rw [heq, abs_mul, abs_of_pos hac_pos]
    have hdiff : |uc - ua| ≤ H * (Sa + Sc) := by
      calc
        |uc - ua| ≤ |uc| + |ua| := abs_sub _ _
        _ ≤ H * Sc + H * Sa := add_le_add huc hua
        _ = H * (Sa + Sc) := by ring
    nlinarith
  have h3 : |a * (b * ub) - b * (a * ua)| ≤ H * (b * c * (Sb + Sc)) := by
    have heq : a * (b * ub) - b * (a * ua) = (b * c) * (ub - uc) := by
      have haua : a * ua = c * uc - b * ub := by linarith
      rw [haua, ← hc]
      ring
    rw [heq, abs_mul, abs_of_pos hbc_pos]
    have hdiff : |ub - uc| ≤ H * (Sb + Sc) := by
      calc
        |ub - uc| ≤ |ub| + |uc| := abs_sub _ _
        _ ≤ H * Sb + H * Sc := add_le_add hub huc
        _ = H * (Sb + Sc) := by ring
    nlinarith
  exact le_min h1 (le_min h2 h3)

/-- Exact real Wronskian LP minimum `h(w) = c |w| / (R * S_eff)` (lower bound + attainment)
and `G4` specialization (`GEWICHTSNORM.md` eqs. 7–24 & `LASTPROBE_G4.md` Block W1). -/
theorem wronskian_real_lp_min_and_g4
    (a b c R Sa Sb Sc w : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : a + b = c) (hR : 0 < R)
    (hSa : 0 ≤ Sa) (hSb : 0 ≤ Sb) (hSc : 0 ≤ Sc)
    (hSeff : 0 < wronskianEffWeight a b c Sa Sb Sc) :
    (∀ H ua ub uc : ℝ,
      0 ≤ H → |ua| ≤ H * Sa → |ub| ≤ H * Sb → |uc| ≤ H * Sc →
      a * ua + b * ub = c * uc →
      a * (b * ub) - b * (a * ua) = w * (a * b * c / R) →
      c * |w| / (R * wronskianEffWeight a b c Sa Sb Sc) ≤ H) ∧
    (let H0 := c * |w| / (R * wronskianEffWeight a b c Sa Sb Sc)
     ∃ ua ub uc : ℝ,
       |ua| ≤ H0 * Sa ∧ |ub| ≤ H0 * Sb ∧ |uc| ≤ H0 * Sc ∧
       a * ua + b * ub = c * uc ∧
       a * (b * ub) - b * (a * ua) = w * (a * b * c / R)) ∧
    (∀ S H ua ub uc : ℝ,
      1 ≤ |w| → 0 < S → Sa + Sb + Sc ≤ S →
      0 ≤ H → |ua| ≤ H * Sa → |ub| ≤ H * Sb → |uc| ≤ H * Sc →
      a * ua + b * ub = c * uc →
      a * (b * ub) - b * (a * ua) = w * (a * b * c / R) →
      c / (R * S) ≤ H) := by
  have hc_pos : 0 < c := by linarith
  have hab_pos : 0 < a * b := mul_pos ha hb
  have ha_ne : a ≠ 0 := ha.ne'
  have hb_ne : b ≠ 0 := hb.ne'
  have hc_ne : c ≠ 0 := hc_pos.ne'
  have hR_ne : R ≠ 0 := hR.ne'
  let Seff := wronskianEffWeight a b c Sa Sb Sc
  have h_lb : ∀ H ua ub uc : ℝ,
      0 ≤ H → |ua| ≤ H * Sa → |ub| ≤ H * Sb → |uc| ≤ H * Sc →
      a * ua + b * ub = c * uc →
      a * (b * ub) - b * (a * ua) = w * (a * b * c / R) →
      c * |w| / (R * Seff) ≤ H := by
    intro H ua ub uc hH hua hub huc h_add h_wron
    have henv := wronskian_three_way_envelope a b c Sa Sb Sc H ua ub uc
      ha hb hc hH hSa hSb hSc hua hub huc h_add
    have hW_abs : |a * (b * ub) - b * (a * ua)| = (a * b) * (c * |w| / R) := by
      rw [h_wron, abs_mul, abs_div, abs_of_pos (mul_pos hab_pos hc_pos), abs_of_pos hR]
      ring
    rw [hW_abs] at henv
    have he1 : (a * b) * (c * |w| / R) ≤ H * (a * b * (Sa + Sb)) :=
      le_trans henv (min_le_left _ _)
    have he2 : (a * b) * (c * |w| / R) ≤ H * (a * c * (Sa + Sc)) :=
      le_trans henv (le_trans (min_le_right _ _) (min_le_left _ _))
    have he3 : (a * b) * (c * |w| / R) ≤ H * (b * c * (Sb + Sc)) :=
      le_trans henv (le_trans (min_le_right _ _) (min_le_right _ _))
    have hd1 : c * |w| / R ≤ H * (Sa + Sb) := by nlinarith
    have hd2 : c * |w| / R ≤ H * ((c / b) * (Sa + Sc)) := by
      have h_id : H * (a * c * (Sa + Sc)) = (a * b) * (H * ((c / b) * (Sa + Sc))) := by
        field_simp
      rw [h_id] at he2
      nlinarith
    have hd3 : c * |w| / R ≤ H * ((c / a) * (Sb + Sc)) := by
      have h_id : H * (b * c * (Sb + Sc)) = (a * b) * (H * ((c / a) * (Sb + Sc))) := by
        field_simp
      rw [h_id] at he3
      nlinarith
    have hd_seff : c * |w| / R ≤ H * Seff := by
      change c * |w| / R ≤ H * min (Sa + Sb) (min ((c / b) * (Sa + Sc)) ((c / a) * (Sb + Sc)))
      rcases min_choice (Sa + Sb) (min ((c / b) * (Sa + Sc)) ((c / a) * (Sb + Sc))) with hA | hB
      · rw [hA]
        exact hd1
      · rw [hB]
        rcases min_choice ((c / b) * (Sa + Sc)) ((c / a) * (Sb + Sc)) with hB1 | hB2
        · rw [hB1]
          exact hd2
        · rw [hB2]
          exact hd3
    rw [div_le_iff₀ (mul_pos hR hSeff)]
    have h_mulR : (c * |w| / R) * R ≤ (H * Seff) * R :=
      mul_le_mul_of_nonneg_right hd_seff hR.le
    have h_lhs : (c * |w| / R) * R = c * |w| := div_mul_cancel₀ (c * |w|) hR_ne
    linarith
  refine ⟨h_lb, ?_, ?_⟩
  · intro H0
    set d : ℝ := c * w / R
    have hH0_nonneg : 0 ≤ H0 := by
      change 0 ≤ c * |w| / (R * Seff)
      positivity
    have hd_abs : |d| = H0 * Seff := by
      have hSeff_ne : Seff ≠ 0 := hSeff.ne'
      calc
        |d| = |c * w / R| := rfl
        _ = c * |w| / R := by
            rw [abs_div, abs_mul, abs_of_pos hc_pos, abs_of_pos hR]
        _ = (c * |w| / (R * Seff)) * Seff := by
            field_simp
        _ = H0 * Seff := rfl
    have h_seff1 : Seff ≤ Sa + Sb := min_le_left _ _
    have h_seff2 : Seff ≤ (c / b) * (Sa + Sc) :=
      le_trans (min_le_right _ _) (min_le_left _ _)
    have h_seff3 : Seff ≤ (c / a) * (Sb + Sc) :=
      le_trans (min_le_right _ _) (min_le_right _ _)
    have h_ab : |d| ≤ H0 * (Sa + Sb) := by
      rw [hd_abs]
      exact mul_le_mul_of_nonneg_left h_seff1 hH0_nonneg
    have h_ac : |(b / c) * d| ≤ H0 * (Sa + Sc) := by
      have hbc_pos' : 0 < b / c := div_pos hb hc_pos
      rw [abs_mul, abs_of_pos hbc_pos', hd_abs]
      have h_step : (b / c) * (H0 * Seff) ≤ (b / c) * (H0 * ((c / b) * (Sa + Sc))) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left h_seff2 hH0_nonneg) hbc_pos'.le
      have h_simp : (b / c) * (H0 * ((c / b) * (Sa + Sc))) = H0 * (Sa + Sc) := by
        field_simp
      linarith
    have h_bc : |(a / c) * d| ≤ H0 * (Sb + Sc) := by
      have hac_pos' : 0 < a / c := div_pos ha hc_pos
      rw [abs_mul, abs_of_pos hac_pos', hd_abs]
      have h_step : (a / c) * (H0 * Seff) ≤ (a / c) * (H0 * ((c / a) * (Sb + Sc))) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left h_seff3 hH0_nonneg) hac_pos'.le
      have h_simp : (a / c) * (H0 * ((c / a) * (Sb + Sc))) = H0 * (Sb + Sc) := by
        field_simp
      linarith
    have hd_split : (a / c) * d + (b / c) * d = d := by
      calc
        (a / c) * d + (b / c) * d = ((a + b) / c) * d := by ring
        _ = (c / c) * d := by rw [hc]
        _ = d := by rw [div_self hc_ne, one_mul]
    set uc : ℝ := max (-H0 * Sc) (max (-H0 * Sa + (b / c) * d) (-H0 * Sb - (a / c) * d))
    set ua : ℝ := uc - (b / c) * d
    set ub : ℝ := uc + (a / c) * d
    refine ⟨ua, ub, uc, ?_, ?_, ?_, ?_, ?_⟩
    · rw [abs_le]
      rcases abs_le.mp h_ab with ⟨hab1, hab2⟩
      rcases abs_le.mp h_ac with ⟨hac1, hac2⟩
      have hL : -H0 * Sa + (b / c) * d ≤ uc :=
        le_trans (le_max_left _ _) (le_max_right _ _)
      have hU : uc ≤ H0 * Sa + (b / c) * d := by
        refine max_le (by linarith) (max_le (by nlinarith) (by linarith))
      constructor <;> simp only [ua] <;> linarith
    · rw [abs_le]
      rcases abs_le.mp h_ab with ⟨hab1, hab2⟩
      rcases abs_le.mp h_bc with ⟨hbc1, hbc2⟩
      have hL : -H0 * Sb - (a / c) * d ≤ uc :=
        le_trans (le_max_right _ _) (le_max_right _ _)
      have hU : uc ≤ H0 * Sb - (a / c) * d := by
        refine max_le (by linarith) (max_le (by linarith) (by nlinarith))
      constructor <;> simp only [ub] <;> linarith
    · rw [abs_le]
      rcases abs_le.mp h_ac with ⟨hac1, hac2⟩
      rcases abs_le.mp h_bc with ⟨hbc1, hbc2⟩
      have hL : -H0 * Sc ≤ uc := le_max_left _ _
      have hU : uc ≤ H0 * Sc := by
        refine max_le (by nlinarith) (max_le (by linarith) (by linarith))
      constructor <;> linarith
    · simp only [ua, ub]
      calc
        a * (uc - (b / c) * d) + b * (uc + (a / c) * d) = (a + b) * uc := by ring
        _ = c * uc := by rw [hc]
    · simp only [ua, ub]
      calc
        a * (b * (uc + (a / c) * d)) - b * (a * (uc - (b / c) * d))
          = (a * b) * ((a / c) * d + (b / c) * d) := by ring
        _ = (a * b) * d := by rw [hd_split]
        _ = w * (a * b * c / R) := by
            simp only [d]
            ring
  · intro S H ua ub uc hw1 hS_pos hS_sum hH hua hub huc h_add h_wron
    have _ : 0 < S := hS_pos
    have h1 := h_lb H ua ub uc hH hua hub huc h_add h_wron
    have hSeff_le_S : Seff ≤ S := by
      have : Seff ≤ Sa + Sb := min_le_left _ _
      linarith
    have hRS : R * Seff ≤ R * S := mul_le_mul_of_nonneg_left hSeff_le_S hR.le
    have h_step1 : c / (R * S) ≤ c / (R * Seff) :=
      div_le_div_of_nonneg_left hc_pos.le (mul_pos hR hSeff) hRS
    have h_step2 : c / (R * Seff) ≤ c * |w| / (R * Seff) := by
      apply div_le_div_of_nonneg_right _ (mul_pos hR hSeff).le
      nlinarith
    exact le_trans h_step1 (le_trans h_step2 h1)

end ResearchProofs.Projects.Abc
