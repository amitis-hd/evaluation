(define (problem sink-501)
  (:domain everyday-agent)
  (:objects putty-knife duct-tape dish-soap rubber-bands zip-tie gloves pipe - physobj
            kitchen - location
            leak-stopped - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at putty-knife kitchen) (placed-at duct-tape kitchen) (placed-at dish-soap kitchen) (placed-at rubber-bands kitchen) (placed-at zip-tie kitchen) (placed-at gloves kitchen) (placed-at pipe kitchen)
    (has-property pipe has-gap)            ; @stated "The hole in the sink pipe"
    (has-property zip-tie large)           ; @stated "a large zip-tie"
  )
  (:goal (achieved leak-stopped)))
