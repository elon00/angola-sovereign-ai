import LeanVerify.Invariants
namespace LeanVerify
theorem angola_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : angola_sovereign_aiExecute st n c sig = none := by
  simp [angola_sovereign_aiExecute, hP]

theorem angola_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    angola_sovereign_aiExecute st n c false = none := by
  simp [angola_sovereign_aiExecute]

theorem angola_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : angola_sovereign_aiExecute st n c sig = none := by
  unfold angola_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
