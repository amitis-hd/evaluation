(define (problem hammock-1205)
  (:domain everyday-agent)
  (:objects wire toothpick staple-gun duct-tape scissors t-shirt tear - physobj
            garden - location
            tear-mended - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at wire garden) (placed-at toothpick garden) (placed-at staple-gun garden) (placed-at duct-tape garden) (placed-at scissors garden) (placed-at t-shirt garden) (placed-at tear garden)
    (in-state tear broken)               ; @stated "Your outdoor hammock has a small tear in it"
    (has-property tear flexible)         ; @stated "the hammock fabric is very elastic"
  )
  (:goal (achieved tear-mended)))
