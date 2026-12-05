import LeanVerify.Correctness
namespace LeanVerify
def wavexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wavexMint wavexInit 2 (2 * wavexUnitCostWei)).isSome = true := by decide
example : wavexMint { wavexInit with locked := 2 } 1 wavexUnitCostWei = none := by decide
example : wavexAcceptOwner wavexInit 0 = none := by decide
end LeanVerify
