import LeanVerify.Transitions
namespace LeanVerify
def tensorx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tensorx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
