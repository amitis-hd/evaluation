(define (problem drought-1584)
  (:domain everyday-agent)
  (:objects crystals duct-tape sponge watering-can sprinkler bucket plants hose - physobj
            garden - location
            plants-watered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at crystals garden) (placed-at duct-tape garden) (placed-at sponge garden) (placed-at watering-can garden) (placed-at sprinkler garden) (placed-at bucket garden) (placed-at plants garden) (placed-at hose garden)
    (in-state hose broken)               ; @stated "your rubber hose is punctured"
    (has-property duct-tape weak)        ; @stated "duct tape which has lost its adhesiveness"
    (in-state sprinkler broken)          ; @stated "a broken sprinkler with damaged valves"
  )
  (:goal (achieved plants-watered)))
