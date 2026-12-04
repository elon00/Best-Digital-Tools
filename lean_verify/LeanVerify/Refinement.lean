import LeanVerify.Correctness
namespace LeanVerify
def best_digital_toolsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (best_digital_toolsMint best_digital_toolsInit 2 (2 * best_digital_toolsUnitCostWei)).isSome = true := by decide
example : best_digital_toolsMint { best_digital_toolsInit with locked := 2 } 1 best_digital_toolsUnitCostWei = none := by decide
example : best_digital_toolsAcceptOwner best_digital_toolsInit 0 = none := by decide
end LeanVerify
