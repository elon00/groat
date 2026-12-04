import LeanVerify.Transitions
namespace LeanVerify
def groatSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= groatMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
