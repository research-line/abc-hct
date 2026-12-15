import Statements.AbcInequalityRationals

/- Quantitative extraction from two Project 11 results. The source theorems
   enter through Tests and Height. Only the original definitions are imported. -/
namespace ABCBounds
open AbcInequalityRationals.AbcStatement

def Cut (j : ℕ) (U h R : ℝ) : Prop :=
  U ≤ h → (1 - 1 / (j : ℝ)) * h < R

def Valid (a b c : ℕ) : Prop := 0 < a ∧ 0 < b ∧ a.Coprime b ∧ a+b=c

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

def dep (j : ℕ) : ℕ := 4*j - j/11 - 2
def S (j : ℕ) := 2^dep j + 1
def v (s : ℕ) := 84*s + 94 + max (max s 10) 2000
def L (s x : ℕ) := ((100*x^3)^200 * 3^(100*s^2)) ^ (v s * 530)
def K (s : ℕ) := 402800 * v s
def A (j k : ℕ) := 2^28 * j^2 * (j+300) * (S j)^2 * k
def C (j : ℕ) := A j (K (S j))

def Tests (B : ℕ → ℕ) : Prop :=
  ∀ j : ℕ, 2 ≤ j → ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a+b=c →
    Cut j (B j) (Real.log c) (Real.log (naturalRadical (a*b*c)))

def Height (B : ℕ → ℕ) : Prop :=
  ∀ k j : ℕ, 2 ≤ j → 1 ≤ k →
    (∀ x : ℕ, 2^(S j)^2 ≤ x → L (S j) x ≤ x^k) →
    B j ≤ 2 ^ A j k

theorem poly_envelope (q : ℕ) :
    (11*q+10)^2 * (11*q+310) ≤ 31000 * 8^q := by
  induction q with
  | zero => norm_num
  | succ q ih =>
    rw [pow_succ 8 q, ← mul_assoc 31000 (8^q) 8]
    refine le_trans ?_ (Nat.mul_le_mul_right 8 ih)
    nlinarith [Nat.zero_le q, Nat.zero_le (q^2), Nat.zero_le (q^3)]

set_option exponentiation.threshold 1500 in
theorem growth (s x : ℕ) (hs : 65 ≤ s) (hx : 2^s^2 ≤ x) :
    L s x ≤ x^(K s) := by
  have sm : 100^200 ≤ x := by
    have base : (100:ℕ)^200 ≤ 2^1400 := by
      calc
        _ ≤ ((2:ℕ)^7)^200 := Nat.pow_le_pow_left (by norm_num) _
        _ = 2^1400 := (pow_mul 2 7 200).symm
    refine le_trans base ?_
    exact (Nat.pow_le_pow_right (by decide) (show 1400 ≤ s^2 by nlinarith)).trans hx
  have tr : 3^(100*s^2) ≤ x^159 := by
    calc
      _ = (3^100)^(s^2) := pow_mul _ _ _
      _ ≤ (2^159)^(s^2) := Nat.pow_le_pow_left (by norm_num) _
      _ = (2^s^2)^159 := by rw [← pow_mul, ← pow_mul, Nat.mul_comm 159]
      _ ≤ x^159 := Nat.pow_le_pow_left hx _
  have inner : (100*x^3)^200 * 3^(100*s^2) ≤ x^760 := by
    rw [mul_pow, ← pow_mul, show 760 = 1+3*200+159 from rfl, pow_add, pow_add, pow_one]
    exact Nat.mul_le_mul (Nat.mul_le_mul_right _ sm) tr
  unfold L K
  refine (Nat.pow_le_pow_left inner _).trans_eq ?_
  rw [← pow_mul, show 760*(v s*530) = 402800*v s by ring]

theorem retained {B : ℕ → ℕ} (ht : Height B) {j : ℕ} (hj : 2 ≤ j) :
    B j ≤ 2 ^ C j := by
  have hs : 65 ≤ S j := Nat.succ_le_succ (show 2^6 ≤ 2^dep j from
    Nat.pow_le_pow_right (by decide) (by unfold dep; omega))
  exact ht _ j hj (by unfold K v; omega) (fun x hx => growth _ x hs hx)

theorem compression (P m q : ℕ) (hm : 1024 ≤ m) (hp : P ≤ 31000 * 8^q) :
    P * (m+1)^2 * K (m+1) < 2^40 * 8^q * m^3 := by
  have a : (m+1)^2 * 1024^2 ≤ 1025^2 * m^2 := by
    rw [← mul_pow, ← mul_pow]
    exact Nat.pow_le_pow_left (by omega) _
  have b : v (m+1) ≤ 87*m := by unfold v; omega
  have mpos : 0 < m := by omega
  apply lt_of_mul_lt_mul_right _ (Nat.zero_le (1024^2))
  calc
    _ = P * ((m+1)^2 * 1024^2) * (402800 * v (m+1)) := by unfold K; ring
    _ ≤ (31000*8^q) * (1025^2*m^2) * (402800*(87*m)) :=
        Nat.mul_le_mul (Nat.mul_le_mul hp a) (Nat.mul_le_mul_left _ b)
    _ = (31000*1025^2*402800*87) * (8^q*m^3) := by ring
    _ < (2^40*1024^2) * (8^q*m^3) :=
        Nat.mul_lt_mul_of_pos_right (by norm_num) (by positivity)
    _ = _ := by ring

theorem first : C 2 < 2 ^ 82 := by norm_num [C, A, S, dep, v, K]

theorem strict_envelope (j : ℕ) (hj : 2 ≤ j) :
    C j < 2^(12*j+62) := by
  by_cases hj2 : j=2
  · subst j
    exact first.trans_le (Nat.pow_le_pow_right (by decide) (by norm_num))
  have small : j^2*(j+300) ≤ 31000*8^(j/11) := by
    refine le_trans ?_ (poly_envelope (j/11))
    exact Nat.mul_le_mul (Nat.pow_le_pow_left (by omega) _) (by omega)
  have d : 10 ≤ dep j := by unfold dep; omega
  have hm : 1024 ≤ 2^dep j := (show 1024 = 2^10 from rfl).trans_le
    (Nat.pow_le_pow_right (by decide) d)
  have key := compression _ _ _ hm small
  unfold C A S
  rw [mul_assoc (2^28) (j^2) _, mul_assoc (2^28) (j^2*_) _, mul_assoc (2^28) (j^2*_*_) _]
  refine (Nat.mul_lt_mul_of_pos_left key (show 0 < (2:ℕ)^28 by norm_num)).trans_eq ?_
  have eq : 12*j+62 = 28+(40+3*(j/11)+dep j*3) := by unfold dep; omega
  rw [eq, pow_add 2 28 _, pow_add 2 (40+_) _, pow_add 2 40 _, pow_mul 2 3 _,
    pow_mul 2 (dep j) 3, show (2:ℕ)^3 = 8 by rfl]

theorem convertAt {B : ℕ → ℕ} (tests : Tests B) (size : Height B) (n i : ℕ)
    (hi : C (n+2) < 2^i) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 i : ℕ) := by
  intro a b c ha hb hab hc
  apply translate ⟨ha,hb,hab,hc⟩
  have bnd : 2 * B (n+2) ≤ tower 2 i := by
    refine (Nat.mul_le_mul_left 2 (retained size (j:=n+2) (by omega))).trans ?_
    rw [mul_comm, ← pow_succ]
    exact Nat.pow_le_pow_right (by decide) hi
  have br : (2 : ℝ) * B (n+2) ≤ (tower 2 i : ℝ) := by exact_mod_cast bnd
  have u := one_cut (n:=n) (a:=a) (b:=b) (c:=c) (Nat.cast_nonneg (B (n+2)))
    (tests (n+2) (by omega) a b c ha hb hab hc)
  refine u.trans ?_
  linarith only [br, mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le
      (Nat.cast_nonneg (α := ℝ) (tower 2 i))]

theorem reduced {B : ℕ → ℕ} (tests : Tests B) (size : Height B) (n : ℕ) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 (12*n+86) : ℕ) := by
  apply convertAt tests size
  rw [show 12*n+86 = 12*(n+2)+62 by omega]
  exact strict_envelope _ (by omega)

theorem at_zero {B : ℕ → ℕ} (tests : Tests B) (size : Height B) :
    NaturalInequalityAt 1 (tower 3 82 : ℕ) := by
  simpa only [Nat.cast_zero, zero_add, div_one] using convertAt tests size 0 82 first

#print axioms growth
#print axioms retained
#print axioms compression
#print axioms strict_envelope
#print axioms reduced
#print axioms at_zero

-- Before rounding one can also keep the depth correction.
def bits (j : ℕ) := if j ≤ 5 then 32 else 31

theorem poly_alt (j : ℕ) (hj : 3 ≤ j) :
    (j+300)*1025^2*402800*87 < j*2^bits j*1024^2 := by
  unfold bits
  split <;> omega

theorem alternate_step (j m : ℕ) (hj : 3 ≤ j) (hm : 1024 ≤ m) :
    (j+300)*(m+1)^2 * K (m+1) < j*2^bits j*m^3 := by
  have a : (m+1)^2 * 1024^2 ≤ 1025^2 * m^2 := by
    rw [← mul_pow, ← mul_pow]
    exact Nat.pow_le_pow_left (by omega) _
  have b : v (m+1) ≤ 87*m := by unfold v; omega
  have mpos : 0 < m := by omega
  apply lt_of_mul_lt_mul_right _ (Nat.zero_le (1024^2))
  calc
    _ = (j+300)*((m+1)^2 * 1024^2) * (402800 * v (m+1)) := by unfold K; ring
    _ ≤ (j+300)*(1025^2*m^2) * (402800*(87*m)) :=
        Nat.mul_le_mul (Nat.mul_le_mul_left _ a) (Nat.mul_le_mul_left _ b)
    _ = ((j+300)*1025^2*402800*87)*m^3 := by ring
    _ < (j*2^bits j*1024^2)*m^3 :=
        Nat.mul_lt_mul_of_pos_right (poly_alt j hj) (by positivity)
    _ = _ := by ring

theorem alternate (j : ℕ) (hj : 3 ≤ j) :
    C j + 1 ≤ 2 ^ (28 + bits j + 3*dep j) * j^3 ∧
    11 * (28 + bits j + 3*dep j) ≤ 129*j + 616 := by
  have jp : 0 < j := by omega
  have d : 10 ≤ dep j := by unfold dep; omega
  have hm : 1024 ≤ 2^dep j := (show 1024 = 2^10 from rfl).trans_le
    (Nat.pow_le_pow_right (by decide) d)
  have key := alternate_step j _ hj hm
  constructor
  · apply Nat.succ_le_of_lt
    unfold C A S
    calc
      _ = (2^28*j^2) * ((j+300)*(2^dep j+1)^2*K (2^dep j+1)) := by ring
      _ < (2^28*j^2) * (j*2^bits j*(2^dep j)^3) :=
        Nat.mul_lt_mul_of_pos_left key (by positivity)
      _ = _ := by
        rw [pow_add 2 (28+_) _, pow_add 2 28 _, Nat.mul_comm 3 (dep j), pow_mul 2 (dep j) 3]
        ring
  · unfold bits dep
    split <;> omega

theorem rounding_limit (k : ℕ) (degree : 600*530*v (S 10) ≤ k) :
    2^181 < A 10 k := by
  exact lt_of_lt_of_le (b := A 10 (600*530*v (S 10))) (by norm_num [A, S, v, dep])
    (Nat.mul_le_mul_left _ degree)

#print axioms alternate
#print axioms rounding_limit

end ABCBounds
