import ResearchProofs.Projects.ABC38Price.Spec

set_option autoImplicit false
set_option maxHeartbeats 1000000

noncomputable section

namespace ABC38Price

open AbcInequalityRationals.AbcStatement

private theorem price_le {t r : ℝ} (_hr : 0 < r) (hr9 : r ≤ 9) (ht : r ≤ t) :
    price t ≤ 2 - r / 9 := by
  have hid : 3 * (3 / t) = 9 / t := by ring
  unfold price rho
  rw [hid]
  norm_num
  split
  · linarith
  · linarith

private theorem oldCost {i e m : ℝ} (hi : 0 < i) (he : 0 < e)
    (hu : e ≤ 6 * i) (hm : 1 ≤ m) : old i e m ≤ 2 - 1 / (18 * i) := by
  have hh : e / (2 * i) ≤ 9 := (div_le_iff₀ (by positivity)).2 (by linarith)
  have hc : e / (2 * i) ≤ e * m / (2 * i) :=
    div_le_div_of_nonneg_right (by nlinarith) (by positivity)
  have hp := price_le (by positivity) hh hc
  unfold old
  calc
    _ ≤ 2 * (1 - 1 / e) + (2 - e / (2 * i) / 9) / e :=
      add_le_add (le_refl _) (div_le_div_of_nonneg_right hp he.le)
    _ = _ := by field_simp; ring

theorem prices : Prices := by
  refine ⟨fun _ _ _ => oldCost, ?_, ?_⟩
  · intro e f m he he' hf hf' hm
    have h1 := oldCost (i := 1) (by norm_num) he (by linarith) hm
    have h3 := oldCost (i := 3) (by norm_num) hf (by linarith) hm
    linarith
  · intro m n hm hn
    have h3 := price_le (r := 3) (t := 3 * n) (by norm_num) (by norm_num) (by linarith)
    have h12 : price (12 * m) ≤ 3 / 4 := by
      have hm0 : 0 < 12 * m := by linarith
      have hp : 3 * (3 / (12 * m)) ≤ 3 / 4 := by
        rw [show 3 * (3 / (12 * m)) = 9 / (12 * m) by ring]
        exact (div_le_iff₀ hm0).mpr (by linarith)
      unfold price rho
      rw [ite_eq_left (by norm_num; linarith)]
      exact hp
    linarith

private theorem smallLog {h : ℝ} (hh : 0 ≤ h) :
    2 * Real.log (1+h) ≤ h / 2048 + 2 * Real.log 4096 := by
  have h1 : 0 < 1 + h := by linarith
  have h2 : (0 : ℝ) < 4096 := by norm_num
  have h3 := Real.log_le_sub_one_of_pos (div_pos h1 h2)
  rw [Real.log_div h1.ne' h2.ne'] at h3
  linarith

private theorem towerMonotone (h : ℕ) : Monotone (tower h) := by
  induction h with
  | zero =>
    intro x y hxy
    exact hxy
  | succ h ih =>
    intro x y hxy
    exact Nat.pow_le_pow_right (by decide : 0 < 2) (ih hxy)

private theorem towerPos (h : ℕ) : ∀ n : ℕ, 0 < n → 0 < tower h n := by
  cases h with
  | zero => exact fun _ h => h
  | succ h =>
    intro n _
    exact Nat.pow_pos (by decide : 0 < 2)

private theorem numeric {h R A B : ℝ} (hh : 0 ≤ h) (hr : 0 ≤ R) (ha : 0 ≤ A)
    (hb : A + 90 + 2 * Real.log 4096 ≤ B)
    (hcomp : Comparison h R A) :
    h ≤ B + (1 + 1 / 24) * R := by
  obtain ⟨T, X, _, ht, hx, hu⟩ := hcomp
  have h0 : 0 ≤ Real.log 4096 := Real.log_nonneg (by norm_num)
  linarith only [h0, hh, hr, ha, hb, ht, hx, hu, smallLog hh]

private theorem onRadical {c rad n : ℕ} (hc : 0 < c) (hd : 0 < rad) (hn : n ≤ 23)
    (h : Real.log c ≤ Real.log (tower 3 90 : ℕ) + (1 + 1 / 24) * Real.log rad) :
    (c : ℝ) ≤ (tower 3 (12 * n + 90) : ℕ) * (rad : ℝ) ^ (1 + 1 / ((n : ℝ) + 1)) := by
  have hc' : (0 : ℝ) < c := by exact_mod_cast hc
  have hd' : (0 : ℝ) < rad := by exact_mod_cast hd
  have hr : 0 ≤ Real.log rad := Real.log_nonneg (by exact_mod_cast hd)
  have he : (1 : ℝ) / 24 ≤ 1 / ((n : ℝ) + 1) := by
    have hn' : (n : ℝ) ≤ 23 := by exact_mod_cast hn
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have ht : tower 3 90 ≤ tower 3 (12 * n + 90) := towerMonotone 3 (by omega)
  have ht0 : (0 : ℝ) < (tower 3 90 : ℕ) := by exact_mod_cast (towerPos 3 90 (by decide))
  have ht' : ((tower 3 90 : ℕ) : ℝ) ≤ (tower 3 (12*n+90) : ℕ) := by exact_mod_cast ht
  have hp := ht0.trans_le ht'
  apply (Real.log_le_log_iff hc' (mul_pos hp (Real.rpow_pos_of_pos hd' _))).mp
  rw [Real.log_mul hp.ne' (Real.rpow_pos_of_pos hd' _).ne', Real.log_rpow hd']
  exact h.trans (add_le_add (Real.log_le_log ht0 ht')
    (mul_le_mul_of_nonneg_right (add_le_add (le_refl _) he) hr))

theorem paidPrefix : PaidPrefix := by
  intro A ha ha' hcmp n hn a b c h1 h2 h3 h4
  have hc : 0 < c := by omega
  have hd : 0 < naturalRadical (a * b * c) := by
    unfold naturalRadical
    exact Finset.prod_pos fun _ hp => (Nat.mem_primeFactors.mp hp).1.pos
  have hh : 0 ≤ Real.log c := Real.log_nonneg (by exact_mod_cast hc)
  have hr : 0 ≤ Real.log (naturalRadical (a*b*c)) := Real.log_nonneg (by exact_mod_cast hd)
  exact onRadical hc hd hn (numeric hh hr ha ha' (hcmp a b c h1 h2 h3 h4))

theorem verify : Claim := ⟨prices, paidPrefix⟩

end ABC38Price

end
