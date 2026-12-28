(define (problem drought-1584)
  (:domain everyday-oracle)
  (:objects crystals duct-tape sponge watering-can sprinkler bucket plants hose - physobj
            garden - location
            plants-watered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at crystals garden) (placed-at duct-tape garden) (placed-at sponge garden) (placed-at watering-can garden) (placed-at sprinkler garden) (placed-at bucket garden) (placed-at plants garden) (placed-at hose garden)
    (has-property crystals graspable) (has-property duct-tape graspable) (has-property sponge graspable) (has-property watering-can graspable) (has-property sprinkler graspable) (has-property bucket graspable)
    (has-property bucket container) (has-property watering-can container) (has-property sponge absorbent) (has-property crystals absorbent) (has-property crystals granular)
    (in-state hose broken)               ; @stated "your rubber hose is punctured"
    (has-property duct-tape weak)        ; @stated "duct tape which has lost its adhesiveness"
    (in-state sprinkler broken)          ; @stated "a broken sprinkler with damaged valves"
    (water-source bucket) (reservoir crystals) (reservoir sponge)   ; @hidden
    (moist-goal plants plants-watered)   ; @hidden
  )
  (:goal (achieved plants-watered)))
