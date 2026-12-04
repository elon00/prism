import LeanVerify.Transitions
namespace LeanVerify
def prismSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prismMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
