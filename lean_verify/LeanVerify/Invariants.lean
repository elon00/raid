import LeanVerify.Transitions
namespace LeanVerify
def raidSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raidMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
