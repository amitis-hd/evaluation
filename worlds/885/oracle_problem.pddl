(define (problem sundial-885)
  (:domain everyday-oracle)
  (:objects mirror rubber-band towel paper-plate swim-cap water-bottle spoon flip-flop ring - physobj
            beach - location
            sundial-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at mirror beach) (placed-at rubber-band beach) (placed-at towel beach) (placed-at paper-plate beach) (placed-at swim-cap beach) (placed-at water-bottle beach) (placed-at spoon beach) (placed-at flip-flop beach) (placed-at ring beach)
    (has-property mirror graspable) (has-property rubber-band graspable) (has-property towel graspable) (has-property paper-plate graspable) (has-property swim-cap graspable) (has-property water-bottle graspable) (has-property spoon graspable) (has-property flip-flop graspable) (has-property ring graspable)
    (has-property paper-plate thin) (has-property spoon rigid) (has-property spoon long) (has-property mirror fragile) (has-property towel soft)
    (has-property rubber-band flexible) (has-property flip-flop soft) (has-property swim-cap flexible)
    (has-property water-bottle flexible) ; @stated "the water bottle is a collapsible one, does not stand upright"
    (in-state ring broken)               ; @stated "The inflatable ring has a leak"
    (gnomon spoon paper-plate sundial-made)   ; @hidden
  )
  (:goal (achieved sundial-made)))
