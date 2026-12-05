import LeanVerify.Invariants
namespace LeanVerify
theorem ciphersrch_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ciphersrch_runMint st amt val = none := by
  simp [ciphersrch_runMint, hLock]

theorem ciphersrch_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ciphersrch_runUnitCostWei) : ciphersrch_runMint st amt val = none := by
  unfold ciphersrch_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem ciphersrch_run_zero_owner_rejected (st : ContractState) :
    ciphersrch_runAcceptOwner st 0 = none := by
  simp [ciphersrch_runAcceptOwner]
end LeanVerify
