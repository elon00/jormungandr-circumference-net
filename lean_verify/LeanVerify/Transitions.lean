import LeanVerify.State
namespace LeanVerify
def jormungandr_circumference_netMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * jormungandr_circumference_netUnitCostWei then none
  else if st.totalSupply + amount > jormungandr_circumference_netMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def jormungandr_circumference_netAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
