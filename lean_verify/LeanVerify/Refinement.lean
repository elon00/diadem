import LeanVerify.Correctness
namespace LeanVerify
def diademInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diademMint diademInit 2 (2 * diademUnitCostWei)).isSome = true := by decide
example : diademMint { diademInit with locked := 2 } 1 diademUnitCostWei = none := by decide
example : diademAcceptOwner diademInit 0 = none := by decide
end LeanVerify
