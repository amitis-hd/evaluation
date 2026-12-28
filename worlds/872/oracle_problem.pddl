(define (problem chill-872)
  (:domain everyday-oracle)
  (:objects towel hairdryer waterproof-bag frozen-veg cards mustard plastic-wrap salt drinks - physobj
            kitchen - location
            drinks-cold - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at towel kitchen) (placed-at hairdryer kitchen) (placed-at waterproof-bag kitchen) (placed-at frozen-veg kitchen) (placed-at cards kitchen) (placed-at mustard kitchen) (placed-at plastic-wrap kitchen) (placed-at salt kitchen) (placed-at drinks kitchen)
    (has-property towel graspable) (has-property hairdryer graspable) (has-property waterproof-bag graspable) (has-property frozen-veg graspable) (has-property cards graspable) (has-property mustard graspable) (has-property plastic-wrap graspable) (has-property salt graspable) (has-property drinks graspable)
    (has-property towel absorbent) (has-property towel large) (has-property hairdryer electric) (has-property frozen-veg soft)
    (has-property plastic-wrap flexible) (has-property salt granular) (has-property drinks container) (has-property waterproof-bag waterproof)
    (has-property waterproof-bag small)  ; @stated "your waterproof bag is too small"
    (chills frozen-veg drinks)           ; @hidden
    (insulates towel)                    ; @hidden
    (chill-goal drinks drinks-cold)      ; @hidden
  )
  (:goal (achieved drinks-cold)))
