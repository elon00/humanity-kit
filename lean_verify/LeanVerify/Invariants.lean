import LeanVerify.Transitions
namespace LeanVerify
def humanity_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= humanity_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
