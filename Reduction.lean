import Std
namespace Reduction

-- Surviving degrees when there are two total dominators.
def survives (n d : Nat) : Bool :=
  let b := n-d-2
  decide (n ≤ 2*d ∧ d < n ∧ (n*d)%2 = 0 ∧ 2 ≤ b ∧
    n-3 ≤ b*(b-1) ∧ (2*d < n+2 ∨ n-3 ≤ (b-2)*(b-1)))

theorem smallCases : (List.range 17).all (fun n =>
  (List.range 17).all (fun d =>
    !(9 ≤ n && survives n d) ||
    [(12,6),(14,7),(15,8),(16,8)].contains (n,d))) = true := by decide +kernel

theorem cutCases (n t : Nat) (hn : n ≤ 15) (ht : 3 ≤ t)
    (violation : 2*t < n/2) : t = 3 ∧ (n = 14 ∨ n = 15) := by omega

-- u, v, w, z are residual counts before and after three choices.
theorem threeChoices (u v w z : Nat) (hu : u ≤ 12)
    (a : 6*u ≤ 12*(u-v)) (b : 6*v ≤ 11*(v-w))
    (c : 6*w ≤ 10*(w-z)) (hv : v ≤ u) (hw : w ≤ v) (hz : z ≤ w) :
    z = 0 := by omega
#print axioms smallCases
#print axioms cutCases
#print axioms threeChoices
end Reduction
