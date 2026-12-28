(define (problem sweaters-1984)
  (:domain everyday-agent)
  (:objects hammer yarn nails flat-iron tape-measure crates wall crate-boards - physobj
            bedroom - location
            shelf-built - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at hammer bedroom) (placed-at yarn bedroom) (placed-at nails bedroom) (placed-at flat-iron bedroom) (placed-at tape-measure bedroom) (placed-at crates bedroom) (placed-at wall bedroom)
    (placed-at crate-boards crates) (part-of crate-boards crates)
    (has-property crates small)          ; @stated "those rustic wooden crates are too small to properly host your large-sized, fluffy sweaters"
  )
  (:goal (achieved shelf-built)))
