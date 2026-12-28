(define (problem water-1810)
  (:domain everyday-oracle)
  (:objects mirror plastic-bag shovel rope whistle sapling - physobj
            desert - location
            water-collected - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desert)
    (placed-at mirror desert) (placed-at plastic-bag desert) (placed-at shovel desert) (placed-at rope desert) (placed-at whistle desert) (placed-at sapling desert)
    (has-property mirror graspable) (has-property plastic-bag graspable) (has-property shovel graspable) (has-property rope graspable) (has-property whistle graspable)
    (has-property plastic-bag flexible) (has-property rope flexible) (has-property rope long)
    (in-state mirror broken)             ; @stated "an old, dusty mirror with a small crack"
    (in-state plastic-bag broken)        ; @stated "a loosely-woven plastic bag with a small hole in it"
    (in-state shovel broken)             ; @stated "a partially broken-shovel with the wooden handle about to split"
    (in-state whistle broken)            ; @stated "a whistle made of wood with a crack on it"
    (still-bag plastic-bag) (ties rope) (leafy sapling water-collected)   ; @hidden
  )
  (:goal (achieved water-collected)))
