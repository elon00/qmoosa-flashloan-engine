import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_flashloan_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_flashloan_engineMint qmoosa_flashloan_engineInit 2 (2 * qmoosa_flashloan_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_flashloan_engineMint { qmoosa_flashloan_engineInit with locked := 2 } 1 qmoosa_flashloan_engineUnitCostWei = none := by decide
example : qmoosa_flashloan_engineAcceptOwner qmoosa_flashloan_engineInit 0 = none := by decide
end LeanVerify
