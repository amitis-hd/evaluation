(define (problem tenthole-1624)
  (:domain everyday-oracle)
  (:objects plastic-bag blanket repellent shovel flashlight duct-tape tent - physobj
            campsite - location
            tent-dry - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at campsite)
    (placed-at plastic-bag campsite) (placed-at blanket campsite) (placed-at repellent campsite) (placed-at shovel campsite) (placed-at flashlight campsite) (placed-at duct-tape campsite) (placed-at tent campsite)
    (has-property plastic-bag graspable) (has-property blanket graspable) (has-property repellent graspable) (has-property shovel graspable) (has-property flashlight graspable) (has-property duct-tape graspable)
    (has-property blanket waterproof) (has-property blanket large) (has-property blanket metal) (has-property flashlight heavy) (has-property repellent liquid)
    (in-state tent broken)               ; @stated "your tent has a small but perfectly round hole"
    (in-state plastic-bag broken)        ; @stated "a thin, translucent plastic bag which has a few small pinhole tears"
    (has-property blanket rigid)         ; @stated "bulky and doesn't fold easily"
    (has-property duct-tape weak)        ; @stated "a dirty, hence less adhesive, backside"
    (covers blanket tent tent-dry)       ; @hidden
  )
  (:goal (achieved tent-dry)))
