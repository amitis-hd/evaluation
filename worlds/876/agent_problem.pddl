(define (problem sand-876)
  (:domain everyday-agent)
  (:objects ebook towel camera bottle-a bottle-b frisbee magazine goggles grocery-bags flip-flops - physobj
            beach - location
            walk-easy - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at ebook beach) (placed-at towel beach) (placed-at camera beach) (placed-at bottle-a beach) (placed-at bottle-b beach) (placed-at frisbee beach) (placed-at magazine beach) (placed-at goggles beach) (placed-at grocery-bags beach) (placed-at flip-flops beach)
    (has-property flip-flops weak)       ; @stated "Your flimsy flip-flops"
    (in-state grocery-bags broken)       ; @stated "the plastic grocery bags you have have been filled with holes"
  )
  (:goal (achieved walk-easy)))
