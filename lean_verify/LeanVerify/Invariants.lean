import LeanVerify.Transitions
namespace LeanVerify
def zkbridge_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkbridge_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
