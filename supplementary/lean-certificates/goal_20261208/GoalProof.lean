import Mathlib.NumberTheory.ModularForms.DedekindEta
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ResearchProofs.Projects.Abc

/-- Natural-number Serre-dual extension lattice rank `rk H⁰(𝒳, ω^{α+1}) = (2α + 1)(g - 1)` for
integer tensor power `α ≥ 1` and generic genus `g ≥ 2`
(`STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` Satz BP2-1 (4)). -/
def arrLatticeRankNat (α g : ℕ) : ℕ :=
  (2 * α + 1) * (g - 1)

/-- Arithmetic Riemann–Roch leading covolume coefficient `(6α² + 6α + 1) / 12` of `ĉ₁(ω̄)² / d`
for `N̄ = ω̄_{𝒳/𝒮}^{⊗ α}` with integer tensor power `α : ℕ`
(`STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` Satz BP2-1 (4)). -/
noncomputable def arrCovolumeCoeff (α : ℕ) : ℝ :=
  (6 * (α : ℝ) ^ 2 + 6 * (α : ℝ) + 1) / 12

/-- Soulé's Bogomolov self-intersection multiplier `4(g - 1) / α` for rank-2 extensions
`0 → 𝒪_𝒳 → ℱ_ξ → ω^{⊗ α} → 0` with `α, g : ℕ` (`soule_math0505079v1.tex` lines 479–495;
`STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` Satz BP2-1 (4)). -/
noncomputable def souleBogomolovMult (α g : ℕ) : ℝ :=
  4 * ((g : ℝ) - 1) / (α : ℝ)

/-- Net Arithmetic Riemann–Roch successive-minimum average multiplier `ρ_avg(α, g)` multiplying
`ĉ₁(ω̄)² / d` on the right-hand side of Soulé's Bogomolov inequality (`Satz BP2-1 (4)`). -/
noncomputable def arrAvgRho (α g : ℕ) : ℝ :=
  souleBogomolovMult α g * (arrCovolumeCoeff α / (arrLatticeRankNat α g : ℝ))

/-- Arithmetic Riemann–Roch / Bogomolov coefficient inversion and unbounded height admissibility
(`STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` Satz BP2-1 (4), `NO-GO-REGISTER.md` `NG-M15`). -/
theorem bp2_arr_covolume_inversion (α g : ℕ) (hα : 1 ≤ α) (hg : 2 ≤ g) :
    0 < arrLatticeRankNat α g ∧
    ((arrLatticeRankNat α g : ℕ) : ℝ) = (2 * (α : ℝ) + 1) * ((g : ℝ) - 1) ∧
    arrAvgRho α g = (6 * (α : ℝ) ^ 2 + 6 * (α : ℝ) + 1) / (6 * (α : ℝ) ^ 2 + 3 * (α : ℝ)) ∧
    arrAvgRho α g = 1 + (3 * (α : ℝ) + 1) / (6 * (α : ℝ) ^ 2 + 3 * (α : ℝ)) ∧
    1 < arrAvgRho α g ∧
    arrAvgRho 1 g = 13 / 9 ∧
    ((2 * (α : ℝ) + 1) / ((α : ℝ) + 1)) * arrAvgRho α g =
      2 + 1 / (3 * (α : ℝ) * ((α : ℝ) + 1)) ∧
    2 < ((2 * (α : ℝ) + 1) / ((α : ℝ) + 1)) * arrAvgRho α g ∧
    (∀ W : ℝ, 0 ≤ W →
      let μ := (arrCovolumeCoeff α / (arrLatticeRankNat α g : ℝ)) * W
      μ ≤ (arrCovolumeCoeff α / (arrLatticeRankNat α g : ℝ)) * W ∧
      W ≤ souleBogomolovMult α g * μ) := by
  have hrank_nat : 0 < arrLatticeRankNat α g := by
    unfold arrLatticeRankNat
    exact Nat.mul_pos (by omega) (by omega)
  have hg1_nat : 1 ≤ g := by omega
  have hrank_cast : ((arrLatticeRankNat α g : ℕ) : ℝ) = (2 * (α : ℝ) + 1) * ((g : ℝ) - 1) := by
    unfold arrLatticeRankNat
    rw [Nat.cast_mul, Nat.cast_add, Nat.cast_mul, Nat.cast_sub hg1_nat]
    norm_num
  have hα_real : (0 : ℝ) < (α : ℝ) := by
    have : 0 < α := by omega
    exact_mod_cast this
  have hg_real : (2 : ℝ) ≤ (g : ℝ) := by exact_mod_cast hg
  have hg1 : 0 < (g : ℝ) - 1 := by linarith
  have h2a1 : 0 < 2 * (α : ℝ) + 1 := by linarith
  have ha1 : 0 < (α : ℝ) + 1 := by linarith
  have hden : 0 < 6 * (α : ℝ) ^ 2 + 3 * (α : ℝ) := by positivity
  have hg1_ne : (g : ℝ) - 1 ≠ 0 := ne_of_gt hg1
  have hα_ne : (α : ℝ) ≠ 0 := ne_of_gt hα_real
  have h2a1_ne : 2 * (α : ℝ) + 1 ≠ 0 := ne_of_gt h2a1
  have ha1_ne : (α : ℝ) + 1 ≠ 0 := ne_of_gt ha1
  have hden_ne : 6 * (α : ℝ) ^ 2 + 3 * (α : ℝ) ≠ 0 := ne_of_gt hden
  have heq1 :
      arrAvgRho α g = (6 * (α : ℝ) ^ 2 + 6 * (α : ℝ) + 1) / (6 * (α : ℝ) ^ 2 + 3 * (α : ℝ)) := by
    unfold arrAvgRho souleBogomolovMult arrCovolumeCoeff
    rw [hrank_cast]
    field_simp
    ring
  have heq2 : arrAvgRho α g = 1 + (3 * (α : ℝ) + 1) / (6 * (α : ℝ) ^ 2 + 3 * (α : ℝ)) := by
    rw [heq1]
    field_simp
    ring
  have hgt1 : 1 < arrAvgRho α g := by
    rw [heq2]
    have hfrac : 0 < (3 * (α : ℝ) + 1) / (6 * (α : ℝ) ^ 2 + 3 * (α : ℝ)) := by positivity
    linarith
  have hat1 : arrAvgRho 1 g = 13 / 9 := by
    have h1cast : ((arrLatticeRankNat 1 g : ℕ) : ℝ) = 3 * ((g : ℝ) - 1) := by
      unfold arrLatticeRankNat
      rw [Nat.cast_mul, Nat.cast_sub hg1_nat]
      norm_num
    unfold arrAvgRho souleBogomolovMult arrCovolumeCoeff
    rw [h1cast]
    norm_num
    field_simp
    ring
  have hvoisin_eq :
      ((2 * (α : ℝ) + 1) / ((α : ℝ) + 1)) * arrAvgRho α g =
        2 + 1 / (3 * (α : ℝ) * ((α : ℝ) + 1)) := by
    rw [heq1]
    field_simp
    ring
  have hvoisin_gt : 2 < ((2 * (α : ℝ) + 1) / ((α : ℝ) + 1)) * arrAvgRho α g := by
    rw [hvoisin_eq]
    have hpos : 0 < 1 / (3 * (α : ℝ) * ((α : ℝ) + 1)) := by positivity
    linarith
  have hunb :
      ∀ W : ℝ, 0 ≤ W →
        let μ := (arrCovolumeCoeff α / (arrLatticeRankNat α g : ℝ)) * W
        μ ≤ (arrCovolumeCoeff α / (arrLatticeRankNat α g : ℝ)) * W ∧
        W ≤ souleBogomolovMult α g * μ := by
    intro W hW
    dsimp
    refine ⟨le_rfl, ?_⟩
    have h_prod :
        souleBogomolovMult α g * ((arrCovolumeCoeff α / (arrLatticeRankNat α g : ℝ)) * W) =
          arrAvgRho α g * W := by
      unfold arrAvgRho
      ring
    rw [h_prod]
    nlinarith
  exact ⟨hrank_nat, hrank_cast, heq1, heq2, hgt1, hat1, hvoisin_eq, hvoisin_gt, hunb⟩

/-- Sharp finite AM-GM / Jensen product bound and natural-valuation `6 log₂ c` specialization
(`STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` Satz BP3-1 (3)). -/
theorem bp3_component_group_am_gm_bound (k : ℕ) (hk : 1 ≤ k) (S : ℝ) (hS : 0 ≤ S) :
    (∀ v : Fin k → ℝ, (∀ i : Fin k, 0 ≤ v i) → (∑ i : Fin k, v i) ≤ S →
      (∏ i : Fin k, v i) ≤ (S / (k : ℝ)) ^ k) ∧
    (let v₀ : Fin k → ℝ := fun _ ↦ S / (k : ℝ)
     (∀ i : Fin k, 0 ≤ v₀ i) ∧
     (∑ i : Fin k, v₀ i) = S ∧
     (∏ i : Fin k, v₀ i) = (S / (k : ℝ)) ^ k) ∧
    (∀ (v_nat : Fin k → ℕ) (log2_c : ℝ),
      0 ≤ log2_c →
      (∑ i : Fin k, (v_nat i : ℝ)) ≤ 6 * log2_c →
      ((∏ i : Fin k, v_nat i : ℕ) : ℝ) ≤ (6 * log2_c / (k : ℝ)) ^ k) := by
  have hk0 : 0 < k := Nat.lt_of_lt_of_le Nat.zero_lt_one hk
  have hk_real : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk0
  have hk_ne : (k : ℝ) ≠ 0 := ne_of_gt hk_real
  have h_amgm :
      ∀ (B : ℝ), 0 ≤ B → ∀ v : Fin k → ℝ, (∀ i : Fin k, 0 ≤ v i) → (∑ i : Fin k, v i) ≤ B →
        (∏ i : Fin k, v i) ≤ (B / (k : ℝ)) ^ k := by
    intro B _ v hv hsum
    let m : ℝ := (∑ i : Fin k, v i) / (k : ℝ)
    have hm_nonneg : 0 ≤ m :=
      div_nonneg (Finset.sum_nonneg (fun i _ ↦ hv i)) hk_real.le
    have hm_le : m ≤ B / (k : ℝ) :=
      div_le_div_of_nonneg_right hsum hk_real.le
    rcases eq_or_lt_of_le hm_nonneg with hm_zero | hm_pos
    · have hsum_zero : (∑ i : Fin k, v i) = 0 := by
        have h1 : m * (k : ℝ) = 0 := by rw [← hm_zero, zero_mul]
        dsimp [m] at h1
        rwa [div_mul_cancel₀ _ hk_ne] at h1
      have hv_zero : ∀ i ∈ (Finset.univ : Finset (Fin k)), v i = 0 :=
        (Finset.sum_eq_zero_iff_of_nonneg (fun i _ ↦ hv i)).mp hsum_zero
      let i0 : Fin k := ⟨0, hk0⟩
      have hprod_zero : (∏ i : Fin k, v i) = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ i0) (hv_zero i0 (Finset.mem_univ i0))
      rw [hprod_zero]
      have hBk : 0 ≤ B / (k : ℝ) := le_trans hm_nonneg hm_le
      positivity
    · have hm_ne : m ≠ 0 := ne_of_gt hm_pos
      have h_fin_prod :
          ∀ (s : Finset (Fin k)) (a b : Fin k → ℝ),
            (∀ i ∈ s, 0 ≤ a i ∧ a i ≤ b i) → (∏ i ∈ s, a i) ≤ ∏ i ∈ s, b i := by
        intro s a b hab
        induction s using Finset.cons_induction with
        | empty => simp
        | cons x s hxs ih =>
          rw [Finset.prod_cons, Finset.prod_cons]
          have hx := hab x (Finset.mem_cons_self x s)
          have hs : ∀ i ∈ s, 0 ≤ a i ∧ a i ≤ b i :=
            fun i hi ↦ hab i (Finset.mem_cons_of_mem hi)
          have h_prod_s_nonneg : 0 ≤ ∏ i ∈ s, a i := by
            clear ih hxs hx hab
            induction s using Finset.cons_induction with
            | empty => simp
            | cons y t hyt iht =>
              rw [Finset.prod_cons]
              exact mul_nonneg (hs y (Finset.mem_cons_self y t)).1
                (iht (fun i hi ↦ hs i (Finset.mem_cons_of_mem hi)))
          exact mul_le_mul hx.2 (ih hs) h_prod_s_nonneg (le_trans hx.1 hx.2)
      have h_ratio_prod :
          (∏ i : Fin k, (v i / m)) ≤ ∏ i : Fin k, Real.exp (v i / m - 1) := by
        apply h_fin_prod
        intro i _
        refine ⟨div_nonneg (hv i) hm_pos.le, ?_⟩
        have hexp := Real.add_one_le_exp (v i / m - 1)
        linarith
      have h_exp_sum :
          (∏ i : Fin k, Real.exp (v i / m - 1)) = 1 := by
        rw [← Real.exp_sum]
        have h_sum_zero : (∑ i : Fin k, (v i / m - 1)) = 0 := by
          rw [Finset.sum_sub_distrib, ← Finset.sum_div, Finset.sum_const, Finset.card_fin,
            nsmul_eq_mul, mul_one]
          have hmk : (∑ i : Fin k, v i) = m * (k : ℝ) := by
            dsimp [m]
            rw [div_mul_cancel₀ _ hk_ne]
          rw [hmk]
          field_simp
          ring
        rw [h_sum_zero, Real.exp_zero]
      rw [h_exp_sum] at h_ratio_prod
      have h_prod_div :
          (∏ i : Fin k, (v i / m)) = (∏ i : Fin k, v i) / (m ^ k) := by
        rw [Finset.prod_div_distrib, Finset.prod_const, Finset.card_fin]
      rw [h_prod_div] at h_ratio_prod
      have hmk_pos : 0 < m ^ k := pow_pos hm_pos k
      have h_le_mk : (∏ i : Fin k, v i) ≤ m ^ k := by
        rwa [div_le_one hmk_pos] at h_ratio_prod
      exact le_trans h_le_mk (pow_le_pow_left₀ hm_nonneg hm_le k)
  refine ⟨h_amgm S hS, ?_, ?_⟩
  · dsimp
    refine ⟨?_, ?_, ?_⟩
    · intro _
      exact div_nonneg hS hk_real.le
    · rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]
      field_simp
    · rw [Finset.prod_const, Finset.card_fin]
  · intro v_nat log2_c hlog hsum_nat
    have h6 : 0 ≤ 6 * log2_c := by linarith
    have h_cast : ((∏ i : Fin k, v_nat i : ℕ) : ℝ) = ∏ i : Fin k, (v_nat i : ℝ) := by
      push_cast
      rfl
    rw [h_cast]
    exact h_amgm (6 * log2_c) h6 (fun i ↦ (v_nat i : ℝ)) (fun i ↦ Nat.cast_nonneg (v_nat i)) hsum_nat

/-- Predicate stating that an integer `r : ℤ` clears the rational linear operator `e : V →ₗ[ℚ] V`
into `ℤ · f₀` across a subset `S_lat ⊆ V`, i.e. `r · e(S_lat) ⊆ ℤ · f₀`
(`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §2.1). -/
def clearsProjectorZ {V : Type*} [AddCommGroup V] [Module ℚ V]
    (S_lat : Set V) (e : V →ₗ[ℚ] V) (f₀ : V) (r : ℤ) : Prop :=
  ∀ x ∈ S_lat, ∃ c : ℤ, (r : ℚ) • e x = (c : ℚ) • f₀

/-- Predicate stating that `m : ℕ` is the minimal positive integer clearing `e` into `ℤ · f₀`
across `S_lat` (`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §2.1). -/
def isMinProjectorModulus {V : Type*} [AddCommGroup V] [Module ℚ V]
    (S_lat : Set V) (e : V →ₗ[ℚ] V) (f₀ : V) (m : ℕ) : Prop :=
  0 < m ∧ clearsProjectorZ S_lat e f₀ (m : ℤ) ∧
    ∀ n : ℕ, 0 < n → clearsProjectorZ S_lat e f₀ (n : ℤ) → m ≤ n

private lemma min_projector_modulus_dvd {V : Type*} [AddCommGroup V] [Module ℚ V]
    (S_lat : Set V) (e : V →ₗ[ℚ] V) (f₀ : V) (m : ℕ) (r : ℤ)
    (hm : isMinProjectorModulus S_lat e f₀ m)
    (hr : clearsProjectorZ S_lat e f₀ r) :
    (m : ℤ) ∣ r := by
  rcases hm with ⟨hm_pos, hm_clears, hm_min⟩
  have hm_zpos : (0 : ℤ) < (m : ℤ) := by exact_mod_cast hm_pos
  have hm_zne : (m : ℤ) ≠ 0 := ne_of_gt hm_zpos
  let rem : ℤ := r % (m : ℤ)
  let q : ℤ := r / (m : ℤ)
  have h_decomp : rem = r - (m : ℤ) * q := by
    dsimp [rem, q]
    have h1 := Int.mul_ediv_add_emod r (m : ℤ)
    linarith
  have hrem_clears : clearsProjectorZ S_lat e f₀ rem := by
    intro x hx
    rcases hr x hx with ⟨cr, hcr⟩
    rcases hm_clears x hx with ⟨cm, hcm⟩
    push_cast at hcm
    refine ⟨cr - cm * q, ?_⟩
    rw [h_decomp]
    push_cast
    rw [sub_smul, mul_comm (m : ℚ) (q : ℚ), mul_smul, hcm, hcr, sub_smul, mul_comm (cm : ℚ) (q : ℚ),
      mul_smul]
  have hrem_nonneg : 0 ≤ rem := Int.emod_nonneg r hm_zne
  have hrem_lt : rem < (m : ℤ) := Int.emod_lt_of_pos r hm_zpos
  by_cases hrem0 : rem = 0
  · exact Int.dvd_of_emod_eq_zero hrem0
  · exfalso
    let n : ℕ := rem.toNat
    have hn_eq : (n : ℤ) = rem := Int.toNat_of_nonneg hrem_nonneg
    have hrem_pos : 0 < rem := lt_of_le_of_ne hrem_nonneg (Ne.symm hrem0)
    have hn_pos : 0 < n := by
      have : (0 : ℤ) < (n : ℤ) := by rwa [hn_eq]
      exact_mod_cast this
    have hn_lt : n < m := by
      have : (n : ℤ) < (m : ℤ) := by rwa [hn_eq]
      exact_mod_cast this
    have hn_clears : clearsProjectorZ S_lat e f₀ (n : ℤ) := by
      rwa [hn_eq]
    have hm_le : m ≤ n := hm_min n hn_pos hn_clears
    omega

/-- Abstract `ℚ`-lattice projector divisibility and prime-to-`ℓ` denominator-clearing lemma
(`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §2.2 Step 3 & §2.3 Step 1). -/
theorem bp3_projector_saturation_and_annihilator
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    (L L_new : Set V) (e h A : V →ₗ[ℚ] V) (a₁ : V →ₗ[ℚ] ℚ)
    (f₀ : V) (r_new m_full : ℕ) (M₀ Φ_h : ℤ) :
    ((∀ y ∈ L_new, ∃ lam : ℚ, e y = lam • f₀) →
     (∀ y ∈ L_new, A y ∈ L_new) →
     (∀ y ∈ L_new, A y = (M₀ : ℚ) • e y) →
     a₁ f₀ = 1 →
     (∀ y ∈ L_new, ∃ c : ℤ, a₁ y = (c : ℚ)) →
     isMinProjectorModulus L_new e f₀ r_new →
     (r_new : ℤ) ∣ M₀) ∧
    ((∀ x ∈ L, ∃ lam : ℚ, e x = lam • f₀) →
     (∀ x ∈ L, e (h x) = h (e x)) →
     h f₀ = (Φ_h : ℚ) • f₀ →
     Φ_h ≠ 0 →
     (∀ x ∈ L, h x ∈ L_new) →
     isMinProjectorModulus L_new e f₀ r_new →
     isMinProjectorModulus L e f₀ m_full →
     (m_full : ℤ) ∣ Φ_h * (r_new : ℤ)) ∧
    (∀ (ℓ k : ℕ) (u Φ₀ : ℤ),
      Nat.Prime ℓ →
      ¬ ((ℓ : ℤ) ∣ u) →
      (m_full : ℤ) ∣ (u * Φ₀) * (r_new : ℤ) →
      ((ℓ : ℤ) ^ k ∣ (m_full : ℤ)) →
      ((ℓ : ℤ) ^ k ∣ Φ₀ * (r_new : ℤ))) := by
  refine ⟨?_, ?_, ?_⟩
  · intro he_range hA_lat hA_eq ha1_norm ha1_int hr_min
    have hM_clears : clearsProjectorZ L_new e f₀ M₀ := by
      intro y hy
      rcases he_range y hy with ⟨lam, hlam⟩
      rcases ha1_int (A y) (hA_lat y hy) with ⟨c, hc⟩
      refine ⟨c, ?_⟩
      have h_eval : a₁ (A y) = (M₀ : ℚ) * lam := by
        rw [hA_eq y hy, hlam, map_smul, map_smul, ha1_norm, smul_eq_mul, smul_eq_mul, mul_one]
      have hc_eq : (c : ℚ) = (M₀ : ℚ) * lam := by
        linarith
      rw [hlam, hc_eq, mul_smul]
    exact min_projector_modulus_dvd L_new e f₀ r_new M₀ hr_min hM_clears
  · intro he_range h_comm hh_eigen _ hh_lat hr_min hm_min
    have hr_clears : clearsProjectorZ L_new e f₀ (r_new : ℤ) := hr_min.2.1
    have hprod_clears : clearsProjectorZ L e f₀ (Φ_h * (r_new : ℤ)) := by
      intro x hx
      rcases he_range x hx with ⟨lam, hlam⟩
      rcases hr_clears (h x) (hh_lat x hx) with ⟨c, hc⟩
      push_cast at hc
      refine ⟨c, ?_⟩
      have heh : e (h x) = (Φ_h : ℚ) • e x := by
        rw [h_comm x hx, hlam, map_smul, hh_eigen, smul_comm]
      push_cast
      rw [mul_comm (Φ_h : ℚ) (r_new : ℚ), mul_smul, ← heh, hc]
    exact min_projector_modulus_dvd L e f₀ m_full (Φ_h * (r_new : ℤ)) hm_min hprod_clears
  · intro ℓ k u Φ₀ hℓ hnu hm_dvd hlk_m
    have hlk_prod : (ℓ : ℤ) ^ k ∣ u * (Φ₀ * (r_new : ℤ)) := by
      have h1 : (ℓ : ℤ) ^ k ∣ (u * Φ₀) * (r_new : ℤ) := dvd_trans hlk_m hm_dvd
      rwa [mul_assoc] at h1
    have hℓ_int : Prime (ℓ : ℤ) := Nat.prime_iff_prime_int.mp hℓ
    have hℓ_ne : (ℓ : ℤ) ≠ 0 := hℓ_int.ne_zero
    suffices h_gen : ∀ (n : ℕ) (X : ℤ), (ℓ : ℤ) ^ n ∣ u * X → (ℓ : ℤ) ^ n ∣ X by
      exact h_gen k (Φ₀ * (r_new : ℤ)) hlk_prod
    intro n
    induction n with
    | zero =>
      intro X _
      simp
    | succ n ih =>
      intro X h_dvd
      have hℓ_dvd_uX : (ℓ : ℤ) ∣ u * X := by
        refine dvd_trans ?_ h_dvd
        exact ⟨(ℓ : ℤ) ^ n, by ring⟩
      have hℓ_dvd_X : (ℓ : ℤ) ∣ X := by
        rcases hℓ_int.dvd_or_dvd hℓ_dvd_uX with hu | hX
        · exact False.elim (hnu hu)
        · exact hX
      rcases hℓ_dvd_X with ⟨X', rfl⟩
      rcases h_dvd with ⟨q, hq⟩
      have hq' : u * X' = (ℓ : ℤ) ^ n * q := by
        apply mul_left_cancel₀ hℓ_ne
        calc
          (ℓ : ℤ) * (u * X') = u * ((ℓ : ℤ) * X') := by ring
          _ = (ℓ : ℤ) ^ (n + 1) * q := hq
          _ = (ℓ : ℤ) * ((ℓ : ℤ) ^ n * q) := by ring
      have h_sub : (ℓ : ℤ) ^ n ∣ X' := ih X' ⟨q, hq'⟩
      rcases h_sub with ⟨w, rfl⟩
      exact ⟨w, by ring⟩

/-- Homogeneous bilinear integer form `F(X₁, Y₁; X₂, Y₂) = c₀₀ X₁ X₂ + c₀₁ X₁ Y₂ + c₁₀ Y₁ X₂ + c₁₁ Y₁ Y₂`
on `(ℙ¹_ℤ)²` (`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §3.1, `NG-M17` Horn 2). -/
def evalBilinearP1Sq (c00 c01 c10 c11 x1 y1 x2 y2 : ℤ) : ℤ :=
  c00 * x1 * x2 + c01 * x1 * y2 + c10 * y1 * x2 + c11 * y1 * y2

/-- Algebraic core of the two-horn obstruction on `(ℙ¹_ℤ)^m`
(`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §3.1 Satz BP1-1, `NO-GO-REGISTER.md` `NG-M17`). -/
theorem bp1_cylindrical_slope_and_hyperplane_trap :
    (∀ (m : ℕ) (d α₀ α₁ α_inf La Lb Lc : Fin m → ℝ),
      (∀ i, 0 ≤ α₀ i ∧ 0 ≤ α₁ i ∧ 0 ≤ α_inf i) →
      (∀ i, α₀ i + α₁ i + α_inf i ≤ d i) →
      (∀ i, 0 ≤ La i ∧ La i ≤ Lc i ∧ 0 ≤ Lb i ∧ Lb i ≤ Lc i) →
      (∑ i : Fin m, (α₀ i * La i + α₁ i * Lb i + α_inf i * Lc i)) ≤
        ∑ i : Fin m, d i * Lc i) ∧
    (∀ (m : ℕ) (d θ μ_sh Lc : Fin m → ℝ),
      (∀ i, 0 ≤ d i ∧ 0 ≤ Lc i ∧ 0 ≤ θ i ∧ θ i ≤ 1 ∧ μ_sh i ≤ 2) →
      (∑ i : Fin m, d i * (θ i + ((1 - θ i) / 2) * μ_sh i) * Lc i) ≤
        ∑ i : Fin m, d i * Lc i ∧
      (∑ i : Fin m, d i * (θ i + ((1 - θ i) / 2) * 2) * Lc i) =
        ∑ i : Fin m, d i * Lc i) ∧
    (∀ a₁ c₁ a₂ c₂ : ℤ,
      (0 : ℤ) ^ 2 + c₁ ^ 2 + 0 ^ 2 + (-a₁) ^ 2 = c₁ ^ 2 + a₁ ^ 2 ∧
      a₁ ∣ evalBilinearP1Sq 0 c₁ 0 (-a₁) 0 1 1 1 ∧
      (c₁ - a₁) ∣ evalBilinearP1Sq 0 c₁ 0 (-a₁) 1 1 1 1 ∧
      c₁ ∣ evalBilinearP1Sq 0 c₁ 0 (-a₁) 1 0 1 1 ∧
      evalBilinearP1Sq 0 c₁ 0 (-a₁) a₁ c₁ a₂ c₂ = 0) ∧
    (∀ c00 c01 c10 c11 a₁ c₁ a₂ c₂ J₁ J₂ : ℤ,
      evalBilinearP1Sq c00 c01 c10 c11 a₁ c₁ a₂ c₂ ≠ 0 →
      (J₁ * J₂) ∣ evalBilinearP1Sq c00 c01 c10 c11 a₁ c₁ a₂ c₂ →
      (J₁ * J₂) ^ 2 ≤
        (c00 ^ 2 + c01 ^ 2 + c10 ^ 2 + c11 ^ 2) * (a₁ ^ 2 + c₁ ^ 2) * (a₂ ^ 2 + c₂ ^ 2)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro m d α₀ α₁ α_inf La Lb Lc hα hd hL
    apply Finset.sum_le_sum
    intro i _
    rcases hα i with ⟨h0, h1, hinf⟩
    rcases hL i with ⟨hLa0, hLac, _, hLbc⟩
    have hdi := hd i
    have hLc0 : 0 ≤ Lc i := le_trans hLa0 hLac
    nlinarith
  · intro m d θ μ_sh Lc h_all
    constructor
    · apply Finset.sum_le_sum
      intro i _
      rcases h_all i with ⟨hdi, hLci, hθ0, hθ1, hμ⟩
      have h_factor : θ i + ((1 - θ i) / 2) * μ_sh i ≤ 1 := by nlinarith
      have h_dl : 0 ≤ d i * Lc i := mul_nonneg hdi hLci
      nlinarith
    · apply Finset.sum_congr rfl
      intro i _
      ring
  · intro a₁ c₁ a₂ c₂
    unfold evalBilinearP1Sq
    refine ⟨by ring, ⟨-1, by ring⟩, ⟨1, by ring⟩, ⟨1, by ring⟩, by ring⟩
  · intro c00 c01 c10 c11 a₁ c₁ a₂ c₂ J₁ J₂ hne hdvd
    rcases hdvd with ⟨k, hk⟩
    have hk_ne : k ≠ 0 := by
      intro hk0
      rw [hk0, mul_zero] at hk
      exact hne hk
    have hk_sq : 1 ≤ k ^ 2 := by
      rcases lt_trichotomy k 0 with hlt | hzero | hgt
      · have : k ≤ -1 := by omega
        nlinarith
      · exact False.elim (hk_ne hzero)
      · have : 1 ≤ k := by omega
        nlinarith
    have hJ_le_F : (J₁ * J₂) ^ 2 ≤ (evalBilinearP1Sq c00 c01 c10 c11 a₁ c₁ a₂ c₂) ^ 2 := by
      rw [hk]
      nlinarith [sq_nonneg (J₁ * J₂)]
    have hCS :
        (evalBilinearP1Sq c00 c01 c10 c11 a₁ c₁ a₂ c₂) ^ 2 ≤
          (c00 ^ 2 + c01 ^ 2 + c10 ^ 2 + c11 ^ 2) * (a₁ ^ 2 + c₁ ^ 2) * (a₂ ^ 2 + c₂ ^ 2) := by
      unfold evalBilinearP1Sq
      nlinarith [
        sq_nonneg (c00 * a₁ * c₂ - c01 * a₁ * a₂),
        sq_nonneg (c00 * c₁ * a₂ - c10 * a₁ * a₂),
        sq_nonneg (c00 * c₁ * c₂ - c11 * a₁ * a₂),
        sq_nonneg (c01 * c₁ * a₂ - c10 * a₁ * c₂),
        sq_nonneg (c01 * c₁ * c₂ - c11 * a₁ * c₂),
        sq_nonneg (c10 * c₁ * c₂ - c11 * c₁ * a₂)
      ]
    exact le_trans hJ_le_F hCS

private lemma int_odd_pow_emod_three (x : ℤ) (n : ℕ) (hn : Odd n) :
    x ^ n % 3 = x % 3 := by
  rcases hn with ⟨m, rfl⟩
  induction m with
  | zero =>
    simp
  | succ m ih =>
    have h_step : x ^ (2 * (m + 1) + 1) = x ^ (2 * m + 1) * (x * x) := by ring
    rw [h_step, Int.mul_emod, ih]
    have hxx : (x * x) % 3 = ((x % 3) * (x % 3)) % 3 := Int.mul_emod x x 3
    rw [hxx]
    have hx3 : x % 3 = 0 ∨ x % 3 = 1 ∨ x % 3 = 2 := by omega
    rcases hx3 with h | h | h <;> simp [h]

/-- Mod-3 sign splitting on `Route R` and odd-modulus (`Odd t`, `3 ≤ t`) `ZMod t`
completed-Weierstrass bijection (`Satz R-K1-1 (2)` & `Satz K1-S2-1 (3)`). -/
theorem route_r_mod3_sign_and_neumann_setzer_iso :
    (∀ (p q : ℤ) (r s : ℕ),
      ¬ ((3 : ℤ) ∣ p) → ¬ ((3 : ℤ) ∣ q) → Odd r → Odd s →
      ((p ^ r - q ^ s = 16 → p % 3 = 2 ∧ q % 3 = 1) ∧
       (q ^ s - p ^ r = 16 → p % 3 = 1 ∧ q % 3 = 2))) ∧
    (∀ (t : ℕ) (u P₀ : ℤ),
      Odd t → 3 ≤ t → (t : ℤ) ∣ u → (t : ℤ) ∣ (P₀ - 16) →
      Function.Bijective (fun p : ZMod t × ZMod t ↦ (4 * p.1, 8 * p.2)) ∧
      (∀ X W : ZMod t,
        (W ^ 2 = 4 * X ^ 3 + (u : ZMod t) * X ^ 2 - 4 * X ↔
          W ^ 2 = 4 * X * (X ^ 2 - 1)) ∧
        ((8 * W) ^ 2 =
            4 * (4 * X) ^ 3 + ((P₀ - 16 : ℤ) : ZMod t) * (4 * X) ^ 2 -
              4 * (P₀ : ZMod t) * (4 * X) ↔
          W ^ 2 = 4 * X * (X ^ 2 - 1)))) := by
  constructor
  · intro p q r s hp3 hq3 hr hs
    have hpr : p ^ r % 3 = p % 3 := int_odd_pow_emod_three p r hr
    have hqs : q ^ s % 3 = q % 3 := int_odd_pow_emod_three q s hs
    have hp_rem : p % 3 = 1 ∨ p % 3 = 2 := by
      have h0 : p % 3 ≠ 0 := by
        intro hzero
        exact hp3 (Int.dvd_of_emod_eq_zero hzero)
      omega
    have hq_rem : q % 3 = 1 ∨ q % 3 = 2 := by
      have h0 : q % 3 ≠ 0 := by
        intro hzero
        exact hq3 (Int.dvd_of_emod_eq_zero hzero)
      omega
    constructor
    · intro h16
      have hmod : (p ^ r - q ^ s) % 3 = 1 := by rw [h16]; norm_num
      rw [Int.sub_emod, hpr, hqs] at hmod
      rcases hp_rem with hp1 | hp2 <;> rcases hq_rem with hq1 | hq2 <;> omega
    · intro h16
      have hmod : (q ^ s - p ^ r) % 3 = 1 := by rw [h16]; norm_num
      rw [Int.sub_emod, hpr, hqs] at hmod
      rcases hp_rem with hp1 | hp2 <;> rcases hq_rem with hq1 | hq2 <;> omega
  · intro t u P₀ ht _ hu hP0
    rcases ht with ⟨k, hk⟩
    have ht_nat_zero : ((t : ℕ) : ZMod t) = 0 := ZMod.natCast_self t
    have ht_zero : (2 : ZMod t) * (k : ZMod t) + 1 = 0 := by
      have h1 : ((2 * k + 1 : ℕ) : ZMod t) = 0 := by
        rw [← hk]
        exact ht_nat_zero
      simpa using h1
    let inv2 : ZMod t := -(k : ZMod t)
    have h2_inv : (2 : ZMod t) * inv2 = 1 := by
      dsimp [inv2]
      calc
        (2 : ZMod t) * -(k : ZMod t) = 1 - ((2 : ZMod t) * (k : ZMod t) + 1) := by ring
        _ = 1 - 0 := by rw [ht_zero]
        _ = 1 := by ring
    have h4_inv : (4 : ZMod t) * (inv2 ^ 2) = 1 := by
      calc
        (4 : ZMod t) * (inv2 ^ 2) = ((2 : ZMod t) * inv2) ^ 2 := by ring
        _ = 1 ^ 2 := by rw [h2_inv]
        _ = 1 := by ring
    have h8_inv : (8 : ZMod t) * (inv2 ^ 3) = 1 := by
      calc
        (8 : ZMod t) * (inv2 ^ 3) = ((2 : ZMod t) * inv2) ^ 3 := by ring
        _ = 1 ^ 3 := by rw [h2_inv]
        _ = 1 := by ring
    have h64_inv : (64 : ZMod t) * (inv2 ^ 6) = 1 := by
      calc
        (64 : ZMod t) * (inv2 ^ 6) = ((2 : ZMod t) * inv2) ^ 6 := by ring
        _ = 1 ^ 6 := by rw [h2_inv]
        _ = 1 := by ring
    have hu_cast : (u : ZMod t) = 0 := by
      rcases hu with ⟨qu, rfl⟩
      push_cast
      rw [ht_nat_zero, zero_mul]
    have hP0_sub : ((P₀ - 16 : ℤ) : ZMod t) = 0 := by
      rcases hP0 with ⟨qP, hqP⟩
      rw [hqP]
      push_cast
      rw [ht_nat_zero, zero_mul]
    have hP0_cast : (P₀ : ZMod t) = 16 := by
      have h1 : (P₀ : ZMod t) - 16 = 0 := by
        simpa using hP0_sub
      calc
        (P₀ : ZMod t) = ((P₀ : ZMod t) - 16) + 16 := by ring
        _ = 0 + 16 := by rw [h1]
        _ = 16 := by ring
    constructor
    · rw [Function.bijective_iff_has_inverse]
      refine ⟨fun q : ZMod t × ZMod t ↦ (inv2 ^ 2 * q.1, inv2 ^ 3 * q.2), ?_, ?_⟩
      · intro p
        ext <;> dsimp
        · calc
            inv2 ^ 2 * (4 * p.1) = ((4 : ZMod t) * inv2 ^ 2) * p.1 := by ring
            _ = 1 * p.1 := by rw [h4_inv]
            _ = p.1 := by ring
        · calc
            inv2 ^ 3 * (8 * p.2) = ((8 : ZMod t) * inv2 ^ 3) * p.2 := by ring
            _ = 1 * p.2 := by rw [h8_inv]
            _ = p.2 := by ring
      · intro q
        ext <;> dsimp
        · calc
            4 * (inv2 ^ 2 * q.1) = ((4 : ZMod t) * inv2 ^ 2) * q.1 := by ring
            _ = 1 * q.1 := by rw [h4_inv]
            _ = q.1 := by ring
        · calc
            8 * (inv2 ^ 3 * q.2) = ((8 : ZMod t) * inv2 ^ 3) * q.2 := by ring
            _ = 1 * q.2 := by rw [h8_inv]
            _ = q.2 := by ring
    · intro X W
      constructor
      · rw [hu_cast]
        constructor <;> intro h_eq
        · calc
            W ^ 2 = 4 * X ^ 3 + 0 * X ^ 2 - 4 * X := h_eq
            _ = 4 * X * (X ^ 2 - 1) := by ring
        · calc
            W ^ 2 = 4 * X * (X ^ 2 - 1) := h_eq
            _ = 4 * X ^ 3 + 0 * X ^ 2 - 4 * X := by ring
      · rw [hP0_sub, hP0_cast]
        constructor
        · intro h_frey
          have h64 : (64 : ZMod t) * W ^ 2 = (64 : ZMod t) * (4 * X * (X ^ 2 - 1)) := by
            calc
              (64 : ZMod t) * W ^ 2 = (8 * W) ^ 2 := by ring
              _ = 4 * (4 * X) ^ 3 + 0 * (4 * X) ^ 2 - 4 * 16 * (4 * X) := h_frey
              _ = (64 : ZMod t) * (4 * X * (X ^ 2 - 1)) := by ring
          calc
            W ^ 2 = ((64 : ZMod t) * inv2 ^ 6) * W ^ 2 := by rw [h64_inv, one_mul]
            _ = inv2 ^ 6 * ((64 : ZMod t) * W ^ 2) := by ring
            _ = inv2 ^ 6 * ((64 : ZMod t) * (4 * X * (X ^ 2 - 1))) := by rw [h64]
            _ = ((64 : ZMod t) * inv2 ^ 6) * (4 * X * (X ^ 2 - 1)) := by ring
            _ = 4 * X * (X ^ 2 - 1) := by rw [h64_inv, one_mul]
        · intro h_ns
          calc
            (8 * W) ^ 2 = (64 : ZMod t) * W ^ 2 := by ring
            _ = (64 : ZMod t) * (4 * X * (X ^ 2 - 1)) := by rw [h_ns]
            _ = 4 * (4 * X) ^ 3 + 0 * (4 * X) ^ 2 - 4 * 16 * (4 * X) := by ring

end ResearchProofs.Projects.Abc
