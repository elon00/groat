import LeanVerify.Invariants
namespace LeanVerify
theorem groat_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : groatMint st amt val = none := by
  simp [groatMint, hLock]

theorem groat_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * groatUnitCostWei) : groatMint st amt val = none := by
  unfold groatMint
  simp [Nat.not_le_of_lt hUnder]

theorem groat_zero_owner_rejected (st : ContractState) :
    groatAcceptOwner st 0 = none := by
  simp [groatAcceptOwner]
end LeanVerify
