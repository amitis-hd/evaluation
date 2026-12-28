(define (problem shelter-1804)
  (:domain everyday-oracle)
  (:objects umbrella stick scissors can rocks blanket hollow - physobj
            desert - location
            shelter-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desert)
    (placed-at umbrella desert) (placed-at stick desert) (placed-at scissors desert) (placed-at can desert) (placed-at rocks desert) (placed-at blanket desert)
    (has-property umbrella graspable) (has-property stick graspable) (has-property scissors graspable) (has-property can graspable) (has-property rocks graspable) (has-property blanket graspable)
    (placed-at hollow desert) (has-property rocks heavy) (has-property blanket flexible) (has-property can container)
    (has-property umbrella small)        ; @stated "a small floral-patterned umbrella"
    (has-property stick weak)            ; @stated "a long but frail stick"
    (has-property scissors blunt)        ; @stated "blunt-end scissors"
    (has-property blanket weak)          ; @stated "a thin, fragile emergency blanket that tears easily"
    (cover blanket) (weight rocks) (shelter-site hollow shelter-made)   ; @hidden
  )
  (:goal (achieved shelter-made)))
