-- Grounded in qmoosa-rwa-trade-finance-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_trade_finance_engineUnitCostWei : Nat := 100000
def qmoosa_rwa_trade_finance_engineMaxCap : Nat := 10000
def qmoosa_rwa_trade_finance_engineDecimals : Nat := 18
inductive QmoosaRwaTradeFinanceEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
