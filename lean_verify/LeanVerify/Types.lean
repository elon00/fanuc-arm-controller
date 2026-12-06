-- Grounded in fanuc-arm-controller (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fanuc_arm_controllerUnitCostWei : Nat := 100000
def fanuc_arm_controllerMaxCap : Nat := 10000
def fanuc_arm_controllerDecimals : Nat := 18
inductive FanucArmControllerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
