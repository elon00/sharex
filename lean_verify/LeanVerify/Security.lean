import LeanVerify.Invariants
namespace LeanVerify
theorem sharex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sharexMint st amt val = none := by
  simp [sharexMint, hLock]

theorem sharex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sharexUnitCostWei) : sharexMint st amt val = none := by
  unfold sharexMint
  simp [Nat.not_le_of_lt hUnder]

theorem sharex_zero_owner_rejected (st : ContractState) :
    sharexAcceptOwner st 0 = none := by
  simp [sharexAcceptOwner]
end LeanVerify
