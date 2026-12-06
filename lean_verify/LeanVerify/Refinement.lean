import LeanVerify.Correctness
namespace LeanVerify
def zkbridge_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkbridge_kitMint zkbridge_kitInit 2 (2 * zkbridge_kitUnitCostWei)).isSome = true := by decide
example : zkbridge_kitMint { zkbridge_kitInit with locked := 2 } 1 zkbridge_kitUnitCostWei = none := by decide
example : zkbridge_kitAcceptOwner zkbridge_kitInit 0 = none := by decide
end LeanVerify
