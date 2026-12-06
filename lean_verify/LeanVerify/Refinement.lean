import LeanVerify.Correctness
namespace LeanVerify
def tensorx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tensorx_runMint tensorx_runInit 2 (2 * tensorx_runUnitCostWei)).isSome = true := by decide
example : tensorx_runMint { tensorx_runInit with locked := 2 } 1 tensorx_runUnitCostWei = none := by decide
example : tensorx_runAcceptOwner tensorx_runInit 0 = none := by decide
end LeanVerify
