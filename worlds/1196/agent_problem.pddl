(define (problem shutter-1196)
  (:domain everyday-agent)
  (:objects flask duct-tape broom beach-ball fishing-rod vacuum string ladder shutter - physobj
            house - location
            shutter-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at house)
    (placed-at flask house) (placed-at duct-tape house) (placed-at broom house) (placed-at beach-ball house) (placed-at fishing-rod house) (placed-at vacuum house) (placed-at string house) (placed-at ladder house)
    (placed-at shutter house)
    (in-state shutter broken)            ; @stated "Your roller shutter is stuck halfway"
    (out-of-reach shutter)               ; @stated "your ladder isn't tall enough"
    (has-property ladder short)          ; @stated "your ladder isn't tall enough"
    (has-property shutter heavy)         ; @stated "the roller shutter is extremely heavy"
    (has-property broom weak)            ; @stated "the broom will break if used to push"
  )
  (:goal (achieved shutter-fixed)))
