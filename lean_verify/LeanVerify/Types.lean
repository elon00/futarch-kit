-- Grounded in futarch-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def futarch_kitUnitCostWei : Nat := 100000
def futarch_kitMaxCap : Nat := 10000
def futarch_kitDecimals : Nat := 18
inductive FutarchKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
