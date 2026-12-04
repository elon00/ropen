import LeanVerify.Correctness
namespace LeanVerify
def ropenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ropenMint ropenInit 2 (2 * ropenUnitCostWei)).isSome = true := by decide
example : ropenMint { ropenInit with locked := 2 } 1 ropenUnitCostWei = none := by decide
example : ropenAcceptOwner ropenInit 0 = none := by decide
end LeanVerify
