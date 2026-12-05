import LeanVerify.Transitions
namespace LeanVerify
def ciphersrch_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ciphersrch_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
