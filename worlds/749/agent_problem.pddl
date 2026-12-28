(define (problem rain-749)
  (:domain everyday-agent)
  (:objects trash-bag duct-tape newspaper broom hanger car - physobj
            store car-park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at store)
    (placed-at trash-bag store) (placed-at duct-tape store) (placed-at newspaper store) (placed-at broom store) (placed-at hanger store) (placed-at car car-park)
    (in-state trash-bag broken)          ; @stated "the trash bag is full of holes"
  )
  (:goal (and (actor-at car) (not (wet)))))
