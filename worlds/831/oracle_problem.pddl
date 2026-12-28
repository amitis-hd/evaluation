(define (problem pizza-831)
  (:domain everyday-oracle)
  (:objects glass credit-card knife pizza - physobj
            kitchen - location
            pizza-cut - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at glass kitchen) (placed-at credit-card kitchen) (placed-at knife kitchen) (placed-at pizza kitchen)
    (has-property glass graspable) (has-property credit-card graspable) (has-property knife graspable)
    (has-property glass container) (has-property glass rigid) (has-property credit-card thin) (has-property knife sharp) (has-property knife metal)
    (has-property knife small)           ; @stated "a Swiss Army knife with a too small blade"
    (has-property pizza rigid)           ; @stated "a pizza with a hard crust"
    (scores knife pizza)                 ; @hidden
    (slices glass pizza pizza-cut)       ; @hidden
  )
  (:goal (achieved pizza-cut)))
