import LeanVerify.Invariants
namespace LeanVerify
theorem charles_babbage_ai_curve_price_nonzero (supply : Nat) :
    charles_babbage_aiCurvePrice supply > 0 := by
  unfold charles_babbage_aiCurvePrice charles_babbage_aiInitialPrice
  omega

theorem charles_babbage_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : charles_babbage_aiDisburse st caller amt = none := by
  simp [charles_babbage_aiDisburse, hAuth]

theorem charles_babbage_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : charles_babbage_aiDisburse st caller amt = none := by
  unfold charles_babbage_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
