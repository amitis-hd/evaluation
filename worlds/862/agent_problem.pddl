(define (problem level-862)
  (:domain everyday-agent)
  (:objects water-bottle water flashlight broom soda-can-a soda-can-b tube duct-tape square shelf - physobj
            garage - location
            shelf-level - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at water-bottle garage) (placed-at flashlight garage) (placed-at broom garage) (placed-at soda-can-a garage) (placed-at soda-can-b garage) (placed-at tube garage) (placed-at duct-tape garage) (placed-at square garage) (placed-at shelf garage) (inside water water-bottle)
    (has-property water liquid)          ; @stated "a liter of water"
    (has-property tube rigid)            ; @stated "a rigid and angular clear plastic tube"
  )
  (:goal (achieved shelf-level)))
