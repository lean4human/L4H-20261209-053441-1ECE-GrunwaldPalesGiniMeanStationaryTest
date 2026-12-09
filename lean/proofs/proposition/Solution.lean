import Target
import D5.S3.ArithSums.GiniStationaryTest.Result

-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have quotientSet :
      ((fun z : ℝ × ℝ => z.1 / z.2) '' (Set.Ioi (0 : ℝ) ×ˢ Set.Ioi 0)) = Set.Ioi 0 := by
    ext y
    constructor
    · rintro ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩
      change 0 < a at ha
      change 0 < b at hb
      change 0 < a / b
      exact div_pos ha hb
    · intro hy
      exact ⟨(y, 1), ⟨hy, by norm_num⟩, by simp⟩
  have quotientInf :
      sInf ((fun z : ℝ × ℝ => z.1 / z.2) '' (Set.Ioi (0 : ℝ) ×ˢ Set.Ioi 0)) = 0 := by
    rw [quotientSet]
    exact csInf_Ioi
  have comparisonIff := h 3 le_rfl (Set.Ioi 0) Set.Subset.rfl isOpen_Ioi inferInstance
    ⟨1, by norm_num⟩ quotientInf 1 0 2 (-1)
  obtain ⟨stationary, failsComparison⟩ :=
    D5.S3.ArithSums.GiniStationaryTest.Result.counterexample_family 3 le_rfl
  exact failsComparison (comparisonIff.mpr stationary)
