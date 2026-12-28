(define (problem pencil-1114)
  (:domain everyday-agent)
  (:objects leaf mug shoe string pencil table - physobj
            room - location
            pencil-stays - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at leaf room) (placed-at mug room) (placed-at shoe room) (placed-at string room) (placed-at pencil room) (placed-at table room)
    (has-property string weak)           ; @stated "knots easily come undone"
  )
  (:goal (achieved pencil-stays)))
