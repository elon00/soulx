import LeanVerify.Transitions
namespace LeanVerify
def soulxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= soulxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
