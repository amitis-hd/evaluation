(define (problem sundial-885)
  (:domain everyday-agent)
  (:objects mirror rubber-band towel paper-plate swim-cap water-bottle spoon flip-flop ring - physobj
            beach - location
            sundial-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at mirror beach) (placed-at rubber-band beach) (placed-at towel beach) (placed-at paper-plate beach) (placed-at swim-cap beach) (placed-at water-bottle beach) (placed-at spoon beach) (placed-at flip-flop beach) (placed-at ring beach)
    (has-property water-bottle flexible) ; @stated "the water bottle is a collapsible one, does not stand upright"
    (in-state ring broken)               ; @stated "The inflatable ring has a leak"
  )
  (:goal (achieved sundial-made)))
