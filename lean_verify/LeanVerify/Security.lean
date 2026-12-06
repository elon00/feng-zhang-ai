import LeanVerify.Invariants
namespace LeanVerify
theorem feng_zhang_ai_curve_price_nonzero (supply : Nat) :
    feng_zhang_aiCurvePrice supply > 0 := by
  unfold feng_zhang_aiCurvePrice feng_zhang_aiInitialPrice
  omega

theorem feng_zhang_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : feng_zhang_aiDisburse st caller amt = none := by
  simp [feng_zhang_aiDisburse, hAuth]

theorem feng_zhang_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : feng_zhang_aiDisburse st caller amt = none := by
  unfold feng_zhang_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
