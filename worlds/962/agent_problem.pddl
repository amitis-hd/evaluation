(define (problem water-962)
  (:domain everyday-agent)
  (:objects pan cloth plastic-wrap shovel large-pot wheelbarrow watering-can hose water patch - physobj
            yard far-garden - location
            patch-watered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at pan yard) (placed-at cloth yard) (placed-at plastic-wrap yard) (placed-at shovel yard) (placed-at large-pot yard) (placed-at wheelbarrow yard) (placed-at watering-can yard) (placed-at hose yard) (placed-at patch far-garden)
    (has-property pan small)             ; @stated "a small cooking pan"
    (in-state watering-can broken)       ; @stated "your watering can has a hole"
    (in-state wheelbarrow broken)        ; @stated "The wheelbarrow wheel is missing"
    (has-property plastic-wrap weak)     ; @stated "The plastic wrap is thin and tears easily"
    (has-property hose short)            ; @stated "the hose doesn't reach that far"
  )
  (:goal (achieved patch-watered)))
