import LeanVerify.Transitions
namespace LeanVerify
def microtip_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= microtip_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
