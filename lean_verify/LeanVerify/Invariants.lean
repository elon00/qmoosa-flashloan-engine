import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_flashloan_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_flashloan_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
