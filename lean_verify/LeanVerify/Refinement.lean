import LeanVerify.Correctness
namespace LeanVerify
def assetmesh_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetmesh_runMint assetmesh_runInit 2 (2 * assetmesh_runUnitCostWei)).isSome = true := by decide
example : assetmesh_runMint { assetmesh_runInit with locked := 2 } 1 assetmesh_runUnitCostWei = none := by decide
example : assetmesh_runAcceptOwner assetmesh_runInit 0 = none := by decide
end LeanVerify
