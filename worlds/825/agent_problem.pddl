(define (problem lemon-825)
  (:domain everyday-agent)
  (:objects fork plastic-bag water-bottle lemons seafood - physobj
            table - location
            lemon-squeezed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at fork table) (placed-at plastic-bag table) (placed-at water-bottle table) (placed-at lemons table) (placed-at seafood table)
    (has-property fork short)            ; @stated "a fork with short tines"
    (has-property water-bottle small)    ; @stated "a water bottle with a small opening"
  )
  (:goal (achieved lemon-squeezed)))
