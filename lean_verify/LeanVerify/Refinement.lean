import LeanVerify.Correctness
namespace LeanVerify
def futarch_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (futarch_kitMint futarch_kitInit 2 (2 * futarch_kitUnitCostWei)).isSome = true := by decide
example : futarch_kitMint { futarch_kitInit with locked := 2 } 1 futarch_kitUnitCostWei = none := by decide
example : futarch_kitAcceptOwner futarch_kitInit 0 = none := by decide
end LeanVerify
