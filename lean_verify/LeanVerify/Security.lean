import LeanVerify.Invariants
namespace LeanVerify
theorem nodex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nodexMint st amt val = none := by
  simp [nodexMint, hLock]

theorem nodex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nodexUnitCostWei) : nodexMint st amt val = none := by
  unfold nodexMint
  simp [Nat.not_le_of_lt hUnder]

theorem nodex_zero_owner_rejected (st : ContractState) :
    nodexAcceptOwner st 0 = none := by
  simp [nodexAcceptOwner]
end LeanVerify
