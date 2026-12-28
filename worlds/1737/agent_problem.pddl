(define (problem light-1737)
  (:domain everyday-agent)
  (:objects tripod water-bottle flashlight screwdriver bulb duct-tape - physobj
            stage - location
            speaker-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at stage)
    (placed-at tripod stage) (placed-at water-bottle stage) (placed-at flashlight stage) (placed-at screwdriver stage) (placed-at bulb stage) (placed-at duct-tape stage)
    (has-property flashlight weak)       ; @stated "the flashlight ... is not powerful enough to sufficiently light up the room"
  )
  (:goal (achieved speaker-lit)))
