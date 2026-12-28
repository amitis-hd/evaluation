(define (problem pedicure-1431)
  (:domain everyday-agent)
  (:objects hand-wash epsom-salt warm-water baking-soda quartz towel toothbrush sponge hair-dryer tub foot - physobj
            bathroom - location
            foot-fresh - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bathroom)
    (placed-at hand-wash bathroom) (placed-at epsom-salt bathroom) (placed-at warm-water bathroom) (placed-at baking-soda bathroom) (placed-at quartz bathroom) (placed-at towel bathroom) (placed-at toothbrush bathroom) (placed-at sponge bathroom) (placed-at hair-dryer bathroom) (placed-at tub bathroom) (placed-at foot bathroom)
    (has-property quartz sharp)          ; @stated "the quartz stone is too rough to use on the skin"
    (has-property toothbrush soft)       ; @stated "the toothbrush bristles are too soft to remove any dead skin"
    (has-property sponge absorbent)      ; @stated "the sponge is too absorbent"
  )
  (:goal (and (achieved foot-fresh) (not (in-state foot broken)))))
