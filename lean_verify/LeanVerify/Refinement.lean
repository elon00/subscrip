import LeanVerify.Correctness
namespace LeanVerify
def subscripInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (subscripMint subscripInit 2 (2 * subscripUnitCostWei)).isSome = true := by decide
example : subscripMint { subscripInit with locked := 2 } 1 subscripUnitCostWei = none := by decide
example : subscripAcceptOwner subscripInit 0 = none := by decide
end LeanVerify
