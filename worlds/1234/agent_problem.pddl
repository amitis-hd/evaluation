(define (problem belt-1234)
  (:domain everyday-agent)
  (:objects staples leather sewing-kit wire lipstick rubber-band belt buckle - physobj
            room - location
            belt-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at staples room) (placed-at leather room) (placed-at sewing-kit room) (placed-at wire room) (placed-at lipstick room) (placed-at rubber-band room) (placed-at belt room) (placed-at buckle room)
    (in-state belt broken)               ; @stated "the buckle has broken off"
    (has-property wire rigid)            ; @stated "sturdy wire"
  )
  (:goal (achieved belt-fixed)))
