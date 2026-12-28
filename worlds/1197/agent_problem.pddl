(define (problem roof-1197)
  (:domain everyday-agent)
  (:objects paint-roller tarp cling-film bucket rope measuring-tape pole duct-tape eaves ladder roof - physobj
            yard - location
            leak-covered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at paint-roller yard) (placed-at tarp yard) (placed-at cling-film yard) (placed-at bucket yard) (placed-at rope yard) (placed-at measuring-tape yard) (placed-at pole yard) (placed-at duct-tape yard)
    (placed-at eaves yard) (high eaves) (placed-at ladder eaves) (placed-at roof eaves)
    (has-property pole long)             ; @stated "a long pole"
    (in-state roof broken)               ; @stated "Your roof has a small leak"
    (has-property ladder short)          ; @stated "your ladder isn't tall enough"
    (has-property roof tall)             ; @stated "The roof, however, is extremely slippery and steep"
  )
  (:goal (achieved leak-covered)))
