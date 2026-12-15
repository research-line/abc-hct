import ABCBounds

/- A strict height cutoff and a comparison with a particular competitor.
   The source inputs are exactly Tests and Height from ABCBounds. -/
namespace ABCAtlas
open ABCBounds AbcInequalityRationals.AbcStatement

def top (z : ℕ) := if z = 1 then 82 else if z = 2 then 95 else 12*z+74

theorem bit_bound (z : ℕ) (hz : 1 ≤ z) : C (z+1) < 2 ^ top z := by
  by_cases a : z = 1
  · subst z
    exact first
  by_cases b : z = 2
  · subst z
    norm_num [top, C, A, S, dep, v, K]
  rw [top, ite_eq_right a, ite_eq_right b, show 12*z+74 = 12*(z+1)+62 by omega]
  exact strict_envelope _ (by omega)

theorem above {B : ℕ → ℕ} (ht : Tests B) (hh : Height B) {z a b c : ℕ}
    (hz : 1 ≤ z) (hv : Valid a b c) (hlarge : tower 3 (top z) ≤ c) :
    Real.log (c : ℝ) < (1 + 1 / (z : ℝ)) * Real.log (naturalRadical (a*b*c)) := by
  obtain ⟨ha,hb,hab,hs⟩ := hv
  have bnd : 2 * B (z+1) ≤ tower 2 (top z) := by
    refine (Nat.mul_le_mul_left 2 (retained hh (j:=z+1) (by omega))).trans ?_
    rw [mul_comm, ← pow_succ]
    exact Nat.pow_le_pow_right (by decide) (bit_bound _ hz)
  have br : (2 : ℝ) * B (z+1) ≤ (tower 2 (top z) : ℝ) := by exact_mod_cast bnd
  have u : (0 : ℝ) < (tower 3 (top z) : ℕ) := by
    change (0 : ℝ) < ((2 ^ tower 2 (top z) : ℕ) : ℝ)
    positivity
  have l := Real.log_le_log u
    (show (tower 3 (top z) : ℝ) ≤ c by exact_mod_cast hlarge)
  have ltower : Real.log (tower 3 (top z) : ℝ) =
      (tower 2 (top z) : ℝ) * Real.log 2 := by
    change Real.log ((2 ^ tower 2 (top z) : ℕ) : ℝ) = _
    push_cast
    rw [Real.log_pow]
  rw [ltower] at l
  have high : (B (z+1) : ℝ) ≤ Real.log c := by
    linarith only [br, l, mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le
      (Nat.cast_nonneg (α := ℝ) (tower 2 (top z)))]
  have zp : (0 : ℝ) < z := by exact_mod_cast hz
  have w := mul_lt_mul_of_pos_left (ht (z+1) (by omega) a b c ha hb hab hs high)
    (show 0 < 1 + 1 / (z : ℝ) by positivity)
  push_cast at w
  rw [← mul_assoc, show (1 + 1 / (z : ℝ)) * (1 - 1 / ((z : ℝ)+1)) = 1 by
    field_simp
    ring, one_mul] at w
  exact w

theorem strict_max {B : ℕ → ℕ} (ht : Tests B) (hh : Height B) {z a b c : ℕ}
    (hz : 1 ≤ z) (hv : Valid a b c) :
    (c : ℝ) < max (tower 3 (top z) : ℝ)
      ((naturalRadical (a*b*c) : ℝ) ^ (1 + 1 / (z : ℝ))) := by
  by_cases h : tower 3 (top z) ≤ c
  · apply lt_of_lt_of_le _ (le_max_right _ _)
    have uc : (0 : ℝ) < c := by
      obtain ⟨_,_,_,_⟩ := hv
      exact_mod_cast (show 0 < c by omega)
    have ur : (0 : ℝ) < naturalRadical (a*b*c) := lt_of_lt_of_le zero_lt_one (radical_one _)
    rw [← Real.log_lt_log_iff uc (Real.rpow_pos_of_pos ur _), Real.log_rpow ur]
    exact above ht hh hz hv h
  · exact lt_of_lt_of_le (by exact_mod_cast (lt_of_not_ge h)) (le_max_left _ _)

theorem reference : (1 + (1:ℝ)/2) * Real.log 210 < Real.log 4375 := by
  have a := Real.log_lt_log (show (0:ℝ) < 210^3 by norm_num)
    (show (210:ℝ)^3 < 4375^2 by norm_num)
  rw [Real.log_pow, Real.log_pow] at a
  push_cast at a
  linarith

theorem search {B : ℕ → ℕ} (ht : Tests B) (hh : Height B) {z a b c : ℕ} {d : ℝ}
    (hz : 2 ≤ z) (hd : 1 / (z : ℝ) ≤ d) (hv : Valid a b c)
    (hlarge : tower 3 (top z) ≤ c) :
    (c : ℝ) / (naturalRadical (a*b*c) : ℝ) ^ (1 + d) <
    (4375 : ℝ) / (210 : ℝ) ^ (1 + d) := by
  have hr := radical_one (a*b*c)
  have rp : (0 : ℝ) < naturalRadical (a*b*c) := lt_of_lt_of_le zero_lt_one hr
  have hp : (0 : ℝ) < c := by
    obtain ⟨_,_,_,_⟩ := hv
    exact_mod_cast (show 0 < c by omega)
  have hc : (4375 : ℝ) < c := by
    have hu : 4 ≤ top z := by unfold top; split_ifs <;> omega
    have hvv : 13 ≤ tower 2 (top z) := by
      refine le_trans (show 13 ≤ 2^4 by decide) ?_
      apply Nat.pow_le_pow_right (by decide)
      exact le_trans (show 4 ≤ 2^4 by decide) (Nat.pow_le_pow_right (by decide) hu)
    have hcc : 4375 < c := lt_of_lt_of_le
      (show 4375 < 2^13 by decide) (le_trans (Nat.pow_le_pow_right (by decide) hvv) hlarge)
    exact_mod_cast hcc
  have za : 1 / (z:ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast hz)
  have sm := above ht hh (show 1 ≤ z by omega) hv hlarge
  have small : (1 + 1 / (z:ℝ)) * Real.log 210 < Real.log 4375 :=
    lt_of_le_of_lt (mul_le_mul_of_nonneg_right (add_le_add_right za 1)
      (Real.log_nonneg (by norm_num))) reference
  have u : Real.log 210 < Real.log (naturalRadical (a*b*c)) := by
    apply lt_of_mul_lt_mul_left _ (show (0:ℝ) ≤ 1 + 1 / (z:ℝ) by positivity)
    exact small.trans ((Real.log_lt_log (by norm_num) hc).trans sm)
  have q := mul_le_mul_of_nonneg_left u.le (sub_nonneg.mpr hd)
  rw [← Real.log_lt_log_iff (div_pos hp (Real.rpow_pos_of_pos rp _))
      (show 0 < (4375:ℝ) / (210:ℝ)^(1+d) by positivity),
      Real.log_div hp.ne' (Real.rpow_pos_of_pos rp _).ne',
      Real.log_div (by norm_num : (4375:ℝ) ≠ 0) (by positivity),
      Real.log_rpow rp, Real.log_rpow (by norm_num : (0:ℝ) < 210)]
  linarith only [small,sm,q]

theorem example_radical : naturalRadical (1 * 4374 * 4375) = 210 := by
  have two : Nat.Prime 2 := by decide
  have three : Nat.Prime 3 := by decide
  have five : Nat.Prime 5 := by decide
  have seven : Nat.Prime 7 := by decide
  rw [one_mul, show 4374 = 2 * 3^7 by decide, show 4375 = 5^4 * 7 by decide,
      naturalRadical, Nat.primeFactors_mul (by decide) (by decide),
      Nat.primeFactors_mul (by decide) (by decide), Nat.primeFactors_mul (by decide) (by decide),
      Nat.primeFactors_pow 3 (k:=7) (by decide), Nat.primeFactors_pow 5 (k:=4) (by decide),
      Nat.Prime.primeFactors two, Nat.Prime.primeFactors three,
      Nat.Prime.primeFactors five, Nat.Prime.primeFactors seven]
  decide

theorem beat {B : ℕ → ℕ} (ht : Tests B) (hh : Height B) {z a b c : ℕ} {d : ℝ}
    (hz : 2 ≤ z) (hd : 1 / (z : ℝ) ≤ d) (hv : Valid a b c)
    (hlarge : tower 3 (top z) ≤ c) :
    ∃ a' b' c' : ℕ, Valid a' b' c' ∧
      (c : ℝ) / (naturalRadical (a*b*c) : ℝ) ^ (1 + d) <
      (c' : ℝ) / (naturalRadical (a'*b'*c') : ℝ) ^ (1 + d) := by
  refine ⟨1,4374,4375,⟨by decide,by decide,by decide,by decide⟩,?_⟩
  rw [example_radical]
  push_cast
  exact search ht hh hz hd hv hlarge

#print axioms example_radical
#print axioms beat
#print axioms bit_bound
#print axioms strict_max
#print axioms search
end ABCAtlas
