import LeanVerify.Invariants
namespace LeanVerify
theorem patent_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : patentMint st amt val = none := by
  simp [patentMint, hLock]

theorem patent_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * patentUnitCostWei) : patentMint st amt val = none := by
  unfold patentMint
  simp [Nat.not_le_of_lt hUnder]

theorem patent_zero_owner_rejected (st : ContractState) :
    patentAcceptOwner st 0 = none := by
  simp [patentAcceptOwner]
end LeanVerify
