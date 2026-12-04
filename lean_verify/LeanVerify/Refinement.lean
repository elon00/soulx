import LeanVerify.Correctness
namespace LeanVerify
def soulxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (soulxMint soulxInit 2 (2 * soulxUnitCostWei)).isSome = true := by decide
example : soulxMint { soulxInit with locked := 2 } 1 soulxUnitCostWei = none := by decide
example : soulxAcceptOwner soulxInit 0 = none := by decide
end LeanVerify
