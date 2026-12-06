-- Grounded in jews-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def jews_aiUnitCostWei : Nat := 1
def jews_aiMaxCap : Nat := 10000
def jews_aiDecimals : Nat := 9
inductive JewsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
