import LeanVerify.Transitions
namespace LeanVerify
def jormungandr_circumference_netSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jormungandr_circumference_netMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
