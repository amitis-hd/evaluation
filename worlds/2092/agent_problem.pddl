(define (problem lavender-2092)
  (:domain everyday-agent)
  (:objects wheelbarrow broomstick shovel duct-tape rake hose pruner lavender-top - physobj
            garden - location
            lavender-pruned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at wheelbarrow garden) (placed-at broomstick garden) (placed-at shovel garden) (placed-at duct-tape garden) (placed-at rake garden) (placed-at hose garden) (placed-at pruner garden)
    (placed-at lavender-top garden) (high lavender-top)
    (has-property wheelbarrow wobbly)    ; @stated "a sturdy wheelbarrow with a flat tire"
    (has-property duct-tape weak)        ; @stated "duct tape that lacks in strength and adhesiveness"
    (has-property pruner small)          ; @stated "a 6-inch handheld bypass pruner"
  )
  (:goal (achieved lavender-pruned)))
