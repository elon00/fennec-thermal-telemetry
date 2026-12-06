import LeanVerify.Transitions
namespace LeanVerify
def fennec_thermal_telemetrySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fennec_thermal_telemetryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
