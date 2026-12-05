import LeanVerify.Transitions
namespace LeanVerify
def lexicon_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lexicon_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
