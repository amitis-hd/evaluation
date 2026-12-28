(define (problem chill-872)
  (:domain everyday-agent)
  (:objects towel hairdryer waterproof-bag frozen-veg cards mustard plastic-wrap salt drinks - physobj
            kitchen - location
            drinks-cold - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at towel kitchen) (placed-at hairdryer kitchen) (placed-at waterproof-bag kitchen) (placed-at frozen-veg kitchen) (placed-at cards kitchen) (placed-at mustard kitchen) (placed-at plastic-wrap kitchen) (placed-at salt kitchen) (placed-at drinks kitchen)
    (has-property waterproof-bag small)  ; @stated "your waterproof bag is too small"
  )
  (:goal (achieved drinks-cold)))
