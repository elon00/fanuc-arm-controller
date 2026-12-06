import LeanVerify.Invariants
namespace LeanVerify
theorem fanuc_arm_controller_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fanuc_arm_controllerMint st amt val = none := by
  simp [fanuc_arm_controllerMint, hLock]

theorem fanuc_arm_controller_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fanuc_arm_controllerUnitCostWei) : fanuc_arm_controllerMint st amt val = none := by
  unfold fanuc_arm_controllerMint
  simp [Nat.not_le_of_lt hUnder]

theorem fanuc_arm_controller_zero_owner_rejected (st : ContractState) :
    fanuc_arm_controllerAcceptOwner st 0 = none := by
  simp [fanuc_arm_controllerAcceptOwner]
end LeanVerify
