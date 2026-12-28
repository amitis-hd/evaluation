(define (problem birds-1949)
  (:domain everyday-agent)
  (:objects guide-book granola spatula kite water-bottle foil - physobj
            picnic - location
            food-safe - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at picnic)
    (placed-at guide-book picnic) (placed-at granola picnic) (placed-at spatula picnic) (placed-at kite picnic) (placed-at water-bottle picnic) (placed-at foil picnic)
    (has-property kite small)            ; @stated "the kite is a miniature size"
    (has-property spatula metal)         ; @stated "a lustrous silicone material, attracting more attention"
    (has-property guide-book precious)   ; @stated "the travel guidebook is too valuable to risk"
  )
  (:goal (achieved food-safe)))
