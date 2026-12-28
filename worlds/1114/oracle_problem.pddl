(define (problem pencil-1114)
  (:domain everyday-oracle)
  (:objects leaf mug shoe string pencil table - physobj
            room - location
            pencil-stays - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at leaf room) (placed-at mug room) (placed-at shoe room) (placed-at string room) (placed-at pencil room) (placed-at table room)
    (has-property leaf graspable) (has-property mug graspable) (has-property shoe graspable) (has-property string graspable) (has-property pencil graspable)
    (has-property table supports-weight) (has-property mug container) (has-property pencil long) (has-property pencil thin) (has-property string flexible)
    (has-property string long)
    (has-property string weak)           ; @stated "knots easily come undone"
    (stops-roll string pencil pencil-stays)   ; @hidden
  )
  (:goal (achieved pencil-stays)))
