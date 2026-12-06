-- Grounded in tensorx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tensorx_runUnitCostWei : Nat := 100000
def tensorx_runMaxCap : Nat := 10000
def tensorx_runDecimals : Nat := 18
inductive TensorxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
