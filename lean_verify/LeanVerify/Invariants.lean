import LeanVerify.Transitions
namespace LeanVerify
def truwSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= truwMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
