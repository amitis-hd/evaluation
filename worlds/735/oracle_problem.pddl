(define (problem float-735)
  (:domain everyday-oracle)
  (:objects cooler yoga-mat bucket plastic-container duct-tape - physobj
            pool - location
            float-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at cooler pool) (placed-at yoga-mat pool) (placed-at bucket pool) (placed-at plastic-container pool) (placed-at duct-tape pool)
    (has-property cooler graspable) (has-property yoga-mat graspable) (has-property bucket graspable) (has-property plastic-container graspable) (has-property duct-tape graspable)
    (has-property cooler container) (has-property cooler openable) (has-property yoga-mat flexible) (has-property yoga-mat soft)
    (has-property bucket container) (has-property duct-tape sticky)
    (has-property plastic-container large)   ; @stated "a large plastic container"
    (in-state plastic-container broken)      ; @stated "has a huge crack in it"
    (seals duct-tape)                        ; @hidden
    (floats-sealed cooler float-made)        ; @hidden
    (floats-rolled yoga-mat float-made)      ; @hidden
  )
  (:goal (achieved float-made)))
