(define (problem cookies-451)
  (:domain everyday-oracle)
  (:objects magazine silicone-mat towel hot-water-bottle cutting-board oven baking-sheet counter - physobj
            kitchen - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at magazine kitchen) (placed-at silicone-mat kitchen) (placed-at towel kitchen) (placed-at hot-water-bottle kitchen) (placed-at cutting-board kitchen) (placed-at oven kitchen) (placed-at counter kitchen)
    (placed-at baking-sheet oven) (inside baking-sheet oven)
    (has-property magazine graspable) (has-property silicone-mat graspable) (has-property towel graspable) (has-property hot-water-bottle graspable) (has-property cutting-board graspable) (has-property baking-sheet graspable)
    (has-property oven container) (has-property oven openable) (in-state oven opened) (has-property silicone-mat flexible)
    (has-property silicone-mat thin) (has-property magazine flexible) (has-property towel absorbent) (has-property towel soft)
    (has-property cutting-board rigid) (has-property hot-water-bottle flexible) (has-property baking-sheet metal)
    (has-property baking-sheet hot)      ; @stated "the baking sheet is still too hot to touch"
    (has-property towel liquid)          ; @stated "the dish towel is wet"
    (lifts-hot silicone-mat baking-sheet)               ; @hidden
    (lifts-hot-when-folded magazine baking-sheet)       ; @hidden
  )
  (:goal (and (not (inside baking-sheet oven)) (not (placed-at baking-sheet oven)))))
