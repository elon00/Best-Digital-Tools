import LeanVerify.Transitions
namespace LeanVerify
def best_digital_toolsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= best_digital_toolsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
