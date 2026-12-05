import LeanVerify.Correctness
namespace LeanVerify
def ciphersrch_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ciphersrch_runMint ciphersrch_runInit 2 (2 * ciphersrch_runUnitCostWei)).isSome = true := by decide
example : ciphersrch_runMint { ciphersrch_runInit with locked := 2 } 1 ciphersrch_runUnitCostWei = none := by decide
example : ciphersrch_runAcceptOwner ciphersrch_runInit 0 = none := by decide
end LeanVerify
