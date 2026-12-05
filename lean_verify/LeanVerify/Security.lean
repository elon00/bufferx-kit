import LeanVerify.Invariants
namespace LeanVerify
theorem bufferx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bufferx_kitMint st amt val = none := by
  simp [bufferx_kitMint, hLock]

theorem bufferx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bufferx_kitUnitCostWei) : bufferx_kitMint st amt val = none := by
  unfold bufferx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem bufferx_kit_zero_owner_rejected (st : ContractState) :
    bufferx_kitAcceptOwner st 0 = none := by
  simp [bufferx_kitAcceptOwner]
end LeanVerify
