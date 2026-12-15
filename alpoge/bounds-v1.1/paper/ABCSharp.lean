import ABCBounds

/- Exact heights for the j = n+2 cut in Project 11.
   Only the statement and ABCBounds are imported.  The exported public proof
   supplies the tests below.  No hypothesis on the size of the cut is used. -/
/- Sources of the formulas: public Project 11, M41697, M18430, M09223,
   M67108, M69332, M54950 and M12451. The elementary base-two estimates
   follow the method used in M58480 and M06157. The cap, lower bounds,
   optimization over the entire cut family and comparisons below are separate. -/
namespace ABCSharp
open ABCBounds AbcInequalityRationals.AbcStatement

def count (d m : ℕ) :=
  2 * (10 * (40 * (m + 1)^2) * (2*d+5)) + 77 * (40 * (m+1)^2)
def weight (m N : ℕ) :=
  (2 * (m + 1) + 2) * N * (2 * m).factorial * (N + 1) ^ (2 * m)
def sizeAt (j m N : ℕ) :=
  (600*j + 2)^3 * (N+1) + 4 * weight m N + 2
def coeff (j : ℕ) := (2*2+3) * ((4*2+2) * (3*(600*j)+5))
def base (k : ℕ) := 2 * (1000 * k^8) + 2
def width (b : ℕ) := 2 * Nat.sqrt (Nat.log 2 (6*b) + 1) + 3
def small (c n X : ℕ) := X^((4*2+14)*(c*n)+10*(2+2))
def large (c n X : ℕ) :=
  4 * 2^(c*(Nat.log 2 n+2)*n^2*width (c*n)^2) *
  (128*n^3*width (c*n)^2*(c*n)^4*(X^(4*2+12))^4)^(c*n)
def price (n k R D : ℕ) :=
  (10^4 * k^8 * ((L n ((R+1)*D^2) + 1) * R + 1))^2 + 2
def cutAt (c n k : ℕ) :=
  price n k (small c n (base k)) (large c n (base k))
def threshold (j : ℕ) :=
  cutAt (coeff j) (S j) (sizeAt j (2^dep j) (count (dep j) (2^dep j)))

section NaturalBounds
variable {x y a b : ℕ}

theorem prod (hx : x ≤ 2^a) (hy : y ≤ 2^b) : x*y ≤ 2^(a+b) :=
  (Nat.mul_le_mul hx hy).trans_eq (pow_add 2 a b).symm

theorem raise (hx : x ≤ 2^a) (k : ℕ) : x^k ≤ 2^(a*k) :=
  (Nat.pow_le_pow_left hx k).trans_eq (pow_mul 2 a k).symm

theorem extend (hx : x ≤ 2^a) (h : a ≤ b) : x ≤ 2^b :=
  hx.trans (Nat.pow_le_pow_right two_pos h)

theorem extra (hx : x ≤ 2^a) (hy : y ≤ 2^a) : x+y ≤ 2^(a+1) := by
  rw [pow_succ]
  omega

theorem incr (hx : x ≤ 2^a) : x+1 ≤ 2^(a+1) := extra hx Nat.one_le_two_pow

theorem lead (hx : 2^a ≤ x) (hy : 2^b ≤ y) : 2^(a+b) ≤ x*y :=
  (pow_add 2 a b).trans_le (Nat.mul_le_mul hx hy)

theorem power (hx : 2^a ≤ x) (k : ℕ) : 2^(a*k) ≤ x^k :=
  (pow_mul 2 a k).trans_le (Nat.pow_le_pow_left hx k)

end NaturalBounds

theorem count_bound (j d m : ℕ) (hj : 2 ≤ j) (hd : d+2 ≤ 4*j)
    (hm : 64 ≤ m) (he : m = 2^d) :
    count d m + 1 ≤ 2^(2*d + 15 + j/2) := by
  have one : 40*(m+1)^2 ≤ 50*m^2 := by nlinarith
  have two : 40*d+177 ≤ 209*j := by omega
  have tj : j ≤ 2^(j/2+1) := by
    have := Nat.lt_two_pow_self (n := j/2)
    rw [pow_succ]
    omega
  have h : count d m + 1 ≤ 2^14 * m^2 * j := by
    unfold count
    rw [show 2*(10*(40*(m+1)^2)*(2*d+5))+77*(40*(m+1)^2) =
      40*(m+1)^2*(40*d+177) by ring]
    have hmj : 0 < m^2*j := by positivity
    nlinarith only [Nat.mul_le_mul one two, hmj]
  refine h.trans ?_
  rw [he, ← pow_mul, ← pow_add]
  exact extend (prod (le_refl _) tj) (by omega)

theorem size_bound_aux (j d m N q : ℕ) (hd : 6 ≤ d) (hj : j ≤ d)
    (hm : 64 ≤ m) (he : m = 2^d) (hq : N+1 ≤ 2^q) :
    sizeAt j m N ≤ 2^(2*(d+1+q)*(m+1)) := by
  have mp : 2*m ≤ 2^(d+1) := by rw [he, pow_succ, Nat.mul_comm]
  have np : N ≤ 2^q := by omega
  have wp : 2*(m+1)+2 ≤ 2^(d+3) := by rw [pow_add, ← he]; omega
  have fac : (2*m).factorial ≤ 2^((d+1)*(2*m)) :=
    (Nat.factorial_le_pow _).trans (raise mp _)
  let t := d+1+q
  let a := t+2+t*(2*m)
  have w : weight m N ≤ 2^a := by
    unfold weight
    refine extend (prod (prod (prod wp np) fac) (raise hq _)) ?_
    unfold a t
    exact le_of_eq (by ring)
  have r : 600*j+2 ≤ 2^(d+10) := by
    have := Nat.lt_two_pow_self (n := d)
    rw [pow_add]
    omega
  have ht : 7 ≤ t := by unfold t; omega
  have htm : 128*t ≤ t*(2*m) := by
    rw [mul_comm 128]
    exact Nat.mul_le_mul_left _ (by omega)
  have small : (600*j+2)^3*(N+1) ≤ 2^a := by
    refine extend (prod (raise r 3) hq) ?_
    unfold a
    have : t = d+1+q := rfl
    omega
  have ap : 1 ≤ a := by unfold a; omega
  have two : 2 ≤ 2^a := Nat.pow_le_pow_right two_pos (show 1 ≤ a from ap)
  have all : sizeAt j m N ≤ 2^(a+3) := by
    unfold sizeAt
    rw [pow_add]
    omega
  refine extend all ?_
  change a+3 ≤ 2*t*(m+1)
  unfold a
  nlinarith only [ht]

theorem size_bound (j d m : ℕ) (hj : 2 ≤ j) (hd : d = dep j)
    (hm : m = 2^d) : sizeAt j m (count d m) ≤ 2^((25*j+20)*(m+1)) := by
  have dp : 6 ≤ d ∧ d+2 ≤ 4*j ∧ j ≤ d := by rw [hd]; unfold dep; omega
  have mp : 64 ≤ m := by rw [hm]; exact Nat.pow_le_pow_right two_pos dp.1
  refine extend (size_bound_aux j d m _ _ dp.1 dp.2.2 mp hm
    (count_bound j d m hj dp.2.1 mp hm)) ?_
  exact Nat.mul_le_mul_right _ (by omega)


def F (j : ℕ) := (320*j*j + 37840*j + 29310)*j
def cost (j n : ℕ) := 126200 * F j * n^2
def budget (j n : ℕ) := 2 * cost j n * (319000 * v n)

theorem base_bound (j n k : ℕ) (hn : 65 ≤ n) (hk : k ≤ 2^((25*j+20)*n)) :
    base k ≤ 2^((200*j+161)*n) := by
  have two : 2 ≤ 2^(11+(25*j+20)*n*8) :=
    Nat.pow_le_pow_right two_pos (show 1 ≤ 11+(25*j+20)*n*8 by omega)
  rw [base, ← Nat.mul_assoc]
  refine extend (extra (prod (show 2*1000 ≤ 2^11 by norm_num) (raise hk 8)) two) ?_
  nlinarith only [hn]

theorem small_bound (j n c X : ℕ) (hj : 2 ≤ j) (hn : 65 ≤ n)
    (hc : c ≤ 126200*j) (hx : X ≤ 2^((200*j+161)*n)) :
    small c n X ≤ 2^(126200*(4401*(j*n*(j*n))+3543*(j*n*n))) := by
  have hh : (4*2+14)*(c*n)+10*(2+2) ≤ (22*126200+1)*(j*n) := by
    nlinarith only [Nat.mul_le_mul_right n hc, Nat.mul_le_mul hj hn]
  refine extend (raise hx _) ?_
  refine (Nat.mul_le_mul_left _ hh).trans ?_
  nlinarith only [Nat.zero_le (j*n*(j*n)), Nat.zero_le (j*n*n)]

theorem width_bound {b x : ℕ} (h : 6*b ≤ 2^x) : width b^2 ≤ 8*x+26 := by
  have h1 : Nat.log 2 (6*b) ≤ x := (Nat.log_mono_right h).trans_eq (Nat.log_pow one_lt_two x)
  let r := Nat.sqrt (Nat.log 2 (6*b)+1)
  have h2 : r^2 ≤ Nat.log 2 (6*b)+1 := Nat.sqrt_le' _
  have h3 : (2*r+3)^2 ≤ 8*r^2 + 18 := by
    zify
    nlinarith [sq_nonneg (2 * (r : ℤ) - 3)]
  change (2*r+3)^2 ≤ _
  omega

theorem large_bound (j n c X : ℕ) (hj : 2 ≤ j) (hn : 65 ≤ n)
    (up : n < 2^(4*j-1)) (hc : c ≤ 126200*j) (hx : X ≤ 2^((200*j+161)*n)) :
    large c n X ≤ 2^(126200*((160*j+16717)*(j*n*(j*n))+12880*(j*n*n))) := by
  have bt : j*65 ≤ j*n := Nat.mul_le_mul_left j hn
  have hb : c*n ≤ 2^(17+j+(4*j-1)) :=
    prod (hc.trans (prod (show 126200 ≤ 2^17 by norm_num) Nat.lt_two_pow_self.le)) up.le
  have hw : width (c*n)^2 ≤ 40*j+178 :=
    (width_bound (prod (show 6 ≤ 2^3 by norm_num) hb)).trans (by omega)
  have hl : Nat.log 2 n+2 ≤ 4*j := by
    have := Nat.log_lt_of_lt_pow (by omega) up
    omega
  have h1 : c*(Nat.log 2 n+2)*n^2*width (c*n)^2 ≤
      126200*((160*j+712)*(j*n*(j*n))) :=
    (Nat.mul_le_mul (Nat.mul_le_mul_right _ (Nat.mul_le_mul hc hl)) hw).trans_eq (by ring)
  have h2 : 128*n^3*width (c*n)^2*(c*n)^4*(X^(4*2+12))^4 ≤
      2^(16004*(j*n)+12880*n) := by
    refine extend (prod (prod (prod (prod (show 128 ≤ 2^7 by norm_num) (raise up.le 3))
      (hw.trans Nat.lt_two_pow_self.le)) (raise hb 4)) (raise (raise hx _) 4)) ?_
    rw [add_mul (200*j), mul_assoc 200]
    omega
  have h3 : (16004*(j*n)+12880*n)*(c*n) ≤
      126200*(16004*(j*n*(j*n))+12880*(j*n*n)) :=
    (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right n hc)).trans_eq (by ring)
  refine extend (prod (prod (show 4 ≤ 2^2 by norm_num) (Nat.pow_le_pow_right two_pos h1))
    (extend (raise h2 _) h3)) ?_
  have h4 : 0 < j*n*(j*n) := by positivity
  nlinarith only [h4]


theorem price_estimate (j n R D : ℕ) (hj : 2 ≤ j) (hn : 65 ≤ n)
    (hr : R ≤ 2^(126200*(4401*(j*n*(j*n))+3543*(j*n*n))))
    (hd : D ≤ 2^(126200*((160*j+16717)*(j*n*(j*n))+12880*(j*n*n)))) :
    (R+1)*D^2 ≤ 2^(cost j n) := by
  refine extend (prod (incr hr) (raise hd 2)) ?_
  have h1 : 0 < j*n*(j*n) := by positivity
  have h2 : 0 < j*n*n := by positivity
  unfold cost F
  nlinarith only [h1,h2]

theorem large_lower (c n X : ℕ) (hc : 200 ≤ c) (hn : 0 < n) (hx : 0 < X) :
    2^(200*n^2) ≤ large c n X := by
  have hw : 0 < width (c*n) := Nat.succ_pos _
  have emin : 200 ≤ c*(Nat.log 2 n+2) :=
    hc.trans (Nat.le_mul_of_pos_right _ (by omega))
  have h : 200*n^2 ≤ c*(Nat.log 2 n+2)*n^2*width (c*n)^2 :=
    (Nat.mul_le_mul_right _ emin).trans (Nat.le_mul_of_pos_right _ (by positivity))
  exact ((Nat.pow_le_pow_right two_pos h).trans (Nat.le_mul_of_pos_left _ four_pos)).trans
    (Nat.le_mul_of_pos_right _ (by positivity))

set_option exponentiation.threshold 1500 in
theorem main_growth (n Z : ℕ) (hn : 65 ≤ n) (hz : 2^(200*n^2) ≤ Z) :
    L n Z ≤ Z^(318530*v n) := by
  have tr : 3^(100*n^2) ≤ 2^(159*n^2) := by
    rw [pow_mul 3, pow_mul 2]
    exact Nat.pow_le_pow_left (by norm_num) _
  have ten : (100:ℕ)^200 ≤ 2^1400 :=
    (raise (show 100 ≤ 2^7 by norm_num) 200)
  have both : 100^200 * 3^(100*n^2) ≤ Z :=
    (extend (prod ten tr) (show 1400+159*n^2 ≤ 200*n^2 by nlinarith)).trans hz
  have inner : (100*Z^3)^200 * 3^(100*n^2) ≤ Z^601 := by
    rw [mul_pow, mul_right_comm, ← pow_mul, show 601=1+3*200 from rfl, pow_add, pow_one]
    exact Nat.mul_le_mul_right _ both
  unfold L
  refine (Nat.pow_le_pow_left inner _).trans_eq ?_
  rw [← pow_mul, show 601*(v n*530) = 318530*v n by ring]

theorem outer_bound (n k R D P z : ℕ) (hn : 65 ≤ n)
    (hp : 32 ≤ P) (hk : k ≤ 2^z) (he : z*8 ≤ P)
    (hl : 2^(200*n^2) ≤ D) (hu : (R+1)*D^2 ≤ 2^P) :
    price n k R D ≤ 2^(2*P*(319000*v n)) := by
  have dp : 0 < D := lt_of_lt_of_le (by positivity) hl
  have dl : D ≤ D^2 := by rw [pow_two]; exact Nat.le_mul_of_pos_left _ dp
  have hz : 2^(200*n^2) ≤ (R+1)*D^2 :=
    (hl.trans dl).trans (Nat.le_mul_of_pos_left _ (Nat.succ_pos _))
  have hr : R ≤ 2^P := ((Nat.le_succ R).trans
    (Nat.le_mul_of_pos_right _ (by positivity : 0 < D^2))).trans hu
  have hL := (main_growth _ _ hn hz).trans (raise hu _)
  have outer := raise (prod (prod (show 10^4 ≤ 2^14 by norm_num) (raise hk 8))
      (incr (prod (incr hL) hr))) 2
  have vpos : 0 < v n := by unfold v; omega
  have cp : P ≤ P*v n := Nat.le_mul_of_pos_right _ vpos
  unfold price
  refine extend (extra outer (Nat.pow_le_pow_right two_pos (show 1 ≤ _ by omega))) ?_
  nlinarith only [hp,he,cp]

theorem cut_bound (j n c k : ℕ) (hj : 2 ≤ j) (hn : 65 ≤ n)
    (up : n < 2^(4*j-1)) (hc : c ≤ 126200*j) (hc' : 200 ≤ c)
    (hk : k ≤ 2^((25*j+20)*n)) : cutAt c n k ≤ 2^(budget j n) := by
  have hx := base_bound j n k hn hk
  have hu := price_estimate j n _ _ hj hn (small_bound _ _ _ _ hj hn hc hx)
    (large_bound _ _ _ _ hj hn up hc hx)
  have dz := large_lower c n (base k) hc' (by omega) (by unfold base; omega)
  have lc : 1000*j*n ≤ cost j n := by
    have q : n ≤ n^2 := by nlinarith
    have e : j ≤ F j := Nat.le_mul_of_pos_left _ (by omega)
    exact Nat.mul_le_mul (Nat.mul_le_mul (by decide) e) q
  have a : n*2 ≤ j*n := by rw [mul_comm n]; exact Nat.mul_le_mul_right _ hj
  rw [mul_assoc] at lc
  have b : 32 ≤ cost j n := by omega
  have g : (25*j+20)*n*8 ≤ cost j n := by nlinarith only [a,lc]
  exact outer_bound n k _ _ _ _ hn b hk g dz hu


theorem envelope_bits (j : ℕ) (hj : 2 ≤ j) :
    threshold j ≤ 2^(budget j (S j)) := by
  have hn : 65 ≤ S j := Nat.succ_le_succ (show 2^6 ≤ 2^dep j from
    Nat.pow_le_pow_right two_pos (by unfold dep; omega))
  have up : S j < 2^(4*j-1) := by
    have h : 2^(dep j+1) ≤ 2^(4*j-1) :=
      Nat.pow_le_pow_right two_pos (by unfold dep; omega)
    rw [pow_succ] at h
    unfold S at hn ⊢
    omega
  have c1 : coeff j ≤ 126200*j := by unfold coeff; omega
  have c2 : 200 ≤ coeff j := by unfold coeff; omega
  exact cut_bound _ _ _ _ hj hn up c1 c2 (size_bound j _ _ hj rfl rfl)

theorem polynomial (q : ℕ) : F (11*q+10) ≤ 4397100*8^q := by
  induction q with
  | zero => norm_num [F]
  | succ q ih =>
    rw [pow_succ 8 q, ← mul_assoc 4397100 (8^q) 8]
    refine le_trans ?_ (Nat.mul_le_mul_right 8 ih)
    unfold F
    nlinarith only [Nat.zero_le q, Nat.zero_le (q^2), Nat.zero_le (q^3)]

theorem compress (j m q : ℕ) (hm : 1024 ≤ m) (hp : F j ≤ 4397100*8^q) :
    budget j (m+1) < 2^65 * 8^q * m^3 := by
  have a : (m+1)^2 * 1024^2 ≤ 1025^2 * m^2 := by
    rw [← mul_pow, ← mul_pow]
    exact Nat.pow_le_pow_left (by omega) _
  have b : v (m+1) ≤ 87*m := by unfold v; omega
  have mpos : 0 < m := by omega
  apply lt_of_mul_lt_mul_right _ (Nat.zero_le (1024^2))
  calc
    _ = 252400 * F j * ((m+1)^2 * 1024^2) * (319000 * v (m+1)) := by
        unfold budget cost; ring
    _ ≤ 252400 * (4397100*8^q) * (1025^2*m^2) * (319000*(87*m)) :=
        Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul_left _ hp) a) (Nat.mul_le_mul_left _ b)
    _ = (252400*4397100*1025^2*319000*87) * (8^q*m^3) := by ring
    _ < (2^65*1024^2) * (8^q*m^3) :=
        Nat.mul_lt_mul_of_pos_right (by norm_num) (by positivity)
    _ = _ := by ring

theorem first_bits : budget 2 (S 2) < 2^79 := by norm_num [budget, cost, S, dep, v, F]

theorem uniform_bits (j : ℕ) (hj : 2 ≤ j) : budget j (S j) < 2^(12*j+59) := by
  by_cases hj2 : j=2
  · subst j
    exact first_bits.trans_le (Nat.pow_le_pow_right two_pos (by norm_num))
  have small : F j ≤ 4397100*8^(j/11) := by
    refine le_trans ?_ (polynomial (j/11))
    have hj' : j ≤ 11*(j/11)+10 := by omega
    unfold F
    gcongr
  have d : 10 ≤ dep j := by unfold dep; omega
  have hm : 1024 ≤ 2^dep j := (show 1024 = 2^10 from rfl).trans_le
    (Nat.pow_le_pow_right two_pos d)
  refine (compress j _ _ hm small).trans_eq ?_
  have eq : 12*j+59 = 65+3*(j/11)+dep j*3 := by unfold dep; omega
  rw [eq, pow_add 2 (65+_) _, pow_add 2 65 _, pow_mul 2 3 _, pow_mul 2 (dep j) 3,
    show (2:ℕ)^3 = 8 by rfl]

theorem fit (j i : ℕ) (hj : 2 ≤ j) (hi : budget j (S j) < 2^i) :
    2 * threshold j ≤ tower 2 i := by
  refine (Nat.mul_le_mul_left 2 (envelope_bits _ hj)).trans ?_
  rw [mul_comm, ← pow_succ]
  exact Nat.pow_le_pow_right two_pos hi

theorem fit_all (n : ℕ) : 2 * threshold (n+2) ≤ tower 2 (12*n+83) := by
  rw [show 12*n+83 = 12*(n+2)+59 by omega]
  exact fit _ _ (by omega) (uniform_bits _ (by omega))

theorem fit_zero : 2 * threshold 2 ≤ tower 2 79 := fit _ _ (by omega) first_bits

theorem convert_test {B : ℕ → ℕ} (tests : Tests B) (n i : ℕ)
    (bnd : 2 * B (n+2) ≤ tower 2 i) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 i : ℕ) := by
  intro a b c ha hb hab hc
  apply ABCBounds.translate ⟨ha,hb,hab,hc⟩
  have br : (2 : ℝ) * B (n+2) ≤ (tower 2 i : ℝ) := by exact_mod_cast bnd
  have u := one_cut (n:=n) (a:=a) (b:=b) (c:=c) (Nat.cast_nonneg (B (n+2)))
    (tests (n+2) (by omega) a b c ha hb hab hc)
  refine u.trans ?_
  linarith only [br, mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le
      (Nat.cast_nonneg (α := ℝ) (tower 2 i))]

theorem uniform (tests : Tests threshold) (n : ℕ) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 (12*n+83) : ℕ) :=
  convert_test tests n _ (fit_all n)

theorem square_at {B : ℕ → ℕ} (tests : Tests B) (i : ℕ)
    (h : 2*B 2 ≤ tower 2 i) : NaturalInequalityAt 1 (tower 3 i : ℕ) := by
  simpa only [Nat.cast_zero, zero_add, div_one] using convert_test tests 0 i h

theorem square (tests : Tests threshold) :
    NaturalInequalityAt 1 (tower 3 79 : ℕ) := square_at tests _ fit_zero

/- Two lower certificates.  They concern the exact threshold used here,
   not the optimal constant in an abc inequality. -/
theorem factorial_floor (a b : ℕ) : a^b ≤ (a+b).factorial := by
  induction b with
  | zero => rw [pow_zero]; exact Nat.factorial_pos _
  | succ b ih =>
    rw [← Nat.add_assoc, Nat.factorial_succ, pow_succ, Nat.mul_comm (a^b)]
    exact Nat.mul_le_mul (by omega) ih

theorem size_floor (j d m N h : ℕ) (he : m = 2^d) (hn : 2^h ≤ N) :
    2^((d+2*h)*m) ≤ sizeAt j m N := by
  have hp : 0 < N := lt_of_lt_of_le (by positivity) hn
  have hf : 2^(d*m) ≤ (2*m).factorial := by
    rw [pow_mul, ← he, two_mul]
    exact factorial_floor m m
  have ha : 2^(d*m) ≤ (2*(m+1)+2)*N*(2*m).factorial :=
    hf.trans (Nat.le_mul_of_pos_left _ (by positivity))
  have hb : 2^(h*(2*m)) ≤ (N+1)^(2*m) := power (hn.trans (Nat.le_succ N)) _
  have hw : 2^((d+2*h)*m) ≤ weight m N := by
    rw [show (d+2*h)*m = d*m+h*(2*m) by ring]
    exact lead ha hb
  have := hw.trans (Nat.le_mul_of_pos_left _ four_pos)
  unfold sizeAt
  omega

theorem large_floor (c n X a : ℕ) (hc : 0 < c) (hn : 0 < n) (hx : 2^a ≤ X) :
    2^(a*80*(c*n)) ≤ large c n X := by
  have hw : 0 < width (c*n) := Nat.succ_pos _
  have h : 2^(a*80) ≤ 128*n^3*width (c*n)^2*(c*n)^4*(X^(4*2+12))^4 := by
    refine le_trans ?_ (Nat.le_mul_of_pos_left _ (by positivity))
    rw [← pow_mul X]
    exact power hx 80
  exact (power h _).trans (Nat.le_mul_of_pos_left _ (by positivity))

theorem growth_floor (n Z a : ℕ) (hz : 2^a ≤ Z) :
    2^(a*318000*v n) ≤ L n Z := by
  have h0 := (power hz 3).trans (Nat.le_mul_of_pos_left _ (show 0 < 100 by decide))
  have h1 := (power h0 200).trans (Nat.le_mul_of_pos_right _ (by positivity : 0 < 3^(100*n^2)))
  rw [show a*318000*v n = a*3*200*(v n*530) by ring]
  exact power h1 _

theorem price_floor (n k R D a : ℕ) (hk : 0 < k) (hr : 0 < R) (hd : 2^a ≤ D) :
    2^(a*2*318000*v n*2) ≤ price n k R D := by
  have hz : 2^(a*2) ≤ (R+1)*D^2 :=
    (power hd 2).trans (Nat.le_mul_of_pos_left _ (Nat.succ_pos _))
  have hL := growth_floor n _ _ hz
  have hb := ((hL.trans (Nat.le_succ _)).trans (Nat.le_mul_of_pos_right _ hr)).trans
      (Nat.le_succ _)
  have hc := hb.trans (Nat.le_mul_of_pos_left _ (by positivity : 0 < 10^4*k^8))
  exact (power hc 2).trans (Nat.le_add_right _ _)

def floorBits (j h : ℕ) :=
  (dep j+2*h) * 2^dep j * 8 * 80 * (coeff j*S j) * 2 * 318000 * v (S j) * 2

theorem positive_small (c n k : ℕ) : 0 < small c n (base k) := by
  unfold small base
  positivity

theorem lower (j h : ℕ) (hh : 2^h ≤ count (dep j) (2^dep j)) :
    2^(floorBits j h) ≤ threshold j := by
  have hk := size_floor j (dep j) _ _ _ rfl hh
  have hk' := lt_of_lt_of_le (by positivity) hk
  have hx := (power hk 8).trans (Nat.le_mul_of_pos_left _ (show 0 < 1000 by decide))
  have hx' := (hx.trans (Nat.le_mul_of_pos_left _ two_pos)).trans (Nat.le_add_right _ 2)
  have hc : 0 < coeff j := by unfold coeff; positivity
  have hn : 0 < S j := Nat.succ_pos _
  have hd := large_floor _ _ _ _ hc hn hx'
  exact price_floor _ _ _ _ _ hk' (positive_small _ _ _) hd

theorem lower_test (j h i : ℕ) (hh : 2^h ≤ count (dep j) (2^dep j))
    (hf : 2^i < floorBits j h) : tower 2 i < threshold j :=
  lt_of_lt_of_le (Nat.pow_lt_pow_right one_lt_two hf) (lower j h hh)

theorem floor_two : tower 2 78 < threshold 2 := by
  have h : 2^78 < floorBits 2 26 := by norm_num [floorBits, coeff, v, S, dep]
  exact lower_test 2 26 _ (by norm_num [count, dep]) h

theorem floor_ten : tower 2 178 < threshold 10 := by
  have h : 2^178 < floorBits 10 92 := by norm_num [floorBits, coeff, v, S, dep]
  exact lower_test 10 92 _ (by norm_num [count, dep]) h

theorem mono_second {i j : ℕ} (h : i ≤ j) : tower 2 i ≤ tower 2 j :=
  Nat.pow_le_pow_right two_pos (Nat.pow_le_pow_right two_pos h)

theorem minimum {B : ℕ → ℕ} (lo : tower 2 178 < B 10)
    (hi : ∀ n : ℕ, 2 * B (n+2) ≤ tower 2 (12*n+83)) (k b : ℕ) (hb : 1 ≤ b) (hb' : b ≤ 2) :
    (∀ n : ℕ, b * B (n+2) ≤ tower 2 (12*n+k)) ↔ 83 ≤ k := by
  constructor
  · intro h
    by_contra! hsmall
    have hu := (h 8).trans (mono_second (show 12*8+k ≤ 178 by omega))
    exact (not_le_of_gt lo) ((Nat.le_mul_of_pos_left _ hb).trans hu)
  · intro h n
    exact (Nat.mul_le_mul_right _ hb').trans ((hi n).trans (mono_second (by omega)))

theorem optimal_uniform (k b : ℕ) (hb : 1 ≤ b) (hb' : b ≤ 2) :
    (∀ n : ℕ, b * threshold (n+2) ≤ tower 2 (12*n+k)) ↔ 83 ≤ k :=
  minimum floor_ten fit_all k b hb hb'

theorem optimal_square (k b : ℕ) (hb : 1 ≤ b) (hb' : b ≤ 2) :
    b * threshold 2 ≤ tower 2 k ↔ 79 ≤ k := by
  constructor
  · intro h
    by_contra! hsmall
    have hu := h.trans (mono_second (show k ≤ 78 by omega))
    exact (not_le_of_gt floor_two) ((Nat.le_mul_of_pos_left _ hb).trans hu)
  · intro h
    exact (Nat.mul_le_mul_right _ hb').trans (fit_zero.trans (mono_second h))

/- Global growth of the same threshold.  These bounds involve only naturals. -/
theorem family_upper (j m : ℕ) (hj : 2 ≤ j) (hm : 64 ≤ m) :
    budget j (m+1) < 2^58 * j^3 * m^3 := by
  have a : (m+1)^2 * 64^2 ≤ 65^2 * m^2 := by
    rw [← mul_pow, ← mul_pow]
    exact Nat.pow_le_pow_left (by omega) _
  have f : F j ≤ 27000 * j^3 := by
    unfold F
    have t := Nat.mul_le_mul_right j hj
    have u := Nat.mul_le_mul_right (j^2) hj
    nlinarith only [t, u, Nat.zero_le j]
  have b : v (m+1) ≤ 119*m := by unfold v; omega
  have jp : 0 < j := by omega
  have mp : 0 < m := by omega
  apply lt_of_mul_lt_mul_right _ (Nat.zero_le (64^2))
  calc
    _ = 252400 * F j * ((m+1)^2 * 64^2) * (319000 * v (m+1)) := by
        unfold budget cost; ring
    _ ≤ 252400 * (27000*j^3) * (65^2*m^2) * (319000*(119*m)) :=
        Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul_left _ f) a) (Nat.mul_le_mul_left _ b)
    _ = (252400*27000*65^2*319000*119) * (j^3*m^3) := by ring
    _ < (2^58*64^2) * (j^3*m^3) :=
        Nat.mul_lt_mul_of_pos_right (by norm_num) (by positivity)
    _ = _ := by ring

theorem divergence (b : ℕ) : 4*(Nat.log 2 (6*b)+1) ≤ width b^2 := by
  let t := Nat.log 2 (6*b)+1
  let r := Nat.sqrt t
  have h : t < (r+1)^2 := Nat.lt_succ_sqrt' _
  change 4*t ≤ (2*r+3)^2
  nlinarith only [h, Nat.zero_le r]

theorem family_lower (j m n k : ℕ) (hj : 2 ≤ j) (he : m = 2^dep j)
    (hn : m ≤ n) (hk : 0 < k) :
    2^(2^49*j^3*m^3) ≤ cutAt (coeff j) n k := by
  let c := coeff j
  have hc : 126000*j ≤ c := by unfold c coeff; omega
  have cp : 0 < c := by omega
  have mp : 0 < m := by rw [he]; positivity
  have np : 0 < n := mp.trans_le hn
  have lp : dep j ≤ Nat.log 2 n := Nat.le_log_of_pow_le one_lt_two (he.symm.trans_le hn)
  have lh : 15*j ≤ 4*(Nat.log 2 n+2) := by unfold dep at lp; omega
  have ln : 2*n ≤ 6*(c*n) := by
    have := Nat.le_mul_of_pos_left n cp
    omega
  have w : 15*j ≤ width (c*n)^2 := by
    refine le_trans ?_ (divergence (c*n))
    have ld : dep j+1 ≤ Nat.log 2 (6*(c*n)) := by
      apply Nat.le_log_of_pow_le one_lt_two
      rw [pow_succ, ← he]
      omega
    unfold dep at ld
    omega
  have vc : 85*m ≤ v n := by unfold v; omega
  let e := c*(Nat.log 2 n+2)*n^2*width (c*n)^2
  have price0 : 2^e ≤ large c n (base k) := by
    have wp : 0 < width (c*n) := Nat.succ_pos _
    have bp : 0 < base k := by unfold base; positivity
    exact (Nat.le_mul_of_pos_left _ four_pos).trans (Nat.le_mul_of_pos_right _ (by positivity))
  have ee : 2^49*j^3*m^3 ≤ e*2*318000*v n*2 := by
    have u : 4*(2^49*j^3*m^3) ≤ 4*(e*2*318000*v n*2) := by
      calc
        _ = (4*2^49)*(j^3*m^3) := by ring
        _ ≤ (126000*15*15*2*318000*85*2)*(j^3*m^3) := Nat.mul_le_mul_right _ (by norm_num)
        _ = 126000*j*(15*j)*m^2*(15*j)*2*318000*(85*m)*2 := by ring
        _ ≤ c*(4*(Nat.log 2 n+2))*n^2*width (c*n)^2*2*318000*v n*2 := by
            gcongr
        _ = _ := by unfold e; ring
    omega
  exact (Nat.pow_le_pow_right two_pos ee).trans (price_floor n k _ _ _ hk
    (positive_small _ _ _) price0)

theorem sandwich (j : ℕ) (hj : 2 ≤ j) :
    2^(2^49*j^3*(2^dep j)^3) ≤ threshold j ∧
    2*threshold j ≤ 2^(2^58*j^3*(2^dep j)^3) := by
  constructor
  · have hk (m N : ℕ) : 0 < sizeAt j m N := by unfold sizeAt; positivity
    exact family_lower j (2^dep j) (S j) _ hj rfl (Nat.le_succ _) (hk _ _)
  · have mp : 64 ≤ 2^dep j :=
      Nat.pow_le_pow_right two_pos (show 6 ≤ dep j by unfold dep; omega)
    refine (Nat.mul_le_mul_left 2 (envelope_bits _ hj)).trans ?_
    rw [mul_comm, ← pow_succ]
    exact Nat.pow_le_pow_right two_pos (family_upper _ _ hj mp)

def slope (j : ℕ) := 3 * dep j + 3 * Nat.log 2 j

theorem window (j : ℕ) (hj : 2 ≤ j) :
    tower 2 (slope j + 49) ≤ threshold j ∧
    2 * threshold j ≤ tower 2 (slope j + 61) := by
  obtain ⟨hl,hu⟩ := sandwich j hj
  have a : 2^(Nat.log 2 j) ≤ j := Nat.pow_log_le_self _ (by omega)
  have b : j ≤ 2^(Nat.log 2 j+1) := (Nat.lt_pow_succ_log_self one_lt_two _).le
  constructor
  · have eq : slope j + 49 = 49+Nat.log 2 j*3+dep j*3 := by unfold slope; omega
    refine le_trans (Nat.pow_le_pow_right two_pos ?_) hl
    change 2^(slope j + 49) ≤ _
    rw [eq, pow_add 2 (49+_), pow_add 2 49, pow_mul 2 _ 3, pow_mul 2 _ 3]
    gcongr
  · have eq : slope j + 61 = 58+(Nat.log 2 j+1)*3+dep j*3 := by unfold slope; omega
    refine hu.trans (Nat.pow_le_pow_right two_pos ?_)
    change _ ≤ 2^(slope j + 61)
    rw [eq, pow_add 2 (58+_), pow_add 2 58, pow_mul 2 _ 3, pow_mul 2 _ 3]
    gcongr

theorem logarithmic (tests : Tests threshold) (n : ℕ) :
    NaturalInequalityAt (1 / ((n : ℝ)+1)) (tower 3 (slope (n+2) + 61) : ℕ) :=
  convert_test tests n _ (window (n+2) (by omega)).2

/- Sharpness for the entire family of real cuts, with no arithmetic relations
   imposed on the two log-coordinates.  There is no claim of a triple here. -/
theorem depth_mono {i j : ℕ} (h : i ≤ j) : dep i ≤ dep j := by unfold dep; omega

theorem floor_mono {i j : ℕ} (h : i ≤ j) (u : ℕ) :
    floorBits i u ≤ floorBits j u := by
  have d := depth_mono h
  have hm := Nat.pow_le_pow_right (show (0:ℕ) < 2 by decide) d
  have hs : S i ≤ S j := Nat.succ_le_succ hm
  have hv : v (S i) ≤ v (S j) := by unfold v; omega
  have hc : coeff i ≤ coeff j := by unfold coeff; omega
  unfold floorBits
  gcongr

theorem cover (i j h k : ℕ) (hij : i ≤ j) (hh : 2^h ≤ count (dep i) (2^dep i))
    (hf : 2^k+7 ≤ floorBits i h) : 128 * tower 2 k ≤ threshold j := by
  have d := depth_mono hij
  have cnt : count (dep i) (2^dep i) ≤ count (dep j) (2^dep j) := by
    unfold count
    gcongr
  have b := lower j h (hh.trans cnt)
  have bd := hf.trans (floor_mono hij h)
  change 2^7 * 2^(2^k) ≤ threshold j
  rw [← pow_add, Nat.add_comm]
  exact (Nat.pow_le_pow_right two_pos bd).trans b

theorem cover_two (j : ℕ) (hj : 2 ≤ j) : 128 * tower 2 78 ≤ threshold j :=
  cover 2 j 26 78 hj (by norm_num [count, dep]) (by norm_num [floorBits, coeff, v, S, dep])

theorem cover_ten (j : ℕ) (hj : 10 ≤ j) : 128 * tower 2 178 ≤ threshold j :=
  cover 10 j 92 178 hj (by norm_num [count, dep]) (by norm_num [floorBits, coeff, v, S, dep])

def Frontier (B : ℕ → ℕ) (n i : ℕ) : Prop :=
  ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → (∀ j : ℕ, 2 ≤ j → Cut j (B j) x y) →
    x - (1 + 1 / ((n : ℝ)+1)) * y ≤ (tower 2 i : ℝ) * Real.log 2

theorem sufficient (B : ℕ → ℕ) (n i : ℕ) (h : 2*B (n+2) ≤ tower 2 i) :
    Frontier B n i := by
  intro x y _ hy ht
  have c := ht (n+2) (by omega)
  have hp : (0 : ℝ) < n+1 := by positivity
  have gap : x - (1 + 1 / ((n : ℝ)+1)) * y ≤ B (n+2) := by
    rcases le_or_gt (B (n+2) : ℝ) x with ge|lt
    · have z := mul_lt_mul_of_pos_left (c ge) (show 0 < 1 + 1 / ((n : ℝ)+1) by positivity)
      push_cast at z
      rw [← mul_assoc, show (1 + 1 / ((n : ℝ)+1)) * (1 - 1 / ((n : ℝ)+2)) = 1 by
        field_simp
        ring, one_mul] at z
      exact (sub_neg.mpr z).le.trans (Nat.cast_nonneg _)
    · exact (sub_le_self x (mul_nonneg (by positivity) hy)).trans lt.le
  have br : (2 : ℝ) * B (n+2) ≤ (tower 2 i : ℝ) := by exact_mod_cast h
  linarith only [gap, br, mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le
      (Nat.cast_nonneg (α := ℝ) (tower 2 i))]

theorem tower_pos_real (i : ℕ) : (0:ℝ) < tower 2 i := by
  exact_mod_cast (show 0 < tower 2 i from pow_pos two_pos _)

theorem beyond {i k : ℕ} (h : i ≤ k) :
    (tower 2 i : ℝ)*Real.log 2 ≤ (tower 2 k : ℝ) := by
  have b : Real.log 2 ≤ 1 := by linarith [Real.log_le_sub_one_of_pos (show (0:ℝ) < 2 by norm_num)]
  exact (mul_le_of_le_one_right (tower_pos_real i).le b).trans (Nat.cast_le.mpr (mono_second h))

theorem obstruction_eight {B : ℕ → ℕ} {u : ℝ} {i : ℕ} (hu : 0 < u)
    (close : (tower 2 i : ℝ)*Real.log 2 ≤ u)
    (block : ∀ j, 10 ≤ j → 128*u ≤ (B j : ℝ)) : ¬ Frontier B 8 i := by
  intro valid
  have cuts : ∀ j, 2 ≤ j → Cut j (B j) (100*u) (89*u) := by
    intro j hj test
    by_cases q : 10 ≤ j
    · linarith only [hu, test, block j q]
    have pj : (0:ℝ) < j := by exact_mod_cast (show 0 < j by omega)
    have lj : (j:ℝ) ≤ 9 := by exact_mod_cast (show j ≤ 9 by omega)
    have low : (1:ℝ)/9 ≤ 1/(j:ℝ) := one_div_le_one_div_of_le pj lj
    linarith only [hu, mul_le_mul_of_nonneg_right low hu.le]
  have z := valid (100*u) (89*u) (by positivity) (by positivity) cuts
  push_cast at z
  linarith only [z,close,hu]

theorem obstruction_zero {B : ℕ → ℕ} {u : ℝ} {i : ℕ} (hu : 0 < u)
    (close : (tower 2 i : ℝ)*Real.log 2 ≤ u)
    (block : ∀ j, 2 ≤ j → 128*u ≤ (B j : ℝ)) : ¬ Frontier B 0 i := by
  intro valid
  have cuts : ∀ j, 2 ≤ j → Cut j (B j) (4*u) u := by
    intro j hj test
    linarith only [hu, test, block j hj]
  have z := valid (4*u) u (by positivity) hu.le cuts
  push_cast at z
  linarith only [z,close,hu]

theorem frontier_uniform (k : ℕ) :
    (∀ n : ℕ, Frontier threshold n (12*n+k)) ↔ 83 ≤ k := by
  constructor
  · intro h
    by_contra! hsmall
    have cap : ∀ j, 10 ≤ j → 128*(tower 2 178 : ℝ) ≤ (threshold j : ℝ) := by
      intro j hj
      exact_mod_cast cover_ten j hj
    exact obstruction_eight (tower_pos_real 178)
      (beyond (show 12*8+k ≤ 178 by omega)) cap (h 8)
  · intro hk n
    exact sufficient _ _ _ ((optimal_uniform k 2 (by decide) le_rfl).mpr hk n)

theorem frontier_square (k : ℕ) :
    Frontier threshold 0 k ↔ 79 ≤ k := by
  constructor
  · intro h
    by_contra! hsmall
    have cap : ∀ j, 2 ≤ j → 128*(tower 2 78 : ℝ) ≤ (threshold j : ℝ) := by
      intro j hj
      exact_mod_cast cover_two j hj
    exact obstruction_zero (tower_pos_real 78)
      (beyond (show k ≤ 78 by omega)) cap h
  · intro hk
    have hh : ∀ B : ℕ → ℕ, 2*B 2 ≤ tower 2 k → Frontier B 0 k :=
      fun B hb => sufficient B 0 k hb
    exact hh _ ((optimal_square k 2 (by decide) le_rfl).mpr hk)

#print axioms frontier_uniform
#print axioms frontier_square

/- Optimal use of all real cut implications. -/
theorem exponent_step (i j a b : ℕ) (hj : i < j) (hd : a+3 ≤ b) :
    2^58*i^3*(2^a)^3 < 2^49*j^3*(2^b)^3 := by
  calc
    _ = 2^(58+a*3)*i^3 := by rw [pow_add, pow_mul]; ring
    _ < 2^(58+a*3)*j^3 := by gcongr
    _ ≤ 2^(49+b*3)*j^3 :=
      Nat.mul_le_mul_right _ (Nat.pow_le_pow_right two_pos (by omega))
    _ = _ := by rw [pow_add, pow_mul]; ring

theorem jump (j : ℕ) (hj : 2 ≤ j) : 4 * threshold j ≤ threshold (j+1) := by
  have h := exponent_step j (j+1) (dep j) (dep (j+1)) (by omega) (by unfold dep; omega)
  have old := (sandwich j hj).2
  have new := (sandwich (j+1) (by omega)).1
  rw [show 4*threshold j = (2*threshold j)*2 by ring]
  refine (Nat.mul_le_mul_right _ old).trans ?_
  rw [← pow_succ]
  exact (Nat.pow_le_pow_right two_pos h).trans new

theorem positive_threshold (j : ℕ) : 0 < threshold j := by
  have pos (n k R D : ℕ) : 0 < price n k R D := by unfold price; positivity
  exact pos _ _ _ _

def admissible (B : ℕ → ℕ) (x y : ℝ) : Prop :=
  0 ≤ x ∧ 0 ≤ y ∧ ∀ j : ℕ, 2 ≤ j → Cut j (B j) x y
def score (r x y : ℝ) := r^2*x - r*(r+1)*y

theorem score_eq (r x y : ℝ) (hr : 1 ≤ r) :
    score r x y = r^2 * (x - (1 + 1/r) * y) := by
  have hp : 0 < r := by linarith
  unfold score
  field_simp

theorem negative_score (r x y : ℝ) (hr : 1 ≤ r)
    (test : (1 - 1/(r+1))*x < y) : score r x y < 0 := by
  have hp : 0 < r := by linarith
  have p := mul_lt_mul_of_pos_left test (show 0 < r*(r+1) by positivity)
  have f : r*(r+1)*((1-1/(r+1))*x) = r^2*x := by field_simp; ring
  rw [f] at p
  exact sub_neg.mpr p

theorem next_score (r x y : ℝ) (hr : 1 ≤ r) :
    score (r+1) x y = x + ((r+2)/r)*score r x y := by
  have hp : 0 < r := by linarith
  unfold score
  field_simp
  ring

noncomputable def ratio (n : ℕ) : ℝ := ((n:ℝ)+1+2)/(n+1)
def steep (B : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, (1+ratio n)*(B (n+2) : ℝ) ≤ B (n+3)

theorem ratio_pos (n : ℕ) : 0 < ratio n := by unfold ratio; positivity

theorem jump_steep {B : ℕ → ℕ} (growth : ∀ j : ℕ, 2 ≤ j → 4*B j ≤ B (j+1)) :
    steep B := by
  intro n
  have hq : ratio n ≤ 3 := by
    unfold ratio
    rw [div_le_iff₀ (by positivity)]
    linarith [Nat.cast_nonneg (α:=ℝ) n]
  have h4 : 4*(B (n+2) : ℝ) ≤ B (n+3) := by exact_mod_cast growth (n+2) (by omega)
  exact (mul_le_mul_of_nonneg_right (by linarith : 1+ratio n ≤ 4) (Nat.cast_nonneg _)).trans h4

theorem score_bound {B : ℕ → ℕ} (growth : steep B)
    {x y : ℝ} (h : admissible B x y) (n : ℕ) :
    score ((n:ℝ)+1) x y < B (n+2) := by
  obtain ⟨_,hy,tests⟩ := h
  have active (m : ℕ) (hm : (B (m+2) : ℝ) ≤ x) : score ((m:ℝ)+1) x y < 0 := by
    apply negative_score _ _ _ (by simp)
    have t := tests (m+2) (by omega) hm
    push_cast at t
    rwa [show (m:ℝ)+1+1 = m+2 by ring]
  induction n with
  | zero =>
    rcases le_or_gt (B (0+2) : ℝ) x with hx|hx
    · exact lt_of_lt_of_le (active 0 hx) (Nat.cast_nonneg _)
    · simpa only [Nat.cast_zero, zero_add, score, one_pow, one_mul] using
        (show x - (1+1)*y < B (0+2) from lt_of_le_of_lt (sub_le_self _ (by positivity)) hx)
  | succ n ih =>
    rcases le_or_gt (B (n.succ+2) : ℝ) x with hx|hx
    · exact lt_of_lt_of_le (active _ hx) (Nat.cast_nonneg _)
    rw [Nat.cast_succ, next_score _ _ _ (by simp)]
    have hp : (0:ℝ) < ((n:ℝ)+1+2)/(n+1) := by positivity
    rcases le_or_gt (B (n+2) : ℝ) x with hy'|hy'
    · exact lt_trans (add_lt_of_neg_right x (mul_neg_of_pos_of_neg hp (active n hy'))) hx
    · have grow := growth n
      have h3 := mul_lt_mul_of_pos_left ih hp
      rw [add_mul, one_mul] at grow
      exact lt_of_lt_of_le (add_lt_add hy' h3) grow

theorem envelope_approach {B : ℕ → ℕ} (mono : ∀ i j : ℕ, 2 ≤ i → i ≤ j → B i ≤ B j)
    (n : ℕ) {A : ℝ} (pos : 0 < (B (n+2) : ℝ)) (h : A < B (n+2)) :
    ∃ x y : ℝ, admissible B x y ∧ A < x ∧ A < score ((n:ℝ)+1) x y := by
  let r : ℝ := n+1
  have hr : 1 ≤ r := by unfold r; simp
  have hp : 0 < r := by linarith
  obtain ⟨x,hx,hb⟩ := exists_between (max_lt pos h)
  obtain ⟨hx0,ha⟩ := max_lt_iff.mp hx
  let t := (x-A)/(2*r*(r+1))
  have ht : 0 < t := by unfold t; exact div_pos (sub_pos.mpr ha) (by positivity)
  have hc : 0 ≤ 1 - 1/r := sub_nonneg.mpr (one_div_le_one_div_of_le one_pos hr |>.trans_eq one_div_one)
  refine ⟨x, (1-1/r)*x+t, ⟨hx0.le,by positivity,?_⟩,ha,?_⟩
  · intro j hj test
    by_cases small : j ≤ n+1
    · have jp : (0:ℝ) < j := by exact_mod_cast (show 0 < j by omega)
      have js : (j:ℝ) ≤ r := by unfold r; exact_mod_cast small
      have u := sub_le_sub_left (one_div_le_one_div_of_le jp js) (1:ℝ)
      exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right u hx0.le) (lt_add_of_pos_right _ ht)
    · have hl := mono (n+2) j (by omega) (by omega)
      exact False.elim ((not_le_of_gt hb) (le_trans (Nat.cast_le.mpr hl) test))
  · change A < score r x ((1-1/r)*x+t)
    have eq : score r x ((1-1/r)*x+t) = (x+A)/2 := by
      unfold score t
      field_simp
      ring
    rw [eq]
    linarith

theorem growth_iff {B : ℕ → ℕ} (pos : ∀ j, 2 ≤ j → 0 < B j)
    (mono : ∀ i j : ℕ, 2 ≤ i → i ≤ j → B i ≤ B j) :
    (∀ n : ℕ, ∀ x y : ℝ, admissible B x y → score ((n:ℝ)+1) x y < B (n+2)) ↔ steep B := by
  constructor
  · intro h n
    by_contra! hsmall
    have pq := ratio_pos n
    have den : 0 < 1+ratio n := by positivity
    let a := (B (n+3) : ℝ)/(1+ratio n)
    have ha : a < (B (n+2) : ℝ) := (div_lt_iff₀ den).mpr (by rwa [mul_comm])
    have pn : (0:ℝ) < B (n+2) := by exact_mod_cast pos (n+2) (by omega)
    obtain ⟨x,y,t,hx,hf⟩ := envelope_approach mono n pn ha
    have hit := h n.succ x y t
    rw [Nat.cast_succ, next_score _ _ _ (by simp)] at hit
    have eq : a+ratio n*a = (B (n+3) : ℝ) := by
      unfold a
      field_simp
    have high := add_lt_add hx (mul_lt_mul_of_pos_left hf pq)
    rw [eq] at high
    exact (not_lt_of_ge hit.le) high
  · intro g n x y h
    exact score_bound g h n

#print axioms growth_iff

theorem best_abstract {B : ℕ → ℕ} (pos : ∀ j, 0 < B j)
    (growth : ∀ j, 2 ≤ j → 4*B j ≤ B (j+1)) (n : ℕ) (u : ℝ) :
    (∀ x y : ℝ, admissible B x y → x - (1+1/((n:ℝ)+1))*y ≤ u) ↔
      (B (n+2) : ℝ) ≤ ((n:ℝ)+1)^2*u := by
  have hr : (1:ℝ) ≤ (n:ℝ)+1 := by simp
  have hp : (0:ℝ) < ((n:ℝ)+1)^2 := by positivity
  constructor
  · intro universal
    by_contra! less
    have mono : ∀ i j : ℕ, 2 ≤ i → i ≤ j → B i ≤ B j := by
      intro i j hi hij
      induction j, hij using Nat.le_induction with
      | base => exact le_rfl
      | succ j hj ih =>
        exact ih.trans ((Nat.le_mul_of_pos_left _ four_pos).trans (growth j (by omega)))
    have pn : (0:ℝ) < B (n+2) := by exact_mod_cast pos (n+2)
    obtain ⟨x,y,h,_,w⟩ := envelope_approach mono n pn less
    rw [score_eq _ _ _ hr] at w
    exact (not_le_of_gt w) (mul_le_mul_of_nonneg_left (universal _ _ h) hp.le)
  · intro hb x y h
    have hs := score_bound (jump_steep growth) h n
    rw [score_eq _ _ _ hr] at hs
    exact le_of_mul_le_mul_left (hs.le.trans hb) hp

theorem best (n : ℕ) (u : ℝ) :
    (∀ x y : ℝ, admissible threshold x y → x - (1+1/((n:ℝ)+1))*y ≤ u) ↔
      (threshold (n+2) : ℝ) ≤ ((n:ℝ)+1)^2*u :=
  best_abstract positive_threshold jump n u

theorem excess (tests : Tests threshold) (n a b c : ℕ) (ha : 0 < a) (hb : 0 < b)
    (hab : a.Coprime b) (he : a+b=c) :
    Real.log c - (1+1/((n:ℝ)+1))*Real.log (naturalRadical (a*b*c)) <
      (threshold (n+2) : ℝ)/((n:ℝ)+1)^2 := by
  have hc : (1:ℝ) ≤ c := by exact_mod_cast (show 1 ≤ c by omega)
  have hh : admissible threshold (Real.log c) (Real.log (naturalRadical (a*b*c))) :=
    ⟨Real.log_nonneg hc,Real.log_nonneg (radical_one _),fun j hj => tests j hj a b c ha hb hab he⟩
  have g := score_bound (jump_steep jump) hh n
  rw [score_eq _ _ _ (by simp)] at g
  rw [lt_div_iff₀ (by positivity), mul_comm]
  exact g

#print axioms best
#print axioms excess

theorem early_bits :
    budget 3 (S 3) < 2^92 ∧ budget 4 (S 4) < 2^105 ∧ budget 12 (S 12) < 2^201 := by
  norm_num [budget, cost, S, dep, v, F]

theorem early :
    2*threshold 3 ≤ tower 2 92 ∧ 2*threshold 4 ≤ tower 2 105 ∧
    2*threshold 12 ≤ tower 2 201 :=
  ⟨fit _ _ (by decide) early_bits.1, fit _ _ (by decide) early_bits.2.1,
    fit _ _ (by decide) early_bits.2.2⟩

#print axioms early

#print axioms optimal_uniform
#print axioms optimal_square
#print axioms uniform
#print axioms square
#print axioms sandwich
#print axioms window
#print axioms logarithmic

end ABCSharp
