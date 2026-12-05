import LeanVerify.Invariants
namespace LeanVerify
theorem futarch_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : futarch_kitMint st amt val = none := by
  simp [futarch_kitMint, hLock]

theorem futarch_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * futarch_kitUnitCostWei) : futarch_kitMint st amt val = none := by
  unfold futarch_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem futarch_kit_zero_owner_rejected (st : ContractState) :
    futarch_kitAcceptOwner st 0 = none := by
  simp [futarch_kitAcceptOwner]
end LeanVerify
