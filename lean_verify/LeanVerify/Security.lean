import LeanVerify.Invariants
namespace LeanVerify
theorem paul_berg_ai_curve_price_nonzero (supply : Nat) :
    paul_berg_aiCurvePrice supply > 0 := by
  unfold paul_berg_aiCurvePrice paul_berg_aiInitialPrice
  omega

theorem paul_berg_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : paul_berg_aiDisburse st caller amt = none := by
  simp [paul_berg_aiDisburse, hAuth]

theorem paul_berg_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : paul_berg_aiDisburse st caller amt = none := by
  unfold paul_berg_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
