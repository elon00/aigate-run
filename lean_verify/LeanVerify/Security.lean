import LeanVerify.Invariants
namespace LeanVerify
theorem aigate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aigate_runMint st amt val = none := by
  simp [aigate_runMint, hLock]

theorem aigate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aigate_runUnitCostWei) : aigate_runMint st amt val = none := by
  unfold aigate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem aigate_run_zero_owner_rejected (st : ContractState) :
    aigate_runAcceptOwner st 0 = none := by
  simp [aigate_runAcceptOwner]
end LeanVerify
