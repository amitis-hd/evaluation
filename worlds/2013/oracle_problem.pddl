(define (problem fan-2013)
  (:domain everyday-oracle)
  (:objects duster chair blender yoga-mat duct-tape broomstick fan-blade - physobj
            bedroom - location
            fan-running - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at duster bedroom) (placed-at chair bedroom) (placed-at blender bedroom) (placed-at yoga-mat bedroom) (placed-at duct-tape bedroom) (placed-at broomstick bedroom)
    (has-property duster graspable) (has-property chair graspable) (has-property blender graspable) (has-property yoga-mat graspable) (has-property duct-tape graspable) (has-property broomstick graspable)
    (placed-at fan-blade bedroom) (high fan-blade) (has-property broomstick long) (has-property broomstick rigid) (has-property chair supports-weight)
    (has-property duster short)          ; @stated "a feather duster with a short handle"
    (has-property chair wobbly)          ; @stated "a wooden chair which is old and rickety and cannot safely support your weight"
    (in-state fan-blade broken)          ; @stated "the ceiling fan ... is not running"
    (push-start fan-blade fan-running)   ; @hidden
  )
  (:goal (achieved fan-running)))
