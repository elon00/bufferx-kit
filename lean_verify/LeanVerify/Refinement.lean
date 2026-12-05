import LeanVerify.Correctness
namespace LeanVerify
def bufferx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bufferx_kitMint bufferx_kitInit 2 (2 * bufferx_kitUnitCostWei)).isSome = true := by decide
example : bufferx_kitMint { bufferx_kitInit with locked := 2 } 1 bufferx_kitUnitCostWei = none := by decide
example : bufferx_kitAcceptOwner bufferx_kitInit 0 = none := by decide
end LeanVerify
