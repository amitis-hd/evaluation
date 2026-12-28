(define (problem lavender-2092)
  (:domain everyday-oracle)
  (:objects wheelbarrow broomstick shovel duct-tape rake hose pruner lavender-top - physobj
            garden - location
            lavender-pruned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at wheelbarrow garden) (placed-at broomstick garden) (placed-at shovel garden) (placed-at duct-tape garden) (placed-at rake garden) (placed-at hose garden) (placed-at pruner garden)
    (has-property wheelbarrow graspable) (has-property broomstick graspable) (has-property shovel graspable) (has-property duct-tape graspable) (has-property rake graspable) (has-property hose graspable) (has-property pruner graspable)
    (placed-at lavender-top garden) (high lavender-top) (has-property rake long) (has-property rake rigid) (has-property rake hook-shaped) (has-property rake metal)
    (has-property broomstick long) (has-property broomstick rigid) (has-property shovel rigid) (has-property hose long) (has-property hose flexible) (has-property pruner sharp)
    (has-property wheelbarrow wobbly)    ; @stated "a sturdy wheelbarrow with a flat tire"
    (has-property duct-tape weak)        ; @stated "duct tape that lacks in strength and adhesiveness"
    (has-property pruner small)          ; @stated "a 6-inch handheld bypass pruner"
    (prune-goal lavender-top lavender-pruned)   ; @hidden
  )
  (:goal (achieved lavender-pruned)))
