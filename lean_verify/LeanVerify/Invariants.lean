import LeanVerify.Transitions
namespace LeanVerify
def angola_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= angola_sovereign_aiQuotaCap
end LeanVerify
