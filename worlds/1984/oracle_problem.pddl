(define (problem sweaters-1984)
  (:domain everyday-oracle)
  (:objects hammer yarn nails flat-iron tape-measure crates wall crate-boards - physobj
            bedroom - location
            shelf-built - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at hammer bedroom) (placed-at yarn bedroom) (placed-at nails bedroom) (placed-at flat-iron bedroom) (placed-at tape-measure bedroom) (placed-at crates bedroom) (placed-at wall bedroom)
    (has-property hammer graspable) (has-property yarn graspable) (has-property nails graspable) (has-property flat-iron graspable) (has-property tape-measure graspable)
    (placed-at crate-boards crates) (part-of crate-boards crates) (has-property crate-boards graspable) (has-property crate-boards rigid) (has-property crate-boards long)
    (has-property hammer heavy) (has-property nails sharp) (has-property nails metal) (has-property yarn flexible) (has-property wall rigid)
    (has-property crates small)          ; @stated "those rustic wooden crates are too small to properly host your large-sized, fluffy sweaters"
    (fastener nails) (striker hammer) (shelf-goal wall crate-boards shelf-built)   ; @hidden
  )
  (:goal (achieved shelf-built)))
