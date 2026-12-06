import LeanVerify.Transitions
namespace LeanVerify
def james_clerk_maxwell_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= james_clerk_maxwell_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
