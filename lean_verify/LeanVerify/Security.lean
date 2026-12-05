import LeanVerify.Invariants
namespace LeanVerify
theorem assetmesh_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetmesh_runMint st amt val = none := by
  simp [assetmesh_runMint, hLock]

theorem assetmesh_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetmesh_runUnitCostWei) : assetmesh_runMint st amt val = none := by
  unfold assetmesh_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetmesh_run_zero_owner_rejected (st : ContractState) :
    assetmesh_runAcceptOwner st 0 = none := by
  simp [assetmesh_runAcceptOwner]
end LeanVerify
