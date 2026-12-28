(define (problem birds-1949)
  (:domain everyday-oracle)
  (:objects guide-book granola spatula kite water-bottle foil - physobj
            picnic - location
            food-safe - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at picnic)
    (placed-at guide-book picnic) (placed-at granola picnic) (placed-at spatula picnic) (placed-at kite picnic) (placed-at water-bottle picnic) (placed-at foil picnic)
    (has-property guide-book graspable) (has-property granola graspable) (has-property spatula graspable) (has-property kite graspable) (has-property water-bottle graspable) (has-property foil graspable)
    (has-property water-bottle container) (has-property water-bottle has-gap) (has-property foil flexible) (has-property foil metal)
    (has-property kite small)            ; @stated "the kite is a miniature size"
    (has-property spatula metal)         ; @stated "a lustrous silicone material, attracting more attention"
    (has-property guide-book precious)   ; @stated "the travel guidebook is too valuable to risk"
    (sealed-store water-bottle) (food granola) (guard-goal granola food-safe)   ; @hidden
  )
  (:goal (achieved food-safe)))
