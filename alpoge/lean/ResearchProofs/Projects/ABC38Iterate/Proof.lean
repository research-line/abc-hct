import ResearchProofs.Projects.ABC38Iterate.Spec

set_option autoImplicit false
set_option maxHeartbeats 900000

noncomputable section

namespace ABC38Iterate

open AbcInequalityRationals.AbcStatement

theorem iterate : Iteration := by
  intro h R j H D L J
  induction j with
  | zero =>
    rintro ⟨h0, d0, l0, _⟩
    unfold Y
    norm_num
    constructor
    · linarith
    constructor
    · linarith
    · intro _
      linarith
  | succ j ih =>
    rintro ⟨h0, d0, l0, step⟩
    obtain ⟨z, y, b⟩ := ih ⟨h0, d0, l0, fun r hr => step r (Nat.lt_succ_of_lt hr)⟩
    obtain ⟨lo, hi, _, jq, de, le⟩ := step j (Nat.lt_succ_self j)
    unfold Y at *
    push_cast
    rw [pow_succ]
    have half : h / (3 * ((2:ℝ)^j * 2)) = (h / (3 * (2:ℝ)^j)) / 2 := by
      simp only [div_eq_mul_inv, mul_inv_rev]; ring
    constructor
    · linarith only [lo, jq, de, z]
    constructor
    · rw [half]
      linarith only [y, z, le, lo, jq, de]
    · intro hh
      have hp : 0 ≤ (2:ℝ)^j * (h + 32) := by positivity
      linarith only [hp, b hh, hi]

private theorem cutLog {N h : ℝ} (hn : 1 ≤ N) (hh : 0 ≤ h) :
    2 * Real.log (1+h) ≤ (h / N) / 8 + 32 * N := by
  have hn0 : 0 < N := by linarith
  have a : 0 < 1 + h := by linarith
  have b : 0 < 16 * N := by positivity
  have hl := Real.log_le_sub_one_of_pos (div_pos a b)
  rw [Real.log_div a.ne' b.ne'] at hl
  have ht := Real.log_le_sub_one_of_pos b
  have he : (1+h) / (16*N) = ((1 : ℝ) / N + h / N) / 16 := by
    field_simp
  have h1 : (1:ℝ) / N ≤ 1 := (div_le_iff₀ hn0).2 (by linarith)
  rw [he] at hl
  linarith only [h1, hl, ht]

private theorem fee {N h R d t : ℝ} (hn : 1 ≤ N) (hr : 0 ≤ R)
    (ht : t ≤ N - 1) (hd : d ≤ 2*N*(h+32) + R + 17*t) :
    (d+6+3*t)/(16*N^2) ≤ (R/N)/16 + (h/N)/8 + 6 := by
  have hn0 : 0 < N := by linarith
  have e : (R/N)/16 + (h/N)/8 + 6 = (N*R+2*N*h+96*N^2)/(16*N^2) := by
    field_simp
    ring
  rw [e]
  apply div_le_div_of_nonneg_right _ (by positivity)
  have he : 0 ≤ (N-1)*R := mul_nonneg (by linarith) hr
  have he' : 0 ≤ (N-1)*N := mul_nonneg (by linarith) hn0.le
  linarith only [ht, hd, he, he', hn]

private theorem conclude {N A h R : ℝ} (hn : 1 ≤ N) (ha : 0 ≤ A) (hr : 0 ≤ R)
    (u : 2 * (h-R) ≤ (h/N)/3 + (h/N)/8 + (R/N)/16 + (h/N)/8 + A + 100*N) :
    h ≤ (1 + 1/N)*R + A + 100*N := by
  have hn0 : 0 < N := by linarith
  have e : (1 + 1/N)*R = R + R/N := by ring
  rw [e]
  by_cases small : h ≤ R
  · have x : 0 ≤ R/N := div_nonneg hr hn0.le
    linarith
  have h0 : 0 ≤ h := by linarith
  have hr' : R/N ≤ h/N := div_le_div_of_nonneg_right (by linarith) hn0.le
  have hu : (h-R)/N ≤ h-R :=
    (div_le_iff₀ hn0).2 (by nlinarith [mul_nonneg (show 0 ≤ h - R by linarith) (show 0 ≤ N - 1 by linarith)])
  rw [sub_div] at hu
  have hh' : 0 ≤ h/N := div_nonneg h0 hn0.le
  linarith only [u, hr', hu, hh']

private theorem numeric {n : ℕ} {h R A : ℝ} (hh : 0 ≤ h) (hr : 0 ≤ R)
    (ha : 0 ≤ A) (hs : Slice n A h R) :
    h ≤ (1 + 1 / (n + 1 : ℝ))*R + A + 100*(n + 1 : ℝ) := by
  obtain ⟨j, H, D, L, J, hj, hj1, hj2, diag, upper⟩ := hs
  obtain ⟨z, y, hhj⟩ := iterate h R j H D L J diag
  let N := (n : ℝ) + 1
  have hn : 1 ≤ N := by unfold N; simp
  have ht : (j:ℝ) ≤ N - 1 := by
    have h' : (j:ℝ) ≤ n := by exact_mod_cast hj
    unfold N
    linarith
  have hn0 : 0 < N := by linarith
  have hj' : (2:ℝ)^j ≤ 2*N := hj2
  have hx := mul_le_mul_of_nonneg_right hj' (show 0 ≤ h+32 by linarith)
  have du : D j ≤ 2*N*(h+32)+R+17*j := by linarith only [hhj hh, hx, z, hh]
  have hu := fee hn hr ht du
  have hy : h / (3 * (2:ℝ)^j) ≤ (h/N)/3 := by
    have eq : h / N / 3 = h / (3 * N) := by field_simp
    rw [eq]
    apply div_le_div_of_nonneg_left hh (by positivity)
    change N ≤ (2:ℝ)^j at hj1
    linarith
  apply conclude hn ha hr
  change Y H D L j ≤ A + 54 + 8 * j + 2 * Real.log (1+h) +
    (D j + 6 + 3 * j) / (16 * N ^ 2) at upper
  linarith only [hn, ht, cutLog hn hh, hu, hy, y, upper]

private theorem radPos (u : ℕ) : 0 < naturalRadical u := by
  unfold naturalRadical
  exact Finset.prod_pos fun _ hp => (Nat.mem_primeFactors.mp hp).1.pos

theorem bound (A : ℕ → ℝ) (hi : Input A) : Bound A := by
  intro n a b c h1 h2 h3 h4
  have hd : (1 : ℝ) ≤ naturalRadical (a*b*c) := by exact_mod_cast radPos (a*b*c)
  have hr := Real.log_nonneg hd
  obtain ⟨ha, hi'⟩ := hi n
  by_cases h : 32 < Real.log c
  · exact numeric (by linarith) hr ha (hi' a b c h1 h2 h3 h4 h)
  · have hz : 0 ≤ (1 + 1 / (n + 1 : ℝ)) * Real.log (naturalRadical (a*b*c)) :=
      mul_nonneg (by positivity) hr
    have hn : 0 ≤ (n : ℝ) := by positivity
    linarith only [ha, hz, hn, h]

private theorem towerPos (h : ℕ) : ∀ n : ℕ, 0 < n → 0 < tower h n := by
  cases h with
  | zero => exact fun _ h => h
  | succ h =>
    intro n _
    exact Nat.pow_pos (by decide : 0 < 2)

theorem finalTarget (A : ℕ → ℝ) (hi : Input A) (hb : Budget A) :
    AbcInequalityRationals.Statement := by
  intro n a b c h1 h2 h3 h4
  have cpos : 0 < c := by omega
  have hc : (0 : ℝ) < c := by exact_mod_cast cpos
  have hd : (0 : ℝ) < naturalRadical (a*b*c) := by exact_mod_cast radPos (a*b*c)
  have h0 : 0 < tower 3 (12*n+90) := towerPos 3 (12*n+90) (by omega)
  have ht : (0 : ℝ) < (tower 3 (12*n+90) : ℕ) := by exact_mod_cast h0
  apply (Real.log_le_log_iff hc (mul_pos ht (Real.rpow_pos_of_pos hd _))).mp
  rw [Real.log_mul ht.ne' (Real.rpow_pos_of_pos hd _).ne', Real.log_rpow hd]
  linarith only [bound A hi n a b c h1 h2 h3 h4, hb n]

theorem cascade : Claim := ⟨iterate, bound, finalTarget⟩

end ABC38Iterate

end