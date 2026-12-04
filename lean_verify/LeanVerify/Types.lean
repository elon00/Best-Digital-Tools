-- Grounded in Best-Digital-Tools (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def best_digital_toolsUnitCostWei : Nat := 100000
def best_digital_toolsMaxCap : Nat := 10000
def best_digital_toolsDecimals : Nat := 18
inductive BestDigitalToolsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
