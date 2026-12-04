import LeanVerify.Invariants
namespace LeanVerify
theorem best_digital_tools_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : best_digital_toolsMint st amt val = none := by
  simp [best_digital_toolsMint, hLock]

theorem best_digital_tools_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * best_digital_toolsUnitCostWei) : best_digital_toolsMint st amt val = none := by
  unfold best_digital_toolsMint
  simp [Nat.not_le_of_lt hUnder]

theorem best_digital_tools_zero_owner_rejected (st : ContractState) :
    best_digital_toolsAcceptOwner st 0 = none := by
  simp [best_digital_toolsAcceptOwner]
end LeanVerify
