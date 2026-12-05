-- Grounded in bufferx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bufferx_kitUnitCostWei : Nat := 100000
def bufferx_kitMaxCap : Nat := 10000
def bufferx_kitDecimals : Nat := 18
inductive BufferxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
