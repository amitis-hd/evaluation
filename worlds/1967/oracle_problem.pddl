(define (problem champagne-1967)
  (:domain everyday-oracle)
  (:objects rock-salt bag sponge paper-towels champagne freezer bowl ice - physobj
            kitchen - location
            champagne-cold - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at rock-salt kitchen) (placed-at bag kitchen) (placed-at sponge kitchen) (placed-at paper-towels kitchen) (placed-at champagne kitchen) (placed-at freezer kitchen) (placed-at bowl kitchen)
    (has-property rock-salt graspable) (has-property bag graspable) (has-property sponge graspable) (has-property paper-towels graspable) (has-property champagne graspable)
    (placed-at ice freezer) (has-property ice graspable) (has-property bag container) (has-property bag flexible) (has-property rock-salt granular)
    (has-property freezer small)         ; @stated "doesn't have enough space for the champagne bottle"
    (has-property bowl small)            ; @stated "the bowl is already occupied"
    (has-property sponge large)          ; @stated "the sponge ... cannot be refrigerated due to its large size"
    (has-property paper-towels thin)     ; @stated "paper towels which are thin"
    (chill ice) (salt rock-salt) (chill-bag bag) (cool-goal champagne champagne-cold)   ; @hidden
  )
  (:goal (achieved champagne-cold)))
