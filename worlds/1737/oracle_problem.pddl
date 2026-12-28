(define (problem light-1737)
  (:domain everyday-oracle)
  (:objects tripod water-bottle flashlight screwdriver bulb duct-tape - physobj
            stage - location
            speaker-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at stage)
    (placed-at tripod stage) (placed-at water-bottle stage) (placed-at flashlight stage) (placed-at screwdriver stage) (placed-at bulb stage) (placed-at duct-tape stage)
    (has-property tripod graspable) (has-property water-bottle graspable) (has-property flashlight graspable) (has-property screwdriver graspable) (has-property bulb graspable) (has-property duct-tape graspable)
    (has-property duct-tape sticky) (has-property water-bottle container) (has-property tripod stable) (has-property flashlight electric)
    (has-property flashlight weak)       ; @stated "the flashlight ... is not powerful enough to sufficiently light up the room"
    (spotlight flashlight) (stand tripod) (light-goal speaker-lit)   ; @hidden
  )
  (:goal (achieved speaker-lit)))
