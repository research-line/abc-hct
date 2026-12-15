import ResearchProofs.Projects.ABC38Checks.Spec

set_option autoImplicit false
set_option maxHeartbeats 1500000

noncomputable section

namespace ABC38Checks

open ABC38Price (price rho)

private theorem price_le {t r : ℝ} (_hr : 0 < r) (hr9 : r ≤ 9) (ht : r ≤ t) :
    price t ≤ 2 - r / 9 := by
  have hid : 3 * (3 / t) = 9 / t := by ring
  unfold price rho
  rw [hid]
  norm_num
  split
  · linarith
  · linarith

private theorem meanLower (m : ℕ) : weight m / 2 ≤ mean m := by
  unfold mean weight
  split_ifs <;> first | omega | norm_num

private theorem unitPrice {m : ℕ} (hm : 0 < m) : cost 1 m ≤ 2 - weight m := by
  unfold cost weight
  simp only [sub_self, mul_zero, one_mul, div_one, zero_add]
  split_ifs with h k j
  · have hx : (6:ℝ) ≤ m := by exact_mod_cast (show 6 ≤ m by omega)
    norm_num
    linarith only [price_le (by norm_num) (by norm_num) hx]
  · have hx : (2:ℝ) ≤ m := by exact_mod_cast (show 2 ≤ m by omega)
    norm_num
    linarith only [price_le (by norm_num) (by norm_num) hx]
  · have hx : (3:ℝ) ≤ m := by exact_mod_cast (show 3 ≤ m by omega)
    norm_num
    linarith only [price_le (by norm_num) (by norm_num) hx]
  · have hx : (1:ℝ) ≤ m := by exact_mod_cast hm
    norm_num
    linarith only [price_le (by norm_num) (by norm_num) hx]

private theorem triplePrice {m : ℕ} (hm : 0 < m) (h : ¬ 3 ∣ m) :
    cost 3 m ≤ 2 - weight m := by
  unfold cost weight
  rw [ite_eq_right h]
  split
  · have hx : (2:ℝ) ≤ m := by exact_mod_cast (show 2 ≤ m by omega)
    have ht : (6:ℝ) ≤ 3*m := by linarith
    linarith only [price_le (by norm_num) (by norm_num) ht]
  · have hx : (1:ℝ) ≤ m := by exact_mod_cast hm
    have ht : (3:ℝ) ≤ 3*m := by linarith
    linarith only [price_le (by norm_num) (by norm_num) ht]

theorem four : FourClasses := by
  constructor
  · intro m hm
    refine ⟨?_, meanLower m, unitPrice hm, triplePrice hm⟩
    unfold weight
    rw [ite_eq_left (show 2 ∣ 6*m by omega), ite_eq_left (show 3 ∣ 6*m by omega)]
    norm_num
  · intro U stable admiss m hm
    by_cases h : 2 ∣ m
    · by_cases k : 3 ∣ m
      · rw [stable m 6 hm (by decide) (by omega) (by omega)]
        have hu := admiss 6 (by decide)
        norm_num [weight, h, k, cost, price, rho] at hu ⊢
        linarith
      · rw [stable m 2 hm (by decide) (by omega) (by omega)]
        have hu := admiss 2 (by decide)
        norm_num [weight, h, k, cost, price, rho] at hu ⊢
        linarith
    · by_cases k : 3 ∣ m
      · rw [stable m 3 hm (by decide) (by omega) (by omega)]
        have hu := admiss 3 (by decide)
        norm_num [weight, h, k, cost, price, rho] at hu ⊢
        linarith
      · rw [stable m 1 hm (by decide) (by omega) (by omega)]
        have hu := admiss 1 (by decide)
        norm_num [weight, h, k, cost, price, rho] at hu ⊢
        linarith

private theorem fiberBound {b t : ℝ} (hb : 0 ≤ b) (hb' : b ≤ 1) :
    Y b t ^ 2 ≤ X b t := by
  unfold Y X
  have h : 0 ≤ b * (1-b) := mul_nonneg hb (by linarith)
  nlinarith only [h, mul_nonneg h (sq_nonneg t)]

theorem criterion : Criterion := by
  intro Z q hq hq' zone
  constructor
  · intro cov b t h
    let V : Set ℝ := {r | ∃ d u : ℝ, Z d u ∧ X b t = X d u ∧ r = Y d u ^ 2}
    have start : Y b t ^ 2 ∈ V := ⟨b,t,h,rfl,rfl⟩
    have bd : BddAbove V := by
      use X b t
      rintro r ⟨d,u,hd,hx,rfl⟩
      rw [hx]
      exact fiberBound (zone d u hd).1 (zone d u hd).2.1
    have ub : sSup V ≤ q^2 * sSup V := by
      apply csSup_le ⟨_, start⟩
      rintro r ⟨d,u,hd,hx,rfl⟩
      obtain ⟨e,w,he,heq,hy⟩ := cov d u hd
      have hw : Y e w ^ 2 ∈ V := ⟨e,w,he,hx.trans heq,rfl⟩
      rw [hy, mul_pow]
      exact mul_le_mul_of_nonneg_left (le_csSup bd hw) (sq_nonneg q)
    have lt : 0 < 1-q^2 := by nlinarith
    have su : sSup V ≤ 0 := by
      by_contra! hpos
      linarith only [mul_pos lt hpos, ub]
    have zero : Y b t = 0 := by nlinarith [le_csSup bd start]
    have hz := (mul_eq_zero.mp zero).resolve_left (zone b t h).2.2
    linarith
  · intro line b t h
    refine ⟨b,t,h,rfl,?_⟩
    unfold Y
    rw [line b t h]
    ring

theorem verify : Claim := ⟨four, criterion⟩

end ABC38Checks

end