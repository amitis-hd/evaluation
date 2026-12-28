(define (problem pepper-937)
  (:domain everyday-agent)
  (:objects plastic-cup wooden-spoon fork glass-jar grater paper-bag whisk plate peppercorns - physobj
            kitchen - location
            pepper-ground - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at plastic-cup kitchen) (placed-at wooden-spoon kitchen) (placed-at fork kitchen) (placed-at glass-jar kitchen) (placed-at grater kitchen) (placed-at paper-bag kitchen) (placed-at whisk kitchen) (placed-at plate kitchen) (placed-at peppercorns kitchen)
    (has-property peppercorns rigid)     ; @stated "The peppercorns are unusually hard"
    (has-property wooden-spoon weak)     ; @stated "the wooden spoon is rather flimsy"
  )
  (:goal (achieved pepper-ground)))
