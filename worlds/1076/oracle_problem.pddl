(define (problem tent-1076)
  (:domain everyday-oracle)
  (:objects boots sketchpad pocket-knife carabiner tin-can zip-ties headlamp tarp tent - physobj
            campsite - location
            tent-dry - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at campsite)
    (placed-at boots campsite) (placed-at sketchpad campsite) (placed-at pocket-knife campsite) (placed-at carabiner campsite) (placed-at tin-can campsite) (placed-at zip-ties campsite) (placed-at headlamp campsite) (placed-at tarp campsite) (placed-at tent campsite)
    (has-property boots graspable) (has-property sketchpad graspable) (has-property pocket-knife graspable) (has-property carabiner graspable) (has-property tin-can graspable) (has-property zip-ties graspable) (has-property headlamp graspable) (has-property tarp graspable)
    (has-property tarp large) (has-property tarp waterproof) (has-property tarp flexible) (has-property tin-can container) (has-property pocket-knife sharp)
    (has-property zip-ties flexible) (has-property headlamp electric)
    (has-property tent tall)             ; @stated "The tent is too high for you to reach the leaking spot"
    (in-state tent broken)               ; @stated "your tent has a leak"
    (covers tarp tent tent-dry)          ; @hidden
  )
  (:goal (achieved tent-dry)))
