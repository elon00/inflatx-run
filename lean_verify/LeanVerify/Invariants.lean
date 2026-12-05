import LeanVerify.Transitions
namespace LeanVerify
def inflatx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inflatx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
