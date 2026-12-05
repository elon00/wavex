import LeanVerify.Invariants
namespace LeanVerify
theorem wavex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wavexMint st amt val = none := by
  simp [wavexMint, hLock]

theorem wavex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wavexUnitCostWei) : wavexMint st amt val = none := by
  unfold wavexMint
  simp [Nat.not_le_of_lt hUnder]

theorem wavex_zero_owner_rejected (st : ContractState) :
    wavexAcceptOwner st 0 = none := by
  simp [wavexAcceptOwner]
end LeanVerify
