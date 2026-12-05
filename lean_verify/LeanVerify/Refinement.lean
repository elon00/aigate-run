import LeanVerify.Correctness
namespace LeanVerify
def aigate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aigate_runMint aigate_runInit 2 (2 * aigate_runUnitCostWei)).isSome = true := by decide
example : aigate_runMint { aigate_runInit with locked := 2 } 1 aigate_runUnitCostWei = none := by decide
example : aigate_runAcceptOwner aigate_runInit 0 = none := by decide
end LeanVerify
