import LeanVerify.Transitions
namespace LeanVerify
def futarch_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= futarch_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
