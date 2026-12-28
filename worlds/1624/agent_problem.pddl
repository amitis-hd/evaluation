(define (problem tenthole-1624)
  (:domain everyday-agent)
  (:objects plastic-bag blanket repellent shovel flashlight duct-tape tent - physobj
            campsite - location
            tent-dry - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at campsite)
    (placed-at plastic-bag campsite) (placed-at blanket campsite) (placed-at repellent campsite) (placed-at shovel campsite) (placed-at flashlight campsite) (placed-at duct-tape campsite) (placed-at tent campsite)
    (in-state tent broken)               ; @stated "your tent has a small but perfectly round hole"
    (in-state plastic-bag broken)        ; @stated "a thin, translucent plastic bag which has a few small pinhole tears"
    (has-property blanket rigid)         ; @stated "bulky and doesn't fold easily"
    (has-property duct-tape weak)        ; @stated "a dirty, hence less adhesive, backside"
  )
  (:goal (achieved tent-dry)))
