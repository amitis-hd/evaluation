(define (problem tent-1076)
  (:domain everyday-agent)
  (:objects boots sketchpad pocket-knife carabiner tin-can zip-ties headlamp tarp tent - physobj
            campsite - location
            tent-dry - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at campsite)
    (placed-at boots campsite) (placed-at sketchpad campsite) (placed-at pocket-knife campsite) (placed-at carabiner campsite) (placed-at tin-can campsite) (placed-at zip-ties campsite) (placed-at headlamp campsite) (placed-at tarp campsite) (placed-at tent campsite)
    (has-property tent tall)             ; @stated "The tent is too high for you to reach the leaking spot"
    (in-state tent broken)               ; @stated "your tent has a leak"
  )
  (:goal (achieved tent-dry)))
