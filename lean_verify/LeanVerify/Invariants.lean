import LeanVerify.Transitions
namespace LeanVerify
def fanuc_arm_controllerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fanuc_arm_controllerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
