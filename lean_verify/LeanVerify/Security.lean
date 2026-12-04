import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_flashloan_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_flashloan_engineMint st amt val = none := by
  simp [qmoosa_flashloan_engineMint, hLock]

theorem qmoosa_flashloan_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_flashloan_engineUnitCostWei) : qmoosa_flashloan_engineMint st amt val = none := by
  unfold qmoosa_flashloan_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_flashloan_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_flashloan_engineAcceptOwner st 0 = none := by
  simp [qmoosa_flashloan_engineAcceptOwner]
end LeanVerify
