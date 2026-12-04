import LeanVerify.Correctness
namespace LeanVerify
def nodexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nodexMint nodexInit 2 (2 * nodexUnitCostWei)).isSome = true := by decide
example : nodexMint { nodexInit with locked := 2 } 1 nodexUnitCostWei = none := by decide
example : nodexAcceptOwner nodexInit 0 = none := by decide
end LeanVerify
