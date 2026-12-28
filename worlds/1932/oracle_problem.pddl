(define (problem stopper-1932)
  (:domain everyday-oracle)
  (:objects paper-clips spatula pen floss goggles matchbox gum test-tube stopper - physobj
            lab - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at lab)
    (placed-at paper-clips lab) (placed-at spatula lab) (placed-at pen lab) (placed-at floss lab) (placed-at goggles lab) (placed-at matchbox lab) (placed-at gum lab) (placed-at test-tube lab)
    (has-property paper-clips graspable) (has-property spatula graspable) (has-property pen graspable) (has-property floss graspable) (has-property goggles graspable) (has-property matchbox graspable) (has-property gum graspable)
    (in-gap stopper test-tube) (out-of-reach stopper)   ; "a rubber stopper has unexpectedly fallen into a long, narrow ... test tube"
    (has-property stopper graspable) (has-property test-tube has-gap) (has-property test-tube fragile) (has-property paper-clips metal) (has-property paper-clips thin)
    (has-property floss thin)
    (has-property spatula large)         ; @stated "a crudely washed lab spatula"
    (in-state pen broken)                ; @stated "a malfunctioned pen"
    (has-property gum weak)              ; @stated "a sugar-free stick of gum that has lost most of its stickiness"
    (has-property stopper rigid)         ; @stated "the rubber stopper is hard and has a smooth surface"
    (hook-when-modified paper-clips)     ; @hidden
  )
  (:goal (and (holding stopper) (not (in-state test-tube broken)))))
