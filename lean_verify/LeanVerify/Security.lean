import LeanVerify.Invariants
namespace LeanVerify
theorem crypto_token_bridge_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crypto_token_bridge_runMint st amt val = none := by
  simp [crypto_token_bridge_runMint, hLock]

theorem crypto_token_bridge_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crypto_token_bridge_runUnitCostWei) : crypto_token_bridge_runMint st amt val = none := by
  unfold crypto_token_bridge_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem crypto_token_bridge_run_zero_owner_rejected (st : ContractState) :
    crypto_token_bridge_runAcceptOwner st 0 = none := by
  simp [crypto_token_bridge_runAcceptOwner]
end LeanVerify
