(define (problem champagne-1967)
  (:domain everyday-agent)
  (:objects rock-salt bag sponge paper-towels champagne freezer bowl ice - physobj
            kitchen - location
            champagne-cold - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at rock-salt kitchen) (placed-at bag kitchen) (placed-at sponge kitchen) (placed-at paper-towels kitchen) (placed-at champagne kitchen) (placed-at freezer kitchen) (placed-at bowl kitchen)
    (placed-at ice freezer)
    (has-property freezer small)         ; @stated "doesn't have enough space for the champagne bottle"
    (has-property bowl small)            ; @stated "the bowl is already occupied"
    (has-property sponge large)          ; @stated "the sponge ... cannot be refrigerated due to its large size"
    (has-property paper-towels thin)     ; @stated "paper towels which are thin"
  )
  (:goal (achieved champagne-cold)))
