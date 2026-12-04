import LeanVerify.Transitions
namespace LeanVerify
def eloxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eloxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
