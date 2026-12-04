import LeanVerify.Correctness
namespace LeanVerify
def truwInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (truwMint truwInit 2 (2 * truwUnitCostWei)).isSome = true := by decide
example : truwMint { truwInit with locked := 2 } 1 truwUnitCostWei = none := by decide
example : truwAcceptOwner truwInit 0 = none := by decide
end LeanVerify
