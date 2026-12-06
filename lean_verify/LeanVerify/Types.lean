-- Grounded in james-clerk-maxwell-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def james_clerk_maxwell_aiUnitCostWei : Nat := 1
def james_clerk_maxwell_aiMaxCap : Nat := 10000
def james_clerk_maxwell_aiDecimals : Nat := 9
inductive JamesClerkMaxwellAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
