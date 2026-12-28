(define (problem cookies-451)
  (:domain everyday-agent)
  (:objects magazine silicone-mat towel hot-water-bottle cutting-board oven baking-sheet counter - physobj
            kitchen - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at magazine kitchen) (placed-at silicone-mat kitchen) (placed-at towel kitchen) (placed-at hot-water-bottle kitchen) (placed-at cutting-board kitchen) (placed-at oven kitchen) (placed-at counter kitchen)
    (placed-at baking-sheet oven) (inside baking-sheet oven)
    (has-property baking-sheet hot)      ; @stated "the baking sheet is still too hot to touch"
    (has-property towel liquid)          ; @stated "the dish towel is wet"
  )
  (:goal (and (not (inside baking-sheet oven)) (not (placed-at baking-sheet oven)))))
