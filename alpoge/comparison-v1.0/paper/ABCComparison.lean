import Statements.AbcInequalityRationals

/- Local comparison results.  The estimates for the threshold B are hypotheses.
   This file only imports the five definitions in the Project 11 statement file. -/
namespace ABCComparison
open AbcInequalityRationals AbcInequalityRationals.AbcStatement

theorem last_test {p : ℕ} [Fact p.Prime] {K : Type} [Field K] [CharP K p]
    (a b c : ℤ) (m κ : ℕ) (e : a + b = c) (hp : ¬(p : ℤ) ∣ b * c) :
    ((b : K) ^ (p ^ m) * ((a : K) ^ (p ^ m) + (b : K) ^ (p ^ m))) ^ (2 * κ + 1) ≠ 0 := by
  have hn : ((b*c : ℤ) : K) ≠ 0 := mt (CharP.intCast_eq_zero_iff K p _).1 hp
  rw [← add_pow_char_pow, ← Int.cast_add, e, ← mul_pow, ← Int.cast_mul]
  exact pow_ne_zero _ (pow_ne_zero _ hn)

-- A threshold with the prescribed slope. No assumption that the cutoffs are monotone.
def Cut (j : ℕ) (U h R : ℝ) : Prop :=
  U ≤ h → (1 - 1 / (j : ℝ)) * h < R

theorem adjacent {N : ℕ} (hN : 2 ≤ N) {U V h R : ℝ}
    (hV : 0 < V) (gap : N^2 * U ≤ V) (r : 0 ≤ R)
    (lo : Cut N U h R) (hi : Cut (N+1) V h R) :
    h - (1 + 1 / (N : ℝ)) * R < V / (N : ℝ)^2 := by
  have hn : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hc : 0 < (1 : ℝ) + 1 / N := by positivity
  rcases le_or_gt V h with hv|hv
  · have key := mul_lt_mul_of_pos_left (hi hv) hc
    push_cast at key
    rw [← mul_assoc, show (1 + 1 / (N : ℝ)) * (1 - 1 / ((N : ℝ) + 1)) = 1 by
      field_simp
      ring, one_mul] at key
    exact (sub_neg.mpr key).trans (by positivity)
  rcases le_or_gt U h with hu|hu
  · have key := mul_lt_mul_of_pos_left (lo hu) hc
    have eq : h - (1 + 1 / (N : ℝ)) * ((1 - 1 / (N : ℝ)) * h) = h / (N : ℝ)^2 := by
      field_simp
      ring
    exact (sub_lt_sub_left key h).trans (eq.trans_lt (div_lt_div_of_pos_right hv (by positivity)))
  · have hU : U ≤ V / (N : ℝ)^2 := (le_div_iff₀ (by positivity)).mpr (by rwa [mul_comm])
    exact (sub_le_self h (mul_nonneg hc.le r)).trans_lt (hu.trans_le hU)

-- The converse numerical construction is used only for the relaxed real model.
theorem edge {N : ℕ} (hN : 2 ≤ N) (V η : ℝ) (he : 0 < η) :
    let h := V - η
    let R := (1 - 1 / (N : ℝ)) * h + η
    Cut (N+1) V h R ∧ (1 - 1 / (N : ℝ)) * h < R ∧
    h - (1 + 1 / (N : ℝ)) * R =
      V / (N : ℝ)^2 - η * (1 / (N : ℝ)^2 + 1 + 1 / (N : ℝ)) := by
  have hn : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  dsimp only
  refine ⟨fun h => False.elim (by linarith), lt_add_of_pos_right _ he, ?_⟩
  field_simp
  ring

def H (s j : ℕ) := tower 2 (12 * j + s)

theorem gapH (s N : ℕ) : N ^ 2 * H s N ≤ H s (N+1) := by
  let t := 12 * N + s
  have h : N ^ 2 ≤ 2 ^ 2 ^ t := by
    have hn : N ≤ 2 ^ N := (Nat.lt_two_pow_self (n := N)).le
    have ht : N * 2 ≤ 2 ^ t := (show N * 2 ≤ t by unfold t; omega).trans
      (Nat.lt_two_pow_self (n := t)).le
    calc N ^ 2 ≤ (2 ^ N) ^ 2 := Nat.pow_le_pow_left hn _
         _ = 2 ^ (N*2) := (pow_mul _ _ _).symm
         _ ≤ 2 ^ 2 ^ t := Nat.pow_le_pow_right (by decide) ht
  change N ^ 2 * 2 ^ 2 ^ t ≤ 2 ^ 2 ^ (12 * (N+1) + s)
  calc
    _ ≤ 2 ^ 2 ^ t * 2 ^ 2 ^ t := Nat.mul_le_mul_right _ h
    _ = 2 ^ 2 ^ (t+1) := by rw [pow_succ 2 t, mul_two (2 ^ t), pow_add 2 (2 ^ t) (2 ^ t)]
    _ ≤ _ := Nat.pow_le_pow_right (by decide) (Nat.pow_le_pow_right (by decide) (by unfold t; omega))

def Valid (a b c : ℕ) : Prop := 0 < a ∧ 0 < b ∧ a.Coprime b ∧ a+b=c

def Coarse (s : ℕ) : Prop :=
  ∀ j : ℕ, 2 ≤ j → ∀ a b c : ℕ, Valid a b c →
    Cut j (H s j) (Real.log c) (Real.log (naturalRadical (a*b*c)))

abbrev PublishedCutoffs : Prop := Coarse 65

theorem radical_one (x : ℕ) : (1 : ℝ) ≤ naturalRadical x := by
  have hr : 0 < naturalRadical x := Finset.prod_pos fun _ hp => (Nat.prime_of_mem_primeFactors hp).pos
  exact_mod_cast hr

theorem translate {a b c : ℕ} (hv : Valid a b c) (n i : ℕ)
    (h : Real.log c - (1 + 1 / ((n : ℝ)+1)) * Real.log (naturalRadical (a*b*c)) ≤
      (tower 2 i : ℝ) * Real.log 2) :
    (c : ℝ) ≤ (tower 3 i : ℝ) * (naturalRadical (a*b*c) : ℝ) ^ (1 + 1 / ((n : ℝ)+1)) := by
  have hpos : (0 : ℝ) < c := by
    obtain ⟨_,_,_,_⟩ := hv
    exact_mod_cast (show 0 < c by omega)
  have rpos : (0 : ℝ) < naturalRadical (a*b*c) := lt_of_lt_of_le zero_lt_one (radical_one _)
  have tpos : (0 : ℝ) < (tower 3 i : ℕ) := by
    change (0 : ℝ) < ((2 ^ tower 2 i : ℕ) : ℝ)
    positivity
  rw [← Real.log_le_log_iff hpos (mul_pos tpos (Real.rpow_pos_of_pos rpos _)),
      Real.log_mul tpos.ne' (Real.rpow_pos_of_pos rpos _).ne', Real.log_rpow rpos]
  have ltower : Real.log (tower 3 i : ℝ) = (tower 2 i : ℝ) * Real.log 2 := by
    change Real.log ((2 ^ tower 2 i : ℕ) : ℝ) = _
    push_cast
    rw [Real.log_pow]
  rw [ltower]
  linarith

theorem improve (s : ℕ) (B : Coarse s) (n : ℕ) (hn : 1 ≤ n) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 (12*n+(24+s)) : ℕ) := by
  intro a b c ha hb hab hc
  have hv : Valid a b c := ⟨ha,hb,hab,hc⟩
  have hn' : 2 ≤ n+1 := by omega
  have pos : (0 : ℝ) < (H s (n+1+1) : ℕ) := by
    unfold H
    change (0 : ℝ) < ((2 ^ 2 ^ (12*(n+1+1)+s) : ℕ) : ℝ)
    positivity
  have span : ((n+1 : ℕ) : ℝ)^2 * H s (n+1) ≤ H s (n+1+1) := by exact_mod_cast gapH s (n+1)
  have r := Real.log_nonneg (radical_one (a*b*c))
  have x := adjacent hn' pos span r (B _ hn' a b c hv) (B _ (by omega) a b c hv)
  have y : ((n+1 : ℕ) : ℝ) ≥ 2 := by exact_mod_cast hn'
  have hu : (1 : ℝ) ≤ Real.log 2 * ((n+1 : ℕ) : ℝ)^2 := by
    have hy : (4 : ℝ) ≤ ((n+1 : ℕ) : ℝ)^2 := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right Real.log_two_gt_d9.le (sq_nonneg ((n+1 : ℕ) : ℝ))]
  have z : ((H s (n+1+1) : ℕ) : ℝ) / ((n+1 : ℕ) : ℝ)^2 ≤ (H s (n+1+1) : ℝ)*Real.log 2 := by
    rw [div_le_iff₀ (by positivity), mul_assoc]
    simpa only [mul_one] using mul_le_mul_of_nonneg_left hu pos.le
  apply translate hv n (12*n+(24+s))
  have he := (x.trans_le z).le
  rw [Nat.cast_add_one] at he
  unfold H at he
  rwa [show 12*(n+1+1)+s = 12*n+(24+s) by omega] at he

theorem doubleUpper (p : ℕ) :
    (tower 2 p : ℝ) ≤ (tower 2 (p+1) : ℝ) * Real.log 2 := by
  have aux : 2 * tower 2 p ≤ tower 2 (p+1) := by
    change 2 * 2 ^ 2 ^ p ≤ 2 ^ 2 ^ (p+1)
    rw [pow_succ 2 p, mul_two (2 ^ p), pow_add 2 (2 ^ p) (2 ^ p)]
    exact Nat.mul_le_mul_right _ (Nat.le_self_pow (by positivity) _)
  have aux' : (2 : ℝ) * (tower 2 p : ℝ) ≤ (tower 2 (p+1) : ℝ) := by exact_mod_cast aux
  linarith only [aux', mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le
      (Nat.cast_nonneg (α := ℝ) (tower 2 (p+1)))]

theorem one_cut {n a b c : ℕ} {U : ℝ} (hU : 0 ≤ U)
    (test : Cut (n+2) U (Real.log c) (Real.log (naturalRadical (a*b*c)))) :
    Real.log c - (1 + 1 / ((n : ℝ)+1)) * Real.log (naturalRadical (a*b*c)) ≤ U := by
  have hp : (0 : ℝ) < n+1 := by positivity
  rcases le_or_gt U (Real.log c) with ge|lt
  · have z := mul_lt_mul_of_pos_left (test ge)
      (show 0 < 1 + 1 / ((n : ℝ)+1) by positivity)
    push_cast at z
    rw [← mul_assoc, show (1 + 1 / ((n : ℝ)+1)) * (1 - 1 / ((n : ℝ)+2)) = 1 by
      field_simp
      ring, one_mul] at z
    exact (sub_neg.mpr z).le.trans hU
  · have hR : 0 ≤ Real.log (naturalRadical (a*b*c)) := Real.log_nonneg (radical_one (a*b*c))
    have cf : 0 ≤ 1 + 1 / ((n : ℝ) + 1) := by positivity
    exact (sub_le_self (Real.log c) (mul_nonneg cf hR)).trans lt.le

theorem recover (B : PublishedCutoffs) : AbcInequalityRationals.Statement := by
  intro n a b c ha hb hab hc
  have hv : Valid a b c := ⟨ha,hb,hab,hc⟩
  apply translate hv
  have x := one_cut (n:=n) (a:=a) (b:=b) (c:=c) (Nat.cast_nonneg (H 65 (n+2)))
    (B (n+2) (by omega) a b c hv)
  rw [show 12*n+90 = 12*(n+2)+65+1 by omega]
  exact x.trans (doubleUpper _)

example : (PublishedCutoffs → Statement) = (type_of% recover) := rfl
#print axioms last_test
#print axioms adjacent
#print axioms edge
#print axioms gapH
#print axioms improve
#print axioms recover
open Polynomial

-- The two homogeneous identities can each be tested in the chart where the chosen linear form is 1.
theorem divide_chart {K : Type} [Field K] (P : K[X]) (hP : P ≠ 0)
    {δ κ t L : ℕ} (d : P.natDegree ≤ δ) (dk : δ ≤ κ) (kt : κ ≤ t)
    (room : κ + L ≤ 2*t+1) :
    ∃ A B : K[X], X ^ t = P * A + B ∧ A.natDegree ≤ 2*t - δ ∧ B.natDegree ≤ 2*t - L := by
  let A := (X : K[X]) ^ t / P
  let B := (X : K[X]) ^ t % P
  have he : P * A + B = X ^ t := EuclideanDomain.div_add_mod _ _
  have hr : B.degree < P.degree := Polynomial.degree_mod_lt _ hP
  have hr' : B.natDegree ≤ 2*t - L ∧ B.natDegree ≤ t := by
    by_cases hz : B = 0
    · simp [hz]
    rw [degree_eq_natDegree hz, degree_eq_natDegree hP] at hr
    have hh : B.natDegree < P.natDegree := by exact_mod_cast hr
    omega
  refine ⟨A,B,he.symm,?_,hr'.1⟩
  by_cases hA : A = 0
  · simp [hA]
  have hmul := natDegree_sub_le ((X : K[X])^t) B
  rw [← eq_sub_of_add_eq he, natDegree_X_pow, natDegree_mul hP hA] at hmul
  omega

-- At fixed t, even a non-monic chart may force a remainder of degree κ−1.
theorem chart_obstruction {K : Type} [Field K] (A B : K[X]) (s t : ℕ) (ht : s ≤ t)
    (he : X ^ t = X ^ s * (X - 1) * A + B) : s ≤ B.natDegree := by
  have hb : B ≠ 0 := by
    intro hz
    have h := congrArg (Polynomial.eval (1 : K)) he
    simp [hz] at h
  have dv : (X : K[X]) ^ s ∣ B := by
    have h := eq_sub_of_add_eq' he.symm
    rw [h]
    exact dvd_sub (pow_dvd_pow _ ht) (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  simpa only [natDegree_X_pow] using natDegree_le_of_dvd dv hb

theorem cheaper_weight (κ k h β : ℝ) (hk : 4 ≤ k) (hc : 0 ≤ κ) (hh : 0 < h)
    (size : (κ+1) * Real.log 2 ≤ h) (hb : h - Real.log 2 ≤ β) :
    κ/2 + 1/k ≤ (κ+1)*(β+h)/(4*h) := by
  have hk' : (0 : ℝ) < k := by linarith
  have hq : (1 : ℝ)/k ≤ 1/4 := one_div_le_one_div_of_le (by norm_num) hk
  apply le_trans (add_le_add_right hq (κ/2))
  rw [le_div_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left hb (show 0 ≤ κ+1 by linarith)]

#print axioms divide_chart
#print axioms chart_obstruction
#print axioms cheaper_weight

def dep (j : ℕ) : ℕ := 4*j - j/11 - 2
def cost (j : ℕ) : ℕ := 2^54 * (j^2*(j+300)) * (2^dep j + 1)^3

theorem poly_envelope (q : ℕ) :
    (11*q+10)^2 * (11*q+310) ≤ 31000 * 8^q := by
  induction q with
  | zero => norm_num
  | succ q ih =>
    rw [pow_succ 8 q, ← mul_assoc 31000 (8^q) 8]
    refine le_trans ?_ (Nat.mul_le_mul_right 8 ih)
    nlinarith [Nat.zero_le q, Nat.zero_le (q^2), Nat.zero_le (q^3)]

theorem scaled_cube {m : ℕ} (hm : 64 ≤ m) :
    (m+1)^3 * 64^3 ≤ m^3 * 65^3 := by
  rw [← mul_pow, ← mul_pow]
  exact Nat.pow_le_pow_left (by omega) _

theorem envelope_step (x m q : ℕ) (hm : 64 ≤ m) (hx : x ≤ 31000 * 8^q) :
    x*(m+1)^3 ≤ 2^15 * 8^q * m^3 := by
  apply Nat.le_of_mul_le_mul_right _ (show (0:ℕ) < 64^3 by decide)
  calc
    _ = x*((m+1)^3*64^3) := by ring
    _ ≤ (31000*8^q)*(m^3*65^3) := Nat.mul_le_mul hx (scaled_cube hm)
    _ = (31000*65^3)*(8^q*m^3) := by ring
    _ ≤ (2^15*64^3)*(8^q*m^3) := Nat.mul_le_mul_right _ (by norm_num)
    _ = _ := by ring

theorem envelope (j : ℕ) (hj : 2 ≤ j) :
    cost j ≤ 2^(12*j+63) := by
  have bound : j^2*(j+300) ≤ 31000*8^(j/11) := by
    refine le_trans ?_ (poly_envelope (j/11))
    exact Nat.mul_le_mul (Nat.pow_le_pow_left (by omega) _) (by omega)
  have D : 6 ≤ dep j := by unfold dep; omega
  have large : 64 ≤ 2^dep j := (show 64 = 2^6 from rfl).trans_le (Nat.pow_le_pow_right (by decide) D)
  have h := envelope_step _ _ _ large bound
  unfold cost
  rw [mul_assoc (2^54) (j^2*(j+300)) _]
  refine (Nat.mul_le_mul_left (2^54) h).trans ?_
  have eq : 12*j+63 = 54 + (15 + 3*(j/11) + dep j * 3) := by unfold dep; omega
  rw [eq, pow_add 2 54 _, pow_add 2 (15 + _) _, pow_add 2 15 _,
    pow_mul 2 3 _, pow_mul 2 (dep j) 3, show (2:ℕ)^3 = 8 by rfl]

-- The input used below is the estimate before the last relaxation in M74499.
def Intermediate : Prop :=
  ∀ j : ℕ, 2 ≤ j → ∀ a b c : ℕ, Valid a b c →
    Cut j ((2 ^ cost j : ℕ) : ℝ) (Real.log c) (Real.log (naturalRadical (a*b*c)))

theorem coarse63 (B : Intermediate) : Coarse 63 := by
  intro j hj a b c hv h
  have aux : 2 ^ cost j ≤ H 63 j := Nat.pow_le_pow_right (by decide) (envelope j hj)
  exact B j hj a b c hv ((Nat.cast_le.mpr aux).trans h)

theorem lowExponent : cost 2 ≤ 2 ^ 83 := by
  norm_num [cost, dep]

theorem small (B : Intermediate) (n i : ℕ) (he : cost (n+2) ≤ 2 ^ i) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 (i+1) : ℕ) := by
  intro a b c ha hb hab hc
  have hv : Valid a b c := ⟨ha,hb,hab,hc⟩
  apply translate hv
  have ex : 2 ^ cost (n+2) ≤ tower 2 i := Nat.pow_le_pow_right (by decide) he
  have q := one_cut (n:=n) (a:=a) (b:=b) (c:=c) (Nat.cast_nonneg (2 ^ cost (n+2)))
    (B (n+2) (by omega) a b c hv)
  exact q.trans ((Nat.cast_le.mpr ex).trans (doubleUpper i))

theorem tight (B : Intermediate) (n : ℕ) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 (12*n+87) : ℕ) := by
  by_cases hn : 1 ≤ n
  · exact improve 63 (coarse63 B) n hn
  have hh : n+2=2 := by omega
  have low : cost (n+2) ≤ 2 ^ 83 := by rw [hh]; exact lowExponent
  have aux : cost (n+2) ≤ 2 ^ (12*n+86) :=
    low.trans (Nat.pow_le_pow_right (by decide) (by omega))
  rw [show 12*n+87=12*n+86+1 by omega]
  exact small B n _ aux

#print axioms envelope
#print axioms tight

end ABCComparison
