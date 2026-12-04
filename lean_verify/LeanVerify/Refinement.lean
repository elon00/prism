import LeanVerify.Correctness
namespace LeanVerify
def prismInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prismMint prismInit 2 (2 * prismUnitCostWei)).isSome = true := by decide
example : prismMint { prismInit with locked := 2 } 1 prismUnitCostWei = none := by decide
example : prismAcceptOwner prismInit 0 = none := by decide
end LeanVerify
