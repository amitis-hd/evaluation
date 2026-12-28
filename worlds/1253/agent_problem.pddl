(define (problem leak-1253)
  (:domain everyday-agent)
  (:objects tea-bag newspapers hairdryer feather-duster clay spoon nail-polish candle vase hole - physobj
            living-room - location
            leak-sealed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at tea-bag living-room) (placed-at newspapers living-room) (placed-at hairdryer living-room) (placed-at feather-duster living-room) (placed-at clay living-room) (placed-at spoon living-room) (placed-at nail-polish living-room) (placed-at candle living-room) (placed-at vase living-room)
    (placed-at hole vase)
    (in-state vase broken)               ; @stated "a small leak at the bottom of your ceramic living room vase"
    (has-property clay small)            ; @stated "a tiny clay piece"
    (in-state nail-polish broken)        ; @stated "the nail polish is already dry and unusable"
  )
  (:goal (achieved leak-sealed)))
