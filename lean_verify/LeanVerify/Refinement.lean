import LeanVerify.Correctness
namespace LeanVerify
def patentInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (patentMint patentInit 2 (2 * patentUnitCostWei)).isSome = true := by decide
example : patentMint { patentInit with locked := 2 } 1 patentUnitCostWei = none := by decide
example : patentAcceptOwner patentInit 0 = none := by decide
end LeanVerify
