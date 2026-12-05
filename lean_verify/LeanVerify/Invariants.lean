import LeanVerify.Transitions
namespace LeanVerify
def jews_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jews_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
