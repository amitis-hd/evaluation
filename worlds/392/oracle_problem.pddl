(define (problem clock-392)
  (:domain everyday-oracle)
  (:objects plastic-knife chopsticks tweezers broken-pen banana credit-card door-stopper toothpick paper-clip screw clock hole - physobj
            room - location
            clock-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at plastic-knife room) (placed-at chopsticks room) (placed-at tweezers room) (placed-at broken-pen room) (placed-at banana room) (placed-at credit-card room)
    (placed-at door-stopper room) (placed-at toothpick room) (placed-at paper-clip room) (placed-at screw room) (placed-at clock room) (placed-at hole clock)
    (has-property plastic-knife graspable) (has-property chopsticks graspable) (has-property tweezers graspable) (has-property broken-pen graspable) (has-property banana graspable) (has-property credit-card graspable) (has-property door-stopper graspable) (has-property toothpick graspable) (has-property paper-clip graspable) (has-property screw graspable)
    (has-property toothpick thin) (has-property chopsticks thin) (has-property paper-clip thin) (has-property credit-card thin) (has-property toothpick rigid) (has-property chopsticks rigid) (has-property credit-card rigid)
    (has-property hole has-gap) (has-property screw small) (has-property screw metal) (has-property paper-clip metal)
    (has-property door-stopper soft) (has-property banana soft) (has-property tweezers metal)
    (has-property clock wobbly)           ; @stated "it's now loose and wobbling"
    (in-state screw broken)               ; @stated "a stripped screw head"
    (in-state broken-pen broken)          ; @stated "a broken pen"
    (plugs toothpick hole)                ; @hidden
    (plugs-when-modified chopsticks hole) ; @hidden
    (seats screw hole clock-secured)      ; @hidden
  )
  (:goal (achieved clock-secured)))
