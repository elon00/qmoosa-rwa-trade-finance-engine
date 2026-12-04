import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_rwa_trade_finance_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_rwa_trade_finance_engineMint qmoosa_rwa_trade_finance_engineInit 2 (2 * qmoosa_rwa_trade_finance_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_rwa_trade_finance_engineMint { qmoosa_rwa_trade_finance_engineInit with locked := 2 } 1 qmoosa_rwa_trade_finance_engineUnitCostWei = none := by decide
example : qmoosa_rwa_trade_finance_engineAcceptOwner qmoosa_rwa_trade_finance_engineInit 0 = none := by decide
end LeanVerify
