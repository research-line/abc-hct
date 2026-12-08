import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.ModularForms.DedekindEta
import Mathlib.RingTheory.Ideal.Maps
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ResearchProofs.Projects.Abc

/-- Euclidean squared `L²`-norm `∑ n, (v n)²` on `Fin B → ℝ`
(`SPUR_B_FUEHRERKUERZUNG_SAETTIGUNG_DIAGONALE_2026-12-08.md` §3.1 Satz BP3-4). -/
def euclidSqNorm {B : ℕ} (v : Fin B → ℝ) : ℝ :=
  ∑ n : Fin B, (v n) ^ 2

/-- Split quadratic ring norm `(x, y) ↦ x * y` on `ℤ × ℤ` modeling a prime split into two conjugate
places (`SPUR_B_FUEHRERKUERZUNG_SAETTIGUNG_DIAGONALE_2026-12-08.md` §3.3 `NG-M19b`). -/
def splitQuadNorm (u : ℤ × ℤ) : ℤ :=
  u.1 * u.2

private lemma ring_hom_int_surjective {R : Type*} [CommRing R] (π : R →+* ℤ) :
    Function.Surjective π :=
  fun z ↦ ⟨(z : R), map_intCast π z⟩

private lemma span_singleton_int_dvd {a b : ℕ}
    (h : (Ideal.span {(a : ℤ)} : Ideal ℤ) ≤ Ideal.span {(b : ℤ)}) : b ∣ a := by
  have ha : (a : ℤ) ∈ (Ideal.span {(b : ℤ)} : Ideal ℤ) := h (Ideal.subset_span rfl)
  rw [Ideal.mem_span_singleton] at ha
  exact Int.ofNat_dvd.mp ha

private lemma factorization_le_of_dvd_ne_zero {a b : ℕ} (ℓ : ℕ)
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ∣ b) :
    a.factorization ℓ ≤ b.factorization ℓ := by
  rcases hab with ⟨q, rfl⟩
  have hq : q ≠ 0 := right_ne_zero_of_mul hb
  have hmul : (a * q).factorization ℓ = a.factorization ℓ + q.factorization ℓ := by
    simp [Nat.factorization_mul ha hq]
  omega

private lemma prod_factorization_eq_sum_fin {k : ℕ} (f : Fin k → ℕ)
    (hf : ∀ i : Fin k, f i ≠ 0) (ℓ : ℕ) :
    (∏ i : Fin k, f i).factorization ℓ = ∑ i : Fin k, (f i).factorization ℓ := by
  have hgen : ∀ s : Finset (Fin k),
      (∏ i ∈ s, f i).factorization ℓ = ∑ i ∈ s, (f i).factorization ℓ := by
    intro s
    refine Finset.induction_on s ?_ ?_
    · simp
    · intro a s has ih
      have hprod_ne : (∏ i ∈ s, f i) ≠ 0 :=
        Finset.prod_ne_zero_iff.mpr (fun i _ ↦ hf i)
      rw [Finset.prod_insert has, Finset.sum_insert has]
      have hmul :
          (f a * ∏ i ∈ s, f i).factorization ℓ =
            (f a).factorization ℓ + (∏ i ∈ s, f i).factorization ℓ := by
        simp [Nat.factorization_mul (hf a) hprod_ne]
      rw [hmul, ih]
  exact hgen Finset.univ

private lemma finset_cauchy_schwarz_real (B : ℕ) (x y : Fin B → ℝ) :
    (∑ i : Fin B, x i * y i) ^ 2 ≤
      (∑ i : Fin B, (x i) ^ 2) * (∑ i : Fin B, (y i) ^ 2) := by
  set A : ℝ := ∑ i : Fin B, (x i) ^ 2
  set M : ℝ := ∑ i : Fin B, x i * y i
  set C : ℝ := ∑ i : Fin B, (y i) ^ 2
  have hA_nonneg : 0 ≤ A := Finset.sum_nonneg (fun i _ ↦ sq_nonneg (x i))
  by_cases hA0 : A = 0
  · have hx0 : ∀ i : Fin B, x i = 0 := by
      intro i
      have hle : (x i) ^ 2 ≤ A :=
        Finset.single_le_sum (fun j _ ↦ sq_nonneg (x j)) (Finset.mem_univ i)
      have hsq0 : (x i) ^ 2 = 0 := le_antisymm (by linarith) (sq_nonneg (x i))
      exact sq_eq_zero_iff.mp hsq0
    have hM0 : M = 0 := by
      dsimp [M]
      exact Finset.sum_eq_zero (fun i _ ↦ by simp [hx0 i])
    rw [hM0, hA0]
    norm_num
  · have hA_pos : 0 < A := lt_of_le_of_ne hA_nonneg (Ne.symm hA0)
    have hsum_nonneg : 0 ≤ ∑ i : Fin B, (x i * M - y i * A) ^ 2 :=
      Finset.sum_nonneg (fun i _ ↦ sq_nonneg _)
    have hexpand :
        (∑ i : Fin B, (x i * M - y i * A) ^ 2) = A * (A * C - M ^ 2) := by
      have hterm : ∀ i : Fin B,
          (x i * M - y i * A) ^ 2 =
            (x i) ^ 2 * M ^ 2 - (x i * y i) * (2 * M * A) + (y i) ^ 2 * A ^ 2 := by
        intro i; ring
      simp_rw [hterm]
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib,
          ← Finset.sum_mul, ← Finset.sum_mul, ← Finset.sum_mul]
      dsimp [A, M, C]
      ring
    rw [hexpand] at hsum_nonneg
    nlinarith

private lemma prime_not_dvd_mul_int {p x y : ℤ} (hp : Prime p)
    (hx : ¬ (p ∣ x)) (hy : ¬ (p ∣ y)) : ¬ (p ∣ x * y) :=
  fun h ↦ (hp.dvd_or_dvd h).elim hx hy

private lemma not_dvd_add_of_dvd_right {p t m : ℤ}
    (hnt : ¬ (p ∣ t)) (hm : p ∣ m) : ¬ (p ∣ (t + m)) := by
  intro h
  have ht : t = (t + m) - m := by ring
  rw [ht] at hnt
  exact hnt (dvd_sub h hm)

private lemma not_dvd_sub_of_dvd_right {p t m : ℤ}
    (hnt : ¬ (p ∣ t)) (hm : p ∣ m) : ¬ (p ∣ (t - m)) := by
  intro h
  have ht : t = (t - m) + m := by ring
  rw [ht] at hnt
  exact hnt (dvd_add h hm)

private lemma not_dvd_sub_of_dvd_left {p m t : ℤ}
    (hm : p ∣ m) (hnt : ¬ (p ∣ t)) : ¬ (p ∣ (m - t)) := by
  intro h
  have ht : t = m - (m - t) := by ring
  rw [ht] at hnt
  exact hnt (dvd_sub hm h)

private lemma not_dvd_add_of_dvd_left {p m t : ℤ}
    (hm : p ∣ m) (hnt : ¬ (p ∣ t)) : ¬ (p ∣ (m + t)) := by
  intro h
  have ht : t = (m + t) - m := by ring
  rw [ht] at hnt
  exact hnt (dvd_sub h hm)

private lemma int_pow_le_pow_of_nonneg {a c : ℤ} (ha : 0 ≤ a) (hac : a ≤ c) :
    ∀ n : ℕ, a ^ n ≤ c ^ n := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, pow_succ]
    have hc : 0 ≤ c := le_trans ha hac
    have hcn : 0 ≤ c ^ n := pow_nonneg hc n
    have h1 : a ^ n * a ≤ c ^ n * a := mul_le_mul_of_nonneg_right ih ha
    have h2 : c ^ n * a ≤ c ^ n * c := mul_le_mul_of_nonneg_left hac hcn
    exact le_trans h1 h2

private lemma int_one_le_pow {c : ℤ} (hc : 1 ≤ c) : ∀ n : ℕ, 1 ≤ c ^ n := by
  intro n
  have h := int_pow_le_pow_of_nonneg (by norm_num : (0 : ℤ) ≤ 1) hc n
  simpa using h

/-- Exact commutative-ring ideal-intersection sandwich, finite `p`-old family product bound,
prime-factorization saturation inequality (`Satz BP3-2'`), and non-vacuity witness. -/
theorem bp3_ideal_intersection_sandwich_and_filtration :
    (∀ {R : Type*} [CommRing R] (π : R →+* ℤ) (I₁ I₂ : Ideal R) (c₁ c₂ r : ℕ),
      Ideal.map π I₁ = Ideal.span {(c₁ : ℤ)} →
      Ideal.map π I₂ = Ideal.span {(c₂ : ℤ)} →
      Ideal.map π (I₁ ⊓ I₂) = Ideal.span {(r : ℤ)} →
      Nat.lcm c₁ c₂ ∣ r ∧ r ∣ c₁ * c₂) ∧
    (∀ {R : Type*} [CommRing R] (π : R →+* ℤ) (k : ℕ) (J : Fin k → Ideal R)
        (c : Fin k → ℕ) (c_old : ℕ),
      Function.Surjective π →
      (∀ i : Fin k, Ideal.map π (J i) = Ideal.span {(c i : ℤ)}) →
      Ideal.map π (⨅ i : Fin k, J i) = Ideal.span {(c_old : ℤ)} →
      (∀ i : Fin k, c i ∣ c_old) ∧ c_old ∣ ∏ i : Fin k, c i) ∧
    (∀ (k ℓ r_full r_new c_old : ℕ) (c v_disc : Fin k → ℕ),
      Nat.Prime ℓ →
      r_full ≠ 0 → r_new ≠ 0 → c_old ≠ 0 →
      (∀ i : Fin k, c i ≠ 0) → (∀ i : Fin k, v_disc i ≠ 0) →
      Nat.lcm c_old r_new ∣ r_full →
      r_full ∣ c_old * r_new →
      c_old ∣ (∏ i : Fin k, c i) →
      (∀ i : Fin k, (c i).factorization ℓ ≤ (v_disc i).factorization ℓ) →
      r_new.factorization ℓ ≤ r_full.factorization ℓ ∧
      r_full.factorization ℓ ≤ c_old.factorization ℓ + r_new.factorization ℓ ∧
      r_full.factorization ℓ - r_new.factorization ℓ ≤ c_old.factorization ℓ ∧
      c_old.factorization ℓ ≤ (∏ i : Fin k, v_disc i).factorization ℓ ∧
      r_full.factorization ℓ ≤
        (∏ i : Fin k, v_disc i).factorization ℓ + r_new.factorization ℓ ∧
      r_full.factorization ℓ - r_new.factorization ℓ ≤
        (∏ i : Fin k, v_disc i).factorization ℓ ∧
      (¬ (ℓ ∣ r_new) → r_full.factorization ℓ = c_old.factorization ℓ)) ∧
    (let π₁ : ℤ × ℤ →+* ℤ := RingHom.fst ℤ ℤ
     let I₁ : Ideal (ℤ × ℤ) := Ideal.span {((6 : ℤ), (0 : ℤ))}
     let I₂ : Ideal (ℤ × ℤ) := Ideal.span {((10 : ℤ), (0 : ℤ))}
     Function.Surjective π₁ ∧
     Ideal.map π₁ I₁ = Ideal.span {(6 : ℤ)} ∧
     Ideal.map π₁ I₂ = Ideal.span {(10 : ℤ)} ∧
     Ideal.map π₁ (I₁ ⊓ I₂) = Ideal.span {(30 : ℤ)}) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro R _ π I₁ I₂ c₁ c₂ r h1 h2 h12
    have hsurj : Function.Surjective π := ring_hom_int_surjective π
    have hc1 : c₁ ∣ r := by
      apply span_singleton_int_dvd
      rw [← h12, ← h1]
      exact Ideal.map_mono inf_le_left
    have hc2 : c₂ ∣ r := by
      apply span_singleton_int_dvd
      rw [← h12, ← h2]
      exact Ideal.map_mono inf_le_right
    refine ⟨Nat.lcm_dvd hc1 hc2, ?_⟩
    have hmem1 : (c₁ : ℤ) ∈ Ideal.map π I₁ := by rw [h1]; exact Ideal.subset_span rfl
    have hmem2 : (c₂ : ℤ) ∈ Ideal.map π I₂ := by rw [h2]; exact Ideal.subset_span rfl
    rcases (Ideal.mem_map_iff_of_surjective π hsurj).mp hmem1 with ⟨x₁, hx₁, hπ₁⟩
    rcases (Ideal.mem_map_iff_of_surjective π hsurj).mp hmem2 with ⟨x₂, hx₂, hπ₂⟩
    have hx12 : x₁ * x₂ ∈ I₁ ⊓ I₂ := ⟨I₁.mul_mem_right x₂ hx₁, I₂.mul_mem_left x₁ hx₂⟩
    have hmap12 : π (x₁ * x₂) ∈ Ideal.map π (I₁ ⊓ I₂) := Ideal.mem_map_of_mem π hx12
    rw [map_mul, hπ₁, hπ₂, h12, Ideal.mem_span_singleton] at hmap12
    exact Int.ofNat_dvd.mp (by simpa [Nat.cast_mul] using hmap12)
  · intro R _ π k J c c_old hsurj hJ hinf
    refine ⟨?_, ?_⟩
    · intro i
      apply span_singleton_int_dvd
      rw [← hinf, ← hJ i]
      exact Ideal.map_mono (iInf_le J i)
    · have hex : ∀ i : Fin k, ∃ x ∈ J i, π x = (c i : ℤ) := by
        intro i
        have hm : (c i : ℤ) ∈ Ideal.map π (J i) := by rw [hJ i]; exact Ideal.subset_span rfl
        exact (Ideal.mem_map_iff_of_surjective π hsurj).mp hm
      choose x hx_mem hx_pi using hex
      have hprod_mem : (∏ j : Fin k, x j) ∈ (⨅ i : Fin k, J i) := by
        rw [Ideal.mem_iInf]
        intro i
        rw [← Finset.mul_prod_erase Finset.univ x (Finset.mem_univ i)]
        exact (J i).mul_mem_right _ (hx_mem i)
      have hmap_prod : π (∏ j : Fin k, x j) ∈ Ideal.map π (⨅ i : Fin k, J i) :=
        Ideal.mem_map_of_mem π hprod_mem
      rw [map_prod, hinf, Ideal.mem_span_singleton] at hmap_prod
      simp_rw [hx_pi] at hmap_prod
      exact Int.ofNat_dvd.mp (by simpa [Nat.cast_prod] using hmap_prod)
  · intro k ℓ r_full r_new c_old c v_disc _hprime hr_full hr_new hc_old hc_ne hv_ne
      hlcm_dvd hfull_dvd hcold_dvd hfac_le
    have hrnew_dvd : r_new ∣ r_full := dvd_trans (Nat.dvd_lcm_right c_old r_new) hlcm_dvd
    have hcold_dvd_full : c_old ∣ r_full := dvd_trans (Nat.dvd_lcm_left c_old r_new) hlcm_dvd
    have h1 : r_new.factorization ℓ ≤ r_full.factorization ℓ :=
      factorization_le_of_dvd_ne_zero ℓ hr_new hr_full hrnew_dvd
    have hcold_le_full : c_old.factorization ℓ ≤ r_full.factorization ℓ :=
      factorization_le_of_dvd_ne_zero ℓ hc_old hr_full hcold_dvd_full
    have h2 : r_full.factorization ℓ ≤ c_old.factorization ℓ + r_new.factorization ℓ := by
      have hle_mul :=
        factorization_le_of_dvd_ne_zero ℓ hr_full (mul_ne_zero hc_old hr_new) hfull_dvd
      have hmul :
          (c_old * r_new).factorization ℓ = c_old.factorization ℓ + r_new.factorization ℓ := by
        simp [Nat.factorization_mul hc_old hr_new]
      omega
    have hprodc_ne : (∏ i : Fin k, c i) ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr (fun i _ ↦ hc_ne i)
    have h4 : c_old.factorization ℓ ≤ (∏ i : Fin k, v_disc i).factorization ℓ := by
      have hle_c : c_old.factorization ℓ ≤ (∏ i : Fin k, c i).factorization ℓ :=
        factorization_le_of_dvd_ne_zero ℓ hc_old hprodc_ne hcold_dvd
      rw [prod_factorization_eq_sum_fin c hc_ne ℓ] at hle_c
      rw [prod_factorization_eq_sum_fin v_disc hv_ne ℓ]
      exact le_trans hle_c (Finset.sum_le_sum (fun i _ ↦ hfac_le i))
    have heq_not_dvd : ¬ (ℓ ∣ r_new) → r_full.factorization ℓ = c_old.factorization ℓ := by
      intro hnot
      have hrnew_z : r_new.factorization ℓ = 0 := by
        by_contra hnz
        have _hpos : 1 ≤ r_new.factorization ℓ := Nat.pos_of_ne_zero hnz
        have hpow : ℓ ^ r_new.factorization ℓ ∣ r_new := Nat.ordProj_dvd r_new ℓ
        have hℓ_pow : ℓ ∣ ℓ ^ r_new.factorization ℓ :=
          dvd_pow_self ℓ (by omega)
        exact hnot (dvd_trans hℓ_pow hpow)
      omega
    refine ⟨h1, h2, by omega, h4, by omega, by omega, heq_not_dvd⟩
  · dsimp
    set π₁ : ℤ × ℤ →+* ℤ := RingHom.fst ℤ ℤ
    set I₁ : Ideal (ℤ × ℤ) := Ideal.span {((6 : ℤ), (0 : ℤ))}
    set I₂ : Ideal (ℤ × ℤ) := Ideal.span {((10 : ℤ), (0 : ℤ))}
    have hsurj1 : Function.Surjective π₁ := fun z ↦ ⟨(z, 0), rfl⟩
    have hmap1 : Ideal.map π₁ I₁ = Ideal.span {(6 : ℤ)} := by
      dsimp [I₁, π₁]
      rw [Ideal.map_span]
      simp
    have hmap2 : Ideal.map π₁ I₂ = Ideal.span {(10 : ℤ)} := by
      dsimp [I₂, π₁]
      rw [Ideal.map_span]
      simp
    refine ⟨hsurj1, hmap1, hmap2, ?_⟩
    apply le_antisymm
    · intro z hz
      rcases (Ideal.mem_map_iff_of_surjective π₁ hsurj1).mp hz with ⟨p, ⟨hp1, hp2⟩, rfl⟩
      have h6 : (6 : ℤ) ∣ π₁ p := by
        have hm : π₁ p ∈ Ideal.map π₁ I₁ := Ideal.mem_map_of_mem π₁ hp1
        rw [hmap1, Ideal.mem_span_singleton] at hm
        exact hm
      have h10 : (10 : ℤ) ∣ π₁ p := by
        have hm : π₁ p ∈ Ideal.map π₁ I₂ := Ideal.mem_map_of_mem π₁ hp2
        rw [hmap2, Ideal.mem_span_singleton] at hm
        exact hm
      rcases h6 with ⟨a, ha⟩
      rcases h10 with ⟨b, hb⟩
      rw [Ideal.mem_span_singleton]
      refine ⟨2 * b - a, ?_⟩
      linarith
    · rw [Ideal.span_le]
      intro z hz
      rw [Set.mem_singleton_iff] at hz
      subst hz
      have h30_1 : ((30 : ℤ), (0 : ℤ)) ∈ I₁ := by
        dsimp [I₁]
        rw [Ideal.mem_span_singleton]
        exact ⟨((5 : ℤ), (0 : ℤ)), by ext <;> norm_num⟩
      have h30_2 : ((30 : ℤ), (0 : ℤ)) ∈ I₂ := by
        dsimp [I₂]
        rw [Ideal.mem_span_singleton]
        exact ⟨((3 : ℤ), (0 : ℤ)), by ext <;> norm_num⟩
      have h30_inf : ((30 : ℤ), (0 : ℤ)) ∈ I₁ ⊓ I₂ := ⟨h30_1, h30_2⟩
      simpa [π₁] using Ideal.mem_map_of_mem π₁ h30_inf

/-- Euclidean orthogonal-projection `L²` lower bound (`Satz BP3-4`), conditional algebraic
covolume-quotient cancellation (`NG-M19a`), and cross-conjugate split-prime norm trap (`NG-M19b`). -/
theorem bp3_covolume_projection_and_siegel_circularity :
    (∀ (B : ℕ) (v_E v_par v_perp : Fin B → ℝ),
      (∀ n : Fin B, v_E n = v_par n + v_perp n) →
      (∑ n : Fin B, v_par n * v_perp n) = 0 →
      euclidSqNorm v_E = euclidSqNorm v_par + euclidSqNorm v_perp ∧
      (∀ (c : Fin B → ℤ) (r : ℕ),
        0 < r →
        (∑ n : Fin B, (c n : ℝ) * v_par n) = 0 →
        (∑ n : Fin B, (c n : ℝ) * v_E n) = (r : ℝ) →
        (∑ n : Fin B, (c n : ℝ) * v_perp n) = (r : ℝ) ∧
        ((r : ℝ) ^ 2 ≤ euclidSqNorm (fun n ↦ (c n : ℝ)) * euclidSqNorm v_perp))) ∧
    (∀ (r_real norm_v_perp covol_all covol_perp covol_ker_all covol_ker_perp C_B : ℝ),
      0 < covol_all →
      r_real * covol_all = norm_v_perp * covol_perp →
      covol_ker_perp = covol_perp →
      covol_ker_all = covol_all →
      ((covol_ker_perp / covol_ker_all) * norm_v_perp = r_real ∧
       (1 ≤ C_B → 0 ≤ r_real →
         r_real ≤ C_B * (covol_ker_perp / covol_ker_all) * norm_v_perp))) ∧
    (∀ ℓ : ℤ, 2 ≤ ℓ →
      let u₁ : ℤ × ℤ := (ℓ, 1)
      let u₂ : ℤ × ℤ := (1, ℓ)
      splitQuadNorm u₁ = ℓ ∧
      splitQuadNorm u₂ = ℓ ∧
      ℓ ∣ (Int.gcd (splitQuadNorm u₁) (splitQuadNorm u₂) : ℤ) ∧
      u₁ + u₂ - u₁ * u₂ = ((1 : ℤ), (1 : ℤ))) := by
  refine ⟨?_, ?_, ?_⟩
  · intro B v_E v_par v_perp hdecomp horth
    have hpyth : euclidSqNorm v_E = euclidSqNorm v_par + euclidSqNorm v_perp := by
      unfold euclidSqNorm
      have hsq : ∀ n : Fin B,
          (v_E n) ^ 2 = ((v_par n) ^ 2 + (v_perp n) ^ 2) + 2 * (v_par n * v_perp n) := by
        intro n
        rw [hdecomp n]
        ring
      simp_rw [hsq]
      rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, horth]
      ring
    refine ⟨hpyth, ?_⟩
    intro c r _hr hpar hvE
    have hsum :
        (∑ n : Fin B, (c n : ℝ) * v_E n) =
          (∑ n : Fin B, (c n : ℝ) * v_par n) + (∑ n : Fin B, (c n : ℝ) * v_perp n) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun n _ ↦ ?_)
      rw [hdecomp n]
      ring
    have hperp_eq : (∑ n : Fin B, (c n : ℝ) * v_perp n) = (r : ℝ) := by
      linarith
    refine ⟨hperp_eq, ?_⟩
    rw [← hperp_eq]
    unfold euclidSqNorm
    exact finset_cauchy_schwarz_real B (fun n ↦ (c n : ℝ)) v_perp
  · intro r_real norm_v_perp covol_all covol_perp covol_ker_all covol_ker_perp C_B
      hcov_pos hid hk_perp hk_all
    have hcov_ne : covol_all ≠ 0 := ne_of_gt hcov_pos
    have hratio : (covol_ker_perp / covol_ker_all) * norm_v_perp = r_real := by
      rw [hk_perp, hk_all]
      have h1 : (covol_perp / covol_all) * norm_v_perp =
          (norm_v_perp * covol_perp) / covol_all := by ring
      rw [h1, ← hid, mul_div_cancel_right₀ r_real hcov_ne]
    refine ⟨hratio, ?_⟩
    intro hCB hr_nonneg
    have hmul :
        C_B * (covol_ker_perp / covol_ker_all) * norm_v_perp =
          C_B * ((covol_ker_perp / covol_ker_all) * norm_v_perp) := by ring
    rw [hmul, hratio]
    nlinarith
  · intro ℓ hℓ
    dsimp [splitQuadNorm]
    have h1 : ℓ * 1 = ℓ := mul_one ℓ
    have h2 : 1 * ℓ = ℓ := one_mul ℓ
    have hgcd : ℓ ∣ (Int.gcd (ℓ * 1) (1 * ℓ) : ℤ) := by
      rw [h1, h2]
      lift ℓ to ℕ using (by omega)
      simp [Int.gcd]
    have hunit : ((ℓ, (1 : ℤ)) : ℤ × ℤ) + (1, ℓ) - (ℓ, 1) * (1, ℓ) = (1, 1) := by
      ext <;> dsimp <;> ring
    exact ⟨h1, h2, hgcd, hunit⟩

/-- Disjoint-support `S₃`-diagonal `p`-adic unit law, strict `< c₁ * c₂` ceiling, binary fiber
specialization bound, and Buium `p`-derivation obstruction (`Satz BP1-2` & `NG-M20`). -/
theorem bp1_s3_diagonal_unit_and_buium_obstruction :
    (∀ (a₁ b₁ c₁ a₂ b₂ c₂ p : ℤ),
      a₁ + b₁ = c₁ →
      a₂ + b₂ = c₂ →
      IsCoprime a₂ c₂ →
      Prime p →
      ¬ (p ∣ a₁) → ¬ (p ∣ b₁) → ¬ (p ∣ c₁) →
      (p ∣ a₂ ∨ p ∣ b₂ ∨ p ∣ c₂) →
      ¬ (p ∣ (a₁ * c₂ - c₁ * a₂)) ∧
      ¬ (p ∣ (b₁ * c₂ - c₁ * a₂)) ∧
      ¬ (p ∣ (c₁ * c₂ - a₁ * a₂)) ∧
      ¬ (p ∣ (c₁ * c₂ - b₁ * a₂)) ∧
      ¬ (p ∣ (a₁ * c₂ + b₁ * a₂)) ∧
      ¬ (p ∣ (b₁ * c₂ + a₁ * a₂))) ∧
    (∀ (a₁ b₁ c₁ a₂ b₂ c₂ : ℤ),
      0 < a₁ → 0 < b₁ → a₁ + b₁ = c₁ →
      0 < a₂ → 0 < b₂ → a₂ + b₂ = c₂ →
      |a₁ * c₂ - c₁ * a₂| < c₁ * c₂ ∧
      |b₁ * c₂ - c₁ * a₂| < c₁ * c₂ ∧
      |c₁ * c₂ - a₁ * a₂| < c₁ * c₂ ∧
      |c₁ * c₂ - b₁ * a₂| < c₁ * c₂ ∧
      |a₁ * c₂ + b₁ * a₂| < c₁ * c₂ ∧
      |b₁ * c₂ + a₁ * a₂| < c₁ * c₂) ∧
    (∀ (d : ℕ) (u : Fin (d + 1) → ℤ) (a c : ℤ),
      0 < a → a < c →
      |∑ j : Fin (d + 1), u j * a ^ (j : ℕ) * c ^ (d - (j : ℕ))| ≤
        (∑ j : Fin (d + 1), |u j|) * c ^ d) ∧
    (∀ (p : ℕ), Nat.Prime p →
      (∀ a : ℤ, (p : ℤ) ∣ (a - a ^ p)) ∧
      (∀ a b c : ℤ, a + b = c →
        (c - c ^ p) - (a - a ^ p) - (b - b ^ p) = a ^ p + b ^ p - (a + b) ^ p) ∧
      (∀ (q e : ℕ) (c : ℤ),
        Nat.Coprime q p → 1 ≤ e → ((q : ℤ) ^ e ∣ c) →
        (∃ δ_c : ℤ, c - c ^ p = (p : ℤ) * δ_c ∧ ((q : ℤ) ^ e ∣ δ_c)) ∧
        ((q : ℤ) ^ e ∣ ((c - c ^ p) / (p : ℤ)))) ∧
      (∀ c : ℤ, 2 ≤ c → c ^ p ≤ 2 * (c ^ p - c))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a₁ b₁ c₁ a₂ b₂ c₂ p hc1 hc2 hcop hp hna1 hnb1 hnc1 hdiv2
    have hnot_both_ac : ¬ (p ∣ a₂ ∧ p ∣ c₂) := by
      rintro ⟨ha2, hc2_p⟩
      rcases hcop with ⟨u, v, huv⟩
      have hp1 : p ∣ u * a₂ + v * c₂ :=
        dvd_add (dvd_mul_of_dvd_right ha2 u) (dvd_mul_of_dvd_right hc2_p v)
      rw [huv] at hp1
      exact hp.not_isUnit (isUnit_of_dvd_one hp1)
    rcases hdiv2 with ha2 | hb2 | hc2_p
    · have hnc2 : ¬ (p ∣ c₂) := fun h ↦ hnot_both_ac ⟨ha2, h⟩
      refine ⟨
        not_dvd_sub_of_dvd_right (prime_not_dvd_mul_int hp hna1 hnc2) (dvd_mul_of_dvd_right ha2 c₁),
        not_dvd_sub_of_dvd_right (prime_not_dvd_mul_int hp hnb1 hnc2) (dvd_mul_of_dvd_right ha2 c₁),
        not_dvd_sub_of_dvd_right (prime_not_dvd_mul_int hp hnc1 hnc2) (dvd_mul_of_dvd_right ha2 a₁),
        not_dvd_sub_of_dvd_right (prime_not_dvd_mul_int hp hnc1 hnc2) (dvd_mul_of_dvd_right ha2 b₁),
        not_dvd_add_of_dvd_right (prime_not_dvd_mul_int hp hna1 hnc2) (dvd_mul_of_dvd_right ha2 b₁),
        not_dvd_add_of_dvd_right (prime_not_dvd_mul_int hp hnb1 hnc2) (dvd_mul_of_dvd_right ha2 a₁)⟩
    · have hna2 : ¬ (p ∣ a₂) := by
        intro ha2
        have hc2_p : p ∣ c₂ := by rw [← hc2]; exact dvd_add ha2 hb2
        exact hnot_both_ac ⟨ha2, hc2_p⟩
      have hf1 : a₁ * c₂ - c₁ * a₂ = a₁ * b₂ - (b₁ * a₂) := by rw [← hc1, ← hc2]; ring
      have hf2 : b₁ * c₂ - c₁ * a₂ = b₁ * b₂ - (a₁ * a₂) := by rw [← hc1, ← hc2]; ring
      have hf3 : c₁ * c₂ - a₁ * a₂ = (b₁ * a₂) + c₁ * b₂ := by rw [← hc1, ← hc2]; ring
      have hf4 : c₁ * c₂ - b₁ * a₂ = (a₁ * a₂) + c₁ * b₂ := by rw [← hc1, ← hc2]; ring
      have hf5 : a₁ * c₂ + b₁ * a₂ = (c₁ * a₂) + a₁ * b₂ := by rw [← hc1, ← hc2]; ring
      have hf6 : b₁ * c₂ + a₁ * a₂ = (c₁ * a₂) + b₁ * b₂ := by rw [← hc1, ← hc2]; ring
      rw [hf1, hf2, hf3, hf4, hf5, hf6]
      refine ⟨
        not_dvd_sub_of_dvd_left (dvd_mul_of_dvd_right hb2 a₁) (prime_not_dvd_mul_int hp hnb1 hna2),
        not_dvd_sub_of_dvd_left (dvd_mul_of_dvd_right hb2 b₁) (prime_not_dvd_mul_int hp hna1 hna2),
        not_dvd_add_of_dvd_right (prime_not_dvd_mul_int hp hnb1 hna2) (dvd_mul_of_dvd_right hb2 c₁),
        not_dvd_add_of_dvd_right (prime_not_dvd_mul_int hp hna1 hna2) (dvd_mul_of_dvd_right hb2 c₁),
        not_dvd_add_of_dvd_right (prime_not_dvd_mul_int hp hnc1 hna2) (dvd_mul_of_dvd_right hb2 a₁),
        not_dvd_add_of_dvd_right (prime_not_dvd_mul_int hp hnc1 hna2) (dvd_mul_of_dvd_right hb2 b₁)⟩
    · have hna2 : ¬ (p ∣ a₂) := fun h ↦ hnot_both_ac ⟨h, hc2_p⟩
      refine ⟨
        not_dvd_sub_of_dvd_left (dvd_mul_of_dvd_right hc2_p a₁) (prime_not_dvd_mul_int hp hnc1 hna2),
        not_dvd_sub_of_dvd_left (dvd_mul_of_dvd_right hc2_p b₁) (prime_not_dvd_mul_int hp hnc1 hna2),
        not_dvd_sub_of_dvd_left (dvd_mul_of_dvd_right hc2_p c₁) (prime_not_dvd_mul_int hp hna1 hna2),
        not_dvd_sub_of_dvd_left (dvd_mul_of_dvd_right hc2_p c₁) (prime_not_dvd_mul_int hp hnb1 hna2),
        not_dvd_add_of_dvd_left (dvd_mul_of_dvd_right hc2_p a₁) (prime_not_dvd_mul_int hp hnb1 hna2),
        not_dvd_add_of_dvd_left (dvd_mul_of_dvd_right hc2_p b₁) (prime_not_dvd_mul_int hp hna1 hna2)⟩
  · intro a₁ b₁ c₁ a₂ b₂ c₂ ha1 hb1 hc1 ha2 hb2 hc2
    refine ⟨abs_lt.mpr ⟨by nlinarith, by nlinarith⟩,
            abs_lt.mpr ⟨by nlinarith, by nlinarith⟩,
            abs_lt.mpr ⟨by nlinarith, by nlinarith⟩,
            abs_lt.mpr ⟨by nlinarith, by nlinarith⟩,
            abs_lt.mpr ⟨by nlinarith, by nlinarith⟩,
            abs_lt.mpr ⟨by nlinarith, by nlinarith⟩⟩
  · intro d u a c ha hac
    have h_tri :
        |∑ j : Fin (d + 1), u j * a ^ (j : ℕ) * c ^ (d - (j : ℕ))| ≤
          ∑ j : Fin (d + 1), |u j * a ^ (j : ℕ) * c ^ (d - (j : ℕ))| :=
      Finset.abs_sum_le_sum_abs _ _
    rw [Finset.sum_mul]
    refine le_trans h_tri (Finset.sum_le_sum (fun j _ ↦ ?_))
    have hj_le : (j : ℕ) ≤ d := Nat.lt_succ_iff.mp j.isLt
    have ha0 : 0 ≤ a := by omega
    have hc0 : 0 ≤ c := by omega
    have hpow_a : 0 ≤ a ^ (j : ℕ) := pow_nonneg ha0 (j : ℕ)
    have hpow_c : 0 ≤ c ^ (d - (j : ℕ)) := pow_nonneg hc0 (d - (j : ℕ))
    have hprod_nonneg : 0 ≤ a ^ (j : ℕ) * c ^ (d - (j : ℕ)) := mul_nonneg hpow_a hpow_c
    have hpow_le : a ^ (j : ℕ) ≤ c ^ (j : ℕ) :=
      int_pow_le_pow_of_nonneg ha0 (le_of_lt hac) (j : ℕ)
    have hterm_le : a ^ (j : ℕ) * c ^ (d - (j : ℕ)) ≤ c ^ d := by
      calc
        a ^ (j : ℕ) * c ^ (d - (j : ℕ)) ≤ c ^ (j : ℕ) * c ^ (d - (j : ℕ)) :=
          mul_le_mul_of_nonneg_right hpow_le hpow_c
        _ = c ^ ((j : ℕ) + (d - (j : ℕ))) := (pow_add c (j : ℕ) (d - (j : ℕ))).symm
        _ = c ^ d := by congr 1; omega
    have habs_eq :
        |u j * a ^ (j : ℕ) * c ^ (d - (j : ℕ))| =
          |u j| * (a ^ (j : ℕ) * c ^ (d - (j : ℕ))) := by
      have hmul_assoc :
          u j * a ^ (j : ℕ) * c ^ (d - (j : ℕ)) =
            u j * (a ^ (j : ℕ) * c ^ (d - (j : ℕ))) := by ring
      rw [hmul_assoc, abs_mul, abs_of_nonneg hprod_nonneg]
    rw [habs_eq]
    exact mul_le_mul_of_nonneg_left hterm_le (abs_nonneg (u j))
  · intro p hp
    have hfermat : ∀ a : ℤ, (p : ℤ) ∣ (a - a ^ p) := by
      intro a
      have : Fact (Nat.Prime p) := ⟨hp⟩
      rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
      push_cast
      rw [ZMod.pow_card, sub_self]
    refine ⟨hfermat, ?_, ?_, ?_⟩
    · intro a b c hc
      subst hc
      ring
    · intro q e c hcop_qp _he hqe_dvd
      rcases hfermat c with ⟨δ_c, hδ⟩
      have hc_dvd_cp : c ∣ c ^ p := by
        refine ⟨c ^ (p - 1), ?_⟩
        have hp1 : (p - 1) + 1 = p := Nat.sub_add_cancel hp.pos
        calc
          c ^ p = c ^ ((p - 1) + 1) := by rw [hp1]
          _ = c * c ^ (p - 1) := by rw [pow_succ']
      have hqe_cp : (q : ℤ) ^ e ∣ c ^ p := dvd_trans hqe_dvd hc_dvd_cp
      have hqe_diff : (q : ℤ) ^ e ∣ (c - c ^ p) := dvd_sub hqe_dvd hqe_cp
      rw [hδ] at hqe_diff
      have hcop_pqe : Nat.Coprime p (q ^ e) := hcop_qp.symm.pow_right e
      have hbez :
          (1 : ℤ) =
            (p : ℤ) * Nat.gcdA p (q ^ e) + ((q : ℤ) ^ e) * Nat.gcdB p (q ^ e) := by
        simpa [hcop_pqe.gcd_eq_one, Nat.cast_pow] using Nat.gcd_eq_gcd_ab p (q ^ e)
      have hδ_id :
          δ_c =
            Nat.gcdA p (q ^ e) * ((p : ℤ) * δ_c) +
              ((q : ℤ) ^ e) * (Nat.gcdB p (q ^ e) * δ_c) := by
        calc
          δ_c = δ_c * 1 := (mul_one δ_c).symm
          _ = δ_c * ((p : ℤ) * Nat.gcdA p (q ^ e) + ((q : ℤ) ^ e) * Nat.gcdB p (q ^ e)) := by
            rw [← hbez]
          _ = Nat.gcdA p (q ^ e) * ((p : ℤ) * δ_c) +
                ((q : ℤ) ^ e) * (Nat.gcdB p (q ^ e) * δ_c) := by ring
      have hqe_δ : (q : ℤ) ^ e ∣ δ_c := by
        rw [hδ_id]
        exact dvd_add
          (dvd_mul_of_dvd_right hqe_diff (Nat.gcdA p (q ^ e)))
          (dvd_mul_right ((q : ℤ) ^ e) _)
      have hp_int_ne : (p : ℤ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
      have hdiv_eq : (c - c ^ p) / (p : ℤ) = δ_c := by
        rw [hδ]
        exact Int.mul_ediv_cancel_left δ_c hp_int_ne
      refine ⟨⟨δ_c, hδ, hqe_δ⟩, ?_⟩
      rw [hdiv_eq]
      exact hqe_δ
    · intro c hc2
      have hp2 : 2 ≤ p := hp.two_le
      have hp_eq : (p - 2) + 2 = p := Nat.sub_add_cancel hp2
      have hpow_ge1 : 1 ≤ c ^ (p - 2) := int_one_le_pow (by omega) (p - 2)
      have hc0 : 0 ≤ c := by omega
      have hstep1 : c ≤ c ^ (p - 2) * c := by
        simpa using mul_le_mul_of_nonneg_right hpow_ge1 hc0
      have hstep2 : 2 ≤ c ^ (p - 2) * c := le_trans hc2 hstep1
      have hstep3 : 2 * c ≤ (c ^ (p - 2) * c) * c :=
        mul_le_mul_of_nonneg_right hstep2 hc0
      have hcp : (c ^ (p - 2) * c) * c = c ^ p := by
        calc
          (c ^ (p - 2) * c) * c = c ^ ((p - 2) + 2) := by
            rw [pow_add, pow_two]; ring
          _ = c ^ p := by rw [hp_eq]
      rw [hcp] at hstep3
      linarith

end ResearchProofs.Projects.Abc
