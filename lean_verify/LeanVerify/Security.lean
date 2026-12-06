import LeanVerify.Invariants
namespace LeanVerify
theorem zkbridge_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkbridge_kitMint st amt val = none := by
  simp [zkbridge_kitMint, hLock]

theorem zkbridge_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkbridge_kitUnitCostWei) : zkbridge_kitMint st amt val = none := by
  unfold zkbridge_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkbridge_kit_zero_owner_rejected (st : ContractState) :
    zkbridge_kitAcceptOwner st 0 = none := by
  simp [zkbridge_kitAcceptOwner]
end LeanVerify
