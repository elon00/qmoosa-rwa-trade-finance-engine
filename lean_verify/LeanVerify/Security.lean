import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_trade_finance_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_trade_finance_engineMint st amt val = none := by
  simp [qmoosa_rwa_trade_finance_engineMint, hLock]

theorem qmoosa_rwa_trade_finance_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_trade_finance_engineUnitCostWei) : qmoosa_rwa_trade_finance_engineMint st amt val = none := by
  unfold qmoosa_rwa_trade_finance_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_trade_finance_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_trade_finance_engineAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_trade_finance_engineAcceptOwner]
end LeanVerify
