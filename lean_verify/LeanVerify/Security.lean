import LeanVerify.Invariants
namespace LeanVerify
theorem john_hopfield_ai_curve_price_nonzero (supply : Nat) :
    john_hopfield_aiCurvePrice supply > 0 := by
  unfold john_hopfield_aiCurvePrice john_hopfield_aiInitialPrice
  omega

theorem john_hopfield_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : john_hopfield_aiDisburse st caller amt = none := by
  simp [john_hopfield_aiDisburse, hAuth]

theorem john_hopfield_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : john_hopfield_aiDisburse st caller amt = none := by
  unfold john_hopfield_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
