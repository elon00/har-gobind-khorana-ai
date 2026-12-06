import LeanVerify.Invariants
namespace LeanVerify
theorem har_gobind_khorana_ai_curve_price_nonzero (supply : Nat) :
    har_gobind_khorana_aiCurvePrice supply > 0 := by
  unfold har_gobind_khorana_aiCurvePrice har_gobind_khorana_aiInitialPrice
  omega

theorem har_gobind_khorana_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : har_gobind_khorana_aiDisburse st caller amt = none := by
  simp [har_gobind_khorana_aiDisburse, hAuth]

theorem har_gobind_khorana_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : har_gobind_khorana_aiDisburse st caller amt = none := by
  unfold har_gobind_khorana_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
