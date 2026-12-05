-- Grounded in assetmesh-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetmesh_runUnitCostWei : Nat := 100000
def assetmesh_runMaxCap : Nat := 10000
def assetmesh_runDecimals : Nat := 18
inductive AssetmeshRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
