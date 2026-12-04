import LeanVerify.Transitions
namespace LeanVerify
def diademSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diademMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
