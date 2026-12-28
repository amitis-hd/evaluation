(define (problem rug-1742)
  (:domain everyday-oracle)
  (:objects broom belts pencil duct-tape t-shirt lunchbox rug - physobj
            house - location
            rug-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at house)
    (placed-at broom house) (placed-at belts house) (placed-at pencil house) (placed-at duct-tape house) (placed-at t-shirt house) (placed-at lunchbox house) (placed-at rug house)
    (has-property broom graspable) (has-property belts graspable) (has-property pencil graspable) (has-property duct-tape graspable) (has-property t-shirt graspable) (has-property lunchbox graspable)
    (has-property rug heavy) (has-property rug large) (has-property duct-tape sticky) (has-property belts flexible) (has-property belts long)
    (has-property broom short)           ; @stated "The broomstick is shorter than the width of the rug"
    (has-property belts weak)            ; @stated "could snap under tension"
    (has-property duct-tape weak)        ; @stated "a low-strength duct tape"
    (binds duct-tape rug rug-packed)     ; @hidden
  )
  (:goal (achieved rug-packed)))
