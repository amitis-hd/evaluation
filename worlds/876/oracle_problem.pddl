(define (problem sand-876)
  (:domain everyday-oracle)
  (:objects ebook towel camera bottle-a bottle-b frisbee magazine goggles grocery-bags flip-flops - physobj
            beach - location
            walk-easy - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at ebook beach) (placed-at towel beach) (placed-at camera beach) (placed-at bottle-a beach) (placed-at bottle-b beach) (placed-at frisbee beach) (placed-at magazine beach) (placed-at goggles beach) (placed-at grocery-bags beach) (placed-at flip-flops beach)
    (has-property ebook graspable) (has-property towel graspable) (has-property camera graspable) (has-property bottle-a graspable) (has-property bottle-b graspable) (has-property frisbee graspable) (has-property magazine graspable) (has-property goggles graspable) (has-property grocery-bags graspable) (has-property flip-flops graspable)
    (has-property magazine flexible) (has-property frisbee rigid) (has-property grocery-bags flexible) (has-property grocery-bags long)
    (has-property towel soft) (has-property camera electric) (has-property ebook electric) (has-property flip-flops flexible)
    (has-property bottle-a container) (has-property bottle-b container)
    (has-property flip-flops weak)       ; @stated "Your flimsy flip-flops"
    (in-state grocery-bags broken)       ; @stated "the plastic grocery bags you have have been filled with holes"
    (widens magazine flip-flops)         ; @hidden
    (walk-goal flip-flops walk-easy)     ; @hidden
  )
  (:goal (achieved walk-easy)))
