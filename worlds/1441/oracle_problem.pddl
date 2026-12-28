(define (problem pedicure2-1441)
  (:domain everyday-oracle)
  (:objects quartz nail-polish epsom-salt warm-water cleanser towel lotion baking-soda toothbrush tub foot - physobj
            bathroom - location
            foot-fresh - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bathroom)
    (placed-at quartz bathroom) (placed-at nail-polish bathroom) (placed-at epsom-salt bathroom) (placed-at warm-water bathroom) (placed-at cleanser bathroom) (placed-at towel bathroom) (placed-at lotion bathroom) (placed-at baking-soda bathroom) (placed-at toothbrush bathroom) (placed-at tub bathroom) (placed-at foot bathroom)
    (has-property quartz graspable) (has-property nail-polish graspable) (has-property epsom-salt graspable) (has-property warm-water graspable) (has-property cleanser graspable) (has-property towel graspable) (has-property lotion graspable) (has-property baking-soda graspable) (has-property toothbrush graspable)
    (has-property tub container) (has-property warm-water liquid) (has-property warm-water container) (has-property epsom-salt granular) (has-property baking-soda granular)
    (has-property towel absorbent) (has-property towel flexible) (has-property lotion liquid)
    (in-state tub broken)                ; @stated "The tub has a hole that can't hold water"
    (has-property toothbrush soft)       ; @stated "the toothbrush has delicate bristles"
    (has-property quartz soft)           ; @stated "The quartz stone is very smooth on both sides"
    (soak-liquid warm-water) (compress towel)   ; @hidden
    (exfoliant baking-soda)              ; @hidden
    (finisher lotion foot foot-fresh)    ; @hidden
  )
  (:goal (achieved foot-fresh)))
