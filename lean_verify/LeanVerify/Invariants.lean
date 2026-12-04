import LeanVerify.Transitions
namespace LeanVerify
def chadxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chadxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
