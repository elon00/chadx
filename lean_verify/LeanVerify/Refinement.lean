import LeanVerify.Correctness
namespace LeanVerify
def chadxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chadxMint chadxInit 2 (2 * chadxUnitCostWei)).isSome = true := by decide
example : chadxMint { chadxInit with locked := 2 } 1 chadxUnitCostWei = none := by decide
example : chadxAcceptOwner chadxInit 0 = none := by decide
end LeanVerify
