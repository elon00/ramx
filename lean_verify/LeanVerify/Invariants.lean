import LeanVerify.Transitions
namespace LeanVerify
def ramxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ramxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
