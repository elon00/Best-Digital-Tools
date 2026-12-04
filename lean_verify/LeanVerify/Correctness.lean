import LeanVerify.Security
namespace LeanVerify
theorem best_digital_tools_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : best_digital_toolsMint st amt val = some st') :
    st'.totalSupply <= best_digital_toolsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold best_digital_toolsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem best_digital_tools_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : best_digital_toolsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold best_digital_toolsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
