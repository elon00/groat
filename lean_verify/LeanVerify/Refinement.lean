import LeanVerify.Correctness
namespace LeanVerify
def groatInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (groatMint groatInit 2 (2 * groatUnitCostWei)).isSome = true := by decide
example : groatMint { groatInit with locked := 2 } 1 groatUnitCostWei = none := by decide
example : groatAcceptOwner groatInit 0 = none := by decide
end LeanVerify
