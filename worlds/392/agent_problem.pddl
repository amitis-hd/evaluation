(define (problem clock-392)
  (:domain everyday-agent)
  (:objects plastic-knife chopsticks tweezers broken-pen banana credit-card door-stopper toothpick paper-clip screw clock hole - physobj
            room - location
            clock-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at plastic-knife room) (placed-at chopsticks room) (placed-at tweezers room) (placed-at broken-pen room) (placed-at banana room) (placed-at credit-card room)
    (placed-at door-stopper room) (placed-at toothpick room) (placed-at paper-clip room) (placed-at screw room) (placed-at clock room) (placed-at hole clock)
    (has-property clock wobbly)           ; @stated "it's now loose and wobbling"
    (in-state screw broken)               ; @stated "a stripped screw head"
    (in-state broken-pen broken)          ; @stated "a broken pen"
  )
  (:goal (achieved clock-secured)))
