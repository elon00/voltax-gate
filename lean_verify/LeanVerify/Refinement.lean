import LeanVerify.Correctness
namespace LeanVerify
def voltax_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voltax_gateMint voltax_gateInit 2 (2 * voltax_gateUnitCostWei)).isSome = true := by decide
example : voltax_gateMint { voltax_gateInit with locked := 2 } 1 voltax_gateUnitCostWei = none := by decide
example : voltax_gateAcceptOwner voltax_gateInit 0 = none := by decide
end LeanVerify
