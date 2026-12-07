import LeanVerify.Security
namespace LeanVerify
theorem fanuc_arm_controller_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fanuc_arm_controllerMint st amt val = some st') :
    st'.totalSupply <= fanuc_arm_controllerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fanuc_arm_controllerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem fanuc_arm_controller_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fanuc_arm_controllerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fanuc_arm_controllerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
