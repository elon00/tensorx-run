import LeanVerify.Invariants
namespace LeanVerify
theorem tensorx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tensorx_runMint st amt val = none := by
  simp [tensorx_runMint, hLock]

theorem tensorx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tensorx_runUnitCostWei) : tensorx_runMint st amt val = none := by
  unfold tensorx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem tensorx_run_zero_owner_rejected (st : ContractState) :
    tensorx_runAcceptOwner st 0 = none := by
  simp [tensorx_runAcceptOwner]
end LeanVerify
