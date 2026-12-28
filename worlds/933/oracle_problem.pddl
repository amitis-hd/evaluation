(define (problem level-933)
  (:domain everyday-oracle)
  (:objects book plate cardboard hot-glue marble stapler scissors shelf - physobj
            room - location
            shelf-level - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at book room) (placed-at plate room) (placed-at cardboard room) (placed-at hot-glue room) (placed-at marble room) (placed-at stapler room) (placed-at scissors room) (placed-at shelf room)
    (has-property book graspable) (has-property plate graspable) (has-property cardboard graspable) (has-property hot-glue graspable) (has-property marble graspable) (has-property stapler graspable) (has-property scissors graspable)
    (has-property plate rigid) (has-property plate container) (has-property cardboard flexible) (has-property hot-glue sticky) (has-property marble small)
    (has-property scissors sharp) (has-property shelf supports-weight)
    (has-property book wobbly)           ; @stated "The book has a hard cover that is uneven"
    (rolls marble)                       ; @hidden
    (track plate)                        ; @hidden
    (track-when-folded cardboard)        ; @hidden
    (tilted shelf)                       ; @hidden
    (level-goal shelf shelf-level)       ; @hidden
  )
  (:goal (achieved shelf-level)))
