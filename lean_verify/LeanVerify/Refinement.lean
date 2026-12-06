import LeanVerify.Correctness
namespace LeanVerify
def jormungandr_circumference_netInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jormungandr_circumference_netMint jormungandr_circumference_netInit 2 (2 * jormungandr_circumference_netUnitCostWei)).isSome = true := by decide
example : jormungandr_circumference_netMint { jormungandr_circumference_netInit with locked := 2 } 1 jormungandr_circumference_netUnitCostWei = none := by decide
example : jormungandr_circumference_netAcceptOwner jormungandr_circumference_netInit 0 = none := by decide
end LeanVerify
