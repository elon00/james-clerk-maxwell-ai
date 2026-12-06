import LeanVerify.Correctness
namespace LeanVerify
def james_clerk_maxwell_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (james_clerk_maxwell_aiMint james_clerk_maxwell_aiInit 2 (2 * james_clerk_maxwell_aiUnitCostWei)).isSome = true := by decide
example : james_clerk_maxwell_aiMint { james_clerk_maxwell_aiInit with locked := 2 } 1 james_clerk_maxwell_aiUnitCostWei = none := by decide
example : james_clerk_maxwell_aiAcceptOwner james_clerk_maxwell_aiInit 0 = none := by decide
end LeanVerify
