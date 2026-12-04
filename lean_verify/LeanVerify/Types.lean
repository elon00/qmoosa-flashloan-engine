-- Grounded in qmoosa-flashloan-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_flashloan_engineUnitCostWei : Nat := 100000
def qmoosa_flashloan_engineMaxCap : Nat := 10000
def qmoosa_flashloan_engineDecimals : Nat := 18
inductive QmoosaFlashloanEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
