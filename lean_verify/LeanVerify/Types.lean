-- Grounded in inflatx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inflatx_runUnitCostWei : Nat := 100000
def inflatx_runMaxCap : Nat := 10000
def inflatx_runDecimals : Nat := 18
inductive InflatxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
