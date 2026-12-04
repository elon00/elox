import LeanVerify.Correctness
namespace LeanVerify
def eloxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eloxMint eloxInit 2 (2 * eloxUnitCostWei)).isSome = true := by decide
example : eloxMint { eloxInit with locked := 2 } 1 eloxUnitCostWei = none := by decide
example : eloxAcceptOwner eloxInit 0 = none := by decide
end LeanVerify
