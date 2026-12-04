import LeanVerify.Transitions
namespace LeanVerify
def subscripSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= subscripMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
