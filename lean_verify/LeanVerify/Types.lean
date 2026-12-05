-- Grounded in crypto-token-bridge-run (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crypto_token_bridge_runUnitCostWei : Nat := 1
def crypto_token_bridge_runMaxCap : Nat := 10000
def crypto_token_bridge_runDecimals : Nat := 9
inductive CryptoTokenBridgeRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
