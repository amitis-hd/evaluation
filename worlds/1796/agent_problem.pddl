(define (problem soda-1796)
  (:domain everyday-agent)
  (:objects spatula ice towel beach-ball bag opener sodas - physobj
            patio - location
            sodas-cool - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at patio)
    (placed-at spatula patio) (placed-at ice patio) (placed-at towel patio) (placed-at beach-ball patio) (placed-at bag patio) (placed-at opener patio) (placed-at sodas patio)
    (in-state bag broken)                ; @stated "a large plastic bag with numerous small holes"
  )
  (:goal (achieved sodas-cool)))
