(define (problem birdhouse-1157)
  (:domain everyday-agent)
  (:objects saw duct-tape chalk wire paintbrush boards milk-carton glass-cutter - physobj
            workshop - location
            birdhouse-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at workshop)
    (placed-at saw workshop) (placed-at duct-tape workshop) (placed-at chalk workshop) (placed-at wire workshop) (placed-at paintbrush workshop) (placed-at boards workshop) (placed-at milk-carton workshop) (placed-at glass-cutter workshop)
    (has-property duct-tape weak)        ; @stated "your duct tape isn't adhesive enough"
  )
  (:goal (achieved birdhouse-made)))
