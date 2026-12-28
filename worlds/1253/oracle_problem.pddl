(define (problem leak-1253)
  (:domain everyday-oracle)
  (:objects tea-bag newspapers hairdryer feather-duster clay spoon nail-polish candle vase hole - physobj
            living-room - location
            leak-sealed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at tea-bag living-room) (placed-at newspapers living-room) (placed-at hairdryer living-room) (placed-at feather-duster living-room) (placed-at clay living-room) (placed-at spoon living-room) (placed-at nail-polish living-room) (placed-at candle living-room) (placed-at vase living-room)
    (has-property tea-bag graspable) (has-property newspapers graspable) (has-property hairdryer graspable) (has-property feather-duster graspable) (has-property clay graspable) (has-property spoon graspable) (has-property nail-polish graspable) (has-property candle graspable)
    (placed-at hole vase) (has-property hole has-gap) (has-property hole small) (has-property clay soft) (has-property hairdryer electric) (has-property hairdryer hot)
    (has-property newspapers absorbent)
    (in-state vase broken)               ; @stated "a small leak at the bottom of your ceramic living room vase"
    (has-property clay small)            ; @stated "a tiny clay piece"
    (in-state nail-polish broken)        ; @stated "the nail polish is already dry and unusable"
    (wax candle)                         ; @hidden
    (melts hairdryer)                    ; @hidden
    (seal-goal hole leak-sealed)         ; @hidden
  )
  (:goal (achieved leak-sealed)))
