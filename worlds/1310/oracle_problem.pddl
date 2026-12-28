(define (problem teeth-1310)
  (:domain everyday-oracle)
  (:objects baking-soda stirrer towel washcloth floss toothpaste straw gum - physobj
            hotel - location
            teeth-clean - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hotel)
    (placed-at baking-soda hotel) (placed-at stirrer hotel) (placed-at towel hotel) (placed-at washcloth hotel) (placed-at floss hotel) (placed-at toothpaste hotel) (placed-at straw hotel) (placed-at gum hotel)
    (has-property baking-soda graspable) (has-property stirrer graspable) (has-property towel graspable) (has-property washcloth graspable) (has-property floss graspable) (has-property toothpaste graspable) (has-property straw graspable) (has-property gum graspable)
    (has-property baking-soda granular) (has-property washcloth absorbent) (has-property washcloth soft) (has-property floss thin) (has-property toothpaste soft)
    (has-property gum soft)
    (paste toothpaste) (scrubber washcloth)   ; @hidden
    (clean-goal teeth-clean)             ; @hidden
  )
  (:goal (achieved teeth-clean)))
