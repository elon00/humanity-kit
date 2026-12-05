import LeanVerify.Correctness
namespace LeanVerify
def humanity_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (humanity_kitMint humanity_kitInit 2 (2 * humanity_kitUnitCostWei)).isSome = true := by decide
example : humanity_kitMint { humanity_kitInit with locked := 2 } 1 humanity_kitUnitCostWei = none := by decide
example : humanity_kitAcceptOwner humanity_kitInit 0 = none := by decide
end LeanVerify
