import ResearchProofs.Projects.ABC38Slope.Spec

set_option autoImplicit false
set_option maxHeartbeats 1600000

noncomputable section

namespace ABC38Slope

private def weight (a b c d : ℕ) : ℝ :=
  if (a = 2 ∧ b = 2) ∨ (c = 2 ∧ d = 2) then 4 else 1

private theorem optimize (a b c d : ℕ) (A y : ℝ) :
    A - weight a b c d * A^2 / 12 ≤ price A (edge a b c d) y := by
  unfold weight price edge
  split
  · linarith only [sq_nonneg (3 * y - 2 * A)]
  · linarith only [sq_nonneg (6 * y - A)]

private theorem gap_two : gap 2 = 0 := by norm_num [gap]

private theorem discrete {e : ℕ} (h : 2 ≤ e) : gap e / 6 ≤ gap e ^ 2 := by
  by_cases he : e = 2
  · simp [he, gap_two]
  have h3 : (3 : ℝ) ≤ e := by exact_mod_cast (show 3 ≤ e by omega)
  have inv : 1 / (e : ℝ) ≤ 1 / 3 := one_div_le_one_div_of_le (by norm_num) h3
  have hz : (1 : ℝ) / 6 ≤ gap e := by unfold gap; linarith
  have hp : 0 ≤ gap e := by linarith
  linarith only [mul_nonneg hp (sub_nonneg.mpr hz)]

private theorem squares (a b c d : ℕ) :
    (weight a b c d + weight a c b d + weight a d b c) * (volume a b c d)^2 ≤
      12 * (gap a ^ 2 + gap b ^ 2 + gap c ^ 2 + gap d ^ 2) := by
  by_cases ha : a = 2 <;> by_cases hb : b = 2 <;>
    by_cases hc : c = 2 <;> by_cases hd : d = 2 <;>
    simp [weight, volume, ha, hb, hc, hd, gap_two] <;>
    linarith only [sq_nonneg (gap a), sq_nonneg (gap b), sq_nonneg (gap c),
      sq_nonneg (gap d), sq_nonneg (gap a - gap b), sq_nonneg (gap a - gap c),
      sq_nonneg (gap a - gap d), sq_nonneg (gap b - gap c),
      sq_nonneg (gap b - gap d), sq_nonneg (gap c - gap d)]

private theorem expansion (a b c d : ℕ) :
    degree a b c d = volume a b c d -
      (gap a ^ 2 + gap b ^ 2 + gap c ^ 2 + gap d ^ 2) := by
  unfold degree volume gap
  simp only [one_div, ← inv_pow]
  ring

theorem lowerBound : LowerBound := by
  intro a b c d ha hb hc hd u v w
  rw [expansion]
  have h : volume a b c d / 6 ≤ gap a ^ 2 + gap b ^ 2 + gap c ^ 2 + gap d ^ 2 := by
    unfold volume
    linarith only [discrete ha, discrete hb, discrete hc, discrete hd]
  unfold mean
  dsimp only
  linarith only [h, squares a b c d, optimize a b c d (volume a b c d) u,
    optimize a c b d (volume a b c d) v, optimize a d b c (volume a b c d) w]

theorem optimal : Optimal := by
  intro k hk
  have h := hk 3 3 3 3 (by decide) (by decide) (by decide) (by decide)
    (1 / 9) (1 / 9) (1 / 9)
  norm_num [degree, mean, volume, gap, price, edge] at h
  linarith only [h]

theorem sharp : Claim := ⟨lowerBound, optimal⟩

end ABC38Slope

end
