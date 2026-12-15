import ResearchProofs.Projects.ABC39Index.VojtaSpec

set_option autoImplicit false
set_option relaxedAutoImplicit false

noncomputable section
namespace ResearchProofs.Projects.ABCForensicVojta
open ResearchProofs.Projects.ABCForensicLadder
open EffectiveFaltingsCosets.Arithmetic
open EffectiveFaltingsCosets.Arithmetic.BoundConstants
open EffectiveFaltingsCosets.Arithmetic.VojtaInequality.EffectiveForm
open EffectiveFaltingsCosets.Arithmetic.VojtaEffective
open Function

def tier (b i : ℕ) := (fun z : ℕ => 2^z)^[i] (b+100001)

lemma tierNext (b i : ℕ) : tier b (i+1) = 2 ^ tier b i := by
  unfold tier
  rw [iterate_succ_apply']

lemma tierMono (b : ℕ) : Monotone (tier b) := by
  apply monotone_nat_of_le_succ
  intro i
  rw [tierNext]
  exact Nat.lt_two_pow_self.le

lemma tierBig (b i : ℕ) : 4 ≤ tier b i :=
  le_trans (show 4 ≤ b + 100001 by omega) (tierMono b (Nat.zero_le i))

lemma squareCost (n : ℕ) (h : 4 ≤ n) : n^2 ≤ 2^n := by
  induction n, h using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [pow_succ 2 n]
    nlinarith

structure Fits (b i x : ℕ) : Prop where
  le : x ≤ tier b i

namespace Fits
variable {b i j x y : ℕ}

lemma literal (b n : ℕ) (h : n ≤ 100001) : Fits b 0 n :=
  ⟨h.trans (Nat.le_add_left _ _)⟩

lemma up (hx : Fits b i x) (h : i ≤ j) : Fits b j x :=
  ⟨le_trans hx.le (tierMono b h)⟩

lemma add (hx : Fits b i x) (hy : Fits b j y) : Fits b (max i j + 1) (x+y) := by
  have ha : x ≤ tier b (max i j) := (hx.up (le_max_left i j)).le
  have hb : y ≤ tier b (max i j) := (hy.up (le_max_right i j)).le
  constructor
  rw [tierNext]
  apply le_trans _ (squareCost _ (tierBig b _))
  have := tierBig b (max i j)
  nlinarith

lemma mul (hx : Fits b i x) (hy : Fits b j y) : Fits b (max i j + 1) (x*y) := by
  constructor
  rw [tierNext]
  apply le_trans _ (squareCost _ (tierBig b _))
  rw [sq]
  exact Nat.mul_le_mul (hx.up (le_max_left i j)).le (hy.up (le_max_right i j)).le

lemma exp (hx : Fits b i x) : Fits b (i+1) (2^x) := by
  constructor
  rw [tierNext]
  exact Nat.pow_le_pow_right (by decide) hx.le

lemma power (hx : Fits b i x) (hy : Fits b j y) : Fits b (max i j + 2) (x^y) := by
  have ha : x ≤ tier b (max i j) := (hx.up (le_max_left i j)).le
  have hb : y ≤ tier b (max i j) := (hy.up (le_max_right i j)).le
  constructor
  rw [tierNext _ (_+1),tierNext]
  let M := tier b (max i j)
  calc
    x^y ≤ (2^M)^y := Nat.pow_le_pow_left (ha.trans Nat.lt_two_pow_self.le) _
    _ = 2^(M*y) := (pow_mul _ _ _).symm
    _ ≤ 2^(2^M) := Nat.pow_le_pow_right (by decide)
      ((Nat.mul_le_mul_left M hb).trans (by rw [← sq]; exact squareCost M (tierBig _ _)))

end Fits

lemma blockLevel (b j : ℕ) (hj : j ≤ b) : Fits b 8 (blockSize j) := by
  have x : Fits b 0 j := ⟨hj.trans (Nat.le_add_right _ _)⟩
  have z1 := Fits.literal b 1 (by decide)
  have z2 := Fits.literal b 2 (by decide)
  have h₁ : Fits b 4 (primitiveElementConstant j) :=
    (Fits.literal b 16 (by decide)).mul ((x.add z1).power (Fits.literal b 3 (by decide)))
  have h₂ : Fits b 4 (normFormConstant j) :=
    (Fits.literal b 16 (by decide)).mul ((x.add z2).power (Fits.literal b 5 (by decide)))
  have h₃ : Fits b 5 (cRel j j) :=
    ((Fits.literal b 128 (by decide)).mul ((x.add z2).power z2)).mul
      ((x.add z2).power (Fits.literal b 5 (by decide)))
  exact ((Fits.literal b 32 (by decide)).mul ((x.add z1).power z2)).mul
    ((h₃.add h₂).add h₁)

lemma comparisonLevel {b y : ℕ} (hy : Fits b 18 y) :
    Fits b 40 (ConstantFamily.comparisonConstantDiagonal y) := by
  let d := y^2
  have z1 := Fits.literal b 1 (by decide)
  have z2 := Fits.literal b 2 (by decide)
  have z3 := Fits.literal b 3 (by decide)
  have z8 := Fits.literal b 8 (by decide)
  have z100 := Fits.literal b 100 (by decide)
  have zT := Fits.literal b (10^4) (by decide)
  have hd : Fits b 20 d := hy.power z2
  let E := 100 * (d+1) * y * (10^4*d^2*(2*d)^d*y+1)
  have hE : Fits b 27 E := ((z100.mul (hd.add z1)).mul hy).mul
    ((((zT.mul (hd.power z2)).mul ((z2.mul hd).power hd)).mul hy).add z1)
  let A := 4 * y * (5 + (d+2)*E + 2*d)
  have hA : Fits b 31 A := ((Fits.literal b 4 (by decide)).mul hy).mul
    (((Fits.literal b 5 (by decide)).add ((hd.add z2).mul hE)).add (z2.mul hd))
  let H := (3^(25+d)*E^(d+2))^(8*y^2)
  have hH : Fits b 32 H := ((z3.power ((Fits.literal b 25 (by decide)).add hd)).mul
    (hE.power (hd.add z2))).power (z8.mul hd)
  let Y := 7*y*H*d*E^3*A^2
  have hY : Fits b 36 Y := (((((Fits.literal b 7 (by decide)).mul hy).mul hH).mul hd).mul
    (hE.power z3)).mul (hA.power z2)
  exact (((((z100.mul hd).mul hy).mul (hE.power z3)).mul hA).mul
    (hY.power (z2.mul hd))).add z100

lemma zeroLevel {b u : ℕ} (hu : Fits b 8 u) : Fits b 51 (constantZero u) := by
  have z1 := Fits.literal b 1 (by decide)
  have z2 := Fits.literal b 2 (by decide)
  have z4 := Fits.literal b 4 (by decide)
  have z8 := Fits.literal b 8 (by decide)
  have zM := Fits.literal b 100000 (by decide)
  have hq : Fits b 11 (1000*u^8) :=
    (Fits.literal b 1000 (by decide)).mul (hu.power z8)
  let U := ConstantTuple.constantSizeC (1000*u^8)
  have hU : Fits b 15 U := (hq.add z4).exp.exp.exp
  have hy : Fits b 18 (20*U^4) := (Fits.literal b 20 (by decide)).mul (hU.power z4)
  have hd := comparisonLevel hy
  have hm : Fits b 45 (constantM ConstantFamily.comparisonConstantDiagonal auxiliaryConstant U) :=
    ((zM.mul ((z2.mul hU).mul hd)).add zM).exp.exp
  have hc := (hm.add z1).mul hU
  exact (((Fits.literal b (10^4) (by decide)).mul (hu.power z8)).mul (hc.add z1)).power z2

lemma first (b : ℕ) : baseBound constantZero blockSize b + 300 ≤
    (fun z : ℕ => 2 ^ z)^[56] (b + 100001) := by
  let f := fun j => (constantZero (blockSize j) + 1) * (blockSize j + 1)
  have z1 := Fits.literal b 1 (by decide)
  have z2 := Fits.literal b 2 (by decide)
  have hsum : ∑ j ∈ Finset.range (b+1), f j ≤ (b+1) * tier b 53 := by
    simpa only [Finset.card_range, smul_eq_mul] using
      Finset.sum_le_card_nsmul (Finset.range (b+1)) f (tier b 53) (by
        intro j hj
        have h := blockLevel b j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
        exact (((zeroLevel h).add z1).mul (h.add z1)).le)
  have hb : Fits b 0 b := ⟨Nat.le_add_right _ _⟩
  have hs : Fits b 54 (∑ j ∈ Finset.range (b+1), f j) :=
    ⟨hsum.trans ((hb.add z1).mul (show Fits b 53 (tier b 53) from ⟨le_rfl⟩)).le⟩
  exact ((((hb.add z2).power (hb.add z2)).add hs).add (Fits.literal b 300 (by decide))).le

lemma threeLower (a : ℕ) : 2^a ≤ ack 3 a := by
  rw [ack_three, pow_add]
  have h : 0 < (2:ℕ)^a := by positivity
  omega

lemma seed : 100001 ≤ ack 4 2 := by
  have h : ack 4 1 = 65533 := by
    rw [ack_succ_succ 3 0, ack_succ_zero 3, ack_three, ack_three]
    decide
  rw [ack_succ_succ 3 1]
  have p : ack 2 (ack 4 1) ≤ ack 3 (ack 4 1) := ack_mono_left (ack 4 1) (show 2 ≤ 3 by decide)
  rw [ack_two] at p
  change 100001 ≤ ack 3 (ack 4 1)
  exact le_trans (show 100001 ≤ 2 * ack 4 1 + 3 by rw [h]; decide) p

lemma tierBound (b i : ℕ) : tier b i ≤ ack 4 (b+2+i) := by
  induction i with
  | zero =>
    exact (Nat.add_le_add_left seed b).trans ((ack_strictMono_right 4).add_le_nat b 2)
  | succ i ih =>
    rw [tierNext, ← Nat.add_assoc, ack_succ_succ 3 (b+2+i)]
    exact (threeLower _).trans (ack_mono_right 3 ih)

lemma second (b : ℕ) : (fun z : ℕ => 2^z)^[56] (b+100001) < ack 4 (b+300) :=
  lt_of_le_of_lt (tierBound b 56) (ack_strictMono_right 4 (by omega))

def initial := baseBound constantZero blockSize

lemma baseInvariant : IterationBound 4 initial := by
  intro b
  exact ((first b).trans (second b).le).trans (lt_ack_right 4 (ack 4 (b+300))).le

lemma belowFive (b : ℕ) : baseBound constantZero blockSize b ≤ ack 5 (b+5) :=
  extractBound (by decide) baseInvariant b

lemma exactPrice (j b : ℕ) : jump^[j] vojtaConst b ≤ ack (12+j) (b+5) := by
  have h := price 4 initial (by decide) baseInvariant (j+7) b
  rw [iterate_add_apply, show 4+1+(j+7) = 12+j by omega] at h
  exact h

section Algorithms
variable {f g : ℕ → ℕ}

lemma cAdd (hf : Computable f) (hg : Computable g) : Computable fun n => f n + g n :=
  Primrec.nat_add.to_comp.comp hf hg

lemma cMul (hf : Computable f) (hg : Computable g) : Computable fun n => f n * g n :=
  Primrec.nat_mul.to_comp.comp hf hg

lemma cPow (hf : Computable f) (hg : Computable g) : Computable fun n => f n ^ g n := by
  have step : Computable₂ (fun (n : ℕ) (p : ℕ × ℕ) => p.2 * f n) :=
    Primrec.nat_mul.to_comp.comp (Computable.snd.comp Computable.snd) (hf.comp Computable.fst)
  apply (Computable.nat_rec hg (Computable.const 1) step).of_eq
  intro n
  generalize g n = r
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [pow_succ]
    exact congrArg (· * f n) ih

lemma cSum (hf : Computable f) : Computable (fun n => ∑ j ∈ Finset.range n, f j) := by
  have step : Computable₂ (fun (_ : ℕ) (p : ℕ × ℕ) => p.2 + f p.1) :=
    Primrec.nat_add.to_comp.comp (Computable.snd.comp Computable.snd)
      (hf.comp (Computable.fst.comp Computable.snd))
  apply (Computable.nat_rec Computable.id (Computable.const 0) step).of_eq
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    exact congrArg (· + f n) ih

lemma num (x : ℕ) : Computable (fun _ : ℕ => x) := Computable.const x
lemma arg : Computable (fun n : ℕ => n) := Computable.id

lemma cBlock : Computable blockSize := by
  have h := cMul (num 16) (cPow (cAdd arg (num 1)) (num 3))
  have g := cMul (num 16) (cPow (cAdd arg (num 2)) (num 5))
  have f := cMul (cMul (num 128) (cPow (cAdd arg (num 2)) (num 2)))
    (cPow (cAdd arg (num 2)) (num 5))
  exact cMul (cMul (num 32) (cPow (cAdd arg (num 1)) (num 2))) (cAdd (cAdd f g) h)

lemma cD : Computable ConstantFamily.comparisonConstantDiagonal := by
  have d := cPow arg (num 2)
  have e := cMul (cMul (cMul (num 100) (cAdd d (num 1))) arg)
    (cAdd (cMul (cMul (cMul (num (10^4)) (cPow d (num 2))) (cPow (cMul (num 2) d) d)) arg) (num 1))
  have a := cMul (cMul (num 4) arg) (cAdd (cAdd (num 5) (cMul (cAdd d (num 2)) e)) (cMul (num 2) d))
  have h := cPow (cMul (cPow (num 3) (cAdd (num 25) d)) (cPow e (cAdd d (num 2)))) (cMul (num 8) d)
  have y := cMul (cMul (cMul (cMul (cMul (num 7) arg) h) d) (cPow e (num 3))) (cPow a (num 2))
  exact cAdd (cMul (cMul (cMul (cMul (cMul (num 100) d) arg) (cPow e (num 3))) a)
    (cPow y (cMul (num 2) d))) (num 100)

lemma cZero : Computable constantZero := by
  have v := cPow arg (num 8)
  have q := cMul (num 1000) v
  have u := cPow (num 2) (cPow (num 2) (cPow (num 2) (cAdd q (num 4))))
  have y := cMul (num 20) (cPow u (num 4))
  have d := cMul (cMul (num 2) u) (cD.comp y)
  have m := cPow (num 2) (cPow (num 2) (cAdd (cMul (num 100000) d) (num 100000)))
  have c := cMul (cAdd m (num 1)) u
  exact cPow (cMul (cMul (num (10^4)) v) (cAdd c (num 1))) (num 2)

lemma cInitial : Computable initial := by
  have s := cMul (cAdd (cZero.comp cBlock) (num 1)) (cAdd cBlock (num 1))
  exact cAdd (cPow (cAdd arg (num 2)) (cAdd arg (num 2))) ((cSum s).comp (cAdd arg (num 1)))

lemma cIter (hf : Computable f) (hg : Computable g) : Computable (fun n => f^[g n] n) := by
  have step : Computable₂ (fun (_ : ℕ) (p : ℕ × ℕ) => f p.2) :=
    hf.comp (Computable.snd.comp Computable.snd)
  apply (Computable.nat_rec hg Computable.id step).of_eq
  intro n
  generalize g n = k
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [iterate_succ_apply']
    exact congrArg f ih

lemma cJumps (hf : Computable f) (j : ℕ) : Computable (jump^[j] f) := by
  induction j with
  | zero => exact hf
  | succ j ih =>
    rw [iterate_succ_apply']
    exact cIter ih (cIter ih (num 99))

lemma exactAlgorithm (j : ℕ) : Computable (jump^[j] vojtaConst) :=
  cJumps (cJumps cInitial 7) j
end Algorithms

theorem rootPrice : Target :=
  ⟨first, second, baseInvariant, belowFive, exactAlgorithm, exactPrice⟩

end ResearchProofs.Projects.ABCForensicVojta
end
