import LeanVerify.Invariants
namespace LeanVerify
theorem chadx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chadxMint st amt val = none := by
  simp [chadxMint, hLock]

theorem chadx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chadxUnitCostWei) : chadxMint st amt val = none := by
  unfold chadxMint
  simp [Nat.not_le_of_lt hUnder]

theorem chadx_zero_owner_rejected (st : ContractState) :
    chadxAcceptOwner st 0 = none := by
  simp [chadxAcceptOwner]
end LeanVerify
