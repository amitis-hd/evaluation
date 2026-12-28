(define (problem rain-749)
  (:domain everyday-oracle)
  (:objects trash-bag duct-tape newspaper broom hanger car - physobj
            store car-park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at store)
    (placed-at trash-bag store) (placed-at duct-tape store) (placed-at newspaper store) (placed-at broom store) (placed-at hanger store) (placed-at car car-park)
    (has-property trash-bag graspable) (has-property duct-tape graspable) (has-property newspaper graspable) (has-property broom graspable) (has-property hanger graspable)
    (has-property trash-bag waterproof) (has-property trash-bag large) (has-property duct-tape sticky) (has-property duct-tape waterproof)
    (has-property newspaper absorbent) (has-property hanger metal) (has-property hanger flexible) (has-property broom long)
    (in-state trash-bag broken)          ; @stated "the trash bag is full of holes"
    (outdoors car) (outdoors car-park)   ; @hidden
    (rain-cover trash-bag)               ; @hidden
    (patches duct-tape trash-bag)        ; @hidden
  )
  (:goal (and (actor-at car) (not (wet)))))
