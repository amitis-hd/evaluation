(define (problem pedicure2-1441)
  (:domain everyday-agent)
  (:objects quartz nail-polish epsom-salt warm-water cleanser towel lotion baking-soda toothbrush tub foot - physobj
            bathroom - location
            foot-fresh - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bathroom)
    (placed-at quartz bathroom) (placed-at nail-polish bathroom) (placed-at epsom-salt bathroom) (placed-at warm-water bathroom) (placed-at cleanser bathroom) (placed-at towel bathroom) (placed-at lotion bathroom) (placed-at baking-soda bathroom) (placed-at toothbrush bathroom) (placed-at tub bathroom) (placed-at foot bathroom)
    (in-state tub broken)                ; @stated "The tub has a hole that can't hold water"
    (has-property toothbrush soft)       ; @stated "the toothbrush has delicate bristles"
    (has-property quartz soft)           ; @stated "The quartz stone is very smooth on both sides"
  )
  (:goal (achieved foot-fresh)))
