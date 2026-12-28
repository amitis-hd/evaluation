(define (problem light-582)
  (:domain everyday-agent)
  (:objects flashlight smartphone mirror tinfoil water-bottle candle - physobj
            living-room driveway - location
            room-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at flashlight living-room) (placed-at smartphone living-room) (placed-at mirror living-room) (placed-at tinfoil living-room) (placed-at water-bottle living-room) (placed-at candle living-room)
    (in-state mirror broken)             ; @stated "The mirror has a crack"
  )
  (:goal (and (achieved room-lit) (not (in-state candle used)))))
