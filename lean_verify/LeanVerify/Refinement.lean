import LeanVerify.Correctness
namespace LeanVerify
def fanuc_arm_controllerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fanuc_arm_controllerMint fanuc_arm_controllerInit 2 (2 * fanuc_arm_controllerUnitCostWei)).isSome = true := by decide
example : fanuc_arm_controllerMint { fanuc_arm_controllerInit with locked := 2 } 1 fanuc_arm_controllerUnitCostWei = none := by decide
example : fanuc_arm_controllerAcceptOwner fanuc_arm_controllerInit 0 = none := by decide
end LeanVerify
