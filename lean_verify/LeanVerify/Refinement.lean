import LeanVerify.Correctness
namespace LeanVerify
def crypto_token_bridge_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crypto_token_bridge_runMint crypto_token_bridge_runInit 2 (2 * crypto_token_bridge_runUnitCostWei)).isSome = true := by decide
example : crypto_token_bridge_runMint { crypto_token_bridge_runInit with locked := 2 } 1 crypto_token_bridge_runUnitCostWei = none := by decide
example : crypto_token_bridge_runAcceptOwner crypto_token_bridge_runInit 0 = none := by decide
end LeanVerify
