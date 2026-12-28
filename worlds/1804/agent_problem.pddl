(define (problem shelter-1804)
  (:domain everyday-agent)
  (:objects umbrella stick scissors can rocks blanket hollow - physobj
            desert - location
            shelter-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desert)
    (placed-at umbrella desert) (placed-at stick desert) (placed-at scissors desert) (placed-at can desert) (placed-at rocks desert) (placed-at blanket desert)
    (placed-at hollow desert)
    (has-property umbrella small)        ; @stated "a small floral-patterned umbrella"
    (has-property stick weak)            ; @stated "a long but frail stick"
    (has-property scissors blunt)        ; @stated "blunt-end scissors"
    (has-property blanket weak)          ; @stated "a thin, fragile emergency blanket that tears easily"
  )
  (:goal (achieved shelter-made)))
