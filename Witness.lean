import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
namespace Witness16

def rows : List Nat := [510,65025,32265,48645,7905,58193,52529,62737,15073,18750,24798,33630,49566,34222,5862,14570]
def vertices := List.range 16
def adj (i j : Nat) := (rows[i]!).testBit j
def structureOK := rows.length == 16 && vertices.all (fun i =>
  !adj i i && (vertices.filter (adj i)).length == 8 &&
  (adj i 0 || adj i 1) && vertices.all (fun j => adj i j == adj j i))
def twice (D : Nat) := vertices.all fun i =>
  let x := rows[i]! &&& D
  D.testBit i || (x &&& (x-1)) != 0

-- Include or skip the highest available bit. Reject branches too small.
def avoids : Nat → Nat → Nat → Bool
  | 0,k,D => if k == 0 then !twice D else true
  | n+1,k,D => if k == 0 then !twice D else if k > n+1 then true else
      avoids n (k-1) (D ||| (1 <<< n)) && avoids n k D

theorem structure_ok : structureOK = true := by decide +kernel
theorem five : twice 55 = true := by decide +kernel
theorem no_four : avoids 16 4 0 = true := by decide +kernel
#print axioms structure_ok
#print axioms five
#print axioms no_four
end Witness16
