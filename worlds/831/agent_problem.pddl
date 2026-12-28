(define (problem pizza-831)
  (:domain everyday-agent)
  (:objects glass credit-card knife pizza - physobj
            kitchen - location
            pizza-cut - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at glass kitchen) (placed-at credit-card kitchen) (placed-at knife kitchen) (placed-at pizza kitchen)
    (has-property knife small)           ; @stated "a Swiss Army knife with a too small blade"
    (has-property pizza rigid)           ; @stated "a pizza with a hard crust"
  )
  (:goal (achieved pizza-cut)))
