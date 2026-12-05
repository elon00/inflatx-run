import LeanVerify.Invariants
namespace LeanVerify
theorem inflatx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inflatx_runMint st amt val = none := by
  simp [inflatx_runMint, hLock]

theorem inflatx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inflatx_runUnitCostWei) : inflatx_runMint st amt val = none := by
  unfold inflatx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem inflatx_run_zero_owner_rejected (st : ContractState) :
    inflatx_runAcceptOwner st 0 = none := by
  simp [inflatx_runAcceptOwner]
end LeanVerify
