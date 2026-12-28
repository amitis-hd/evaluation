(define (problem water-608)
  (:domain everyday-agent)
  (:objects hose soda-bottle duct-tape ladder tap water plant - physobj
            garden - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at hose garden) (placed-at soda-bottle garden) (placed-at duct-tape garden) (placed-at ladder garden) (placed-at tap garden) (placed-at plant garden) (inside water tap)
    (has-property plant tall)            ; @stated "a tall plant that's hard to reach"
    (has-property soda-bottle large)     ; @stated "large soda bottle"
    (in-state hose broken)               ; @stated "the garden hose has some small holes"
  )
  (:goal (inside water plant)))
