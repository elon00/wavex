import LeanVerify.Transitions
namespace LeanVerify
def wavexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wavexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
