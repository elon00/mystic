import LeanVerify.Transitions
namespace LeanVerify
def mysticSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mysticMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
