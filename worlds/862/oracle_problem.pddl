(define (problem level-862)
  (:domain everyday-oracle)
  (:objects water-bottle water flashlight broom soda-can-a soda-can-b tube duct-tape square shelf - physobj
            garage - location
            shelf-level - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at water-bottle garage) (placed-at flashlight garage) (placed-at broom garage) (placed-at soda-can-a garage) (placed-at soda-can-b garage) (placed-at tube garage) (placed-at duct-tape garage) (placed-at square garage) (placed-at shelf garage) (inside water water-bottle)
    (has-property water-bottle graspable) (has-property flashlight graspable) (has-property broom graspable) (has-property soda-can-a graspable) (has-property soda-can-b graspable) (has-property tube graspable) (has-property duct-tape graspable) (has-property square graspable)
    (has-property water-bottle container) (has-property soda-can-a container) (has-property soda-can-b container) (has-property flashlight electric)
    (has-property duct-tape sticky) (has-property square rigid) (has-property broom long) (has-property shelf supports-weight)
    (has-property water liquid)          ; @stated "a liter of water"
    (has-property tube rigid)            ; @stated "a rigid and angular clear plastic tube"
    (shows-tilt soda-can-a) (shows-tilt soda-can-b)   ; @hidden
    (tilted shelf)                       ; @hidden
    (level-goal shelf shelf-level)       ; @hidden
  )
  (:goal (achieved shelf-level)))
