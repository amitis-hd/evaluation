(define (problem birdhouse-1157)
  (:domain everyday-oracle)
  (:objects saw duct-tape chalk wire paintbrush boards milk-carton glass-cutter - physobj
            workshop - location
            birdhouse-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at workshop)
    (placed-at saw workshop) (placed-at duct-tape workshop) (placed-at chalk workshop) (placed-at wire workshop) (placed-at paintbrush workshop) (placed-at boards workshop) (placed-at milk-carton workshop) (placed-at glass-cutter workshop)
    (has-property saw graspable) (has-property duct-tape graspable) (has-property chalk graspable) (has-property wire graspable) (has-property paintbrush graspable) (has-property boards graspable) (has-property milk-carton graspable) (has-property glass-cutter graspable)
    (has-property saw sharp) (has-property glass-cutter sharp) (has-property wire flexible) (has-property wire long) (has-property wire metal)
    (has-property milk-carton container) (has-property milk-carton waterproof) (has-property boards rigid)
    (has-property duct-tape weak)        ; @stated "your duct tape isn't adhesive enough"
    (needs-cutting milk-carton)          ; @hidden
    (hangs-house wire milk-carton birdhouse-made)   ; @hidden
  )
  (:goal (achieved birdhouse-made)))
