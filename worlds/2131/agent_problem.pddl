(define (problem measure-2131)
  (:domain everyday-agent)
  (:objects ruler soda-bottle rock chalk wallet gum shoelaces sidewalk - physobj
            street - location
            distance-measured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at street)
    (placed-at ruler street) (placed-at soda-bottle street) (placed-at rock street) (placed-at chalk street) (placed-at wallet street) (placed-at gum street) (placed-at shoelaces street) (placed-at sidewalk street)
    (has-property soda-bottle long)      ; @stated "a cylindrical soda bottle with a height exactly equal to the ruler"
    (has-property chalk weak)            ; @stated "the chalk is too crumbly and doesn't mark well"
    (has-property shoelaces flexible)    ; @stated "too stretchy and keep changing their length under tension"
    (in-state ruler broken)              ; @stated "the metal ruler is curved"
    (has-property wallet short)          ; @stated "a leather wallet nearly the same length as the ruler"
  )
  (:goal (achieved distance-measured)))
