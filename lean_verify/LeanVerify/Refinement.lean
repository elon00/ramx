import LeanVerify.Correctness
namespace LeanVerify
def ramxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ramxMint ramxInit 2 (2 * ramxUnitCostWei)).isSome = true := by decide
example : ramxMint { ramxInit with locked := 2 } 1 ramxUnitCostWei = none := by decide
example : ramxAcceptOwner ramxInit 0 = none := by decide
end LeanVerify
