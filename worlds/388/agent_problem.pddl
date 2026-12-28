(define (problem bracket-388)
  (:domain everyday-agent)
  (:objects egg toy-hammer rubber-cement screwdriver chalk tablecloth powdered-milk post-its spoon curtain-rod bracket hole - physobj
            room - location
            rod-reattached - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at egg room) (placed-at toy-hammer room) (placed-at rubber-cement room) (placed-at screwdriver room)
    (placed-at chalk room) (placed-at tablecloth room) (placed-at powdered-milk room) (placed-at post-its room)
    (placed-at spoon room) (placed-at curtain-rod room) (placed-at bracket room) (placed-at hole room)
    (has-property hole has-gap)           ; @stated "torn from the ceiling leaving a hole"
  )
  (:goal (achieved rod-reattached)))
