-- Grounded in jormungandr-circumference-net (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def jormungandr_circumference_netUnitCostWei : Nat := 100000
def jormungandr_circumference_netMaxCap : Nat := 10000
def jormungandr_circumference_netDecimals : Nat := 18
inductive JormungandrCircumferenceNetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
