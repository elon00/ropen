import LeanVerify.Transitions
namespace LeanVerify
def ropenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ropenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
