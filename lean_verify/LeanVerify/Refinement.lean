import LeanVerify.Correctness
namespace LeanVerify
def sharexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sharexMint sharexInit 2 (2 * sharexUnitCostWei)).isSome = true := by decide
example : sharexMint { sharexInit with locked := 2 } 1 sharexUnitCostWei = none := by decide
example : sharexAcceptOwner sharexInit 0 = none := by decide
end LeanVerify
