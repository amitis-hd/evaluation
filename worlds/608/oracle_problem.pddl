(define (problem water-608)
  (:domain everyday-oracle)
  (:objects hose soda-bottle duct-tape ladder tap water plant - physobj
            garden - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at hose garden) (placed-at soda-bottle garden) (placed-at duct-tape garden) (placed-at ladder garden) (placed-at tap garden) (placed-at plant garden) (inside water tap)
    (has-property hose graspable) (has-property soda-bottle graspable) (has-property duct-tape graspable) (has-property ladder graspable)
    (has-property hose long) (has-property hose flexible) (has-property soda-bottle container) (has-property duct-tape sticky)
    (has-property ladder supports-weight) (has-property ladder stable) (has-property water liquid) (has-property plant container)
    (has-property plant tall)            ; @stated "a tall plant that's hard to reach"
    (has-property soda-bottle large)     ; @stated "large soda bottle"
    (in-state hose broken)               ; @stated "the garden hose has some small holes"
    (water-source tap)                   ; @hidden
    (sprays hose)                        ; @hidden
    (seals duct-tape hose)               ; @hidden
  )
  (:goal (inside water plant)))
