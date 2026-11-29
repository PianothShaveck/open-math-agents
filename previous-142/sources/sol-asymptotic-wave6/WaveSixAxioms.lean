module

import WaveSixBounds

/-! All public declarations in the Wave Six proof and the local pinned dependency modules. -/

-- AsymptoticCertificate
#print axioms Erdos142BlockCertificate.UniformDensity
#print axioms Erdos142BlockCertificate.roth_eventual_of_constant
#print axioms Erdos142BlockCertificate.roth_exp_parameters
#print axioms Erdos142BlockCertificate.roth_integer_parameters
#print axioms Erdos142BlockCertificate.roth_sqrt_bound

-- BlockCertificate
#print axioms Erdos142BlockCertificate.Certificate
#print axioms Erdos142BlockCertificate.Certificate.F
#print axioms Erdos142BlockCertificate.Certificate.X
#print axioms Erdos142BlockCertificate.Certificate.Y
#print axioms Erdos142BlockCertificate.Certificate.block
#print axioms Erdos142BlockCertificate.Certificate.bounds
#print axioms Erdos142BlockCertificate.Certificate.casesOn
#print axioms Erdos142BlockCertificate.Certificate.ctorIdx
#print axioms Erdos142BlockCertificate.Certificate.gap
#print axioms Erdos142BlockCertificate.Certificate.height
#print axioms Erdos142BlockCertificate.Certificate.lift
#print axioms Erdos142BlockCertificate.Certificate.mk
#print axioms Erdos142BlockCertificate.Certificate.mk.inj
#print axioms Erdos142BlockCertificate.Certificate.mk.injEq
#print axioms Erdos142BlockCertificate.Certificate.mk.noConfusion
#print axioms Erdos142BlockCertificate.Certificate.mk.sizeOf_spec
#print axioms Erdos142BlockCertificate.Certificate.noConfusion
#print axioms Erdos142BlockCertificate.Certificate.noConfusionType
#print axioms Erdos142BlockCertificate.Certificate.rec
#print axioms Erdos142BlockCertificate.Certificate.recOn
#print axioms Erdos142BlockCertificate.roth_finite_parameters
#print axioms Erdos142BlockCertificate.shell_shortBox

-- ClaimGeometryPinned
#print axioms QuandleResearch.Erdos142.HasLocal
#print axioms QuandleResearch.Erdos142.InBlock
#print axioms QuandleResearch.Erdos142.Lower
#print axioms QuandleResearch.Erdos142.Upper
#print axioms QuandleResearch.Erdos142.block_hasLocal
#print axioms QuandleResearch.Erdos142.block_horizontal_close
#print axioms QuandleResearch.Erdos142.block_s_bounds
#print axioms QuandleResearch.Erdos142.cellLift
#print axioms QuandleResearch.Erdos142.cellLift_injective
#print axioms QuandleResearch.Erdos142.cellLift_mem
#print axioms QuandleResearch.Erdos142.div_mul_bounds
#print axioms QuandleResearch.Erdos142.erdos142_explicit_finite_sets
#print axioms QuandleResearch.Erdos142.erdos142_leading_constant_improvement
#print axioms QuandleResearch.Erdos142.exists_avoid_bad
#print axioms QuandleResearch.Erdos142.exists_avoiding_slope
#print axioms QuandleResearch.Erdos142.exists_potential_shell
#print axioms QuandleResearch.Erdos142.exp_dominates_linear
#print axioms QuandleResearch.Erdos142.finiteBlock
#print axioms QuandleResearch.Erdos142.finiteBlock.congr_simp
#print axioms QuandleResearch.Erdos142.finiteBlock_lift_functions
#print axioms QuandleResearch.Erdos142.finite_block_card_lower
#print axioms QuandleResearch.Erdos142.finite_block_density
#print axioms QuandleResearch.Erdos142.gridLift
#print axioms QuandleResearch.Erdos142.gridLift_bounds
#print axioms QuandleResearch.Erdos142.horizontal_cell_radius
#print axioms QuandleResearch.Erdos142.innerCellCoords
#print axioms QuandleResearch.Erdos142.innerCellCoords.eq_1
#print axioms QuandleResearch.Erdos142.innerCellCoords.eq_2
#print axioms QuandleResearch.Erdos142.innerCellCoords_injective
#print axioms QuandleResearch.Erdos142.innerPointLifts
#print axioms QuandleResearch.Erdos142.innerPoint_mem
#print axioms QuandleResearch.Erdos142.inner_cell_index_card
#print axioms QuandleResearch.Erdos142.inner_cell_mem
#print axioms QuandleResearch.Erdos142.intCast_injective_close
#print axioms QuandleResearch.Erdos142.int_close_of_normalized_close
#print axioms QuandleResearch.Erdos142.int_zero_of_unit_bounds
#print axioms QuandleResearch.Erdos142.large_s_gap
#print axioms QuandleResearch.Erdos142.leading_constant_strict
#print axioms QuandleResearch.Erdos142.local_band
#print axioms QuandleResearch.Erdos142.local_bounds
#print axioms QuandleResearch.Erdos142.local_inBlock
#print axioms QuandleResearch.Erdos142.lowerAreaUnits
#print axioms QuandleResearch.Erdos142.lowerAreaUnits.eq_1
#print axioms QuandleResearch.Erdos142.lowerRadiusUnits
#print axioms QuandleResearch.Erdos142.lower_rectangle_mem
#print axioms QuandleResearch.Erdos142.mem_shortResidues
#print axioms QuandleResearch.Erdos142.midpoint_s_le
#print axioms QuandleResearch.Erdos142.no_int_neg_one_zero
#print axioms QuandleResearch.Erdos142.no_int_neg_two_neg_one
#print axioms QuandleResearch.Erdos142.no_int_zero_one
#print axioms QuandleResearch.Erdos142.no_integer_between
#print axioms QuandleResearch.Erdos142.no_up_HH
#print axioms QuandleResearch.Erdos142.no_up_LH
#print axioms QuandleResearch.Erdos142.no_up_LL
#print axioms QuandleResearch.Erdos142.no_up_center
#print axioms QuandleResearch.Erdos142.no_upward
#print axioms QuandleResearch.Erdos142.normalized_cellLift_mem
#print axioms QuandleResearch.Erdos142.normalized_modular_AP
#print axioms QuandleResearch.Erdos142.normalized_square_to_int_bound
#print axioms QuandleResearch.Erdos142.offset_mul_lt
#print axioms QuandleResearch.Erdos142.potential
#print axioms QuandleResearch.Erdos142.potential_bounds
#print axioms QuandleResearch.Erdos142.potential_gap
#print axioms QuandleResearch.Erdos142.product_potential_gap
#print axioms QuandleResearch.Erdos142.product_shell_shortBox
#print axioms QuandleResearch.Erdos142.rational_area_comparison
#print axioms QuandleResearch.Erdos142.rectangle_area_comparison
#print axioms QuandleResearch.Erdos142.rectangle_area_units
#print axioms QuandleResearch.Erdos142.rothNumberNat_eq_interval
#print axioms QuandleResearch.Erdos142.roth_at_least_one
#print axioms QuandleResearch.Erdos142.roth_eventual_of_constant
#print axioms QuandleResearch.Erdos142.roth_exp_parameters
#print axioms QuandleResearch.Erdos142.roth_finite_parameters
#print axioms QuandleResearch.Erdos142.roth_integer_parameters
#print axioms QuandleResearch.Erdos142.roth_of_avoiding_slope
#print axioms QuandleResearch.Erdos142.roth_of_short_differences
#print axioms QuandleResearch.Erdos142.roth_sqrt_bound
#print axioms QuandleResearch.Erdos142.same_band_local_mean
#print axioms QuandleResearch.Erdos142.shell_endpoint_bound
#print axioms QuandleResearch.Erdos142.shift_large_preimage
#print axioms QuandleResearch.Erdos142.shortBox
#print axioms QuandleResearch.Erdos142.shortBox_card
#print axioms QuandleResearch.Erdos142.shortResidues
#print axioms QuandleResearch.Erdos142.shortResidues_card
#print axioms QuandleResearch.Erdos142.slopePerm
#print axioms QuandleResearch.Erdos142.slopePerm_apply
#print axioms QuandleResearch.Erdos142.strips_disjoint
#print axioms QuandleResearch.Erdos142.upperAreaUnits
#print axioms QuandleResearch.Erdos142.upperAreaUnits.eq_1
#print axioms QuandleResearch.Erdos142.upperRadiusUnits
#print axioms QuandleResearch.Erdos142.upper_local_mean
#print axioms QuandleResearch.Erdos142.upper_rectangle_mem

-- GridDensity
#print axioms Erdos142BlockCertificate.CellFamily
#print axioms Erdos142BlockCertificate.CellFamily.casesOn
#print axioms Erdos142BlockCertificate.CellFamily.coords
#print axioms Erdos142BlockCertificate.CellFamily.ctorIdx
#print axioms Erdos142BlockCertificate.CellFamily.injective
#print axioms Erdos142BlockCertificate.CellFamily.mem
#print axioms Erdos142BlockCertificate.CellFamily.mk
#print axioms Erdos142BlockCertificate.CellFamily.mk.inj
#print axioms Erdos142BlockCertificate.CellFamily.mk.injEq
#print axioms Erdos142BlockCertificate.CellFamily.mk.noConfusion
#print axioms Erdos142BlockCertificate.CellFamily.mk.sizeOf_spec
#print axioms Erdos142BlockCertificate.CellFamily.noConfusion
#print axioms Erdos142BlockCertificate.CellFamily.noConfusionType
#print axioms Erdos142BlockCertificate.CellFamily.rec
#print axioms Erdos142BlockCertificate.CellFamily.recOn
#print axioms Erdos142BlockCertificate.gridBlock
#print axioms Erdos142BlockCertificate.gridBlock.congr_simp
#print axioms Erdos142BlockCertificate.gridBlock_card_lower
#print axioms Erdos142BlockCertificate.gridBlock_density
#print axioms Erdos142BlockCertificate.gridBlock_lifts
#print axioms Erdos142BlockCertificate.gridPoint
#print axioms Erdos142BlockCertificate.gridPoint_mem
#print axioms Erdos142BlockCertificate.scaled_div_lower
#print axioms Erdos142BlockCertificate.uniformDensity_of_cells

-- IntegerWraps
#print axioms Erdos142BlockCertificate.int_zero_of_unit_bounds
#print axioms Erdos142BlockCertificate.no_int_neg_one_zero
#print axioms Erdos142BlockCertificate.no_int_zero_one

-- LayerGeometry
#print axioms Erdos142BlockCertificate.certificateOfGeometry

-- LayerGeometryCore
#print axioms Erdos142BlockCertificate.Geometry
#print axioms Erdos142BlockCertificate.Geometry.angular_or_separated
#print axioms Erdos142BlockCertificate.Geometry.bounds
#print axioms Erdos142BlockCertificate.Geometry.casesOn
#print axioms Erdos142BlockCertificate.Geometry.ctorIdx
#print axioms Erdos142BlockCertificate.Geometry.mem
#print axioms Erdos142BlockCertificate.Geometry.mk
#print axioms Erdos142BlockCertificate.Geometry.mk.inj
#print axioms Erdos142BlockCertificate.Geometry.mk.injEq
#print axioms Erdos142BlockCertificate.Geometry.mk.noConfusion
#print axioms Erdos142BlockCertificate.Geometry.mk.sizeOf_spec
#print axioms Erdos142BlockCertificate.Geometry.noConfusion
#print axioms Erdos142BlockCertificate.Geometry.noConfusionType
#print axioms Erdos142BlockCertificate.Geometry.no_upward
#print axioms Erdos142BlockCertificate.Geometry.rec
#print axioms Erdos142BlockCertificate.Geometry.recOn
#print axioms Erdos142BlockCertificate.Geometry.separation
#print axioms Erdos142BlockCertificate.Geometry.separation_le_one
#print axioms Erdos142BlockCertificate.Geometry.separation_pos
#print axioms Erdos142BlockCertificate.geometry_potential_gap
#print axioms Erdos142BlockCertificate.layerPotential
#print axioms Erdos142BlockCertificate.layerPotential_bounds

-- NearProfileCells
#print axioms Erdos142WaveSix.Near.exact_area_family
#print axioms Erdos142WaveSix.Near.finite_area

-- NearProfileCore
#print axioms Erdos142WaveSix.Near.CellIndex
#print axioms Erdos142WaveSix.Near.L
#print axioms Erdos142WaveSix.Near.LowerIndex
#print axioms Erdos142WaveSix.Near.M
#print axioms Erdos142WaveSix.Near.NegativeIndex
#print axioms Erdos142WaveSix.Near.P
#print axioms Erdos142WaveSix.Near.PositiveIndex
#print axioms Erdos142WaveSix.Near.U
#print axioms Erdos142WaveSix.Near.V
#print axioms Erdos142WaveSix.Near.W
#print axioms Erdos142WaveSix.Near.heightCoeff
#print axioms Erdos142WaveSix.Near.high_nums
#print axioms Erdos142WaveSix.Near.low_nums
#print axioms Erdos142WaveSix.Near.lowerCols
#print axioms Erdos142WaveSix.Near.negCols
#print axioms Erdos142WaveSix.Near.posCols
#print axioms Erdos142WaveSix.Near.potential_bounds
#print axioms Erdos142WaveSix.Near.potential_gap
#print axioms Erdos142WaveSix.Near.separation_pos
#print axioms Erdos142WaveSix.Near.signedGeometry
#print axioms Erdos142WaveSix.Near.validWidths
#print axioms Erdos142WaveSix.Near.widths

-- NearProfileCount
#print axioms Erdos142WaveSix.Near.cell_card

-- NearWideDensity
#print axioms Erdos142WaveSix.Near.Wide.benchmark_uniform_density

-- RothBridge
#print axioms Erdos142Bridge.card_le_maxCard_three
#print axioms Erdos142Bridge.rothNumberNat_eq_interval
#print axioms Erdos142Bridge.rothNumberNat_le_maxCard_three
#print axioms Erdos142Bridge.threeAPFree_isAPOfLengthFree

-- SignedContinuous
#print axioms Erdos142WaveSix.continuousUpperMem
#print axioms Erdos142WaveSix.continuous_area
#print axioms Erdos142WaveSix.leftWidth
#print axioms Erdos142WaveSix.lowerSlice
#print axioms Erdos142WaveSix.lower_lower_constraints
#print axioms Erdos142WaveSix.lower_upper_constraints
#print axioms Erdos142WaveSix.rightWidth
#print axioms Erdos142WaveSix.signed_caps
#print axioms Erdos142WaveSix.signed_continuation
#print axioms Erdos142WaveSix.untrimmed_potential_counterexample
#print axioms Erdos142WaveSix.upperM
#print axioms Erdos142WaveSix.upperP
#print axioms Erdos142WaveSix.upperP.eq_1
#print axioms Erdos142WaveSix.upperSlice
#print axioms Erdos142WaveSix.upperU
#print axioms Erdos142WaveSix.upperU.eq_1
#print axioms Erdos142WaveSix.upperV
#print axioms Erdos142WaveSix.upperV.eq_1

-- SignedMeasured
#print axioms Erdos142WaveSix.signed_block_bounded_potential
#print axioms Erdos142WaveSix.signed_block_exact_area

-- SignedProfileCore
#print axioms Erdos142WaveSix.CellIndex
#print axioms Erdos142WaveSix.L
#print axioms Erdos142WaveSix.LowerIndex
#print axioms Erdos142WaveSix.M
#print axioms Erdos142WaveSix.NegativeIndex
#print axioms Erdos142WaveSix.P
#print axioms Erdos142WaveSix.PositiveIndex
#print axioms Erdos142WaveSix.U
#print axioms Erdos142WaveSix.V
#print axioms Erdos142WaveSix.W
#print axioms Erdos142WaveSix.heightCoeff
#print axioms Erdos142WaveSix.high_nums
#print axioms Erdos142WaveSix.low_nums
#print axioms Erdos142WaveSix.lowerCols
#print axioms Erdos142WaveSix.negCols
#print axioms Erdos142WaveSix.posCols
#print axioms Erdos142WaveSix.potential_bounds
#print axioms Erdos142WaveSix.potential_gap
#print axioms Erdos142WaveSix.separation_pos
#print axioms Erdos142WaveSix.signedGeometry
#print axioms Erdos142WaveSix.validWidths
#print axioms Erdos142WaveSix.widths

-- SignedProfileCount
#print axioms Erdos142WaveSix.cell_card

-- SignedUpperExclusion
#print axioms Erdos142BlockCertificate.lower_arc_bounds_signed
#print axioms Erdos142BlockCertificate.lower_upper_no_up_of_arc_widths
#print axioms Erdos142BlockCertificate.lower_upper_no_up_signed

-- SixWidthsAngular
#print axioms Erdos142BlockCertificate.UpperLocal
#print axioms Erdos142BlockCertificate.cross_label_jensen
#print axioms Erdos142BlockCertificate.lower_width_jensen
#print axioms Erdos142BlockCertificate.same_label_jensen
#print axioms Erdos142BlockCertificate.upper_local_bounds
#print axioms Erdos142BlockCertificate.upper_local_rep
#print axioms Erdos142BlockCertificate.upper_width_jensen

-- SixWidthsNoUp
#print axioms Erdos142BlockCertificate.LowerArc
#print axioms Erdos142BlockCertificate.UpperArc
#print axioms Erdos142BlockCertificate.lower_lower_no_up
#print axioms Erdos142BlockCertificate.lower_upper_no_up

-- StepCells
#print axioms Erdos142BlockCertificate.Cell
#print axioms Erdos142BlockCertificate.Valid
#print axioms Erdos142BlockCertificate.Valid.angularM
#print axioms Erdos142BlockCertificate.Valid.angularV
#print axioms Erdos142BlockCertificate.Valid.casesOn
#print axioms Erdos142BlockCertificate.Valid.lh
#print axioms Erdos142BlockCertificate.Valid.ll
#print axioms Erdos142BlockCertificate.Valid.lower
#print axioms Erdos142BlockCertificate.Valid.mk
#print axioms Erdos142BlockCertificate.Valid.rec
#print axioms Erdos142BlockCertificate.Valid.recOn
#print axioms Erdos142BlockCertificate.Valid.upper
#print axioms Erdos142BlockCertificate.Widths
#print axioms Erdos142BlockCertificate.Widths.L
#print axioms Erdos142BlockCertificate.Widths.M
#print axioms Erdos142BlockCertificate.Widths.P
#print axioms Erdos142BlockCertificate.Widths.U
#print axioms Erdos142BlockCertificate.Widths.V
#print axioms Erdos142BlockCertificate.Widths.W
#print axioms Erdos142BlockCertificate.Widths.casesOn
#print axioms Erdos142BlockCertificate.Widths.ctorIdx
#print axioms Erdos142BlockCertificate.Widths.mk
#print axioms Erdos142BlockCertificate.Widths.mk.inj
#print axioms Erdos142BlockCertificate.Widths.mk.injEq
#print axioms Erdos142BlockCertificate.Widths.mk.noConfusion
#print axioms Erdos142BlockCertificate.Widths.mk.sizeOf_spec
#print axioms Erdos142BlockCertificate.Widths.noConfusion
#print axioms Erdos142BlockCertificate.Widths.noConfusionType
#print axioms Erdos142BlockCertificate.Widths.rec
#print axioms Erdos142BlockCertificate.Widths.recOn
#print axioms Erdos142BlockCertificate.cell_bounds
#print axioms Erdos142BlockCertificate.cell_high_half
#print axioms Erdos142BlockCertificate.cell_low_half
#print axioms Erdos142BlockCertificate.cell_midpoint
#print axioms Erdos142BlockCertificate.cell_scaled
#print axioms Erdos142BlockCertificate.cell_separated
#print axioms Erdos142BlockCertificate.cell_unique
#print axioms Erdos142BlockCertificate.cell_up_index
#print axioms Erdos142BlockCertificate.valid_lh
#print axioms Erdos142BlockCertificate.valid_ll

-- StepProfile
#print axioms Erdos142BlockCertificate.ProfileMem
#print axioms Erdos142BlockCertificate.profileGeometry
#print axioms Erdos142BlockCertificate.profile_angular_or_separated
#print axioms Erdos142BlockCertificate.profile_at_lower_cell
#print axioms Erdos142BlockCertificate.profile_at_upper_cell
#print axioms Erdos142BlockCertificate.profile_bounds
#print axioms Erdos142BlockCertificate.profile_no_upward
#print axioms Erdos142BlockCertificate.upperLocal_arc
#print axioms Erdos142BlockCertificate.valid_lh_real
#print axioms Erdos142BlockCertificate.valid_ll_real
#print axioms Erdos142BlockCertificate.valid_lower_real
#print axioms Erdos142BlockCertificate.valid_upper_real

-- WaveSixBounds
#print axioms Erdos142BlockCertificate.Cell.eq_1
#print axioms Erdos142BlockCertificate.LowerArc.eq_1
#print axioms Erdos142WaveSix.benchmark_coefficient_lt
#print axioms Erdos142WaveSix.cutoff
#print axioms Erdos142WaveSix.erdos_142_three_218212
#print axioms Erdos142WaveSix.erdos_142_three_benchmark
#print axioms Erdos142WaveSix.erdos_142_three_eventual
#print axioms Erdos142WaveSix.erdos_142_three_explicit
#print axioms Erdos142WaveSix.four_stage_coefficient_lt
#print axioms Erdos142WaveSix.grid_coefficient_lt
#print axioms Erdos142WaveSix.quadratic_stencil_obstruction
#print axioms Erdos142WaveSix.rankinCoefficient
#print axioms Erdos142WaveSix.rankinProduct
#print axioms Erdos142WaveSix.threeCoefficient
#print axioms Erdos142WaveSix.threeCoefficient.eq_1
#print axioms Erdos142WaveSix.threeCoefficient_lt
#print axioms Erdos142WaveSix.three_stage_coefficient_lt
#print axioms Erdos142WaveSix.wave_five_residue_counterexample

-- WaveSixSignedBlock
#print axioms Erdos142WaveSix.finite_area
#print axioms Erdos142WaveSix.prime_grid_gap
#print axioms Erdos142WaveSix.uniform_density
