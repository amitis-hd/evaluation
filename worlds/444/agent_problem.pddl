(define (problem eggs-444)
  (:domain everyday-agent)
  (:objects cheese-knife container-lid scraper brush toothpicks skewer pan eggs - physobj
            kitchen - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at cheese-knife kitchen) (placed-at container-lid kitchen) (placed-at scraper kitchen) (placed-at brush kitchen) (placed-at toothpicks kitchen) (placed-at skewer kitchen) (placed-at pan kitchen) (placed-at eggs pan)
    (has-property eggs fragile)           ; @stated "the eggs are too large and delicate"
    (has-property eggs large)             ; @stated "the eggs are too large and delicate"
    (has-property cheese-knife blunt)     ; @stated "the cheese knife is dulled and bent"
  )
  (:goal (and (not (placed-at eggs pan)) (not (in-state eggs broken)))))
