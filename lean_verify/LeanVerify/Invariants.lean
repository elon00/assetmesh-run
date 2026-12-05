import LeanVerify.Transitions
namespace LeanVerify
def assetmesh_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetmesh_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
