(define (problem game-1777)
  (:domain everyday-agent)
  (:objects rope keys paint-can cups string books - physobj
            party - location
            game-on - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at party)
    (placed-at rope party) (placed-at keys party) (placed-at paint-can party) (placed-at cups party) (placed-at string party) (placed-at books party)
    (in-state rope broken)               ; @stated "a frayed cotton rope"
    (has-property cups weak)             ; @stated "the paper cups are too flimsy and unable to support the weight of the books"
    (in-state paint-can broken)          ; @stated "the can of paint has solidified making it irrelevant"
    (in-state books broken)              ; @stated "a tattered pile of old books"
  )
  (:goal (achieved game-on)))
