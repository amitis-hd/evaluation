(define (problem shutter-1196)
  (:domain everyday-oracle)
  (:objects flask duct-tape broom beach-ball fishing-rod vacuum string ladder shutter - physobj
            house - location
            shutter-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at house)
    (placed-at flask house) (placed-at duct-tape house) (placed-at broom house) (placed-at beach-ball house) (placed-at fishing-rod house) (placed-at vacuum house) (placed-at string house) (placed-at ladder house)
    (has-property flask graspable) (has-property duct-tape graspable) (has-property broom graspable) (has-property beach-ball graspable) (has-property fishing-rod graspable) (has-property vacuum graspable) (has-property string graspable) (has-property ladder graspable)
    (placed-at shutter house) (has-property ladder supports-weight) (has-property broom long) (has-property fishing-rod long) (has-property fishing-rod flexible)
    (has-property string flexible) (has-property duct-tape sticky) (has-property vacuum electric)
    (in-state shutter broken)            ; @stated "Your roller shutter is stuck halfway"
    (out-of-reach shutter)               ; @stated "your ladder isn't tall enough"
    (has-property ladder short)          ; @stated "your ladder isn't tall enough"
    (has-property shutter heavy)         ; @stated "the roller shutter is extremely heavy"
    (has-property broom weak)            ; @stated "the broom will break if used to push"
    (fix-target shutter shutter-fixed)   ; @hidden
  )
  (:goal (achieved shutter-fixed)))
