import Target
import Erdos394.HallDisproof

open Filter
open scoped Asymptotics Topology

private theorem logScale_isLittleO {a b : ℝ} (hab : a < b) :
    (fun x : ℝ ↦ x ^ 2 / (Real.log x) ^ b) =o[atTop]
      (fun x : ℝ ↦ x ^ 2 / (Real.log x) ^ a) := by
  refine Asymptotics.isLittleO_of_tendsto' ?_ ?_
  · filter_upwards [eventually_gt_atTop (1 : ℝ)] with x hx
    have hx0 : 0 < x := zero_lt_one.trans hx
    have hlog : 0 < Real.log x := Real.log_pos hx
    exact fun hz => ((div_pos (pow_pos hx0 2) (Real.rpow_pos_of_pos hlog a)).ne' hz).elim
  · have hlim : Tendsto (fun x : ℝ ↦ (Real.log x) ^ (-(b - a))) atTop (𝓝 0) :=
      (_root_.tendsto_rpow_neg_atTop (sub_pos.mpr hab)).comp Real.tendsto_log_atTop
    refine hlim.congr' ?_
    filter_upwards [eventually_gt_atTop (1 : ℝ)] with x hx
    have hx0 : 0 < x := zero_lt_one.trans hx
    have hx2 : x ^ (2 : ℕ) ≠ 0 := (pow_pos hx0 2).ne'
    have hlog : 0 < Real.log x := Real.log_pos hx
    have ha : (Real.log x) ^ a ≠ 0 := (Real.rpow_pos_of_pos hlog a).ne'
    have hb : (Real.log x) ^ b ≠ 0 := (Real.rpow_pos_of_pos hlog b).ne'
    change (Real.log x) ^ (-(b - a)) =
      (x ^ 2 / (Real.log x) ^ b) / (x ^ 2 / (Real.log x) ^ a)
    rw [show -(b - a) = a - b by ring, Real.rpow_sub hlog a b]
    field_simp [hx2, ha, hb] <;> ring

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  refine Erdos394HallDisproof.not_hall_conjecture ?_
  intro a ha
  let b := (a + Real.log 2) / 2
  have hab : a < b := by
    dsimp only [b]
    linarith
  have hb : b < Real.log 2 := by
    dsimp only [b]
    linarith
  change erdos394Sum 2 =o[atTop] (fun x : ℝ ↦ x ^ 2 / (Real.log x) ^ a)
  exact (h b hb).trans_isLittleO (logScale_isLittleO hab)
