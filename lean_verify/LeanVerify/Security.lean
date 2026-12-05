import LeanVerify.Invariants
namespace LeanVerify
theorem humanity_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : humanity_kitMint st amt val = none := by
  simp [humanity_kitMint, hLock]

theorem humanity_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * humanity_kitUnitCostWei) : humanity_kitMint st amt val = none := by
  unfold humanity_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem humanity_kit_zero_owner_rejected (st : ContractState) :
    humanity_kitAcceptOwner st 0 = none := by
  simp [humanity_kitAcceptOwner]
end LeanVerify
