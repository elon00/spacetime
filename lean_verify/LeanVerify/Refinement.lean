import LeanVerify.Correctness
namespace LeanVerify
def spacetimeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spacetimeMint spacetimeInit 2 (2 * spacetimeUnitCostWei)).isSome = true := by decide
example : spacetimeMint { spacetimeInit with locked := 2 } 1 spacetimeUnitCostWei = none := by decide
example : spacetimeAcceptOwner spacetimeInit 0 = none := by decide
end LeanVerify
