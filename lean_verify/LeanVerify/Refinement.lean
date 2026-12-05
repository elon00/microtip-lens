import LeanVerify.Correctness
namespace LeanVerify
def microtip_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (microtip_lensMint microtip_lensInit 2 (2 * microtip_lensUnitCostWei)).isSome = true := by decide
example : microtip_lensMint { microtip_lensInit with locked := 2 } 1 microtip_lensUnitCostWei = none := by decide
example : microtip_lensAcceptOwner microtip_lensInit 0 = none := by decide
end LeanVerify
