import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.GroupTheory.Index
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.NormNum

private theorem exp_bound (k : ℕ) : k + 1 ≤ 2^k ∧ (2^k ≤ k+1 → k ≤ 1) := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [pow_succ]
    omega

theorem paired_lower {V W : Type} [AddGroup V] [AddGroup W] [Finite V] [Finite W]
    (m : ℕ) (hm : 3 ≤ m) (S T : Finset V) (f : V →+ W)
    (hv : Nat.card V = 2^m) (hw : Nat.card W = 2^S.card)
    (zeroForced : ∀ x, f x = 0 → x ≠ 0 → x ∈ T)
    (unitForced : T.card < S.card →
      ∃ y : W, y ≠ 0 ∧ ∀ x, f x = y → x ∈ T) :
    m < S.card + T.card := by
  classical
  by_contra! small
  let K := (insert (0 : V) T)
  have inc : ∀ x : f.ker, (x : V) ∈ K := by
    intro x
    by_cases h : (x : V) = 0
    · simp [K,h]
    exact Finset.mem_insert_of_mem (zeroForced x x.property h)
  let i : f.ker → K := fun x => ⟨x,inc x⟩
  have inj : Function.Injective i := fun _ _ e => Subtype.ext (congrArg (fun t : K => (t : V)) e)
  have ck : Nat.card K = K.card := by simp [Nat.card_eq_fintype_card]
  have bound := Nat.card_le_card_of_injective i inj
  rw [ck] at bound
  have size : K.card ≤ T.card + 1 := Finset.card_insert_le _ _
  have prod := AddSubgroup.card_ker_mul_card_range f
  rw [hv] at prod
  let j : f.range → W := Subtype.val
  have jr : Function.Injective j := Subtype.val_injective
  have ran := Nat.card_le_card_of_injective j jr
  rw [hw] at ran
  let k := m - S.card
  have he : 2^m = 2^k * 2^S.card := by
    rw [← pow_add, show k + S.card = m by unfold k; omega]
  have hk : 2^k ≤ Nat.card f.ker := by
    apply Nat.le_of_mul_le_mul_right _ (show 0 < 2^S.card by exact pow_pos (by decide) _)
    rw [← he, ← prod]
    exact Nat.mul_le_mul_left _ ran
  have tk : T.card ≤ k := by unfold k; omega
  have ek := exp_bound k
  have kl := ek.2 (by omega)
  have eqk : Nat.card f.ker = 2^k := by omega
  have eqr : Nat.card f.range = Nat.card W := by
    rw [he,eqk] at prod
    rw [hw]
    exact Nat.eq_of_mul_eq_mul_left (pow_pos (by decide) _) prod
  obtain ⟨y,hy,force⟩ := unitForced (by unfold k at kl; omega)
  obtain ⟨z,hz⟩ := ((Nat.bijective_iff_injective_and_card j).mpr ⟨jr,eqr⟩).2 y
  obtain ⟨x,hx⟩ := z.property
  have xy : f x = y := hx.trans hz
  have eqi : Nat.card f.ker = Nat.card K := by omega
  obtain ⟨u,hu⟩ := ((Nat.bijective_iff_injective_and_card i).mpr ⟨inj,eqi⟩).2
    ⟨x,Finset.mem_insert_of_mem (force x xy)⟩
  have ux : (u : V) = x := congrArg Subtype.val hu
  exact hy (xy.symm.trans (ux ▸ (show f (u : V) = 0 from u.property)))

#print axioms paired_lower

-- After r strict halvings, an initial residual below 2^(r+1)-1 vanishes.
theorem greedy_stop (u : ℕ → ℕ) (r : ℕ)
    (init : u 0 + 1 < 2^(r+1))
    (step : ∀ i < r, u (i+1) = 0 ∨ 2 * u (i+1) < u i) : u r = 0 := by
  induction r generalizing u with
  | zero => norm_num at init; omega
  | succ r ih =>
    apply ih (fun i => u (i+1))
    · change u 1 + 1 < 2^(r+1)
      have h := step 0 (by omega)
      rw [pow_succ] at init
      have pos : 1 < (2:ℕ)^(r+1) := by
        rw [pow_succ]
        have : 0 < (2:ℕ)^r := pow_pos (by decide) _
        omega
      simp only [Nat.zero_add] at h
      omega
    · intro i hi
      exact step (i+1) (by omega)

#print axioms greedy_stop

theorem both_hubs_lower {V W : Type} [AddGroup V] [AddGroup W] [Finite V] [Finite W]
    (m : ℕ) (S T : Finset V) (f : V →+ W)
    (hv : Nat.card V = 2^m) (hw : Nat.card W = 2^S.card)
    (zeroForced : ∀ x, f x = 0 → x ≠ 0 → x ∈ T)
    : m ≤ S.card + T.card := by
  classical
  by_contra! small
  let K := (insert (0 : V) T)
  have inc : ∀ x : f.ker, (x : V) ∈ K := by
    intro x
    by_cases h : (x : V) = 0
    · simp [K,h]
    exact Finset.mem_insert_of_mem (zeroForced x x.property h)
  let i : f.ker → K := fun x => ⟨x,inc x⟩
  have inj : Function.Injective i := fun _ _ e => Subtype.ext (congrArg (fun t : K => (t : V)) e)
  have ck : Nat.card K = K.card := by simp [Nat.card_eq_fintype_card]
  have bound := Nat.card_le_card_of_injective i inj
  rw [ck] at bound
  have size : K.card ≤ T.card + 1 := Finset.card_insert_le _ _
  have prod := AddSubgroup.card_ker_mul_card_range f
  rw [hv] at prod
  let j : f.range → W := Subtype.val
  have jr : Function.Injective j := Subtype.val_injective
  have ran := Nat.card_le_card_of_injective j jr
  rw [hw] at ran
  let k := m - S.card
  have he : 2^m = 2^k * 2^S.card := by
    rw [← pow_add, show k + S.card = m by unfold k; omega]
  have hk : 2^k ≤ Nat.card f.ker := by
    apply Nat.le_of_mul_le_mul_right _ (show 0 < 2^S.card by exact pow_pos (by decide) _)
    rw [← he, ← prod]
    exact Nat.mul_le_mul_left _ ran
  have tk : T.card ≤ k := by unfold k; omega
  have ek := exp_bound k
  unfold k at ek tk hk
  omega

#print axioms both_hubs_lower

-- Clearing denominators in the two union-bound terms.
theorem circuit_budget (m : ℕ) (hm : 8 ≤ m) :
    5 * (m+1) * m < 3 * 2^(m-1) ∧ 5 * (m+1) < (m-1)^2 := by
  induction m, hm using Nat.le_induction with
  | base => decide
  | succ m hm ih =>
    have h : 2^(m+1-1) = 2 * 2^(m-1) := by
      rw [show m+1-1 = m-1+1 by omega, pow_succ, Nat.mul_comm]
    rw [h]
    obtain ⟨a,b⟩ := ih
    constructor
    · nlinarith
    · rw [Nat.add_sub_cancel]
      have e : m = m-1+1 := by omega
      nlinarith [congrArg (fun x : ℕ => x^2) e]

#print axioms circuit_budget
