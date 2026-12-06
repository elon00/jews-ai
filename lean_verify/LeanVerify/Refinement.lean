import LeanVerify.Correctness
namespace LeanVerify
def jews_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jews_aiMint jews_aiInit 2 (2 * jews_aiUnitCostWei)).isSome = true := by decide
example : jews_aiMint { jews_aiInit with locked := 2 } 1 jews_aiUnitCostWei = none := by decide
example : jews_aiAcceptOwner jews_aiInit 0 = none := by decide
end LeanVerify
