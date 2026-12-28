(define (problem level-933)
  (:domain everyday-agent)
  (:objects book plate cardboard hot-glue marble stapler scissors shelf - physobj
            room - location
            shelf-level - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at book room) (placed-at plate room) (placed-at cardboard room) (placed-at hot-glue room) (placed-at marble room) (placed-at stapler room) (placed-at scissors room) (placed-at shelf room)
    (has-property book wobbly)           ; @stated "The book has a hard cover that is uneven"
  )
  (:goal (achieved shelf-level)))
