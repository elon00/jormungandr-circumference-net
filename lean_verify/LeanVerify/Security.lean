import LeanVerify.Invariants
namespace LeanVerify
theorem jormungandr_circumference_net_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jormungandr_circumference_netMint st amt val = none := by
  simp [jormungandr_circumference_netMint, hLock]

theorem jormungandr_circumference_net_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jormungandr_circumference_netUnitCostWei) : jormungandr_circumference_netMint st amt val = none := by
  unfold jormungandr_circumference_netMint
  simp [Nat.not_le_of_lt hUnder]

theorem jormungandr_circumference_net_zero_owner_rejected (st : ContractState) :
    jormungandr_circumference_netAcceptOwner st 0 = none := by
  simp [jormungandr_circumference_netAcceptOwner]
end LeanVerify
