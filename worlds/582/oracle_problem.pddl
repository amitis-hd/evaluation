(define (problem light-582)
  (:domain everyday-oracle)
  (:objects flashlight smartphone mirror tinfoil water-bottle candle - physobj
            living-room driveway - location
            room-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at flashlight living-room) (placed-at smartphone living-room) (placed-at mirror living-room) (placed-at tinfoil living-room) (placed-at water-bottle living-room) (placed-at candle living-room)
    (has-property flashlight graspable) (has-property smartphone graspable) (has-property mirror graspable) (has-property tinfoil graspable) (has-property water-bottle graspable) (has-property candle graspable)
    (has-property flashlight electric) (has-property smartphone electric) (has-property water-bottle container)
    (has-property water-bottle large) (has-property tinfoil flexible) (has-property tinfoil thin) (has-property candle hot)
    (in-state mirror broken)             ; @stated "The mirror has a crack"
    (diffuses water-bottle flashlight room-lit)    ; @hidden
    (diffuses water-bottle smartphone room-lit)    ; @hidden
  )
  (:goal (and (achieved room-lit) (not (in-state candle used)))))
