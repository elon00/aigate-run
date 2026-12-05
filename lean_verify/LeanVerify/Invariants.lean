import LeanVerify.Transitions
namespace LeanVerify
def aigate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aigate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
