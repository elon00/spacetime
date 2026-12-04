import LeanVerify.Transitions
namespace LeanVerify
def spacetimeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spacetimeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
